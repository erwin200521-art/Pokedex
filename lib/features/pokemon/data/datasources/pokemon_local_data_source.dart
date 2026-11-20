import 'dart:async';

import 'package:drift/drift.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/sync/sync_metadata.dart';
import '../../domain/entities/catalog_filter.dart';
import '../../domain/entities/catalog_progress.dart';
import '../../domain/entities/pokemon_detail.dart';
import '../../domain/services/evolution_tree_builder.dart';
import '../../domain/services/matchup_calculator.dart';
import '../dtos/pokemon_detail_dto.dart';
import '../dtos/pokemon_dto.dart';
import '../dtos/type_efficacy_dto.dart';
import '../mappers/pokemon_mapper.dart';
import 'pokemon_record.dart';

/// Fuente de datos local de la funcionalidad (Drift).
///
/// Es la ÚNICA fuente de lectura de la interfaz (OF-16): las respuestas
/// remotas solo llegan a la UI después de pasar por [savePage],
/// [saveDetail], [restoreSnapshot] o [replaceEfficacies].
class PokemonLocalDataSource {
  PokemonLocalDataSource(this._db, this._metadata);

  final AppDatabase _db;
  final SyncMetadataStore _metadata;

  // ---------------------------------------------------------------- lectura

  /// Catálogo observable con búsqueda, filtros y orden resueltos en SQLite
  /// (RF-CAT-03, RF-FIL-01..04). Cada cambio de las tablas consultadas
  /// (sincronización, favoritos) vuelve a emitir la lista.
  Stream<List<PokemonRecord>> watchCatalog(CatalogFilter filter) {
    final p = _db.pokemons;
    final query = _db.select(p).join([
      leftOuterJoin(
        _db.pokemonTypeLinks,
        _db.pokemonTypeLinks.pokemonId.equalsExp(p.id),
      ),
      leftOuterJoin(
        _db.elementTypes,
        _db.elementTypes.id.equalsExp(_db.pokemonTypeLinks.typeId),
      ),
    ]);

    // Solo formas por defecto: las alternativas se ven en el detalle.
    Expression<bool> where = p.isDefault.equals(true);

    final text = filter.query.trim().toLowerCase();
    if (text.isNotEmpty) {
      final asNumber = int.tryParse(text);
      final byName = p.name.like('%${_escapeLike(text)}%');
      where = where &
          (asNumber != null
              ? (byName | p.nationalDexNumber.equals(asNumber))
              : byName);
    }

    if (filter.typeName != null) {
      final sub = _db.selectOnly(_db.pokemonTypeLinks).join([
        innerJoin(
          _db.elementTypes,
          _db.elementTypes.id.equalsExp(_db.pokemonTypeLinks.typeId),
        ),
      ])
        ..addColumns([_db.pokemonTypeLinks.pokemonId])
        ..where(_db.elementTypes.name.equals(filter.typeName!));
      where = where & p.id.isInQuery(sub);
    }

    if (filter.generation != null) {
      where = where & p.generation.equals(filter.generation!);
    }

    if (filter.onlyFavorites) {
      final sub = _db.selectOnly(_db.favorites)
        ..addColumns([_db.favorites.pokemonId]);
      where = where & p.id.isInQuery(sub);
    }

    query.where(where);

    final mode = filter.descending ? OrderingMode.desc : OrderingMode.asc;
    final Expression<Object> sortColumn = switch (filter.sort) {
      PokemonSort.number => p.nationalDexNumber,
      PokemonSort.name => p.name,
      PokemonSort.totalStats => p.baseStatTotal,
      PokemonSort.weight => p.weight,
    };
    query.orderBy([
      OrderingTerm(expression: sortColumn, mode: mode),
      OrderingTerm.asc(p.nationalDexNumber),
      OrderingTerm.asc(_db.pokemonTypeLinks.slot),
    ]);

    return query.watch().map(_group).transform(
          StreamTransformer<List<PokemonRecord>,
              List<PokemonRecord>>.fromHandlers(
            handleError: (error, stack, sink) => sink.addError(
              StorageException('No se pudo leer el catálogo local', error),
              stack,
            ),
          ),
        );
  }

  /// Tipos disponibles (para el filtro), ordenados por nombre.
  Stream<List<String>> watchTypeNames() {
    final query = _db.select(_db.elementTypes)
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    return query.watch().map((rows) => [for (final r in rows) r.name]);
  }

  /// Cuántos Pokémon hay y si el catálogo llegó a completarse.
  Stream<CatalogProgress> watchProgress() {
    return _db
        .customSelect(
          'SELECT (SELECT COUNT(*) FROM pokemons WHERE is_default = 1) AS n, '
          "(SELECT status FROM sync_metadata_entries WHERE resource_key = 'catalog') AS s",
          readsFrom: {_db.pokemons, _db.syncMetadataEntries},
        )
        .watch()
        .map((rows) {
          final row = rows.first;
          return CatalogProgress(
            downloaded: row.read<int>('n'),
            complete:
                row.readNullable<String>('s') == SyncStatus.completed.name,
          );
        });
  }

  /// Cantidad de Pokémon por defecto almacenados.
  Future<int> countPokemon() async {
    final count = _db.pokemons.id.count();
    final row = await (_db.selectOnly(_db.pokemons)
          ..addColumns([count])
          ..where(_db.pokemons.isDefault.equals(true)))
        .getSingle();
    return row.read(count) ?? 0;
  }

  /// Detalle observable. Se vuelve a calcular cuando cambia cualquiera de las
  /// tablas que lo componen.
  Stream<PokemonDetail?> watchDetail(int pokemonId) {
    return _db
        .customSelect(
          'SELECT 1',
          readsFrom: {
            _db.pokemons,
            _db.pokemonTypeLinks,
            _db.elementTypes,
            _db.pokemonStats,
            _db.abilities,
            _db.pokemonAbilities,
            _db.moves,
            _db.pokemonMoves,
            _db.evolutions,
            _db.typeEfficacies,
          },
        )
        .watch()
        .asyncMap((_) => _loadDetail(pokemonId))
        .transform(
          StreamTransformer<PokemonDetail?, PokemonDetail?>.fromHandlers(
            handleError: (error, stack, sink) => sink.addError(
              StorageException('No se pudo leer el detalle local', error),
              stack,
            ),
          ),
        );
  }

  Future<PokemonDetail?> _loadDetail(int pokemonId) async {
    final row = await (_db.select(_db.pokemons)
          ..where((t) => t.id.equals(pokemonId)))
        .getSingleOrNull();
    if (row == null) return null;

    final typesByPokemon = await _typesFor({row.id});
    final speciesId = row.speciesId == 0 ? row.id : row.speciesId;
    final types = typesByPokemon[row.id] ?? const <TypeInfo>[];

    final statRows = await (_db.select(_db.pokemonStats)
          ..where((t) => t.pokemonId.equals(row.id)))
        .get();
    const statOrder = [
      'hp',
      'attack',
      'defense',
      'special-attack',
      'special-defense',
      'speed',
    ];
    final stats = [
      for (final s in statRows) BaseStat(name: s.statName, value: s.baseStat),
    ]..sort((a, b) {
        final ia = statOrder.indexOf(a.name);
        final ib = statOrder.indexOf(b.name);
        return (ia < 0 ? 99 : ia).compareTo(ib < 0 ? 99 : ib);
      });

    final abilityQuery = _db.select(_db.pokemonAbilities).join([
      innerJoin(
        _db.abilities,
        _db.abilities.id.equalsExp(_db.pokemonAbilities.abilityId),
      ),
    ])
      ..where(_db.pokemonAbilities.pokemonId.equals(row.id))
      ..orderBy([OrderingTerm.asc(_db.pokemonAbilities.slot)]);
    final abilities = [
      for (final r in await abilityQuery.get())
        PokemonAbility(
          name: r.readTable(_db.abilities).name,
          summary: r.readTable(_db.abilities).effectSummary,
          isHidden: r.readTable(_db.pokemonAbilities).isHidden,
        ),
    ];

    final moveQuery = _db.select(_db.pokemonMoves).join([
      innerJoin(_db.moves, _db.moves.id.equalsExp(_db.pokemonMoves.moveId)),
    ])
      ..where(_db.pokemonMoves.pokemonId.equals(row.id));
    final seen = <String>{};
    final moves = <PokemonMove>[];
    for (final r in await moveQuery.get()) {
      final link = r.readTable(_db.pokemonMoves);
      final method = _parseMethod(link.learnMethod);
      if (method == null) continue;
      final key =
          '${link.moveId}|${link.versionGroup}|${link.learnMethod}|${link.levelLearned}';
      if (!seen.add(key)) continue;
      moves.add(
        PokemonMove(
          name: r.readTable(_db.moves).name,
          method: method,
          level: link.levelLearned,
          versionGroup: link.versionGroup,
        ),
      );
    }
    moves.sort((a, b) {
      final byLevel = a.level.compareTo(b.level);
      return byLevel != 0 ? byLevel : a.name.compareTo(b.name);
    });

    final evoRows = await _evolutionRows(speciesId);
    final tree = buildEvolutionTree([
      for (final e in evoRows)
        EvolutionLink(
          fromId: e.fromId,
          toId: e.toId,
          fromName: e.fromName,
          toName: e.toName,
          requirement: EvolutionRequirement.from(
            trigger: e.evolutionTrigger,
            minLevel: e.minLevel,
            minHappiness: e.minHappiness,
            timeOfDay: e.timeOfDay,
          ),
        ),
    ]);

    final typeNames = {
      for (final t in await _db.select(_db.elementTypes).get()) t.id: t.name,
    };
    final defenderIds = [for (final t in types) t.id];
    final efficacyRows = defenderIds.isEmpty
        ? const <TypeEfficacyRow>[]
        : await (_db.select(_db.typeEfficacies)
              ..where((t) => t.defenseTypeId.isIn(defenderIds)))
            .get();
    final matchups = computeMatchups(
      defenderTypeIds: defenderIds,
      efficacies: [
        for (final e in efficacyRows)
          TypeEfficacy(
            attackTypeId: e.attackTypeId,
            defenseTypeId: e.defenseTypeId,
            damagePercent: e.damagePercent,
          ),
      ],
      typeNames: typeNames,
    );

    final formRows = await (_db.select(_db.pokemons)
          ..where((t) => t.speciesId.equals(speciesId))
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();
    final formTypes = await _typesFor({for (final f in formRows) f.id});
    final forms = [
      for (final f in formRows)
        PokemonForm(
          id: f.id,
          name: f.name,
          isDefault: f.isDefault,
          types: [
            for (final t in formTypes[f.id] ?? const <TypeInfo>[]) t.name
          ],
        ),
    ];

    return PokemonDetail(
      pokemon: PokemonMapper.toEntity(
        PokemonRecord(row: row)
          ..typeNames.addAll([for (final t in types) t.name]),
      ),
      height: row.height,
      weight: row.weight,
      eggGroups: row.eggGroups.isEmpty ? const [] : row.eggGroups.split(','),
      stats: stats,
      abilities: abilities,
      moves: moves,
      evolutionTree: tree,
      matchups: matchups,
      forms: forms.length > 1 ? forms : const [],
      hasDetail: row.detailSyncedAt != null,
    );
  }

  Future<List<EvolutionRow>> _evolutionRows(int speciesId) async {
    final seed = await (_db.select(_db.evolutions)
          ..where((t) => t.fromId.equals(speciesId) | t.toId.equals(speciesId))
          ..limit(1))
        .getSingleOrNull();
    if (seed == null) return const [];
    return (_db.select(_db.evolutions)
          ..where((t) => t.chainId.equals(seed.chainId)))
        .get();
  }

  Future<Map<int, List<TypeInfo>>> _typesFor(Set<int> pokemonIds) async {
    if (pokemonIds.isEmpty) return {};
    final query = _db.select(_db.pokemonTypeLinks).join([
      innerJoin(
        _db.elementTypes,
        _db.elementTypes.id.equalsExp(_db.pokemonTypeLinks.typeId),
      ),
    ])
      ..where(_db.pokemonTypeLinks.pokemonId.isIn(pokemonIds))
      ..orderBy([OrderingTerm.asc(_db.pokemonTypeLinks.slot)]);
    final result = <int, List<TypeInfo>>{};
    for (final r in await query.get()) {
      final link = r.readTable(_db.pokemonTypeLinks);
      final type = r.readTable(_db.elementTypes);
      result
          .putIfAbsent(link.pokemonId, () => [])
          .add(TypeInfo(type.id, type.name));
    }
    return result;
  }

  static LearnMethod? _parseMethod(String raw) => switch (raw) {
        'level-up' => LearnMethod.levelUp,
        'machine' => LearnMethod.machine,
        'tutor' => LearnMethod.tutor,
        'egg' => LearnMethod.egg,
        _ => null,
      };

  // -------------------------------------------------------------- escritura

  /// Guarda una página del catálogo de forma ATÓMICA (RNF-RES-04, PS-06,
  /// PS-07): upsert de Pokémon y tipos, reemplazo de relaciones y avance del
  /// cursor en la MISMA transacción.
  Future<void> savePage(
    List<PokemonDto> page, {
    required String resourceKey,
    required int nextCursor,
    required bool completed,
  }) async {
    try {
      await _db.transaction(() async {
        final now = DateTime.now();
        await _upsertPage(page, now);
        if (completed) {
          await _metadata.markCompleted(resourceKey, now);
        } else {
          await _metadata.markInProgress(resourceKey, cursor: nextCursor);
        }
      });
    } on Object catch (error) {
      throw StorageException(
          'No se pudo guardar la página del catálogo', error);
    }
  }

  /// Restaura una página remota sobre la base local (verificación de
  /// integridad, OF-20 / PS-12). Devuelve cuántos Pokémon estaban alterados
  /// (nombre, tipos, generación o estadísticas distintas del remoto).
  Future<int> restoreSnapshot(List<PokemonDto> page) async {
    if (page.isEmpty) return 0;
    try {
      return await _db.transaction(() async {
        final ids = [for (final d in page) d.id];
        final existing = await (_db.select(_db.pokemons)
              ..where((t) => t.id.isIn(ids)))
            .get();
        final byId = {for (final r in existing) r.id: r};
        final types = await _typesFor(ids.toSet());

        var altered = 0;
        for (final dto in page) {
          final row = byId[dto.id];
          final localTypes = [
            for (final t in types[dto.id] ?? <TypeInfo>[]) t.id
          ];
          final remoteTypes = [
            for (final t
                in (dto.types.toList()
                  ..sort((a, b) => a.slot.compareTo(b.slot))))
              t.typeId,
          ];
          final differs = row == null ||
              row.name != dto.name ||
              row.generation != dto.generation ||
              row.baseStatTotal != dto.baseStatTotal ||
              localTypes.join(',') != remoteTypes.join(',');
          if (differs) altered++;
        }
        await _upsertPage(page, DateTime.now());
        return altered;
      });
    } on Object catch (error) {
      throw StorageException('No se pudo restaurar el catálogo', error);
    }
  }

  Future<void> _upsertPage(List<PokemonDto> page, DateTime now) async {
    if (page.isEmpty) return;
    final ids = [for (final dto in page) dto.id];
    final types = <int, ElementTypesCompanion>{};
    final links = <PokemonTypeLinksCompanion>[];
    for (final dto in page) {
      for (final type in dto.types) {
        types[type.typeId] = ElementTypesCompanion(
          id: Value(type.typeId),
          name: Value(type.name),
        );
        links.add(
          PokemonTypeLinksCompanion(
            pokemonId: Value(dto.id),
            typeId: Value(type.typeId),
            slot: Value(type.slot),
          ),
        );
      }
    }

    await _db.batch((batch) {
      batch.insertAllOnConflictUpdate(
        _db.pokemons,
        [for (final dto in page) PokemonMapper.toCompanion(dto, now)],
      );
      batch.insertAllOnConflictUpdate(
        _db.elementTypes,
        types.values.toList(growable: false),
      );
      batch.deleteWhere(_db.pokemonTypeLinks, (t) => t.pokemonId.isIn(ids));
      batch.insertAll(_db.pokemonTypeLinks, links);
    });
  }

  /// Guarda el detalle completo de un Pokémon en UNA transacción: o se
  /// sobrescribe todo con la versión remota o no cambia nada (OF-19, PS-12).
  /// Nunca toca favoritos ni datos del usuario (PS-11).
  Future<void> saveDetail(PokemonDetailDto dto) async {
    try {
      await _db.transaction(() async {
        final now = DateTime.now();
        final id = dto.id;

        await (_db.update(_db.pokemons)..where((t) => t.id.equals(id))).write(
          PokemonsCompanion(
            height: Value(dto.height),
            weight: Value(dto.weight),
            speciesId: Value(dto.speciesId),
            generation: Value(dto.generation),
            baseStatTotal: Value(dto.statTotal),
            eggGroups: Value(dto.eggGroups.join(',')),
            detailSyncedAt: Value(now),
            updatedAt: Value(now),
          ),
        );

        await (_db.delete(_db.pokemonStats)
              ..where((t) => t.pokemonId.equals(id)))
            .go();
        await (_db.delete(_db.pokemonAbilities)
              ..where((t) => t.pokemonId.equals(id)))
            .go();
        await (_db.delete(_db.pokemonMoves)
              ..where((t) => t.pokemonId.equals(id)))
            .go();

        // Formas alternativas (Alola, Galar, Mega...): se insertan solo si no
        // existían, para no pisar su propio detalle.
        final alternates = [
          for (final f in dto.forms)
            if (f.id != id) f
        ];
        final formTypes = <int, ElementTypesCompanion>{};
        for (final f in dto.forms) {
          for (final t in f.types) {
            formTypes[t.typeId] =
                ElementTypesCompanion(id: Value(t.typeId), name: Value(t.name));
          }
        }

        await _db.batch((batch) {
          batch.insertAll(
            _db.pokemonStats,
            [
              for (final s in dto.stats)
                PokemonStatsCompanion(
                  pokemonId: Value(id),
                  statName: Value(s.name),
                  baseStat: Value(s.value),
                ),
            ],
          );
          batch.insertAllOnConflictUpdate(
            _db.abilities,
            [
              for (final a in dto.abilities)
                AbilitiesCompanion(
                  id: Value(a.id),
                  name: Value(a.name),
                  effectSummary: Value(a.summary),
                ),
            ],
          );
          batch.insertAll(
            _db.pokemonAbilities,
            [
              for (final a in dto.abilities)
                PokemonAbilitiesCompanion(
                  pokemonId: Value(id),
                  slot: Value(a.slot),
                  abilityId: Value(a.id),
                  isHidden: Value(a.isHidden),
                ),
            ],
            mode: InsertMode.insertOrReplace,
          );
          batch.insertAllOnConflictUpdate(
            _db.moves,
            [
              for (final m in {for (final m in dto.moves) m.id: m}.values)
                MovesCompanion(id: Value(m.id), name: Value(m.name)),
            ],
          );
          batch.insertAll(
            _db.pokemonMoves,
            [
              for (final m in dto.moves)
                PokemonMovesCompanion(
                  pokemonId: Value(id),
                  moveId: Value(m.id),
                  versionGroup: Value(m.versionGroup),
                  learnMethod: Value(m.learnMethod),
                  levelLearned: Value(m.level),
                ),
            ],
            mode: InsertMode.insertOrIgnore,
          );
          batch.insertAllOnConflictUpdate(
            _db.elementTypes,
            formTypes.values.toList(growable: false),
          );
          batch.insertAll(
            _db.pokemons,
            [
              for (final f in alternates)
                PokemonsCompanion(
                  id: Value(f.id),
                  name: Value(f.name),
                  nationalDexNumber: Value(dto.speciesId),
                  height: const Value(0),
                  weight: const Value(0),
                  spriteUrl: Value(AppConfig.spriteUrl(f.id)),
                  artworkUrl: Value(AppConfig.artworkUrl(f.id)),
                  updatedAt: Value(now),
                  speciesId: Value(dto.speciesId),
                  isDefault: Value(f.isDefault),
                  generation: Value(dto.generation),
                ),
            ],
            mode: InsertMode.insertOrIgnore,
          );
          for (final f in alternates) {
            batch.deleteWhere(
                _db.pokemonTypeLinks, (t) => t.pokemonId.equals(f.id));
            batch.insertAll(
              _db.pokemonTypeLinks,
              [
                for (final t in f.types)
                  PokemonTypeLinksCompanion(
                    pokemonId: Value(f.id),
                    typeId: Value(t.typeId),
                    slot: Value(t.slot),
                  ),
              ],
            );
          }
        });

        if (dto.chainId != 0) {
          await (_db.delete(_db.evolutions)
                ..where((t) => t.chainId.equals(dto.chainId)))
              .go();
          await _db.batch((batch) {
            batch.insertAll(
              _db.evolutions,
              [
                for (final e in dto.evolutions)
                  EvolutionsCompanion(
                    chainId: Value(dto.chainId),
                    fromId: Value(e.fromId),
                    toId: Value(e.toId),
                    fromName: Value(e.fromName),
                    toName: Value(e.toName),
                    evolutionTrigger: Value(e.trigger),
                    minLevel: Value(e.minLevel),
                    minHappiness: Value(e.minHappiness),
                    timeOfDay: Value(e.timeOfDay),
                  ),
              ],
              mode: InsertMode.insertOrReplace,
            );
          });
        }
      });
    } on Object catch (error) {
      throw StorageException('No se pudo guardar el detalle', error);
    }
  }

  /// Reemplaza la tabla de efectividades por la remota (transacción única).
  Future<void> replaceEfficacies(List<TypeEfficacyDto> rows) async {
    try {
      await _db.transaction(() async {
        await _db.delete(_db.typeEfficacies).go();
        await _db.batch((batch) {
          batch.insertAll(
            _db.typeEfficacies,
            [
              for (final r in rows)
                TypeEfficaciesCompanion(
                  attackTypeId: Value(r.attackTypeId),
                  defenseTypeId: Value(r.defenseTypeId),
                  damagePercent: Value(r.damagePercent),
                ),
            ],
            mode: InsertMode.insertOrReplace,
          );
        });
      });
    } on Object catch (error) {
      throw StorageException('No se pudo guardar las efectividades', error);
    }
  }

  Future<int> countEfficacies() async {
    final count = _db.typeEfficacies.attackTypeId.count();
    final row = await (_db.selectOnly(_db.typeEfficacies)..addColumns([count]))
        .getSingle();
    return row.read(count) ?? 0;
  }

  // --------------------------------------------------------------- ayudas

  List<PokemonRecord> _group(List<TypedResult> rows) {
    final byId = <int, PokemonRecord>{};
    for (final result in rows) {
      final pokemon = result.readTable(_db.pokemons);
      final record =
          byId.putIfAbsent(pokemon.id, () => PokemonRecord(row: pokemon));
      final type = result.readTableOrNull(_db.elementTypes);
      if (type != null) record.typeNames.add(type.name);
    }
    return byId.values.toList(growable: false);
  }

  /// Escapa los comodines de LIKE del texto del usuario.
  static String _escapeLike(String text) =>
      text.replaceAll('%', '').replaceAll('_', '');
}

/// Par (id, nombre) de un tipo, uso interno.
class TypeInfo {
  const TypeInfo(this.id, this.name);
  final int id;
  final String name;
}

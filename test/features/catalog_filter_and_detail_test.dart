import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex/core/database/app_database.dart';
import 'package:pokedex/core/database/drift_sync_metadata_store.dart';
import 'package:pokedex/features/favorites/data/drift_favorites_repository.dart';
import 'package:pokedex/features/pokemon/data/datasources/pokemon_local_data_source.dart';
import 'package:pokedex/features/pokemon/data/dtos/pokemon_detail_dto.dart';
import 'package:pokedex/features/pokemon/data/dtos/pokemon_dto.dart';
import 'package:pokedex/features/pokemon/data/dtos/type_efficacy_dto.dart';
import 'package:pokedex/features/pokemon/domain/entities/catalog_filter.dart';

PokemonDto dto(
  int id,
  String name, {
  required List<(int, String)> types,
  int generation = 1,
  int total = 300,
  String? overrideName,
}) {
  return PokemonDto(
    id: id,
    name: overrideName ?? name,
    height: 10,
    weight: id * 10,
    generation: generation,
    baseStatTotal: total,
    types: [
      for (var i = 0; i < types.length; i++)
        PokemonTypeDto(typeId: types[i].$1, name: types[i].$2, slot: i + 1),
    ],
  );
}

void main() {
  late AppDatabase db;
  late PokemonLocalDataSource local;
  late DriftFavoritesRepository favorites;

  final page = [
    dto(1, 'bulbasaur', types: [(12, 'grass'), (4, 'poison')], total: 318),
    dto(4, 'charmander', types: [(10, 'fire')], total: 309),
    dto(7, 'squirtle', types: [(11, 'water')], total: 314),
    dto(152, 'chikorita', types: [(12, 'grass')], generation: 2, total: 318),
    dto(252, 'treecko', types: [(12, 'grass')], generation: 3, total: 310),
  ];

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    local = PokemonLocalDataSource(db, DriftSyncMetadataStore(db));
    favorites = DriftFavoritesRepository(db);
    await local.savePage(page,
        resourceKey: 'catalog', nextCursor: 5, completed: true);
  });

  tearDown(() => db.close());

  Future<List<String>> names(CatalogFilter f) async {
    final records = await local.watchCatalog(f).first;
    return [for (final r in records) r.row.name];
  }

  group('búsqueda, filtros y orden offline (RF-CAT-03, RF-FIL)', () {
    test('sin filtros ordena por número', () async {
      expect(await names(const CatalogFilter()),
          ['bulbasaur', 'charmander', 'squirtle', 'chikorita', 'treecko']);
    });

    test('búsqueda por nombre parcial y por número', () async {
      expect(await names(const CatalogFilter(query: 'CHAR')), ['charmander']);
      expect(await names(const CatalogFilter(query: '7')), ['squirtle']);
      expect(await names(const CatalogFilter(query: 'zzz')), isEmpty);
    });

    test('filtro por tipo y por generación, combinables', () async {
      expect(await names(const CatalogFilter(typeName: 'grass')),
          ['bulbasaur', 'chikorita', 'treecko']);
      expect(await names(const CatalogFilter(generation: 2)), ['chikorita']);
      expect(
        await names(const CatalogFilter(typeName: 'grass', generation: 3)),
        ['treecko'],
      );
    });

    test('un Pokémon de dos tipos aparece una sola vez', () async {
      final result = await names(const CatalogFilter(typeName: 'poison'));
      expect(result, ['bulbasaur']);
    });

    test('orden por total descendente y por nombre', () async {
      final byTotal = await names(
        const CatalogFilter(sort: PokemonSort.totalStats, descending: true),
      );
      expect(byTotal.first, 'bulbasaur');
      final byName = await names(const CatalogFilter(sort: PokemonSort.name));
      expect(byName.first, 'bulbasaur');
      expect(byName.last, 'treecko');
    });

    test('solo favoritos', () async {
      await favorites.toggle(4);
      expect(await names(const CatalogFilter(onlyFavorites: true)),
          ['charmander']);
    });

    test('progreso: catálogo completo y conteo', () async {
      final progress = await local.watchProgress().first;
      expect(progress.downloaded, 5);
      expect(progress.complete, isTrue);
      expect(progress.isPartial, isFalse);
    });
  });

  group('favoritos (RF-FAV, PS-11)', () {
    test('alternar crea y quita; sobrevive a la restauración del catálogo',
        () async {
      expect(await favorites.toggle(1), isTrue);
      await local.restoreSnapshot(page);
      expect(await favorites.watchIds().first, {1});
      expect(await favorites.toggle(1), isFalse);
      expect(await favorites.watchIds().first, isEmpty);
    });
  });

  group('integridad (OF-19, OF-20, PS-12, PA-16)', () {
    test('restoreSnapshot corrige datos alterados y es idempotente', () async {
      await (db.update(db.pokemons)..where((t) => t.id.equals(4)))
          .write(const PokemonsCompanion(name: Value('ALTERADO')));
      await (db.delete(db.pokemonTypeLinks)
            ..where((t) => t.pokemonId.equals(7)))
          .go();

      final corrected = await local.restoreSnapshot(page);
      expect(corrected, 2);
      expect(await names(const CatalogFilter(query: 'charmander')),
          ['charmander']);
      expect(await names(const CatalogFilter(typeName: 'water')), ['squirtle']);

      expect(await local.restoreSnapshot(page), 0);
      expect(await local.countPokemon(), 5);
    });
  });

  group('detalle (RF-DET, OF-19)', () {
    PokemonDetailDto detailDto({int hpValue = 45}) => PokemonDetailDto(
          id: 1,
          name: 'bulbasaur',
          height: 7,
          weight: 69,
          speciesId: 1,
          generation: 1,
          eggGroups: const ['monster', 'plant'],
          chainId: 1,
          stats: [
            StatDto('hp', hpValue),
            const StatDto('attack', 49),
            const StatDto('defense', 49),
            const StatDto('special-attack', 65),
            const StatDto('special-defense', 65),
            const StatDto('speed', 45),
          ],
          abilities: const [
            AbilityDto(
                id: 65,
                name: 'overgrow',
                summary: 'Potencia planta',
                slot: 1,
                isHidden: false),
            AbilityDto(
                id: 34,
                name: 'chlorophyll',
                summary: 'Velocidad',
                slot: 3,
                isHidden: true),
          ],
          moves: const [
            MoveDto(
                id: 33,
                name: 'tackle',
                versionGroup: 'scarlet-violet',
                learnMethod: 'level-up',
                level: 1),
            MoveDto(
                id: 73,
                name: 'leech-seed',
                versionGroup: 'scarlet-violet',
                learnMethod: 'level-up',
                level: 7),
            MoveDto(
                id: 73,
                name: 'leech-seed',
                versionGroup: 'sword-shield',
                learnMethod: 'level-up',
                level: 7),
            MoveDto(
                id: 14,
                name: 'swords-dance',
                versionGroup: 'scarlet-violet',
                learnMethod: 'machine',
                level: 0),
          ],
          evolutions: const [
            EvolutionDto(
                fromId: 1,
                toId: 2,
                fromName: 'bulbasaur',
                toName: 'ivysaur',
                trigger: 'level-up',
                minLevel: 16),
            EvolutionDto(
                fromId: 2,
                toId: 3,
                fromName: 'ivysaur',
                toName: 'venusaur',
                trigger: 'level-up',
                minLevel: 32),
          ],
          forms: [
            FormDto(id: 1, name: 'bulbasaur', isDefault: true, types: const [
              PokemonTypeDto(typeId: 12, name: 'grass', slot: 1)
            ]),
            FormDto(
                id: 10033,
                name: 'venusaur-mega',
                isDefault: false,
                types: const [
                  PokemonTypeDto(typeId: 12, name: 'grass', slot: 1)
                ]),
          ],
        );

    test('antes de descargar: datos básicos, sin detalle completo', () async {
      final detail = await local.watchDetail(1).first;
      expect(detail!.hasDetail, isFalse);
      expect(detail.stats, isEmpty);
      expect(detail.pokemon.types, ['grass', 'poison']);
    });

    test('saveDetail guarda todo y sobrescribe sin duplicar', () async {
      await local.replaceEfficacies(const [
        TypeEfficacyDto(
            attackTypeId: 10, defenseTypeId: 12, damagePercent: 200),
        TypeEfficacyDto(attackTypeId: 10, defenseTypeId: 4, damagePercent: 100),
      ]);
      await local.saveDetail(detailDto());
      await local.saveDetail(detailDto(hpValue: 50)); // versión remota nueva

      final detail = (await local.watchDetail(1).first)!;
      expect(detail.hasDetail, isTrue);
      expect(detail.stats.first.name, 'hp');
      expect(detail.stats.first.value, 50);
      expect(detail.statTotal, 50 + 49 + 49 + 65 + 65 + 45);
      expect(detail.abilities.map((a) => a.name), ['overgrow', 'chlorophyll']);
      expect(detail.abilities.last.isHidden, isTrue);
      expect(detail.eggGroups, ['monster', 'plant']);
      expect(detail.evolutionTree!.children.single.name, 'ivysaur');
      expect(detail.matchups.x2, ['fire']);
      expect(detail.forms.map((f) => f.name), ['bulbasaur', 'venusaur-mega']);

      // La misma jugada en dos juegos se conserva por version group.
      final leech = detail.moves.where((m) => m.name == 'leech-seed').toList();
      expect(leech.map((m) => m.versionGroup).toSet(),
          {'scarlet-violet', 'sword-shield'});

      // Sin duplicados al repetir el guardado.
      expect((await db.select(db.pokemonStats).get()).length, 6);
      expect((await db.select(db.pokemonAbilities).get()).length, 2);
      expect((await db.select(db.evolutions).get()).length, 2);
    });

    test('las formas alternativas no aparecen en el catálogo', () async {
      await local.saveDetail(detailDto());
      expect(await local.countPokemon(), 5);
      expect((await names(const CatalogFilter())).contains('venusaur-mega'),
          isFalse);
    });
  });
}

import 'package:drift/drift.dart';

import '../debug/database_inspector.dart';
import 'app_database.dart';

/// Implementación Drift del [DatabaseInspector].
class DriftDatabaseInspector implements DatabaseInspector {
  DriftDatabaseInspector(this._db);

  final AppDatabase _db;

  @override
  Future<List<TableCount>> countRows() async {
    final result = <TableCount>[];
    for (final table in _db.allTables) {
      final name = table.actualTableName;
      final row = await _db
          .customSelect('SELECT COUNT(*) AS c FROM "$name"')
          .getSingle();
      result.add(TableCount(name, row.read<int>('c')));
    }
    return result;
  }

  @override
  Future<List<String>> describeSyncMetadata() async {
    final rows = await _db.select(_db.syncMetadataEntries).get();
    return [
      for (final r in rows)
        '${r.resourceKey}: ${r.status} · cursor=${r.cursor} · '
            'última=${r.lastSuccessAt?.toIso8601String() ?? '—'}'
            '${r.lastError == null ? '' : ' · error=${r.lastError}'}',
    ];
  }

  @override
  Future<String> tamperCatalog() async {
    final candidates = await (_db.select(_db.pokemons)
          ..where((t) => t.isDefault.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.id)])
          ..limit(1, offset: 24))
        .get();
    final target = candidates.isNotEmpty
        ? candidates.first
        : await (_db.select(_db.pokemons)..limit(1)).getSingleOrNull();
    if (target == null) return 'No hay Pokémon locales que alterar.';

    await (_db.update(_db.pokemons)..where((t) => t.id.equals(target.id)))
        .write(const PokemonsCompanion(name: Value('ALTERADO')));
    await (_db.update(_db.pokemonTypeLinks)
          ..where((t) => t.pokemonId.equals(target.id) & t.slot.equals(1)))
        .write(const PokemonTypeLinksCompanion(typeId: Value(1)));
    return 'Pokémon #${target.id} («${target.name}»): nombre cambiado a '
        'ALTERADO y primer tipo cambiado a 1.';
  }
}

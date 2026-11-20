import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/favorites_repository.dart';

/// Favoritos en SQLite (tabla `favorites`). Persisten entre sesiones (PA-06).
class DriftFavoritesRepository implements FavoritesRepository {
  DriftFavoritesRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<Set<int>> watchIds() {
    return _db
        .select(_db.favorites)
        .watch()
        .map((rows) => {for (final r in rows) r.pokemonId});
  }

  @override
  Future<bool> toggle(int pokemonId) {
    return _db.transaction(() async {
      final existing = await (_db.select(_db.favorites)
            ..where((t) => t.pokemonId.equals(pokemonId)))
          .getSingleOrNull();
      if (existing != null) {
        await (_db.delete(_db.favorites)
              ..where((t) => t.pokemonId.equals(pokemonId)))
            .go();
        return false;
      }
      await _db.into(_db.favorites).insert(
            FavoritesCompanion(pokemonId: Value(pokemonId)),
            mode: InsertMode.insertOrIgnore,
          );
      return true;
    });
  }
}

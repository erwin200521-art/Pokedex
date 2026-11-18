import 'package:drift/drift.dart';

import '../preferences/preferences_store.dart';
import 'app_database.dart';

/// Implementación Drift de [PreferencesStore] sobre la tabla `user_preferences`.
/// Son datos del usuario: la sincronización del catálogo nunca los toca (PS-11).
class DriftPreferencesStore implements PreferencesStore {
  DriftPreferencesStore(this._db);

  final AppDatabase _db;

  SimpleSelectStatement<$UserPreferencesTable, UserPreferenceRow> _query(
    String key,
  ) {
    return _db.select(_db.userPreferences)..where((t) => t.prefKey.equals(key));
  }

  @override
  Future<String?> read(String key) async {
    final row = await _query(key).getSingleOrNull();
    return row?.prefValue;
  }

  @override
  Stream<String?> watch(String key) {
    return _query(key).watchSingleOrNull().map((row) => row?.prefValue);
  }

  @override
  Future<void> write(String key, String value) {
    return _db.into(_db.userPreferences).insertOnConflictUpdate(
          UserPreferencesCompanion(
            prefKey: Value(key),
            prefValue: Value(value),
          ),
        );
  }
}

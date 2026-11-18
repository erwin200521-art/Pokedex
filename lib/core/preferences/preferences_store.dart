/// Contrato de las preferencias persistentes del usuario (filtros, tema,
/// idioma). La implementación (Drift) vive en `core/database`.
abstract interface class PreferencesStore {
  Future<String?> read(String key);

  Future<void> write(String key, String value);

  Stream<String?> watch(String key);
}

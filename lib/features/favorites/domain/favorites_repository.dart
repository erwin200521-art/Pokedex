/// Contrato de favoritos (RF-FAV-01..04). Son datos del USUARIO: viven solo en
/// la base local y la sincronización del catálogo nunca los modifica (PS-11).
abstract interface class FavoritesRepository {
  /// Identificadores favoritos, observables.
  Stream<Set<int>> watchIds();

  /// Alterna el favorito y devuelve el nuevo estado (`true` = es favorito).
  Future<bool> toggle(int pokemonId);
}

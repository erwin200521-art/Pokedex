/// Avance de la descarga del catálogo local. Permite avisar al usuario cuando
/// el catálogo es parcial (RF-FIL-05).
class CatalogProgress {
  const CatalogProgress({required this.downloaded, required this.complete});

  /// Pokémon guardados localmente.
  final int downloaded;

  /// `true` si la sincronización del catálogo terminó alguna vez por completo.
  final bool complete;

  bool get isPartial => downloaded > 0 && !complete;
}

/// Criterios de ordenación del catálogo (RF-FIL-03): número, nombre y un
/// criterio derivado de estadísticas (total base). Se añade el peso.
enum PokemonSort { number, name, totalStats, weight }

/// Búsqueda, filtros y ordenación del catálogo (RF-CAT-03, RF-FIL-01..04).
/// Se aplican siempre sobre la base local, también sin conexión (OF-06).
class CatalogFilter {
  const CatalogFilter({
    this.query = '',
    this.typeName,
    this.generation,
    this.sort = PokemonSort.number,
    this.descending = false,
    this.onlyFavorites = false,
  });

  /// Texto de búsqueda por nombre (o número de Pokédex).
  final String query;

  /// Tipo elemental (por ejemplo `fire`) o `null` para todos.
  final String? typeName;

  /// Generación (1–9) o `null` para todas.
  final int? generation;
  final PokemonSort sort;
  final bool descending;

  /// Solo favoritos (pantalla de favoritos).
  final bool onlyFavorites;

  /// `true` si hay búsqueda o algún filtro aplicado (no cuenta la ordenación).
  bool get isActive =>
      query.trim().isNotEmpty || typeName != null || generation != null;

  /// Cantidad de filtros aplicados (insignia del botón de filtros).
  int get activeCount =>
      (typeName != null ? 1 : 0) + (generation != null ? 1 : 0);

  CatalogFilter copyWith({
    String? query,
    String? typeName,
    bool clearType = false,
    int? generation,
    bool clearGeneration = false,
    PokemonSort? sort,
    bool? descending,
    bool? onlyFavorites,
  }) {
    return CatalogFilter(
      query: query ?? this.query,
      typeName: clearType ? null : (typeName ?? this.typeName),
      generation: clearGeneration ? null : (generation ?? this.generation),
      sort: sort ?? this.sort,
      descending: descending ?? this.descending,
      onlyFavorites: onlyFavorites ?? this.onlyFavorites,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is CatalogFilter &&
      other.query == query &&
      other.typeName == typeName &&
      other.generation == generation &&
      other.sort == sort &&
      other.descending == descending &&
      other.onlyFavorites == onlyFavorites;

  @override
  int get hashCode =>
      Object.hash(query, typeName, generation, sort, descending, onlyFavorites);
}

import '../../../../core/error/result.dart';
import '../entities/catalog_filter.dart';
import '../entities/catalog_progress.dart';
import '../entities/pokemon.dart';
import '../entities/pokemon_detail.dart';

/// Contrato del repositorio (OF-18). La implementación vive en `data/`.
abstract interface class PokemonRepository {
  /// Catálogo observable desde la base local (OF-16), con búsqueda, filtros y
  /// ordenación resueltos en SQL local. Emite cada vez que la sincronización
  /// modifica los datos; nunca depende de una respuesta remota.
  Stream<List<Pokemon>> watchCatalog(CatalogFilter filter);

  /// Nombres de los tipos disponibles para el filtro.
  Stream<List<String>> watchTypes();

  /// Avance de la descarga del catálogo (para avisar de catálogos parciales).
  Stream<CatalogProgress> watchCatalogProgress();

  /// Detalle observable de un Pokémon (o forma). Emite `null` si no existe.
  Stream<PokemonDetail?> watchDetail(int pokemonId);

  /// Solicita una actualización remoto → local del catálogo. La UI no espera
  /// el resultado para mostrar datos: solo lo usa para informar errores.
  Future<Result<void>> refreshCatalog();

  /// Descarga el detalle del Pokémon y restaura su versión remota (OF-19,
  /// OF-20). Se invoca al abrir el detalle.
  Future<Result<void>> refreshDetail(int pokemonId);

  /// Último filtro guardado (RF-FIL-04).
  Future<CatalogFilter> loadSavedFilter();

  Future<void> saveFilter(CatalogFilter filter);
}

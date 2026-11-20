import '../../../../core/error/result.dart';
import '../entities/catalog_filter.dart';
import '../entities/catalog_progress.dart';
import '../entities/pokemon_detail.dart';
import '../repositories/pokemon_repository.dart';

/// Tipos disponibles para el filtro del catálogo.
class WatchTypes {
  const WatchTypes(this._repository);

  final PokemonRepository _repository;

  Stream<List<String>> call() => _repository.watchTypes();
}

/// Avance de la descarga del catálogo (catálogo parcial, RF-FIL-05).
class WatchCatalogProgress {
  const WatchCatalogProgress(this._repository);

  final PokemonRepository _repository;

  Stream<CatalogProgress> call() => _repository.watchCatalogProgress();
}

/// Observa el detalle de un Pokémon desde la base local.
class WatchPokemonDetail {
  const WatchPokemonDetail(this._repository);

  final PokemonRepository _repository;

  Stream<PokemonDetail?> call(int pokemonId) =>
      _repository.watchDetail(pokemonId);
}

/// Descarga y restaura el detalle al abrirlo (PA-02, OF-20).
class RefreshPokemonDetail {
  const RefreshPokemonDetail(this._repository);

  final PokemonRepository _repository;

  Future<Result<void>> call(int pokemonId) =>
      _repository.refreshDetail(pokemonId);
}

/// Recupera el filtro guardado de la sesión anterior (RF-FIL-04).
class LoadSavedFilter {
  const LoadSavedFilter(this._repository);

  final PokemonRepository _repository;

  Future<CatalogFilter> call() => _repository.loadSavedFilter();
}

/// Guarda el filtro actual para la próxima sesión (RF-FIL-04).
class SaveFilter {
  const SaveFilter(this._repository);

  final PokemonRepository _repository;

  Future<void> call(CatalogFilter filter) => _repository.saveFilter(filter);
}

import '../entities/catalog_filter.dart';
import '../entities/pokemon.dart';
import '../repositories/pokemon_repository.dart';

/// Observa el catálogo local aplicando búsqueda, filtros y orden.
class WatchCatalog {
  const WatchCatalog(this._repository);

  final PokemonRepository _repository;

  Stream<List<Pokemon>> call([CatalogFilter filter = const CatalogFilter()]) =>
      _repository.watchCatalog(filter);
}

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/sync/sync_task.dart';
import 'data/datasources/pokemon_local_data_source.dart';
import 'data/datasources/pokemon_remote_data_source.dart';
import 'data/repositories/pokemon_repository_impl.dart';
import 'data/sync/catalog_sync_task.dart';
import 'data/sync/integrity_sync_task.dart';
import 'data/sync/type_efficacy_sync_task.dart';
import 'domain/entities/catalog_filter.dart';
import 'domain/entities/catalog_progress.dart';
import 'domain/entities/pokemon_detail.dart';
import 'domain/repositories/pokemon_repository.dart';
import 'domain/usecases/catalog_usecases.dart';
import 'domain/usecases/refresh_catalog.dart';
import 'domain/usecases/watch_catalog.dart';

/// Composición (inyección de dependencias) de la funcionalidad Pokémon.
/// Las páginas solo consumen casos de uso y estados; nunca el cliente GraphQL
/// ni la base de datos (restricción de la capa Presentation, §8.1).

final pokemonRemoteDataSourceProvider =
    Provider<PokemonRemoteDataSource>((ref) {
  return GraphQlPokemonRemoteDataSource(ref.watch(graphQlClientProvider));
});

final pokemonLocalDataSourceProvider = Provider<PokemonLocalDataSource>((ref) {
  return PokemonLocalDataSource(
    ref.watch(appDatabaseProvider),
    ref.watch(syncMetadataStoreProvider),
  );
});

/// Tareas que se registran en el coordinador (ver `app/bootstrap.dart`).
final catalogSyncTaskProvider = Provider<SyncTask>((ref) {
  return CatalogSyncTask(
    remote: ref.watch(pokemonRemoteDataSourceProvider),
    local: ref.watch(pokemonLocalDataSourceProvider),
    metadataStore: ref.watch(syncMetadataStoreProvider),
  );
});

final typeEfficacySyncTaskProvider = Provider<SyncTask>((ref) {
  return TypeEfficacySyncTask(
    remote: ref.watch(pokemonRemoteDataSourceProvider),
    local: ref.watch(pokemonLocalDataSourceProvider),
    metadataStore: ref.watch(syncMetadataStoreProvider),
  );
});

final integritySyncTaskProvider = Provider<SyncTask>((ref) {
  return IntegritySyncTask(
    remote: ref.watch(pokemonRemoteDataSourceProvider),
    local: ref.watch(pokemonLocalDataSourceProvider),
    metadataStore: ref.watch(syncMetadataStoreProvider),
  );
});

final pokemonRepositoryProvider = Provider<PokemonRepository>((ref) {
  return PokemonRepositoryImpl(
    local: ref.watch(pokemonLocalDataSourceProvider),
    remote: ref.watch(pokemonRemoteDataSourceProvider),
    coordinator: ref.watch(syncCoordinatorProvider),
    preferences: ref.watch(preferencesStoreProvider),
    availability: () => ref.read(connectivityMonitorProvider).current,
  );
});

final watchCatalogProvider = Provider<WatchCatalog>(
  (ref) => WatchCatalog(ref.watch(pokemonRepositoryProvider)),
);

final refreshCatalogProvider = Provider<RefreshCatalog>(
  (ref) => RefreshCatalog(ref.watch(pokemonRepositoryProvider)),
);

final watchTypesProvider = Provider<WatchTypes>(
  (ref) => WatchTypes(ref.watch(pokemonRepositoryProvider)),
);

final watchCatalogProgressProvider = Provider<WatchCatalogProgress>(
  (ref) => WatchCatalogProgress(ref.watch(pokemonRepositoryProvider)),
);

final watchPokemonDetailProvider = Provider<WatchPokemonDetail>(
  (ref) => WatchPokemonDetail(ref.watch(pokemonRepositoryProvider)),
);

final refreshPokemonDetailProvider = Provider<RefreshPokemonDetail>(
  (ref) => RefreshPokemonDetail(ref.watch(pokemonRepositoryProvider)),
);

final loadSavedFilterProvider = Provider<LoadSavedFilter>(
  (ref) => LoadSavedFilter(ref.watch(pokemonRepositoryProvider)),
);

final saveFilterProvider = Provider<SaveFilter>(
  (ref) => SaveFilter(ref.watch(pokemonRepositoryProvider)),
);

// ------------------------------------------------------------------ estados

/// Filtro activo del catálogo (búsqueda, tipo, generación, orden). Se restaura
/// de las preferencias al crearse y se guarda ante cada cambio (RF-FIL-04).
/// La búsqueda de texto NO se persiste.
final catalogFilterProvider =
    NotifierProvider<CatalogFilterNotifier, CatalogFilter>(
  CatalogFilterNotifier.new,
);

class CatalogFilterNotifier extends Notifier<CatalogFilter> {
  @override
  CatalogFilter build() {
    unawaited(_restore());
    return const CatalogFilter();
  }

  Future<void> _restore() async {
    final saved = await ref.read(loadSavedFilterProvider)();
    state = saved.copyWith(query: state.query);
  }

  void setQuery(String query) => state = state.copyWith(query: query);

  void setType(String? typeName) {
    state = state.copyWith(typeName: typeName, clearType: typeName == null);
    _persist();
  }

  void setGeneration(int? generation) {
    state = state.copyWith(
      generation: generation,
      clearGeneration: generation == null,
    );
    _persist();
  }

  void setSort(PokemonSort sort, {required bool descending}) {
    state = state.copyWith(sort: sort, descending: descending);
    _persist();
  }

  /// Quita búsqueda y filtros (conserva el orden elegido).
  void clearFilters() {
    state = state.copyWith(query: '', clearType: true, clearGeneration: true);
    _persist();
  }

  void _persist() => unawaited(ref.read(saveFilterProvider)(state));
}

final catalogTypesProvider = StreamProvider<List<String>>(
  (ref) => ref.watch(watchTypesProvider)(),
);

final catalogProgressProvider = StreamProvider<CatalogProgress>(
  (ref) => ref.watch(watchCatalogProgressProvider)(),
);

final pokemonDetailProvider =
    StreamProvider.autoDispose.family<PokemonDetail?, int>(
  (ref, id) => ref.watch(watchPokemonDetailProvider)(id),
);

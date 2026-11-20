import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers.dart';
import '../../domain/entities/pokemon.dart';
import '../../pokemon_providers.dart';
import 'catalog_ui_state.dart';

/// Flujo del catálogo observado desde la base local, según búsqueda, filtros y
/// orden activos. La UI jamás consume respuestas GraphQL (OF-17).
final catalogStreamProvider = StreamProvider.autoDispose<List<Pokemon>>((ref) {
  final filter = ref.watch(catalogFilterProvider);
  return ref.watch(watchCatalogProvider)(filter);
});

/// Estado de pantalla derivado (carga / éxito / vacío / sin resultados / error).
final catalogUiStateProvider = Provider.autoDispose<CatalogUiState>((ref) {
  return resolveCatalogState(
    catalog: ref.watch(catalogStreamProvider),
    sync: ref.watch(syncStateProvider),
    availability: ref.watch(availabilityProvider),
    filterActive: ref.watch(catalogFilterProvider).isActive,
  );
});

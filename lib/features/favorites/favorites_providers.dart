import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import 'data/drift_favorites_repository.dart';
import 'domain/favorites_repository.dart';

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return DriftFavoritesRepository(ref.watch(appDatabaseProvider));
});

/// Conjunto de favoritos observable: lo consumen la tarjeta, el detalle y la
/// pantalla de favoritos, de modo que el cambio se refleja en todas (RF-FAV-02).
final favoriteIdsProvider = StreamProvider<Set<int>>(
  (ref) => ref.watch(favoritesRepositoryProvider).watchIds(),
);

final isFavoriteProvider = Provider.family<bool, int>((ref, id) {
  return ref.watch(favoriteIdsProvider).valueOrNull?.contains(id) ?? false;
});

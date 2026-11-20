import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/navigation/tab_provider.dart';
import '../../pokemon/domain/entities/catalog_filter.dart';
import '../../pokemon/domain/entities/pokemon.dart';
import '../../pokemon/pokemon_providers.dart';
import '../../pokemon/presentation/widgets/failure_message.dart';
import '../../pokemon/presentation/widgets/pokemon_list_view.dart';

/// Pokémon favoritos, leídos de la base local (RF-FAV-02, RF-FAV-03).
final favoritePokemonProvider =
    StreamProvider.autoDispose<List<Pokemon>>((ref) {
  return ref.watch(watchCatalogProvider)(
    const CatalogFilter(onlyFavorites: true),
  );
});

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritePokemonProvider);
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.tabFavorites)),
      body: favorites.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text(errorText(error))),
        data: (list) => list.isEmpty
            ? const _EmptyFavorites()
            : PokemonListView(pokemon: list, heroScope: 'fav'),
      ),
    );
  }
}

class _EmptyFavorites extends ConsumerWidget {
  const _EmptyFavorites();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite_border,
                size: 56, color: theme.colorScheme.outline),
            const SizedBox(height: 16),
            Text(
              AppStrings.noFavoritesTitle,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(AppStrings.noFavoritesHint, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () =>
                  ref.read(homeTabProvider.notifier).select(HomeTab.catalog),
              icon: const Icon(Icons.catching_pokemon),
              label: const Text(AppStrings.goToCatalog),
            ),
          ],
        ),
      ),
    );
  }
}

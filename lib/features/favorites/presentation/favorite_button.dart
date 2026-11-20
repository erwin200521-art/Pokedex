import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_strings.dart';
import '../favorites_providers.dart';

/// Botón de favorito con microinteracción (escala + vibración ligera).
/// Funciona sin conexión: solo escribe en la base local (RF-FAV-01).
class FavoriteButton extends ConsumerWidget {
  const FavoriteButton({required this.pokemonId, this.size = 24, super.key});

  final int pokemonId;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(isFavoriteProvider(pokemonId));
    final color = isFavorite
        ? Colors.redAccent
        : Theme.of(context).colorScheme.onSurfaceVariant;

    return IconButton(
      tooltip: isFavorite ? AppStrings.removeFavorite : AppStrings.addFavorite,
      onPressed: () {
        HapticFeedback.lightImpact();
        ref.read(favoritesRepositoryProvider).toggle(pokemonId);
      },
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        transitionBuilder: (child, animation) =>
            ScaleTransition(scale: animation, child: child),
        child: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          key: ValueKey(isFavorite),
          color: color,
          size: size,
        ),
      ),
    );
  }
}

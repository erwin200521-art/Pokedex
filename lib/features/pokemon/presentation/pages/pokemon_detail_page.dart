import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/error/result.dart';
import '../../../../core/images/app_image_cache.dart';
import '../../../../core/l10n/app_strings.dart';
import '../../../../core/share/widget_capture.dart';
import '../../../favorites/presentation/favorite_button.dart';
import '../../domain/entities/pokemon_detail.dart';
import '../../pokemon_providers.dart';
import '../widgets/detail_sections.dart';
import '../widgets/failure_message.dart';
import '../widgets/moves_section.dart';
import '../widgets/pokemon_card.dart';
import '../widgets/type_chip.dart';

/// Detalle de un Pokémon (RF-DET-01..10).
///
/// Se pinta al instante desde la base local; al abrirse, si hay conexión, se
/// descarga el detalle y se sobrescribe la versión local (Online-Preferred,
/// PA-02). Sin conexión se muestra lo que haya guardado (PA-03).
class PokemonDetailPage extends ConsumerStatefulWidget {
  const PokemonDetailPage({
    required this.pokemonId,
    required this.heroTag,
    super.key,
  });

  final int pokemonId;
  final String heroTag;

  @override
  ConsumerState<PokemonDetailPage> createState() => _PokemonDetailPageState();
}

class _PokemonDetailPageState extends ConsumerState<PokemonDetailPage> {
  final _cardKey = GlobalKey();
  bool _shiny = false;
  bool _refreshing = true;
  String? _refreshError;

  @override
  void initState() {
    super.initState();
    unawaited(_refresh());
  }

  Future<void> _refresh() async {
    setState(() {
      _refreshing = true;
      _refreshError = null;
    });
    final result =
        await ref.read(refreshPokemonDetailProvider)(widget.pokemonId);
    if (!mounted) return;
    setState(() {
      _refreshing = false;
      _refreshError = switch (result) {
        Ok<void>() => null,
        Err<void>(:final failure) => failureMessage(failure),
      };
    });
  }

  Future<void> _share(PokemonDetail detail) async {
    final messenger = ScaffoldMessenger.of(context);
    messenger.showSnackBar(const SnackBar(content: Text(AppStrings.sharing)));
    try {
      final file = await captureWidgetToPng(
        _cardKey,
        fileName: 'pokemon_${detail.pokemon.id}.png',
      );
      await Share.shareXFiles(
        [XFile(file.path, mimeType: 'image/png')],
        text: '${capitalize(detail.pokemon.name)} · '
            '${AppStrings.pokedexNumber(detail.pokemon.nationalDexNumber)}',
      );
    } on Object {
      messenger.showSnackBar(
        const SnackBar(content: Text(AppStrings.shareFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(pokemonDetailProvider(widget.pokemonId));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          async.valueOrNull == null
              ? AppStrings.appTitle
              : capitalize(async.valueOrNull!.pokemon.name),
        ),
        actions: [
          IconButton(
            tooltip: _shiny ? AppStrings.normal : AppStrings.shiny,
            icon:
                Icon(_shiny ? Icons.auto_awesome : Icons.auto_awesome_outlined),
            onPressed: () => setState(() => _shiny = !_shiny),
          ),
          if (async.valueOrNull != null)
            IconButton(
              tooltip: AppStrings.share,
              icon: const Icon(Icons.share),
              onPressed: () => _share(async.valueOrNull!),
            ),
          FavoriteButton(pokemonId: widget.pokemonId),
        ],
        bottom: _refreshing
            ? const PreferredSize(
                preferredSize: Size.fromHeight(3),
                child: LinearProgressIndicator(minHeight: 3),
              )
            : null,
      ),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text(errorText(error))),
        data: (detail) => detail == null
            ? const Center(child: Text(AppStrings.errorUnknown))
            : _content(context, detail),
      ),
    );
  }

  Widget _content(BuildContext context, PokemonDetail detail) {
    final pokemon = detail.pokemon;
    final theme = Theme.of(context);
    final artwork =
        _shiny ? AppConfig.shinyArtworkUrl(pokemon.id) : pokemon.artworkUrl;
    final sprite =
        _shiny ? AppConfig.shinySpriteUrl(pokemon.id) : pokemon.spriteUrl;
    final accent = pokemon.types.isEmpty
        ? theme.colorScheme.primary
        : typeColor(pokemon.types.first);

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              if (_refreshError != null && !detail.hasDetail)
                _Notice(text: AppStrings.detailBasicOnly)
              else if (_refreshError != null)
                _Notice(text: AppStrings.detailRefreshFailed),
              // Tarjeta compartible (RF-COM-01): se captura como imagen.
              RepaintBoundary(
                key: _cardKey,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        accent.withValues(alpha: 0.35),
                        theme.colorScheme.surface,
                      ],
                    ),
                    border: Border.all(color: accent, width: 2),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            AppStrings.pokedexNumber(pokemon.nationalDexNumber),
                            style: theme.textTheme.titleMedium,
                          ),
                          const Spacer(),
                          Text(AppStrings.appTitle,
                              style: theme.textTheme.labelMedium),
                        ],
                      ),
                      Hero(
                        tag: widget.heroTag,
                        child: SizedBox(
                          width: 220,
                          height: 220,
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            child: CachedNetworkImage(
                              key: ValueKey(artwork),
                              imageUrl: artwork,
                              cacheManager: AppImageCache.instance,
                              fit: BoxFit.contain,
                              placeholder: (_, __) => const Center(
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              ),
                              // Si falta el arte oficial se usa el sprite
                              // (RF-DET-01).
                              errorWidget: (_, __, ___) =>
                                  PokemonImage(url: sprite, size: 220),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        capitalize(pokemon.name),
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          for (final t in pokemon.types) TypeChip(type: t),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SectionTitle(AppStrings.baseStats),
              StatsSection(stats: detail.stats, total: detail.statTotal),
              const SectionTitle(AppStrings.abilities),
              AbilitiesSection(abilities: detail.abilities),
              const SectionTitle(AppStrings.metadata),
              MetadataSection(detail: detail),
              const SectionTitle(AppStrings.matchups),
              MatchupsSection(matchups: detail.matchups),
              const SectionTitle(AppStrings.evolutions),
              EvolutionSection(
                tree: detail.evolutionTree,
                hasDetail: detail.hasDetail,
                currentSpeciesId: pokemon.id,
              ),
              if (detail.forms.isNotEmpty) ...[
                const SectionTitle(AppStrings.forms),
                FormsSection(forms: detail.forms, currentId: pokemon.id),
              ],
              const SectionTitle(AppStrings.moves),
            ]),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
          sliver: MovesSection(moves: detail.moves),
        ),
      ],
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            const Icon(Icons.info_outline),
            const SizedBox(width: 12),
            Expanded(child: Text(text)),
          ],
        ),
      ),
    );
  }
}

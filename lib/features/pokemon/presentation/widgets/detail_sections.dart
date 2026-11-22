import 'package:flutter/material.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../domain/entities/pokemon_detail.dart';
import '../pages/pokemon_detail_page.dart';
import 'type_chip.dart';

/// Encabezado de sección común.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Semantics(
        header: true,
        child: Text(text, style: Theme.of(context).textTheme.titleLarge),
      ),
    );
  }
}

/// Estadísticas base: barra animada con valor y porcentaje (sobre 255) y total
/// visible (RF-DET-02).
class StatsSection extends StatelessWidget {
  const StatsSection({required this.stats, required this.total, super.key});

  final List<BaseStat> stats;
  final int total;

  static const int maxBaseStat = 255;

  static String label(String name) => switch (name) {
        'hp' => 'HP',
        'attack' => 'Atk',
        'defense' => 'Def',
        'special-attack' => 'SpA',
        'special-defense' => 'SpD',
        'speed' => 'Spe',
        _ => name,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (stats.isEmpty) return const _Pending();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final stat in stats)
          Semantics(
            label:
                '${label(stat.name)} ${stat.value}, ${_percent(stat.value)} por ciento',
            excludeSemantics: true,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  SizedBox(width: 44, child: Text(label(stat.name))),
                  SizedBox(
                    width: 40,
                    child: Text(
                      '${stat.value}',
                      textAlign: TextAlign.end,
                      style: theme.textTheme.titleSmall,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: stat.value / maxBaseStat),
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, _) => LinearProgressIndicator(
                        value: value.clamp(0, 1),
                        minHeight: 10,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 52,
                    child: Text(
                      '${_percent(stat.value)} %',
                      textAlign: TextAlign.end,
                      style: theme.textTheme.labelMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        const Divider(),
        Text(
          '${AppStrings.total}: $total',
          style: theme.textTheme.titleMedium,
        ),
      ],
    );
  }

  static int _percent(int value) => (value * 100 / maxBaseStat).round();
}

/// Habilidades con indicador «Oculta» y efecto resumido (RF-DET-03).
class AbilitiesSection extends StatelessWidget {
  const AbilitiesSection({required this.abilities, super.key});

  final List<PokemonAbility> abilities;

  @override
  Widget build(BuildContext context) {
    if (abilities.isEmpty) return const _Pending();
    return Column(
      children: [
        for (final ability in abilities)
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              title: Row(
                children: [
                  Flexible(child: Text(_pretty(ability.name))),
                  if (ability.isHidden) ...[
                    const SizedBox(width: 8),
                    const Chip(
                      label: Text(AppStrings.hidden),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ],
              ),
              subtitle: ability.summary.isEmpty ? null : Text(ability.summary),
            ),
          ),
      ],
    );
  }
}

String _pretty(String slug) => slug
    .split('-')
    .map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1))
    .join(' ');

String prettyName(String slug) => _pretty(slug);

/// Altura, peso y grupos huevo (RF-DET-07).
class MetadataSection extends StatelessWidget {
  const MetadataSection({required this.detail, super.key});

  final PokemonDetail detail;

  @override
  Widget build(BuildContext context) {
    final meters = (detail.height / 10).toStringAsFixed(1);
    final kg = (detail.weight / 10).toStringAsFixed(1);
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.height),
            title: const Text(AppStrings.height),
            trailing: Text('$meters m'),
          ),
          ListTile(
            leading: const Icon(Icons.monitor_weight_outlined),
            title: const Text(AppStrings.weightLabel),
            trailing: Text('$kg kg'),
          ),
          ListTile(
            leading: const Icon(Icons.egg_outlined),
            title: const Text(AppStrings.eggGroups),
            trailing: Text(
              detail.eggGroups.isEmpty
                  ? '—'
                  : detail.eggGroups.map(_pretty).join(', '),
            ),
          ),
        ],
      ),
    );
  }
}

/// Debilidades, resistencias e inmunidades (RF-DET-06).
class MatchupsSection extends StatelessWidget {
  const MatchupsSection({required this.matchups, super.key});

  final TypeMatchups matchups;

  @override
  Widget build(BuildContext context) {
    if (matchups.isEmpty) return const _Pending();
    final groups = <(String, List<String>)>[
      (AppStrings.weaknesses4, matchups.x4),
      (AppStrings.weaknesses2, matchups.x2),
      (AppStrings.resist2, matchups.half),
      (AppStrings.resist4, matchups.quarter),
      (AppStrings.immune, matchups.immune),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (title, types) in groups)
          if (types.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [for (final t in types) TypeChip(type: t)],
                  ),
                ],
              ),
            ),
      ],
    );
  }
}

/// Árbol evolutivo con ramas y disparador principal (RF-DET-04).
class EvolutionSection extends StatelessWidget {
  const EvolutionSection({
    required this.tree,
    required this.hasDetail,
    required this.currentSpeciesId,
    super.key,
  });

  final EvolutionNode? tree;
  final bool hasDetail;
  final int currentSpeciesId;

  @override
  Widget build(BuildContext context) {
    if (tree == null) {
      return hasDetail
          ? const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text(AppStrings.noEvolution),
            )
          : const _Pending();
    }
    return _EvolutionNodeView(
      node: tree!,
      depth: 0,
      currentSpeciesId: currentSpeciesId,
    );
  }
}

class _EvolutionNodeView extends StatelessWidget {
  const _EvolutionNodeView({
    required this.node,
    required this.depth,
    required this.currentSpeciesId,
  });

  final EvolutionNode node;
  final int depth;
  final int currentSpeciesId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCurrent = node.speciesId == currentSpeciesId;
    return Padding(
      padding: EdgeInsets.only(left: depth == 0 ? 0 : 20, top: 4, bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (node.requirement != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                children: [
                  const Icon(Icons.subdirectory_arrow_right, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    evolutionRequirementText(node.requirement!),
                    style: theme.textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ActionChip(
            avatar: isCurrent ? const Icon(Icons.star, size: 16) : null,
            label: Text(_pretty(node.name)),
            onPressed: isCurrent
                ? null
                : () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => PokemonDetailPage(
                          pokemonId: node.speciesId,
                          heroTag: 'evo-${node.speciesId}',
                        ),
                      ),
                    ),
          ),
          for (final child in node.children)
            _EvolutionNodeView(
              node: child,
              depth: depth + 1,
              currentSpeciesId: currentSpeciesId,
            ),
        ],
      ),
    );
  }
}

String evolutionRequirementText(EvolutionRequirement r) => switch (r.kind) {
      EvolutionKind.level => AppStrings.evoLevel(r.level ?? 0),
      EvolutionKind.item => AppStrings.evoItem,
      EvolutionKind.trade => AppStrings.evoTrade,
      EvolutionKind.friendship => AppStrings.evoFriendship,
      EvolutionKind.time => r.timeOfDay.isEmpty
          ? AppStrings.evoTime
          : '${AppStrings.evoTime}: ${r.timeOfDay}',
      EvolutionKind.other => AppStrings.evoOther,
    };

/// Selector de formas y variantes (RF-DET-08). Al elegir una se abre el
/// detalle de esa forma (sprite, tipos y movimientos propios).
class FormsSection extends StatelessWidget {
  const FormsSection({
    required this.forms,
    required this.currentId,
    super.key,
  });

  final List<PokemonForm> forms;
  final int currentId;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final form in forms)
          ChoiceChip(
            label: Text(_pretty(form.name)),
            selected: form.id == currentId,
            onSelected: form.id == currentId
                ? null
                : (_) => Navigator.of(context).pushReplacement(
                      MaterialPageRoute<void>(
                        builder: (_) => PokemonDetailPage(
                          pokemonId: form.id,
                          heroTag: 'form-${form.id}',
                        ),
                      ),
                    ),
          ),
      ],
    );
  }
}

/// Aviso de que el detalle completo aún no se descargó.
class _Pending extends StatelessWidget {
  const _Pending();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        AppStrings.needsSyncForDetail,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
      ),
    );
  }
}

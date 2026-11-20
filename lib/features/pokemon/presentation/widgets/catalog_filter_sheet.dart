import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../domain/entities/catalog_filter.dart';
import '../../pokemon_providers.dart';
import 'type_chip.dart';

/// Hoja inferior de filtros y orden (RF-FIL-01..04). Cada cambio se aplica al
/// instante sobre la base local y queda guardado para la próxima sesión.
Future<void> showCatalogFilterSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => const _FilterSheet(),
  );
}

class _FilterSheet extends ConsumerWidget {
  const _FilterSheet();

  static const _generations = [1, 2, 3, 4, 5, 6, 7, 8, 9];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(catalogFilterProvider);
    final notifier = ref.read(catalogFilterProvider.notifier);
    final types = ref.watch(catalogTypesProvider).valueOrNull ?? const [];
    final theme = Theme.of(context);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(AppStrings.filters,
                      style: theme.textTheme.titleLarge),
                ),
                TextButton(
                  onPressed: notifier.clearFilters,
                  child: const Text(AppStrings.clearFilters),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(AppStrings.filterType, style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: const Text(AppStrings.filterAll),
                  selected: filter.typeName == null,
                  onSelected: (_) => notifier.setType(null),
                ),
                for (final type in types)
                  ChoiceChip(
                    label: Text(capitalize(type)),
                    avatar: CircleAvatar(
                        backgroundColor: typeColor(type), radius: 6),
                    selected: filter.typeName == type,
                    onSelected: (_) => notifier.setType(type),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(AppStrings.filterGeneration,
                style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: const Text(AppStrings.filterAll),
                  selected: filter.generation == null,
                  onSelected: (_) => notifier.setGeneration(null),
                ),
                for (final g in _generations)
                  ChoiceChip(
                    label: Text(AppStrings.generationLabel(g)),
                    selected: filter.generation == g,
                    onSelected: (_) => notifier.setGeneration(g),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(AppStrings.sortBy, style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final sort in PokemonSort.values)
                  ChoiceChip(
                    label: Text(_sortLabel(sort)),
                    selected: filter.sort == sort,
                    onSelected: (_) =>
                        notifier.setSort(sort, descending: filter.descending),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(
                  value: false,
                  icon: Icon(Icons.arrow_upward),
                  label: Text(AppStrings.ascending),
                ),
                ButtonSegment(
                  value: true,
                  icon: Icon(Icons.arrow_downward),
                  label: Text(AppStrings.descending),
                ),
              ],
              selected: {filter.descending},
              onSelectionChanged: (value) =>
                  notifier.setSort(filter.sort, descending: value.first),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text(AppStrings.apply),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _sortLabel(PokemonSort sort) => switch (sort) {
        PokemonSort.number => AppStrings.sortNumber,
        PokemonSort.name => AppStrings.sortName,
        PokemonSort.totalStats => AppStrings.sortTotal,
        PokemonSort.weight => AppStrings.sortWeight,
      };
}

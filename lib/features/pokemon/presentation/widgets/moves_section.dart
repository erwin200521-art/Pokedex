import 'package:flutter/material.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/l10n/app_strings.dart';
import '../../domain/entities/pokemon_detail.dart';
import 'detail_sections.dart';

/// Movimientos (RF-DET-05): por defecto, un version group y el método
/// level-up; filtros por método, orden por nivel o nombre y lista
/// virtualizada (`SliverList.builder`).
class MovesSection extends StatefulWidget {
  const MovesSection({required this.moves, super.key});

  final List<PokemonMove> moves;

  @override
  State<MovesSection> createState() => _MovesSectionState();
}

class _MovesSectionState extends State<MovesSection> {
  String? _group;
  LearnMethod _method = LearnMethod.levelUp;
  bool _byName = false;

  List<String> get _groups {
    final present = {for (final m in widget.moves) m.versionGroup};
    final ordered = [
      for (final g in AppConfig.moveVersionGroups)
        if (present.contains(g)) g,
    ];
    ordered.addAll(present.where((g) => !ordered.contains(g)).toList()..sort());
    return ordered;
  }

  @override
  Widget build(BuildContext context) {
    final groups = _groups;
    final theme = Theme.of(context);

    if (groups.isEmpty) {
      return const SliverToBoxAdapter(
        child: Text(AppStrings.needsSyncForDetail),
      );
    }
    final group = groups.contains(_group) ? _group! : groups.first;

    final visible = widget.moves
        .where((m) => m.versionGroup == group && m.method == _method)
        .toList()
      ..sort((a, b) {
        if (_byName) return a.name.compareTo(b.name);
        final byLevel = a.level.compareTo(b.level);
        return byLevel != 0 ? byLevel : a.name.compareTo(b.name);
      });

    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownButtonFormField<String>(
                key: ValueKey(group),
                initialValue: group,
                decoration: const InputDecoration(
                  labelText: AppStrings.versionGroup,
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final g in groups)
                    DropdownMenuItem(value: g, child: Text(prettyName(g))),
                ],
                onChanged: (value) => setState(() => _group = value),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final method in LearnMethod.values)
                    ChoiceChip(
                      label: Text(_methodLabel(method)),
                      selected: _method == method,
                      onSelected: (_) => setState(() => _method = method),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(
                      value: false, label: Text(AppStrings.orderByLevel)),
                  ButtonSegment(
                      value: true, label: Text(AppStrings.orderByName)),
                ],
                selected: {_byName},
                onSelectionChanged: (v) => setState(() => _byName = v.first),
              ),
              const SizedBox(height: 8),
              if (visible.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text(AppStrings.noMoves,
                      style: theme.textTheme.bodyMedium),
                ),
            ],
          ),
        ),
        SliverList.builder(
          itemCount: visible.length,
          itemBuilder: (context, index) {
            final move = visible[index];
            return ListTile(
              dense: true,
              title: Text(prettyName(move.name)),
              trailing: _method == LearnMethod.levelUp
                  ? Text(AppStrings.levelShort(move.level))
                  : null,
            );
          },
        ),
      ],
    );
  }

  static String _methodLabel(LearnMethod m) => switch (m) {
        LearnMethod.levelUp => AppStrings.methodLevelUp,
        LearnMethod.machine => AppStrings.methodMachine,
        LearnMethod.tutor => AppStrings.methodTutor,
        LearnMethod.egg => AppStrings.methodEgg,
      };
}

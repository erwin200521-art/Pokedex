import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_config.dart';
import '../../../core/settings/app_settings.dart';
import '../domain/achievements.dart';
import '../trivia_providers.dart';
import 'trivia_game_page.dart';
import 'trivia_strings.dart';

/// Inicio de la trivia: reglas, estado de disponibilidad offline, ranking y
/// logros (RF-TRV-03, RF-TRV-04, RF-TRV-05).
class TriviaPage extends ConsumerWidget {
  const TriviaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = TriviaStrings(ref.watch(languageProvider));
    final available = ref.watch(triviaAvailableCountProvider).valueOrNull;
    final ranking = ref.watch(triviaRankingProvider).valueOrNull ?? const [];
    final unlocked =
        ref.watch(triviaAchievementsProvider).valueOrNull ?? const {};
    final theme = Theme.of(context);
    final enough = (available ?? 0) >= AppConfig.triviaMinPokemon;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.title),
        actions: [
          SegmentedButton<AppLanguage>(
            showSelectedIcon: false,
            style: const ButtonStyle(visualDensity: VisualDensity.compact),
            segments: const [
              ButtonSegment(value: AppLanguage.es, label: Text('ES')),
              ButtonSegment(value: AppLanguage.en, label: Text('EN')),
            ],
            selected: {ref.watch(languageProvider)},
            onSelectionChanged: (v) =>
                ref.read(languageProvider.notifier).set(v.first),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(t.rules, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 16),
          if (available != null && !enough)
            Card(
              color: theme.colorScheme.secondaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.notEnoughTitle, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Text(
                        t.notEnoughBody(available, AppConfig.triviaMinPokemon)),
                  ],
                ),
              ),
            )
          else
            FilledButton.icon(
              onPressed: available == null
                  ? null
                  : () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const TriviaGamePage(),
                        ),
                      ),
              icon: const Icon(Icons.play_arrow),
              label: Text(t.play),
            ),
          const SizedBox(height: 24),
          Text(t.ranking, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          if (ranking.isEmpty)
            Text(t.noRanking)
          else
            for (var i = 0; i < ranking.length; i++)
              ListTile(
                leading: CircleAvatar(child: Text('${i + 1}')),
                title: Text(t.score(ranking[i].score)),
                subtitle: Text(
                  '${t.result(ranking[i].correctAnswers, ranking[i].totalQuestions)} · '
                  '${_date(ranking[i].playedAt)}',
                ),
              ),
          const SizedBox(height: 24),
          Text(t.achievements, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final a in Achievement.values)
                _AchievementBadge(
                  title: t.achievementTitle(a.titleEs, a.titleEn),
                  unlocked: unlocked.contains(a),
                ),
            ],
          ),
        ],
      ),
    );
  }

  static String _date(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}

class _AchievementBadge extends StatelessWidget {
  const _AchievementBadge({required this.title, required this.unlocked});

  final String title;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: '$title, ${unlocked ? 'desbloqueado' : 'bloqueado'}',
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: unlocked
              ? scheme.tertiaryContainer
              : scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: unlocked ? scheme.tertiary : scheme.outlineVariant,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              unlocked ? Icons.emoji_events : Icons.lock_outline,
              size: 20,
              color: unlocked ? scheme.tertiary : scheme.outline,
            ),
            const SizedBox(width: 8),
            Text(title),
          ],
        ),
      ),
    );
  }
}

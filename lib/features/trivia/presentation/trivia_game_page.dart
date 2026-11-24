import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_config.dart';
import '../../../core/images/app_image_cache.dart';
import '../../../core/settings/app_settings.dart';
import '../../pokemon/presentation/widgets/type_chip.dart';
import '../domain/trivia_models.dart';
import '../trivia_providers.dart';
import 'trivia_strings.dart';

/// Partida de trivia: silueta, cuatro opciones y cuenta atrás (RF-TRV-01,
/// RF-TRV-02). Todo sale de la base local; solo la imagen necesita caché.
class TriviaGamePage extends ConsumerWidget {
  const TriviaGamePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = TriviaStrings(ref.watch(languageProvider));
    final game = ref.watch(triviaGameProvider);
    final controller = ref.read(triviaGameProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(t.title)),
      body: switch (game.phase) {
        TriviaPhase.loading => const Center(child: CircularProgressIndicator()),
        TriviaPhase.unavailable => Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                t.notEnoughBody(0, AppConfig.triviaMinPokemon),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        TriviaPhase.finished =>
          _Result(game: game, t: t, onAgain: controller.start),
        TriviaPhase.asking ||
        TriviaPhase.revealed =>
          _Question(game: game, t: t, controller: controller),
      },
    );
  }
}

class _Question extends StatelessWidget {
  const _Question(
      {required this.game, required this.t, required this.controller});

  final TriviaGameState game;
  final TriviaStrings t;
  final TriviaGameController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final question = game.current!;
    final revealed = game.phase == TriviaPhase.revealed;
    final seconds = (game.remainingMs / 1000).ceil();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Text(t.questionOf(game.index + 1, game.questions.length)),
            const Spacer(),
            Text(t.score(game.score), style: theme.textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: 8),
        Semantics(
          label: t.secondsLeft(seconds),
          child: LinearProgressIndicator(
            value:
                game.remainingMs / (AppConfig.triviaSecondsPerQuestion * 1000),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          t.question,
          style: theme.textTheme.titleMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        _Silhouette(candidate: question.answer, revealed: revealed),
        if (revealed) ...[
          Text(
            game.selected == null
                ? t.timeUp
                : (game.selected == question.answer.name ? t.correct : t.wrong),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
        ],
        for (final option in question.options)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _OptionButton(
              label: capitalize(option),
              state: !revealed
                  ? _OptionState.idle
                  : option == question.answer.name
                      ? _OptionState.correct
                      : option == game.selected
                          ? _OptionState.wrong
                          : _OptionState.idle,
              onPressed: revealed ? null : () => controller.answer(option),
            ),
          ),
        if (revealed)
          FilledButton(
            onPressed: controller.next,
            child: Text(game.lastQuestion ? t.finish : t.next),
          ),
      ],
    );
  }
}

class _Silhouette extends StatelessWidget {
  const _Silhouette({required this.candidate, required this.revealed});

  final TriviaCandidate candidate;
  final bool revealed;

  @override
  Widget build(BuildContext context) {
    final image = CachedNetworkImage(
      imageUrl: candidate.artworkUrl,
      cacheManager: AppImageCache.instance,
      fit: BoxFit.contain,
      placeholder: (_, __) =>
          const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      errorWidget: (_, __, ___) => Icon(
        Icons.help_outline,
        size: 96,
        color: Theme.of(context).colorScheme.outline,
      ),
    );
    return Semantics(
      label: revealed ? capitalize(candidate.name) : '?',
      child: SizedBox(
        height: 220,
        // La silueta es la misma imagen pintada de negro (RF-TRV-01); al
        // revelar la respuesta se anima a su color real.
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: revealed ? 1 : 0),
          duration: const Duration(milliseconds: 400),
          builder: (context, value, child) => ColorFiltered(
            colorFilter: ColorFilter.mode(
              Colors.black.withValues(alpha: 1 - value),
              BlendMode.srcATop,
            ),
            child: child,
          ),
          child: image,
        ),
      ),
    );
  }
}

enum _OptionState { idle, correct, wrong }

class _OptionButton extends StatelessWidget {
  const _OptionButton({
    required this.label,
    required this.state,
    required this.onPressed,
  });

  final String label;
  final _OptionState state;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      _OptionState.correct => Colors.green,
      _OptionState.wrong => Colors.red,
      _OptionState.idle => null,
    };
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        foregroundColor: color,
        side: color == null ? null : BorderSide(color: color, width: 2),
        backgroundColor: color?.withValues(alpha: 0.12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label),
          if (state == _OptionState.correct) ...[
            const SizedBox(width: 8),
            const Icon(Icons.check_circle_outline, size: 20),
          ],
          if (state == _OptionState.wrong) ...[
            const SizedBox(width: 8),
            const Icon(Icons.cancel_outlined, size: 20),
          ],
        ],
      ),
    );
  }
}

class _Result extends StatelessWidget {
  const _Result({required this.game, required this.t, required this.onAgain});

  final TriviaGameState game;
  final TriviaStrings t;
  final VoidCallback onAgain;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Icon(Icons.emoji_events, size: 72, color: theme.colorScheme.tertiary),
        const SizedBox(height: 12),
        Text(
          t.score(game.score),
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineMedium,
        ),
        Text(
          t.result(game.correctCount, game.questions.length),
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
        if (game.newAchievements.isNotEmpty) ...[
          const SizedBox(height: 24),
          Text(t.newAchievements, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final a in game.newAchievements)
            ListTile(
              leading: const Icon(Icons.emoji_events_outlined),
              title: Text(t.achievementTitle(a.titleEs, a.titleEn)),
            ),
        ],
        const SizedBox(height: 24),
        FilledButton(onPressed: onAgain, child: Text(t.playAgain)),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.back),
        ),
      ],
    );
  }
}

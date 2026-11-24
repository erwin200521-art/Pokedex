import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_config.dart';
import '../../core/providers.dart';
import 'data/drift_trivia_repository.dart';
import 'domain/achievements.dart';
import 'domain/trivia_models.dart';
import 'domain/trivia_repository.dart';

final triviaRepositoryProvider = Provider<TriviaRepository>(
  (ref) => DriftTriviaRepository(ref.watch(appDatabaseProvider)),
);

/// Cuántos Pokémon hay disponibles localmente (RF-TRV-05).
final triviaAvailableCountProvider =
    StreamProvider.autoDispose<int>((ref) async* {
  final repository = ref.watch(triviaRepositoryProvider);
  // Se vuelve a evaluar cuando termina cada sincronización.
  ref.watch(lastSyncProvider);
  yield await repository.availablePokemonCount();
});

final triviaRankingProvider = StreamProvider.autoDispose<List<TriviaRanking>>(
  (ref) => ref.watch(triviaRepositoryProvider).watchRanking(),
);

final triviaAchievementsProvider = StreamProvider.autoDispose<Set<Achievement>>(
  (ref) => ref.watch(triviaRepositoryProvider).watchAchievements(),
);

enum TriviaPhase { loading, asking, revealed, finished, unavailable }

class TriviaGameState {
  const TriviaGameState({
    this.phase = TriviaPhase.loading,
    this.questions = const [],
    this.index = 0,
    this.remainingMs = AppConfig.triviaSecondsPerQuestion * 1000,
    this.selected,
    this.score = 0,
    this.answers = const [],
    this.newAchievements = const {},
  });

  final TriviaPhase phase;
  final List<TriviaQuestion> questions;
  final int index;
  final int remainingMs;

  /// Opción elegida en la pregunta actual (`null` si se agotó el tiempo).
  final String? selected;
  final int score;
  final List<TriviaAnswerRecord> answers;
  final Set<Achievement> newAchievements;

  TriviaQuestion? get current =>
      index < questions.length ? questions[index] : null;

  bool get lastQuestion => index >= questions.length - 1;

  int get correctCount => answers.where((a) => a.correct).length;

  TriviaGameState copyWith({
    TriviaPhase? phase,
    List<TriviaQuestion>? questions,
    int? index,
    int? remainingMs,
    String? selected,
    bool clearSelected = false,
    int? score,
    List<TriviaAnswerRecord>? answers,
    Set<Achievement>? newAchievements,
  }) {
    return TriviaGameState(
      phase: phase ?? this.phase,
      questions: questions ?? this.questions,
      index: index ?? this.index,
      remainingMs: remainingMs ?? this.remainingMs,
      selected: clearSelected ? null : (selected ?? this.selected),
      score: score ?? this.score,
      answers: answers ?? this.answers,
      newAchievements: newAchievements ?? this.newAchievements,
    );
  }
}

final triviaGameProvider =
    NotifierProvider.autoDispose<TriviaGameController, TriviaGameState>(
  TriviaGameController.new,
);

/// Controla una partida: banco local → preguntas → temporizador → puntaje →
/// guardado del resultado y logros. Funciona 100 % offline (RF-TRV-05).
class TriviaGameController extends AutoDisposeNotifier<TriviaGameState> {
  static const _limitMs = AppConfig.triviaSecondsPerQuestion * 1000;
  static const _tick = Duration(milliseconds: 100);

  Timer? _timer;
  final Stopwatch _stopwatch = Stopwatch();

  @override
  TriviaGameState build() {
    ref.onDispose(() => _timer?.cancel());
    // Se arranca después de construir el estado inicial.
    Future<void>.microtask(start);
    return const TriviaGameState();
  }

  Future<void> start() async {
    _timer?.cancel();
    state = const TriviaGameState();
    final repository = ref.read(triviaRepositoryProvider);
    final count = await repository.availablePokemonCount();
    if (count < AppConfig.triviaMinPokemon) {
      state = const TriviaGameState(phase: TriviaPhase.unavailable);
      return;
    }
    final pool = await repository.loadPool(AppConfig.triviaPoolSize);
    final questions = buildQuestions(pool, rounds: AppConfig.triviaRounds);
    if (questions.isEmpty) {
      state = const TriviaGameState(phase: TriviaPhase.unavailable);
      return;
    }
    state = TriviaGameState(phase: TriviaPhase.asking, questions: questions);
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _stopwatch
      ..reset()
      ..start();
    _timer = Timer.periodic(_tick, (_) {
      final left = _limitMs - _stopwatch.elapsedMilliseconds;
      if (left <= 0) {
        answer(null);
      } else {
        state = state.copyWith(remainingMs: left);
      }
    });
  }

  /// Registra la respuesta (`null` = tiempo agotado).
  void answer(String? option) {
    if (state.phase != TriviaPhase.asking) return;
    _timer?.cancel();
    _stopwatch.stop();
    final question = state.current!;
    final elapsed = _stopwatch.elapsedMilliseconds.clamp(0, _limitMs);
    final correct = option != null && option == question.answer.name;
    final points = scoreAnswer(
      correct: correct,
      remainingMs: _limitMs - elapsed,
      limitMs: _limitMs,
    );
    HapticFeedback.selectionClick();
    state = state.copyWith(
      phase: TriviaPhase.revealed,
      selected: option,
      clearSelected: option == null,
      remainingMs: _limitMs - elapsed,
      score: state.score + points,
      answers: [
        ...state.answers,
        TriviaAnswerRecord(
          pokemonId: question.answer.id,
          correct: correct,
          elapsedMs: elapsed,
        ),
      ],
    );
  }

  Future<void> next() async {
    if (state.phase != TriviaPhase.revealed) return;
    if (state.lastQuestion) {
      final result = TriviaGameResult(
        score: state.score,
        correctAnswers: state.correctCount,
        totalQuestions: state.questions.length,
        answers: state.answers,
      );
      final unlocked =
          await ref.read(triviaRepositoryProvider).saveGame(result);
      state = state.copyWith(
        phase: TriviaPhase.finished,
        newAchievements: unlocked,
      );
      return;
    }
    state = state.copyWith(
      phase: TriviaPhase.asking,
      index: state.index + 1,
      clearSelected: true,
      remainingMs: _limitMs,
    );
    _startTimer();
  }
}

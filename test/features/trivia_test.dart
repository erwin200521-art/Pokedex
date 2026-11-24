import 'dart:math';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex/core/database/app_database.dart';
import 'package:pokedex/features/trivia/data/drift_trivia_repository.dart';
import 'package:pokedex/features/trivia/domain/achievements.dart';
import 'package:pokedex/features/trivia/domain/trivia_models.dart';

List<TriviaCandidate> pool(int n) => [
      for (var i = 1; i <= n; i++)
        TriviaCandidate(
            id: i, name: 'p$i', artworkUrl: 'a$i', spriteUrl: 's$i'),
    ];

TriviaGameResult game({
  required int correct,
  int total = 10,
  int score = 0,
  List<bool>? sequence,
}) {
  final seq = sequence ?? [for (var i = 0; i < total; i++) i < correct];
  return TriviaGameResult(
    score: score,
    correctAnswers: correct,
    totalQuestions: total,
    answers: [
      for (var i = 0; i < seq.length; i++)
        TriviaAnswerRecord(pokemonId: i + 1, correct: seq[i], elapsedMs: 3000),
    ],
  );
}

void main() {
  group('buildQuestions (RF-TRV-01)', () {
    test('10 preguntas sin repetir, 4 opciones con la correcta', () {
      final qs = buildQuestions(pool(50), rounds: 10, random: Random(1));
      expect(qs.length, 10);
      expect(qs.map((q) => q.answer.id).toSet().length, 10);
      for (final q in qs) {
        expect(q.options.length, 4);
        expect(q.options.toSet().length, 4);
        expect(q.options, contains(q.answer.name));
      }
    });

    test('banco insuficiente → sin preguntas', () {
      expect(buildQuestions(pool(3), rounds: 10), isEmpty);
    });
  });

  group('scoreAnswer (RF-TRV-02)', () {
    test('fallo = 0; acierto rápido > acierto lento; mínimo 100', () {
      expect(
          scoreAnswer(correct: false, remainingMs: 15000, limitMs: 15000), 0);
      expect(
          scoreAnswer(correct: true, remainingMs: 15000, limitMs: 15000), 150);
      expect(scoreAnswer(correct: true, remainingMs: 0, limitMs: 15000), 100);
      expect(
        scoreAnswer(correct: true, remainingMs: 10000, limitMs: 15000),
        greaterThan(
            scoreAnswer(correct: true, remainingMs: 2000, limitMs: 15000)),
      );
    });
  });

  group('logros (RF-TRV-04)', () {
    test('primera partida y racha', () {
      final r =
          game(correct: 5, sequence: [true, true, true, true, true, false]);
      final earned = evaluateAchievements(result: r, gamesPlayed: 1);
      expect(earned, containsAll([Achievement.firstGame, Achievement.streak5]));
      expect(earned, isNot(contains(Achievement.perfect)));
    });

    test('perfecta, 1000 puntos y veterano', () {
      final r = game(correct: 10, score: 1200);
      final earned = evaluateAchievements(result: r, gamesPlayed: 10);
      expect(
        earned,
        containsAll([
          Achievement.perfect,
          Achievement.score1000,
          Achievement.veteran,
        ]),
      );
    });
  });

  group('persistencia (RF-TRV-03)', () {
    late AppDatabase db;
    late DriftTriviaRepository repository;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      repository = DriftTriviaRepository(db);
    });
    tearDown(() => db.close());

    test('guarda resultados, ordena el ranking y no repite logros', () async {
      final first = await repository.saveGame(game(correct: 10, score: 1300));
      expect(first, contains(Achievement.firstGame));
      final second = await repository.saveGame(game(correct: 3, score: 300));
      expect(second, isNot(contains(Achievement.firstGame)));

      final ranking = await repository.watchRanking().first;
      expect(ranking.map((r) => r.score), [1300, 300]);
      expect(await repository.watchAchievements().first,
          contains(Achievement.perfect));
    });
  });
}

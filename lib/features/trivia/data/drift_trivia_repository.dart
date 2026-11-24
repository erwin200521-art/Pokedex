import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/achievements.dart';
import '../domain/trivia_models.dart';
import '../domain/trivia_repository.dart';

/// Trivia sobre SQLite: el banco sale de `pokemons`, los resultados y logros
/// se guardan en tablas del usuario que la sincronización nunca toca (PS-11).
class DriftTriviaRepository implements TriviaRepository {
  DriftTriviaRepository(this._db);

  final AppDatabase _db;

  @override
  Future<int> availablePokemonCount() async {
    final count = _db.pokemons.id.count();
    final row = await (_db.selectOnly(_db.pokemons)
          ..addColumns([count])
          ..where(_db.pokemons.isDefault.equals(true)))
        .getSingle();
    return row.read(count) ?? 0;
  }

  @override
  Future<List<TriviaCandidate>> loadPool(int size) async {
    final rows = await (_db.select(_db.pokemons)
          ..where((t) => t.isDefault.equals(true))
          ..orderBy([(_) => OrderingTerm.random()])
          ..limit(size))
        .get();
    return [
      for (final r in rows)
        TriviaCandidate(
          id: r.id,
          name: r.name,
          artworkUrl: r.artworkUrl,
          spriteUrl: r.spriteUrl,
        ),
    ];
  }

  @override
  Future<Set<Achievement>> saveGame(TriviaGameResult result) {
    return _db.transaction(() async {
      final resultId = await _db.into(_db.triviaResults).insert(
            TriviaResultsCompanion(
              score: Value(result.score),
              correctAnswers: Value(result.correctAnswers),
              totalQuestions: Value(result.totalQuestions),
              playedAt: Value(DateTime.now()),
            ),
          );
      await _db.batch((batch) {
        batch.insertAll(
          _db.triviaAnswers,
          [
            for (final a in result.answers)
              TriviaAnswersCompanion(
                resultId: Value(resultId),
                pokemonId: Value(a.pokemonId),
                correct: Value(a.correct),
                elapsedMs: Value(a.elapsedMs),
              ),
          ],
        );
      });

      final games = _db.triviaResults.id.count();
      final gamesPlayed = (await (_db.selectOnly(_db.triviaResults)
                    ..addColumns([games]))
                  .getSingle())
              .read(games) ??
          0;

      final earned =
          evaluateAchievements(result: result, gamesPlayed: gamesPlayed);
      final already = {
        for (final r in await _db.select(_db.achievements).get())
          r.achievementKey,
      };
      final fresh = earned.where((a) => !already.contains(a.key)).toSet();
      final now = DateTime.now();
      await _db.batch((batch) {
        batch.insertAll(
          _db.achievements,
          [
            for (final a in fresh)
              AchievementsCompanion(
                achievementKey: Value(a.key),
                unlockedAt: Value(now),
              ),
          ],
          mode: InsertMode.insertOrIgnore,
        );
      });
      return fresh;
    });
  }

  @override
  Stream<List<TriviaRanking>> watchRanking({int limit = 10}) {
    final query = _db.select(_db.triviaResults)
      ..orderBy([
        (t) => OrderingTerm.desc(t.score),
        (t) => OrderingTerm.desc(t.playedAt),
      ])
      ..limit(limit);
    return query.watch().map(
          (rows) => [
            for (final r in rows)
              TriviaRanking(
                score: r.score,
                correctAnswers: r.correctAnswers,
                totalQuestions: r.totalQuestions,
                playedAt: r.playedAt,
              ),
          ],
        );
  }

  @override
  Stream<Set<Achievement>> watchAchievements() {
    return _db.select(_db.achievements).watch().map(
          (rows) => {
            for (final r in rows)
              if (Achievement.fromKey(r.achievementKey) case final a?) a,
          },
        );
  }
}

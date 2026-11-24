import 'trivia_models.dart';

/// Logros de la trivia (RF-TRV-04). Los umbrales están documentados en
/// docs/trivia.md y se evalúan con la función pura [evaluateAchievements].
enum Achievement {
  /// Terminar la primera partida.
  firstGame('first_game', 'Primera partida', 'First game'),

  /// Acertar 5 preguntas seguidas en una partida.
  streak5('streak_5', 'Racha de 5', 'Streak of 5'),

  /// 10 de 10 aciertos.
  perfect('perfect', 'Partida perfecta', 'Perfect game'),

  /// Alcanzar 1000 puntos en una partida.
  score1000('score_1000', '1000 puntos', '1000 points'),

  /// Jugar 10 partidas.
  veteran('veteran', 'Entrenador veterano', 'Veteran trainer');

  const Achievement(this.key, this.titleEs, this.titleEn);

  final String key;
  final String titleEs;
  final String titleEn;

  static Achievement? fromKey(String key) {
    for (final a in values) {
      if (a.key == key) return a;
    }
    return null;
  }
}

/// Umbrales (constantes documentadas).
abstract final class AchievementThresholds {
  static const int streak = 5;
  static const int score = 1000;
  static const int games = 10;
}

/// Logros alcanzados con [result] y el total de partidas jugadas (incluida
/// esta). Devuelve todos los que se cumplen; el repositorio filtra los que ya
/// estaban desbloqueados.
Set<Achievement> evaluateAchievements({
  required TriviaGameResult result,
  required int gamesPlayed,
}) {
  return {
    if (gamesPlayed >= 1) Achievement.firstGame,
    if (result.longestStreak >= AchievementThresholds.streak)
      Achievement.streak5,
    if (result.totalQuestions > 0 &&
        result.correctAnswers == result.totalQuestions)
      Achievement.perfect,
    if (result.score >= AchievementThresholds.score) Achievement.score1000,
    if (gamesPlayed >= AchievementThresholds.games) Achievement.veteran,
  };
}

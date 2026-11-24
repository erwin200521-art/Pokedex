import 'dart:math';

/// Candidato del banco de preguntas: un Pokémon del catálogo local.
class TriviaCandidate {
  const TriviaCandidate({
    required this.id,
    required this.name,
    required this.artworkUrl,
    required this.spriteUrl,
  });

  final int id;
  final String name;
  final String artworkUrl;
  final String spriteUrl;
}

/// Pregunta: la silueta de [answer] y cuatro opciones de nombre.
class TriviaQuestion {
  const TriviaQuestion({required this.answer, required this.options});

  final TriviaCandidate answer;
  final List<String> options;
}

/// Construye [rounds] preguntas sin repetir Pokémon, con 4 opciones cada una
/// (la correcta y 3 distractores del mismo banco). Función pura.
List<TriviaQuestion> buildQuestions(
  List<TriviaCandidate> pool, {
  required int rounds,
  Random? random,
  int optionCount = 4,
}) {
  final rng = random ?? Random();
  if (pool.length < optionCount || rounds < 1) return const [];

  final shuffled = [...pool]..shuffle(rng);
  final selected = shuffled.take(min(rounds, shuffled.length)).toList();
  return [
    for (final answer in selected)
      () {
        final distractors = ([...pool]..shuffle(rng))
            .where((c) => c.id != answer.id)
            .take(optionCount - 1)
            .map((c) => c.name);
        final options = [answer.name, ...distractors]..shuffle(rng);
        return TriviaQuestion(answer: answer, options: options);
      }(),
  ];
}

/// Puntuación (RF-TRV-02): 100 puntos por acierto + hasta 50 de bonificación
/// proporcional al tiempo restante. Un fallo o el tiempo agotado suman 0.
int scoreAnswer({
  required bool correct,
  required int remainingMs,
  required int limitMs,
}) {
  if (!correct || limitMs <= 0) return 0;
  final ratio = (remainingMs / limitMs).clamp(0.0, 1.0);
  return 100 + (50 * ratio).round();
}

/// Un registro de respuesta de una partida.
class TriviaAnswerRecord {
  const TriviaAnswerRecord({
    required this.pokemonId,
    required this.correct,
    required this.elapsedMs,
  });

  final int pokemonId;
  final bool correct;
  final int elapsedMs;
}

/// Partida terminada, lista para guardarse y evaluarse (logros).
class TriviaGameResult {
  const TriviaGameResult({
    required this.score,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.answers,
  });

  final int score;
  final int correctAnswers;
  final int totalQuestions;
  final List<TriviaAnswerRecord> answers;

  /// Racha más larga de aciertos consecutivos.
  int get longestStreak {
    var best = 0;
    var current = 0;
    for (final a in answers) {
      current = a.correct ? current + 1 : 0;
      if (current > best) best = current;
    }
    return best;
  }
}

/// Fila del ranking local (RF-TRV-03).
class TriviaRanking {
  const TriviaRanking({
    required this.score,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.playedAt,
  });

  final int score;
  final int correctAnswers;
  final int totalQuestions;
  final DateTime playedAt;
}

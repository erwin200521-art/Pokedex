import 'achievements.dart';
import 'trivia_models.dart';

abstract interface class TriviaRepository {
  /// Cantidad de Pokémon utilizables como banco (RF-TRV-05).
  Future<int> availablePokemonCount();

  /// Banco de preguntas aleatorio tomado de la base local.
  Future<List<TriviaCandidate>> loadPool(int size);

  /// Guarda la partida y devuelve los logros recién desbloqueados.
  Future<Set<Achievement>> saveGame(TriviaGameResult result);

  /// Mejores partidas, de mayor a menor puntaje (RF-TRV-03).
  Stream<List<TriviaRanking>> watchRanking({int limit = 10});

  Stream<Set<Achievement>> watchAchievements();
}

import '../../../core/settings/app_settings.dart';

/// Textos de la trivia en español e inglés (RF-TRV-06).
class TriviaStrings {
  const TriviaStrings(this.language);

  final AppLanguage language;

  bool get _en => language == AppLanguage.en;

  String get title => _en ? 'Who\'s that Pokémon?' : '¿Quién es ese Pokémon?';
  String get play => _en ? 'Play' : 'Jugar';
  String get ranking => _en ? 'Ranking' : 'Ranking';
  String get achievements => _en ? 'Achievements' : 'Logros';
  String get rules => _en
      ? '10 questions · 15 seconds each · faster answers score more.'
      : '10 preguntas · 15 segundos cada una · responder rápido da más puntos.';
  String get noRanking => _en ? 'No games yet.' : 'Aún no hay partidas.';
  String get question =>
      _en ? 'What is this Pokémon\'s name?' : '¿Cómo se llama este Pokémon?';
  String get timeUp => _en ? 'Time\'s up!' : '¡Se acabó el tiempo!';
  String get correct => _en ? 'Correct!' : '¡Correcto!';
  String get wrong => _en ? 'Wrong' : 'Incorrecto';
  String get next => _en ? 'Next' : 'Siguiente';
  String get finish => _en ? 'See result' : 'Ver resultado';
  String get playAgain => _en ? 'Play again' : 'Jugar otra vez';
  String get back => _en ? 'Back' : 'Volver';
  String get newAchievements => _en ? 'New achievements' : 'Nuevos logros';
  String get notEnoughTitle => _en
      ? 'Not enough Pokémon saved'
      : 'Aún no hay suficientes Pokémon guardados';
  String notEnoughBody(int have, int need) => _en
      ? 'The trivia needs at least $need Pokémon stored on the device ($have so far). Connect to the internet once to download the catalog.'
      : 'La trivia necesita al menos $need Pokémon guardados en el dispositivo (hay $have). Conéctate a Internet una vez para descargar el catálogo.';
  String score(int points) => _en ? 'Score: $points' : 'Puntaje: $points';
  String result(int ok, int total) =>
      _en ? '$ok of $total correct' : '$ok de $total aciertos';
  String questionOf(int n, int total) =>
      _en ? 'Question $n of $total' : 'Pregunta $n de $total';
  String secondsLeft(int s) => _en ? '$s s' : '$s s';
  String achievementTitle(String es, String en) => _en ? en : es;
}

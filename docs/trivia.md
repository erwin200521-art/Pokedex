# Trivia: reglas, puntuación y logros (RF-TRV)

* **Banco**: hasta 120 Pokémon aleatorios de la base local (`ORDER BY RANDOM()`); cada partida usa 10 distintos con 4 opciones de nombre (la correcta + 3 distractores).
* **Umbral offline (RF-TRV-05)**: mínimo **30 Pokémon** guardados (`AppConfig.triviaMinPokemon`). Por debajo se muestra un mensaje explicativo y no se permite jugar.
* **Silueta (RF-TRV-01)**: el arte oficial pintado de negro (`ColorFiltered`, `srcATop`); al responder se anima al color real.
* **Tiempo**: 15 s por pregunta; al agotarse cuenta como fallo.
* **Puntuación (RF-TRV-02)**: fallo = 0; acierto = 100 + hasta 50 proporcional al tiempo restante. Máximo 1 500 por partida.
* **Persistencia (RF-TRV-03)**: `trivia_results` (puntaje, aciertos, total, fecha) y `trivia_answers` (respuesta por Pokémon y tiempo). Ranking = 10 mejores puntajes.
* **Logros (RF-TRV-04)** — `evaluateAchievements`:

| Clave | Umbral |
|---|---|
| `first_game` | Terminar 1 partida |
| `streak_5` | 5 aciertos seguidos en una partida |
| `perfect` | 10 de 10 aciertos |
| `score_1000` | ≥ 1 000 puntos en una partida |
| `veteran` | 10 partidas jugadas |

* **Idioma (RF-TRV-06)**: español/inglés, ajuste persistente (Ajustes o selector de la pantalla de trivia).

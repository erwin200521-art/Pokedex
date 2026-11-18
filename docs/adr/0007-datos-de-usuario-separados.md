# ADR-0007 · Datos del usuario separados del catálogo

**Estado:** aceptado · **Requisitos:** PS-11, RF-FAV, RF-TRV-03/04, OF-19

## Contexto
La sincronización sobrescribe el catálogo por completo (OF-19). Los favoritos, resultados de trivia, logros y preferencias son del usuario y no existen en el servidor.

## Decisión
Tablas independientes sin claves foráneas hacia el catálogo (`favorites`, `trivia_results`, `trivia_answers`, `achievements`, `user_preferences`). Ninguna `SyncTask` las lee ni las escribe. Se referencian por `pokemon_id` (clave natural de PokeAPI, estable). Las preferencias son pares clave/valor (`PreferencesStore`).

## Alternativas descartadas
* *Columna `isFavorite` en `pokemons`*: el upsert del catálogo la pisaría o exigiría excluirla en cada escritura.
* *SharedPreferences*: otro almacén sin transacciones ni observación; duplica la infraestructura.

## Consecuencias
(+) Restaurar o repoblar el catálogo nunca borra datos de usuario (se prueba en `catalog_filter_and_detail_test.dart`); las consultas de favoritos usan `IN (SELECT ...)` sobre la base local y son reactivas.
(−) Sin FK, un favorito podría apuntar a un id que ya no exista; en la práctica los ids de PokeAPI no desaparecen.

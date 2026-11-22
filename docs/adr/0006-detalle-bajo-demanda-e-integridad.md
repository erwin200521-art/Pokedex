# ADR-0006 · Detalle bajo demanda y verificación de integridad

**Estado:** aceptado · **Requisitos:** OF-19, OF-20, PS-12, PA-02, PA-16

## Contexto
El catálogo completo (~1 025 Pokémon) con movimientos, habilidades y evoluciones de cada uno son decenas de miles de filas y cientos de peticiones. Además, el servidor es la autoridad: si alguien altera datos locales, la app debe volver a la versión remota.

## Decisión
1. **Catálogo ligero** (id, nombre, tipos, generación, suma de estadísticas) descargado en segundo plano: basta para listar, buscar, filtrar y ordenar sin conexión.
2. **Detalle bajo demanda**: al abrir un Pokémon se lee primero la base local (se pinta al instante) y, con conexión, se descarga el detalle completo y se **sobrescribe en una sola transacción** (borrado + inserción de estadísticas, habilidades, movimientos, evoluciones y formas).
3. **`IntegritySyncTask`**: tarea del `SyncCoordinator` que, con el catálogo completo y como máximo cada 30 s, relee el catálogo remoto en páginas de 500 y restaura cualquier fila local que difiera (`restoreSnapshot`). Los favoritos, trivia y preferencias están en otras tablas y no se tocan (PS-11).
4. **`TypeEfficacySyncTask`**: la tabla de efectividades se descarga una vez y se refresca cada 7 días.

## Alternativas descartadas
* *Descargar todo el detalle al inicio*: tiempos y datos excesivos, mala primera experiencia (PA-01).
* *Hashes por fila o `updated_at` remoto*: PokeAPI no los expone.
* *Confiar solo en el TTL de 6 h*: una alteración local duraría hasta 6 h (PA-16 exige restaurar en la próxima sincronización).

## Consecuencias
(+) UI inmediata y offline; datos locales siempre convergen al remoto; detalle consistente (todo o nada).
(−) El detalle completo no está offline hasta abrir cada Pokémon una vez; la verificación consume ~3 peticiones cada vez que corre.

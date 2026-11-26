# Guion de demostración y pruebas de aceptación (PA-01 a PA-16)

Todo se demuestra en vivo (§13). Consola de `flutter run` visible: los logs `[GraphQL]`, `[Sync]`, `[CatalogSync]`, `[Integrity]`, `[Efficacy]` y `[Connectivity]` son la evidencia. Para conteos usa **Ajustes → Herramientas de depuración** (o *App Inspection → Database Inspector* de Android Studio).

| PA | Cómo demostrarlo |
|---|---|
| **PA-01** Primera ejecución | Desinstalar, instalar con red. Navegar de inmediato: *Sincronizando* → *En línea*; la lista se llena página a página; el indicador muestra la última sync. |
| **PA-02** Consulta online | Abrir un Pokémon nunca abierto: barra de progreso superior, se ven en consola `[GraphQL] → PokemonDetail`; las secciones se rellenan desde la base local sin bloquear. |
| **PA-03** Offline con datos | Modo avión. Abrir catálogo y un detalle ya visitado: datos e imágenes vistas; indicador *Sin conexión*. |
| **PA-04** Reinicio offline | Modo avión, cierre forzado, reabrir: datos, favoritos y preferencias (tema, filtros) siguen ahí. |
| **PA-05** Búsqueda/filtros offline | Modo avión: buscar «char», filtrar tipo *fire* y generación 1, cambiar orden a total ↓. Si el catálogo es parcial, aparece el aviso superior. |
| **PA-06** Favoritos offline | Modo avión: marcar/desmarcar corazones, abrir pestaña Favoritos, cerrar y reabrir: persisten y se reflejan en todas las vistas a la vez. |
| **PA-07** Reconexión automática | Desde offline, quitar modo avión sin tocar la app: *Sincronizando* → *En línea*. |
| **PA-08** API caída con red | Ajustes → Herramientas → *Simular API caída*: *Servicio no disponible*; abrir detalle: se mantienen los datos locales y en consola se ve el backoff. |
| **PA-09** Interrupción | Cortar la red durante la descarga inicial; revisar `sync_metadata_entries` (herramientas → «Metadatos»): `inProgress` + cursor; al volver continúa. |
| **PA-10** Imágenes offline | Con imágenes ya vistas, modo avión + reinicio: se muestran; las no vistas muestran el recurso de respaldo. |
| **PA-11** Trivia offline | Modo avión, pestaña Trivia → Jugar una partida completa; ver ranking y logros. Con < 30 Pokémon (instalación nueva sin red) se muestra el mensaje explicativo. |
| **PA-12** Cuatro estados | Red activa → *En línea*; modo avión → *Sin conexión*; simular API caída → *Servicio no disponible*; *Sincronizar ahora* → *Sincronizando*. Visible en las cuatro pestañas. |
| **PA-13** Sin duplicados | Herramientas → anotar conteos → *Sincronizar ahora* ×3 → los conteos de `pokemons`, `pokemon_type_links`, etc. no cambian. |
| **PA-14** Fluidez | Hacer scroll, abrir detalles y cambiar de pestaña durante la descarga inicial. |
| **PA-15** Vacíos sin datos | Instalación limpia en modo avión: catálogo (explicación + Reintentar), Favoritos (mensaje + «Ir al catálogo») y Trivia (mensaje explicativo). |
| **PA-16** Datos alterados | Herramientas → *Alterar catálogo local* (renombra un Pokémon y cambia un tipo) → ver el cambio en el catálogo → con red, *Sincronizar ahora* (o esperar 30 s y reabrir): el log `[Integrity] catálogo restaurado: N Pokémon corregidos` y el dato vuelve al valor remoto; los favoritos no cambian. Alternativa: abrir el detalle del Pokémon alterado. |

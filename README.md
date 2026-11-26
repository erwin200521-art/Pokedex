# Pokédex Flutter · Offline-First

Proyecto Final de **Desarrollo de Aplicaciones Móviles** (PUCMM). Este repositorio contiene la **entrega final**: catálogo con búsqueda y filtros offline, detalle completo, favoritos, trivia bilingüe con ranking y logros, restauración de datos alterados y el indicador global de conectividad, sobre la base arquitectónica del avance.

> Equipo: _Erwin Martínez_. Docente: Freddy Peña.

## 1. Descripción del proyecto

Pokédex móvil multiplataforma hecha con Flutter que consume la API GraphQL de PokeAPI con un modelo **Offline-First + Online-Preferred**: la interfaz siempre se construye desde una base SQLite local observable; cuando el servicio remoto está disponible, la app lo consulta, valida, guarda en transacción y la UI se actualiza sola por observación de la base.

Alcance: estructura por features/capas, modelo local v2 (16 tablas), catálogo con paginación GraphQL sin duplicados, búsqueda/filtros/orden en SQLite, detalle bajo demanda con sobrescritura transaccional, favoritos, trivia offline, tarjeta compartible, Hero, tema claro/oscuro, verificación de integridad y documentación con ADR. Pruebas de aceptación: [`docs/demo-checklist.md`](docs/demo-checklist.md).

## 2. Requisitos de ejecución

| Herramienta | Versión |
|---|---|
| Flutter | ≥ 3.27 (Dart ≥ 3.6) |
| Android | minSdk 21+ / emulador o dispositivo |
| iOS | 12+ (macOS con Xcode) |

## 3. Instrucciones de instalación

```bash
git clone <url-del-repositorio> pokedex && cd pokedex

# Si el repositorio aún no tiene android/ ios/ (solo se versionó lib/ y pubspec):
flutter create --org do.edu.pucmm --project-name pokedex .

flutter pub get
dart run build_runner build --delete-conflicting-outputs   # genera app_database.g.dart (Drift)
flutter run
```

**Android — permisos** (en `android/app/src/main/AndroidManifest.xml`, dentro de `<manifest>`, antes de `<application>`):

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
```

Calidad: `dart format .` · `flutter analyze` · `flutter test`.

## 4. Tecnologías utilizadas y su justificación (RNF-MAN-04, ENT-09)

| Dependencia | Para qué | Por qué esta y no otra |
|---|---|---|
| `flutter_riverpod` 2.x | Estado + inyección de dependencias | Providers sustituibles en pruebas, sin `BuildContext`, estado reactivo derivado (ADR-0002). Se fija 2.x por estabilidad de API. |
| `drift` + `drift_flutter` | SQLite estructurado y observable | Consultas tipadas, `watch()` reactivo, transacciones, índices, migraciones y ejecución en isolate de fondo (ADR-0001). |
| `http` | Transporte de las consultas GraphQL | Control explícito de timeout/errores y cero magia; PokeAPI es solo lectura y no necesita caché normalizada (ADR-0004). |
| `connectivity_plus` | Eventos de cambio de red | Solo *dispara* la re-comprobación; la disponibilidad real se determina con una consulta GraphQL mínima (ADR-0005). |
| `share_plus` + `path_provider` | Compartir la tarjeta como imagen | Hoja de compartir nativa; `path_provider` solo da el directorio temporal del PNG. |
| `cached_network_image` + `flutter_cache_manager` | Imágenes con caché en disco | Imágenes ya vistas se muestran sin red (OF-08); caché acotada y configurable. |
| `flutter_lints` | Análisis estático | RNF-CAL-01. |
| `build_runner` + `drift_dev` | Generación de código Drift | Requisito de Drift. |

## 5. Arquitectura

Clean Architecture **por funcionalidades** con capas `presentation → domain ← data`. Las dependencias apuntan al dominio. Detalle y diagrama en [`docs/architecture.md`](docs/architecture.md).

```
UI (widgets) → Riverpod (estado derivado) → casos de uso → PokemonRepository (contrato, domain)
                                                              ▲ implementa
                         ┌────────────────────────────────────┘
                 PokemonRepositoryImpl (data)
                   │ lee                       │ solicita actualización
                   ▼                           ▼
        PokemonLocalDataSource (Drift)   SyncCoordinator (core) ──► CatalogSyncTask ──► GraphQL (PokeAPI)
                   ▲                                                            │ valida + transacción
                   └────────────────── cambios observables ◄───────────────────┘
```

Reglas verificables: `domain/` no importa Flutter, `graphql_client` ni `drift`; `presentation/` no importa `data/` ni el cliente GraphQL; los DTO no salen de `data/`; los fallos de infraestructura se traducen a `Failure` del dominio.

## 6. Estructura del proyecto

```
lib/
├─ main.dart
├─ app/                     # bootstrap (composición de tareas), HomeShell (4 pestañas), indicador global
├─ core/
│  ├─ config/               # AppConfig: endpoint, timeouts, TTL, umbrales
│  ├─ error/  network/  sync/  images/  theme/  l10n/  widgets/
│  ├─ database/             # Drift: tablas v2, migración, stores (metadatos, preferencias), inspector
│  ├─ preferences/  settings/  navigation/  share/  debug/
│  └─ providers.dart        # DI de infraestructura
└─ features/
   ├─ pokemon/              # catálogo, filtros, detalle, sincronización (3 tareas)
   │  ├─ domain/            # entidades, CatalogFilter, PokemonDetail, servicios puros (matchups, árbol evolutivo), casos de uso
   │  ├─ data/              # DTO, mapper, data sources GraphQL/Drift, CatalogSyncTask, IntegritySyncTask, TypeEfficacySyncTask, repo impl
   │  └─ presentation/      # CatalogPage, filtros, PokemonDetailPage, secciones
   ├─ favorites/            # tabla favorites, botón animado, pantalla
   ├─ trivia/               # banco local, partida, puntaje, ranking, logros (ES/EN)
   └─ settings/             # tema, idioma, herramientas de depuración
```

## 7. Estrategia Offline-First

1. La UI **solo** observa `PokemonLocalDataSource.watchCatalog(filtro)` (un `Stream` de Drift). Ningún widget ve respuestas GraphQL (OF-16/17).
2. El `SyncCoordinator` actualiza la base en segundo plano; cada página se confirma en una transacción y la UI recibe los cambios por la observación local (OF-02/03).
3. Sin red o con la API caída se siguen mostrando los datos locales; los errores remotos nunca borran ni sobrescriben datos válidos (OF-04/05).
4. Al arrancar sin conexión la app muestra los datos guardados (OF-10); sin datos locales, un estado vacío explicativo (PA-15).
5. No es una caché HTTP: hay entidades, relaciones e índices consultables localmente (§6.5).

## 8. Uso de GraphQL y estrategia de paginación (RF-CAT-02)

Endpoint `https://graphql.pokeapi.co/v1beta2`. Tres consultas, todas en `pokemon_graphql_queries.dart`:

| Consulta | Uso |
|---|---|
| `CatalogPage($limit,$offset,$maxId)` | Catálogo paginado: `id name height weight`, tipos, **generación** (`pokemonspecy.generation_id`) y estadísticas (para el total). Permite filtrar y ordenar sin conexión. |
| `PokemonDetail($id,$languageId,$versionGroups)` | Al abrir el detalle: estadísticas, habilidades (efecto en inglés, `languageId = 9`), movimientos de los version groups configurados, especie (grupos huevo), cadena evolutiva y formas. |
| `TypeEfficacy` | Tabla de efectividades entre tipos (≈ 300 filas) para debilidades/resistencias. |

* **Paginación offset/limit, 100 por página, orden estable por `id`** (ADR-0003). Una página con menos de 100 elementos marca el final.
* `id < 10000` en el catálogo: solo formas por defecto; las formas alternativas se guardan al abrir el detalle de su especie (`is_default = false`) y no aparecen en el listado.
* Las respuestas con `errors` (incluso parciales) se descartan completas (RNF-RES-05).

## 9. Estrategia de sincronización (PS-02 a PS-12)

| Decisión | Elección |
|---|---|
| **PS-02 Carga inicial** | Descarga progresiva en segundo plano de todo el catálogo (11 páginas). La UI es utilizable desde el primer instante y se llena página a página. Imágenes bajo demanda. |
| **PS-03 Vigencia** | Catálogo completo vigente 6 h (`AppConfig.catalogStaleAfter`); pasado ese tiempo, o si quedó incompleto/fallido, se considera desactualizado. |
| **PS-04 Disparadores** | Inicio de la app · recuperación de conectividad · cada 15 min · manual (pull-to-refresh, «Reintentar», tocar el indicador, menú ⋮). |
| **PS-05 Claves** | `pokemon.id` de PokeAPI (PK natural, estable). |
| **PS-06 Duplicados** | Upsert por PK (`insertOnConflictUpdate`); relaciones reemplazadas por Pokémon; un solo `SyncCoordinator` evita ejecuciones concurrentes (RNF-RES-03). |
| **PS-07 Interrupciones** | Cada página se guarda **junto con el cursor** en una transacción. Si se corta, se reanuda desde el cursor; nunca hay datos parciales visibles (RNF-RES-04). |
| **PS-08 Imágenes** | Sprites en caché de disco (hasta 1 500 archivos, 180 días, LRU). Si no están, se muestra un respaldo. |
| **PS-09 Última sync** | Tabla `sync_metadata_entries`; el indicador la expone (IND-04). |
| **PS-10 Fallos** | Por solicitud: 3 intentos con backoff 1 s·2 s (+jitter). A nivel de sincronización: hasta 5 reintentos automáticos 15 s → 5 min; luego espera evento/periodo. Estado `failed` persistido. Migraciones: `schemaVersion` + `onUpgrade`. |
| **PS-11 Datos de usuario** | `favorites` sin FK al catálogo y fuera de cualquier operación de sync. |
| **PS-12 Alteraciones** | Tres mecanismos (ADR-0006): (1) el catálogo se sobrescribe por upsert; (2) `IntegritySyncTask` compara el catálogo remoto con el local (páginas de 500, como máximo cada 30 s) y restaura lo que difiera; (3) al abrir un detalle se sobrescribe en una transacción con la versión remota. Los datos de usuario no se tocan. |

Timeouts: 15 s por solicitud, 5 s para la comprobación de salud (RNF-RES-01).
Flujo completo: [`docs/sync-flow.md`](docs/sync-flow.md).

## 10. Persistencia local

SQLite con Drift, `schemaVersion = 2` (migración v1→v2 que conserva favoritos y fuerza una re-descarga del catálogo). **Catálogo remoto** (se restaura desde PokeAPI): `pokemons`, `element_types`, `pokemon_type_links`, `pokemon_stats`, `abilities`, `pokemon_abilities`, `moves`, `pokemon_moves`, `evolutions`, `type_efficacies`. **Datos del usuario** (nunca los toca la sync, PS-11): `favorites`, `trivia_results`, `trivia_answers`, `achievements`, `user_preferences`. **Metadatos**: `sync_metadata_entries`. Índices: nombre, dex, generación, total de estadísticas, especie, tipo, movimientos por Pokémon y evoluciones por cadena (RNF-REN-02). Esquema: [`docs/data-model.md`](docs/data-model.md).

## 11. Gestión de conectividad

Dos dimensiones independientes (§7.4): **disponibilidad** (`verifying | online | offline | serviceUnavailable`, `ConnectivityMonitor`) y **sincronización** (`idle | syncing | waitingRetry | failed`, `SyncCoordinator`). La disponibilidad se determina con una consulta GraphQL real, no solo por Wi-Fi (IND-02); los eventos de red se agrupan 800 ms para evitar parpadeos (IND-06). El indicador (`core/widgets/connectivity_indicator.dart`) está en `MaterialApp.builder`, por lo que aparece en **todas** las pantallas (IND-01); muestra icono + texto + color, etiqueta `Semantics` y la procedencia/vigencia de los datos (IND-04/05). Tocarlo fuerza una sincronización.

**Simular API caída con red activa (PA-08):** menú ⋮ del catálogo o Ajustes → Herramientas de depuración → «Simular API caída».

## 12. Funcionalidades implementadas

* **Catálogo**: búsqueda con retardo de 400 ms, filtros por tipo y generación, orden por número/nombre/total/peso, filtros persistentes, aviso de catálogo parcial y estado «sin resultados».
* **Detalle**: identidad con arte oficial (respaldo: sprite), estadísticas con valor y %, habilidades con «Oculta» y efecto ≤ 160 caracteres, árbol evolutivo con ramas y disparador, matchups ×4/×2/×0.5/×0.25/×0, grupos huevo, altura y peso, formas, shiny, movimientos por version group/método/orden en lista virtualizada.
* **Favoritos**: botón animado, pantalla propia, persistencia offline.
* **Trivia** (ES/EN): silueta, 4 opciones, 15 s por pregunta, puntaje con bonificación por rapidez, ranking local, 5 logros ([`docs/trivia.md`](docs/trivia.md)), umbral offline de 30 Pokémon.
* **Complementarias**: tarjeta compartible como imagen (RF-COM-01), Hero (RF-COM-02), microinteracciones (RF-COM-03), accesibilidad con `Semantics` y objetivos de 48 dp (RF-COM-04), tema claro/oscuro (RF-COM-06).

## 13. Limitaciones conocidas

* Los nombres de campos GraphQL siguen el esquema v1beta2; si PokeAPI los cambia, solo hay que ajustar `pokemon_graphql_queries.dart` y los DTO (`pokemon_dto.dart`, `pokemon_detail_dto.dart`, `type_efficacy_dto.dart`).
* Offline en primera ejecución: sin datos hasta que haya conexión una vez (estados vacíos explicativos).
* Las imágenes solo están offline si se visualizaron antes; en la trivia sin la imagen en caché se muestra un signo de interrogación (se puede jugar igualmente).
* Internacionalización: la trivia es bilingüe (obligatorio); el resto de la interfaz está en español (RF-COM-05 es recomendado). No se implementaron RF-COM-07 (mapa) ni RF-COM-08 (onboarding).
* El detalle completo (movimientos, evoluciones, habilidades) requiere abrir cada Pokémon una vez con conexión.
* La generación de `app_database.g.dart` requiere `build_runner` (ver instalación).

## Documentación

* [`docs/architecture.md`](docs/architecture.md) · [`docs/data-model.md`](docs/data-model.md) · [`docs/sync-flow.md`](docs/sync-flow.md) · [`docs/trivia.md`](docs/trivia.md)
* Capturas (ENT-11): carpeta `docs/screenshots/` (catálogo, detalle, favoritos, trivia y el indicador en sus cuatro estados): **pendiente de tomar**.
* ADR: [`0006`](docs/adr/0006-detalle-bajo-demanda-e-integridad.md) · [`0007`](docs/adr/0007-datos-de-usuario-separados.md) · [`0001`](docs/adr/0001-drift-fuente-de-verdad.md) · [`0002`](docs/adr/0002-riverpod.md) · [`0003`](docs/adr/0003-paginacion-y-sincronizacion.md) · [`0004`](docs/adr/0004-cliente-graphql-http.md) · [`0005`](docs/adr/0005-disponibilidad-real-del-servicio.md)
* [`docs/demo-checklist.md`](docs/demo-checklist.md): guion para demostrar los escenarios PA del avance.

# Arquitectura (ENT-06)

## Capas y dependencias

```mermaid
flowchart TB
  subgraph Presentation
    UI[CatalogPage / widgets]
    ST[Riverpod: catalogUiStateProvider]
  end
  subgraph Domain
    UC[WatchCatalog · RefreshCatalog]
    REPO[[PokemonRepository]]
    ENT[Pokemon]
  end
  subgraph Data
    IMPL[PokemonRepositoryImpl]
    LDS[PokemonLocalDataSource]
    RDS[GraphQlPokemonRemoteDataSource]
    TASK[CatalogSyncTask]
  end
  subgraph Core
    COORD[SyncCoordinator]
    MON[ConnectivityMonitor]
    GQL[GraphQlClient]
    DB[(AppDatabase / Drift)]
    IND[Indicador global]
  end
  UI --> ST --> UC --> REPO
  IMPL -.implementa.-> REPO
  IMPL --> LDS --> DB
  IMPL --> COORD
  COORD --> TASK --> RDS --> GQL
  TASK --> LDS
  COORD --> MON --> GQL
  IND --> MON
  IND --> COORD
  DB -. cambios observables .-> LDS -.-> IMPL -.-> UC
```

* **Presentation** no accede al cliente GraphQL ni a Drift.
* **Domain** es Dart puro (entidades, contrato de repositorio, casos de uso, `Failure`).
* **Data** implementa el repositorio, traduce excepciones → `Failure` y no expone DTOs.
* **Core** aloja lo transversal sin lógica de ninguna feature: las features registran sus `SyncTask` en `app/bootstrap.dart`.

## Flujo de lectura (D2)

1. `CatalogPage` observa `catalogUiStateProvider`.
2. Éste combina `watchCatalog()` (Stream Drift), `syncStateProvider` y `availabilityProvider`.
3. Cualquier escritura de `CatalogSyncTask` en la base emite un nuevo valor → la UI se actualiza.
4. La UI jamás espera una respuesta de red.

## Estados (D3)

| Dimensión | Estados | Dueño |
|---|---|---|
| Disponibilidad | `verifying · online · offline · serviceUnavailable` | `ConnectivityMonitor` |
| Sincronización | `idle · syncing · waitingRetry · failed` | `SyncCoordinator` |

El indicador compone ambas más el origen/vigencia de los datos; `offline` y `serviceUnavailable` prevalecen sobre `syncing` para no mostrar estados contradictorios.

## Inyección de dependencias

Riverpod. Todo es sustituible con `ProviderScope(overrides: ...)`: `appDatabaseProvider` (base en memoria en pruebas), `graphQlClientProvider`, `pokemonRemoteDataSourceProvider`, `syncTasksProvider`…

## Entrega final: componentes añadidos

```mermaid
flowchart LR
  subgraph features
    P[pokemon: catálogo · filtros · detalle]
    F[favorites]
    T[trivia]
    S[settings + debug]
  end
  subgraph core
    COORD[SyncCoordinator]
    PREF[PreferencesStore]
    INS[DatabaseInspector]
    DB[(Drift v2)]
  end
  P -->|3 SyncTask| COORD
  P --> DB
  F --> DB
  T --> DB
  S --> PREF --> DB
  S --> INS --> DB
```

* `pokemon` registra tres tareas (`catalog`, `type_efficacy`, `integrity`) sin que `core/` conozca la feature.
* `favorites` y `trivia` escriben solo en tablas de usuario (ADR-0007); `pokemon` las consulta únicamente con subconsultas (`IN (SELECT …)`) para filtrar favoritos.
* La navegación principal (`app/home_shell.dart`) usa `NavigationBar` + `IndexedStack`; el tema y el idioma salen de `core/settings`.
* Servicios de dominio puros y probados: `computeMatchups`, `buildEvolutionTree`, `buildQuestions`, `scoreAnswer`, `evaluateAchievements`.

# Modelo de datos local (ENT-07, PS-01)

```mermaid
erDiagram
  POKEMONS ||--o{ POKEMON_TYPE_LINKS : tiene
  ELEMENT_TYPES ||--o{ POKEMON_TYPE_LINKS : clasifica
  POKEMONS {
    int id PK
    text name
    int national_dex_number
    int height
    int weight
    text sprite_url
    text artwork_url
    datetime updated_at
  }
  ELEMENT_TYPES {
    int id PK
    text name
  }
  POKEMON_TYPE_LINKS {
    int pokemon_id PK,FK
    int type_id FK
    int slot PK
  }
  FAVORITES {
    int pokemon_id PK
    datetime created_at
  }
  SYNC_METADATA_ENTRIES {
    text resource_key PK
    text status
    int cursor
    datetime last_success_at
    text last_error
    datetime updated_at
  }
```

`FAVORITES` **no tiene clave foránea** al catálogo y `SYNC_METADATA_ENTRIES` es independiente: ninguna operación de sincronización del catálogo puede tocarlas (PS-11, OF-21).

## Claves e índices

| Tabla | Clave | Índices | Uso |
|---|---|---|---|
| `pokemons` | `id` (id de PokeAPI) | `idx_pokemons_name`, `idx_pokemons_dex` | orden del catálogo; búsqueda por nombre (final) |
| `element_types` | `id` | — | tipos |
| `pokemon_type_links` | (`pokemon_id`, `slot`) | `idx_pokemon_type_links_type` | JOIN del catálogo y filtro por tipo (final) |
| `favorites` | `pokemon_id` | — | favoritos |
| `sync_metadata_entries` | `resource_key` | — | cursor, estado, última sync |

## Relación con el Diagrama 6

Implementadas: `POKEMON`, `TYPE`, `POKEMON_TYPE`, `FAVORITE`, `SYNC_METADATA`. Pendientes para la entrega final: `ABILITY`, `POKEMON_ABILITY`, `MOVE`, `POKEMON_MOVE`, `EVOLUTION`, `TRIVIA_RESULT`, `TRIVIA_ANSWER`. Cada una se añade con `schemaVersion + 1` y un paso `onUpgrade`.

## Escrituras

`PokemonLocalDataSource.savePage` ejecuta en **una transacción**: upsert de Pokémon y tipos, reemplazo de relaciones de los Pokémon de la página y actualización del cursor. Una interrupción deja el estado anterior intacto (RNF-RES-04).


## Modelo v2 (entrega final)

`schemaVersion = 2`. Migración `1 → 2` (`AppDatabase.onUpgrade`): añade columnas a `pokemons` (`species_id`, `is_default`, `generation`, `base_stat_total`, `egg_groups`, `detail_synced_at`), crea las 11 tablas nuevas, crea los índices y borra el metadato `catalog` para forzar una re-descarga que completa generación y totales. Los favoritos se conservan.

| Grupo | Tabla | Clave primaria | Notas |
|---|---|---|---|
| Catálogo | `pokemons` | `id` | Índices: nombre, dex, generación, total, especie. `is_default=false` para formas alternativas. |
| | `element_types` · `pokemon_type_links` | `id` · `(pokemon_id, slot)` | Índice por tipo. |
| Detalle | `pokemon_stats` | `(pokemon_id, stat_name)` | |
| | `abilities` · `pokemon_abilities` | `id` · `(pokemon_id, slot)` | `is_hidden`, `effect_summary` ≤ 160. |
| | `moves` · `pokemon_moves` | `id` · `(pokemon_id, move_id, version_group, learn_method, level_learned)` | Índice por Pokémon. |
| | `evolutions` | `(from_id, to_id)` | Aristas por cadena; el árbol se arma en dominio. |
| | `type_efficacies` | `(attack_type_id, defense_type_id)` | Porcentaje de daño. |
| Usuario | `favorites` | `pokemon_id` | |
| | `trivia_results` · `trivia_answers` | `id` autoincremental | |
| | `achievements` | `achievement_key` | |
| | `user_preferences` | `pref_key` | Tema, idioma, filtro del catálogo. |
| Sync | `sync_metadata_entries` | `resource_key` | Recursos: `catalog`, `type_efficacy`, `integrity`. |

Nota: Drift no crea claves foráneas reales entre tablas del catálogo ya existentes; la integridad referencial la mantienen las escrituras transaccionales (borrado + inserción por Pokémon).

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables.dart';

part 'app_database.g.dart';

/// Base de datos SQLite (Drift). Es la fuente de verdad observable de la UI
/// (P-01, OF-16): las consultas `watch()` emiten cuando cambian las tablas.
///
/// `drift_flutter` abre la base en un isolate en segundo plano, por lo que las
/// consultas y escrituras no bloquean el hilo de interfaz (RNF-REN-03).
///
/// Código generado: `dart run build_runner build --delete-conflicting-outputs`.
@DriftDatabase(
  tables: [
    Pokemons,
    ElementTypes,
    PokemonTypeLinks,
    PokemonStats,
    Abilities,
    PokemonAbilities,
    Moves,
    PokemonMoves,
    Evolutions,
    TypeEfficacies,
    Favorites,
    TriviaResults,
    TriviaAnswers,
    Achievements,
    UserPreferences,
    SyncMetadataEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// [executor] permite inyectar una base en memoria en las pruebas.
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'pokedex'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        // Política de migraciones (PS-10): cada cambio de esquema incrementa
        // `schemaVersion` y añade aquí un paso `if (from < N)`. Las tablas del
        // catálogo son re-descargables; Favorites, trivia, logros y
        // preferencias NUNCA se recrean ni se borran.
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(pokemons, pokemons.speciesId);
            await m.addColumn(pokemons, pokemons.isDefault);
            await m.addColumn(pokemons, pokemons.generation);
            await m.addColumn(pokemons, pokemons.baseStatTotal);
            await m.addColumn(pokemons, pokemons.eggGroups);
            await m.addColumn(pokemons, pokemons.detailSyncedAt);
            await m.createTable(pokemonStats);
            await m.createTable(abilities);
            await m.createTable(pokemonAbilities);
            await m.createTable(moves);
            await m.createTable(pokemonMoves);
            await m.createTable(evolutions);
            await m.createTable(typeEfficacies);
            await m.createTable(triviaResults);
            await m.createTable(triviaAnswers);
            await m.createTable(achievements);
            await m.createTable(userPreferences);
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_pokemons_generation '
              'ON pokemons (generation)',
            );
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_pokemons_total '
              'ON pokemons (base_stat_total)',
            );
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_pokemons_species '
              'ON pokemons (species_id)',
            );
            await customStatement('UPDATE pokemons SET species_id = id');
            // El catálogo se vuelve a descargar para completar las columnas
            // nuevas (generación, estadísticas). Los datos del usuario no se tocan.
            await customStatement(
              "DELETE FROM sync_metadata_entries WHERE resource_key = 'catalog'",
            );
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}

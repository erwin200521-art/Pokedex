import 'package:drift/drift.dart';

// Modelo de datos local v2 (PS-01, ver docs/data-model.md y Diagrama 6).
//
// Catálogo (autoridad remota, se restaura desde PokeAPI): Pokemons,
// ElementTypes, PokemonTypeLinks, PokemonStats, Abilities, PokemonAbilities,
// Moves, PokemonMoves, Evolutions, TypeEfficacies.
// Datos del usuario (solo locales, nunca los toca la sincronización del
// catálogo, PS-11): Favorites, TriviaResults, TriviaAnswers, Achievements,
// UserPreferences.
// Metadatos de sincronización: SyncMetadataEntries.

/// Pokémon del catálogo y sus formas alternativas. Clave primaria = id de
/// PokeAPI (PS-05), estable entre sincronizaciones, lo que permite el upsert
/// sin duplicados (PS-06). El catálogo visible solo muestra `isDefault = true`.
@DataClassName('PokemonRow')
@TableIndex(name: 'idx_pokemons_name', columns: {#name})
@TableIndex(name: 'idx_pokemons_dex', columns: {#nationalDexNumber})
@TableIndex(name: 'idx_pokemons_generation', columns: {#generation})
@TableIndex(name: 'idx_pokemons_total', columns: {#baseStatTotal})
@TableIndex(name: 'idx_pokemons_species', columns: {#speciesId})
class Pokemons extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();

  /// Número de Pokédex nacional (= id de especie).
  IntColumn get nationalDexNumber => integer()();

  /// Altura en decímetros y peso en hectogramos (unidades de PokeAPI).
  IntColumn get height => integer()();
  IntColumn get weight => integer()();

  TextColumn get spriteUrl => text()();
  TextColumn get artworkUrl => text()();
  DateTimeColumn get updatedAt => dateTime()();

  /// Id de la especie (las formas alternativas comparten especie).
  IntColumn get speciesId => integer().withDefault(const Constant(0))();

  /// `true` para la forma por defecto (la que aparece en el catálogo).
  BoolColumn get isDefault => boolean().withDefault(const Constant(true))();

  /// Generación (1–9) de la especie; 0 si aún no se conoce.
  IntColumn get generation => integer().withDefault(const Constant(0))();

  /// Suma de las estadísticas base: criterio derivado de ordenación (RF-FIL-03).
  IntColumn get baseStatTotal => integer().withDefault(const Constant(0))();

  /// Grupos de huevo separados por coma (metadatos del detalle).
  TextColumn get eggGroups => text().withDefault(const Constant(''))();

  /// Última vez que se descargó el detalle completo; `null` si nunca.
  DateTimeColumn get detailSyncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Tipos elementales (fire, water...).
@DataClassName('ElementTypeRow')
class ElementTypes extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Relación Pokémon ↔ tipo con su ranura (1 o 2).
@DataClassName('PokemonTypeLinkRow')
@TableIndex(name: 'idx_pokemon_type_links_type', columns: {#typeId})
class PokemonTypeLinks extends Table {
  IntColumn get pokemonId =>
      integer().references(Pokemons, #id, onDelete: KeyAction.cascade)();
  IntColumn get typeId => integer().references(ElementTypes, #id)();
  IntColumn get slot => integer()();

  @override
  Set<Column> get primaryKey => {pokemonId, slot};
}

/// Estadística base de un Pokémon (hp, attack, defense, special-attack,
/// special-defense, speed).
@DataClassName('PokemonStatRow')
class PokemonStats extends Table {
  IntColumn get pokemonId => integer()();
  TextColumn get statName => text()();
  IntColumn get baseStat => integer()();

  @override
  Set<Column> get primaryKey => {pokemonId, statName};
}

/// Habilidad con su efecto resumido (<= 160 caracteres, RF-DET-03).
@DataClassName('AbilityRow')
class Abilities extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get effectSummary => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PokemonAbilityRow')
class PokemonAbilities extends Table {
  IntColumn get pokemonId => integer()();
  IntColumn get slot => integer()();
  IntColumn get abilityId => integer()();
  BoolColumn get isHidden => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {pokemonId, slot};
}

@DataClassName('MoveRow')
class Moves extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Movimiento aprendido por un Pokémon en un grupo de versiones y con un método
/// (level-up, machine, tutor, egg).
@DataClassName('PokemonMoveRow')
@TableIndex(name: 'idx_pokemon_moves_pokemon', columns: {#pokemonId})
class PokemonMoves extends Table {
  IntColumn get pokemonId => integer()();
  IntColumn get moveId => integer()();
  TextColumn get versionGroup => text()();
  TextColumn get learnMethod => text()();
  IntColumn get levelLearned => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey =>
      {pokemonId, moveId, versionGroup, learnMethod, levelLearned};
}

/// Arista de la cadena evolutiva (de una especie a otra) con su disparador.
@DataClassName('EvolutionRow')
@TableIndex(name: 'idx_evolutions_chain', columns: {#chainId})
class Evolutions extends Table {
  IntColumn get chainId => integer()();
  IntColumn get fromId => integer()();
  IntColumn get toId => integer()();
  TextColumn get fromName => text()();
  TextColumn get toName => text()();
  TextColumn get evolutionTrigger => text().withDefault(const Constant(''))();
  IntColumn get minLevel => integer().nullable()();
  IntColumn get minHappiness => integer().nullable()();
  TextColumn get timeOfDay => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {fromId, toId};
}

/// Eficacia de tipos: porcentaje de daño (0, 50, 100, 200) del tipo atacante
/// sobre el tipo defensor (RF-DET-06).
@DataClassName('TypeEfficacyRow')
class TypeEfficacies extends Table {
  IntColumn get attackTypeId => integer()();
  IntColumn get defenseTypeId => integer()();
  IntColumn get damagePercent => integer()();

  @override
  Set<Column> get primaryKey => {attackTypeId, defenseTypeId};
}

/// Favoritos del usuario. Sin clave foránea al catálogo a propósito: ninguna
/// operación sobre el catálogo puede borrar o alterar favoritos (OF-21, PS-11).
@DataClassName('FavoriteRow')
class Favorites extends Table {
  IntColumn get pokemonId => integer()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {pokemonId};
}

/// Partidas de trivia (datos del usuario, PS-11).
@DataClassName('TriviaResultRow')
class TriviaResults extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get score => integer()();
  IntColumn get correctAnswers => integer()();
  IntColumn get totalQuestions => integer()();
  DateTimeColumn get playedAt => dateTime()();
}

@DataClassName('TriviaAnswerRow')
class TriviaAnswers extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get resultId => integer()();
  IntColumn get pokemonId => integer()();
  BoolColumn get correct => boolean()();
  IntColumn get elapsedMs => integer()();
}

/// Logros desbloqueados (datos del usuario).
@DataClassName('AchievementRow')
class Achievements extends Table {
  TextColumn get achievementKey => text()();
  DateTimeColumn get unlockedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {achievementKey};
}

/// Preferencias persistentes (filtros, tema, idioma): datos del usuario.
@DataClassName('UserPreferenceRow')
class UserPreferences extends Table {
  TextColumn get prefKey => text()();
  TextColumn get prefValue => text()();

  @override
  Set<Column> get primaryKey => {prefKey};
}

/// Estado de sincronización por recurso (PS-09, PS-07). `cursor` es el offset
/// de la próxima página: permite reanudar tras una interrupción.
@DataClassName('SyncMetadataRow')
class SyncMetadataEntries extends Table {
  TextColumn get resourceKey => text()();
  TextColumn get status => text().withDefault(const Constant('idle'))();
  IntColumn get cursor => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastSuccessAt => dateTime().nullable()();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {resourceKey};
}

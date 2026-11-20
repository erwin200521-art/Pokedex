import '../../../../core/config/app_config.dart';

/// Consultas GraphQL de la funcionalidad Pokémon (PokeAPI v1beta2).
///
/// En v1beta2 se eliminó el prefijo `pokemon_v2_` de los tipos. Verifica los
/// nombres en https://graphql.pokeapi.co/v1beta2/console si la API cambia:
/// este archivo (y los DTOs que leen sus respuestas) es el ÚNICO lugar que
/// depende del esquema remoto.
abstract final class PokemonGraphQlQueries {
  static const String catalogPageOperation = 'CatalogPage';
  static const String detailOperation = 'PokemonDetail';
  static const String efficacyOperation = 'TypeEfficacy';

  /// Página del catálogo por offset/limit, ordenada por id (estable) y limitada
  /// a las formas por defecto (`id < 10000`). Incluye lo necesario para filtrar
  /// y ordenar sin conexión: generación y suma de estadísticas.
  static const String catalogPage = r'''
query CatalogPage($limit: Int!, $offset: Int!, $maxId: Int!) {
  pokemon(
    where: { id: { _lt: $maxId } }
    order_by: { id: asc }
    limit: $limit
    offset: $offset
  ) {
    id
    name
    height
    weight
    pokemonspecy {
      generation_id
    }
    pokemonstats {
      base_stat
    }
    pokemontypes(order_by: { slot: asc }) {
      slot
      type {
        id
        name
      }
    }
  }
}
''';

  /// Detalle de un Pokémon: estadísticas, habilidades, movimientos (solo los
  /// grupos de versiones de [AppConfig.moveVersionGroups]), especie con grupos
  /// huevo, cadena evolutiva y formas alternativas.
  static String get detail => '''
query PokemonDetail(\$id: Int!, \$languageId: Int!, \$versionGroups: [String!]!) {
  pokemon(where: { id: { _eq: \$id } }) {
    id
    name
    height
    weight
    pokemonstats {
      base_stat
      stat { name }
    }
    pokemonabilities(order_by: { slot: asc }) {
      slot
      is_hidden
      ability {
        id
        name
        abilityeffecttexts(where: { language_id: { _eq: \$languageId } }) {
          short_effect
        }
      }
    }
    pokemonmoves(where: { versiongroup: { name: { _in: \$versionGroups } } }) {
      level
      move { id name }
      movelearnmethod { name }
      versiongroup { name }
    }
    pokemonspecy {
      id
      generation_id
      pokemonegggroups { egggroup { name } }
      evolutionchain {
        id
        pokemonspecies(order_by: { id: asc }) {
          id
          name
          evolves_from_species_id
          pokemonevolutions {
            min_level
            min_happiness
            time_of_day
            evolutiontrigger { name }
          }
        }
      }
      pokemons(order_by: { id: asc }) {
        id
        name
        is_default
        pokemontypes(order_by: { slot: asc }) {
          slot
          type { id name }
        }
      }
    }
  }
}
''';

  /// Tabla completa de efectividades entre tipos (unas 300 filas).
  static const String typeEfficacy = r'''
query TypeEfficacy {
  typeefficacy {
    damage_type_id
    target_type_id
    damage_factor
  }
}
''';
}

import 'pokemon.dart';

/// Estadística base con nombre canónico de PokeAPI (`hp`, `attack`...).
class BaseStat {
  const BaseStat({required this.name, required this.value});

  final String name;
  final int value;
}

class PokemonAbility {
  const PokemonAbility({
    required this.name,
    required this.summary,
    required this.isHidden,
  });

  final String name;

  /// Efecto resumido (máximo 160 caracteres, RF-DET-03).
  final String summary;
  final bool isHidden;
}

/// Métodos de aprendizaje que ofrece el filtro de movimientos (RF-DET-05).
enum LearnMethod { levelUp, machine, tutor, egg }

class PokemonMove {
  const PokemonMove({
    required this.name,
    required this.method,
    required this.level,
    required this.versionGroup,
  });

  final String name;
  final LearnMethod method;

  /// Nivel de aprendizaje (0 si no aplica).
  final int level;
  final String versionGroup;
}

/// Forma o variante de la especie (Alola, Galar, Mega...) (RF-DET-08).
class PokemonForm {
  const PokemonForm({
    required this.id,
    required this.name,
    required this.isDefault,
    required this.types,
  });

  final int id;
  final String name;
  final bool isDefault;
  final List<String> types;
}

enum EvolutionKind { level, item, trade, friendship, time, other }

/// Disparador principal de una evolución (RF-DET-04).
class EvolutionRequirement {
  const EvolutionRequirement({
    required this.kind,
    this.level,
    this.timeOfDay = '',
  });

  final EvolutionKind kind;
  final int? level;
  final String timeOfDay;

  /// Deduce el tipo de disparador a partir de los datos de PokeAPI.
  factory EvolutionRequirement.from({
    required String trigger,
    int? minLevel,
    int? minHappiness,
    String timeOfDay = '',
  }) {
    if (trigger == 'trade') {
      return const EvolutionRequirement(kind: EvolutionKind.trade);
    }
    if (trigger == 'use-item') {
      return const EvolutionRequirement(kind: EvolutionKind.item);
    }
    if (minHappiness != null && minHappiness > 0) {
      return EvolutionRequirement(
        kind: EvolutionKind.friendship,
        timeOfDay: timeOfDay,
      );
    }
    if (timeOfDay.isNotEmpty) {
      return EvolutionRequirement(
        kind: EvolutionKind.time,
        timeOfDay: timeOfDay,
        level: minLevel,
      );
    }
    if (minLevel != null && minLevel > 0) {
      return EvolutionRequirement(kind: EvolutionKind.level, level: minLevel);
    }
    return const EvolutionRequirement(kind: EvolutionKind.other);
  }
}

/// Arista leída de la base local (de una especie a otra).
class EvolutionLink {
  const EvolutionLink({
    required this.fromId,
    required this.toId,
    required this.fromName,
    required this.toName,
    required this.requirement,
  });

  final int fromId;
  final int toId;
  final String fromName;
  final String toName;
  final EvolutionRequirement requirement;
}

/// Nodo del árbol evolutivo (soporta ramas, RF-DET-04).
class EvolutionNode {
  const EvolutionNode({
    required this.speciesId,
    required this.name,
    required this.children,
    this.requirement,
  });

  final int speciesId;
  final String name;

  /// Cómo se llega a este nodo desde su predecesor; `null` en la raíz.
  final EvolutionRequirement? requirement;
  final List<EvolutionNode> children;
}

/// Debilidades, resistencias e inmunidades (RF-DET-06).
class TypeMatchups {
  const TypeMatchups({
    this.x4 = const [],
    this.x2 = const [],
    this.half = const [],
    this.quarter = const [],
    this.immune = const [],
  });

  final List<String> x4;
  final List<String> x2;
  final List<String> half;
  final List<String> quarter;
  final List<String> immune;

  bool get isEmpty =>
      x4.isEmpty &&
      x2.isEmpty &&
      half.isEmpty &&
      quarter.isEmpty &&
      immune.isEmpty;
}

/// Detalle completo de un Pokémon, leído de la base local (OF-16).
class PokemonDetail {
  const PokemonDetail({
    required this.pokemon,
    required this.height,
    required this.weight,
    required this.eggGroups,
    required this.stats,
    required this.abilities,
    required this.moves,
    required this.evolutionTree,
    required this.matchups,
    required this.forms,
    required this.hasDetail,
  });

  final Pokemon pokemon;

  /// Decímetros y hectogramos (unidades de PokeAPI).
  final int height;
  final int weight;
  final List<String> eggGroups;
  final List<BaseStat> stats;
  final List<PokemonAbility> abilities;
  final List<PokemonMove> moves;

  /// `null` si la especie no evoluciona («No evoluciona»).
  final EvolutionNode? evolutionTree;
  final TypeMatchups matchups;
  final List<PokemonForm> forms;

  /// `false` mientras solo se dispone de los datos del catálogo (el detalle
  /// completo aún no se ha descargado).
  final bool hasDetail;

  int get statTotal => stats.fold<int>(0, (sum, s) => sum + s.value);
}

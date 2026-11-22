import '../../../../core/config/app_config.dart';
import '../../../../core/error/exceptions.dart';
import 'pokemon_dto.dart';

class StatDto {
  const StatDto(this.name, this.value);
  final String name;
  final int value;
}

class AbilityDto {
  const AbilityDto({
    required this.id,
    required this.name,
    required this.summary,
    required this.slot,
    required this.isHidden,
  });

  final int id;
  final String name;
  final String summary;
  final int slot;
  final bool isHidden;
}

class MoveDto {
  const MoveDto({
    required this.id,
    required this.name,
    required this.versionGroup,
    required this.learnMethod,
    required this.level,
  });

  final int id;
  final String name;
  final String versionGroup;
  final String learnMethod;
  final int level;
}

class EvolutionDto {
  const EvolutionDto({
    required this.fromId,
    required this.toId,
    required this.fromName,
    required this.toName,
    required this.trigger,
    this.minLevel,
    this.minHappiness,
    this.timeOfDay = '',
  });

  final int fromId;
  final int toId;
  final String fromName;
  final String toName;
  final String trigger;
  final int? minLevel;
  final int? minHappiness;
  final String timeOfDay;
}

class FormDto {
  const FormDto({
    required this.id,
    required this.name,
    required this.isDefault,
    required this.types,
  });

  final int id;
  final String name;
  final bool isDefault;
  final List<PokemonTypeDto> types;
}

/// Detalle completo de un Pokémon, validado estrictamente: si falta un campo
/// obligatorio se rechaza TODO el detalle y no se toca la base local.
class PokemonDetailDto {
  const PokemonDetailDto({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    required this.speciesId,
    required this.generation,
    required this.eggGroups,
    required this.chainId,
    required this.stats,
    required this.abilities,
    required this.moves,
    required this.evolutions,
    required this.forms,
  });

  final int id;
  final String name;
  final int height;
  final int weight;
  final int speciesId;
  final int generation;
  final List<String> eggGroups;

  /// 0 si la especie no pertenece a una cadena con datos.
  final int chainId;
  final List<StatDto> stats;
  final List<AbilityDto> abilities;
  final List<MoveDto> moves;
  final List<EvolutionDto> evolutions;
  final List<FormDto> forms;

  int get statTotal => stats.fold<int>(0, (s, e) => s + e.value);

  factory PokemonDetailDto.fromJson(Map<String, dynamic> json) {
    try {
      final species = Map<String, dynamic>.from(json['pokemonspecy'] as Map);

      final stats = [
        for (final raw in (json['pokemonstats'] as List? ?? const []))
          StatDto(
            (raw as Map)['stat']['name'] as String,
            raw['base_stat'] as int,
          ),
      ];

      final abilities = [
        for (final raw in (json['pokemonabilities'] as List? ?? const []))
          _ability(Map<String, dynamic>.from(raw as Map)),
      ];

      final moves = [
        for (final raw in (json['pokemonmoves'] as List? ?? const []))
          MoveDto(
            id: (raw as Map)['move']['id'] as int,
            name: raw['move']['name'] as String,
            versionGroup: raw['versiongroup']['name'] as String,
            learnMethod: raw['movelearnmethod']['name'] as String,
            level: (raw['level'] as int?) ?? 0,
          ),
      ];

      final eggGroups = [
        for (final raw in (species['pokemonegggroups'] as List? ?? const []))
          (raw as Map)['egggroup']['name'] as String,
      ];

      final chain = species['evolutionchain'];
      final evolutions = <EvolutionDto>[];
      var chainId = 0;
      if (chain is Map) {
        chainId = chain['id'] as int;
        final members = [
          for (final m in (chain['pokemonspecies'] as List? ?? const []))
            Map<String, dynamic>.from(m as Map),
        ];
        final nameById = {
          for (final m in members) m['id'] as int: m['name'] as String,
        };
        for (final m in members) {
          final fromId = m['evolves_from_species_id'] as int?;
          if (fromId == null) continue;
          final details = (m['pokemonevolutions'] as List? ?? const []);
          final first = details.isEmpty
              ? const <String, dynamic>{}
              : Map<String, dynamic>.from(details.first as Map);
          evolutions.add(
            EvolutionDto(
              fromId: fromId,
              toId: m['id'] as int,
              fromName: nameById[fromId] ?? '',
              toName: m['name'] as String,
              trigger:
                  (first['evolutiontrigger'] as Map?)?['name'] as String? ?? '',
              minLevel: first['min_level'] as int?,
              minHappiness: first['min_happiness'] as int?,
              timeOfDay: (first['time_of_day'] as String?) ?? '',
            ),
          );
        }
      }

      final forms = [
        for (final raw in (species['pokemons'] as List? ?? const []))
          FormDto(
            id: (raw as Map)['id'] as int,
            name: raw['name'] as String,
            isDefault: (raw['is_default'] as bool?) ?? false,
            types: [
              for (final t in (raw['pokemontypes'] as List? ?? const []))
                PokemonTypeDto.fromJson(Map<String, dynamic>.from(t as Map)),
            ],
          ),
      ];

      return PokemonDetailDto(
        id: json['id'] as int,
        name: json['name'] as String,
        height: (json['height'] as int?) ?? 0,
        weight: (json['weight'] as int?) ?? 0,
        speciesId: species['id'] as int,
        generation: (species['generation_id'] as int?) ?? 0,
        eggGroups: eggGroups,
        chainId: chainId,
        stats: stats,
        abilities: abilities,
        moves: moves,
        evolutions: evolutions,
        forms: forms,
      );
    } on Object catch (e) {
      throw InvalidResponseException('Detalle con estructura inválida: $e');
    }
  }

  static AbilityDto _ability(Map<String, dynamic> raw) {
    final ability = Map<String, dynamic>.from(raw['ability'] as Map);
    final texts = (ability['abilityeffecttexts'] as List?) ?? const [];
    var summary = texts.isEmpty
        ? ''
        : ((texts.first as Map)['short_effect'] as String? ?? '');
    summary = summary.replaceAll('\n', ' ').trim();
    if (summary.length > AppConfig.abilitySummaryMaxChars) {
      summary =
          '${summary.substring(0, AppConfig.abilitySummaryMaxChars - 1)}…';
    }
    return AbilityDto(
      id: ability['id'] as int,
      name: ability['name'] as String,
      summary: summary,
      slot: raw['slot'] as int,
      isHidden: (raw['is_hidden'] as bool?) ?? false,
    );
  }
}

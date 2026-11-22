import '../entities/pokemon_detail.dart';

/// Daño que un tipo atacante inflige a un tipo defensor, en porcentaje
/// (0, 50, 100 o 200) tal como lo publica PokeAPI.
class TypeEfficacy {
  const TypeEfficacy({
    required this.attackTypeId,
    required this.defenseTypeId,
    required this.damagePercent,
  });

  final int attackTypeId;
  final int defenseTypeId;
  final int damagePercent;
}

/// Calcula debilidades, resistencias e inmunidades de un Pokémon según sus
/// tipos (RF-DET-06): ×4, ×2, ×0.5, ×0.25 y ×0. Lógica pura, sin dependencias.
TypeMatchups computeMatchups({
  required List<int> defenderTypeIds,
  required List<TypeEfficacy> efficacies,
  required Map<int, String> typeNames,
}) {
  if (defenderTypeIds.isEmpty || efficacies.isEmpty) {
    return const TypeMatchups();
  }

  final multiplierByAttacker = <int, double>{};
  for (final e in efficacies) {
    if (!defenderTypeIds.contains(e.defenseTypeId)) {
      continue;
    }
    final current = multiplierByAttacker[e.attackTypeId] ?? 1.0;
    multiplierByAttacker[e.attackTypeId] = current * (e.damagePercent / 100);
  }

  final x4 = <String>[];
  final x2 = <String>[];
  final half = <String>[];
  final quarter = <String>[];
  final immune = <String>[];

  final attackers = multiplierByAttacker.keys.toList()..sort();
  for (final attackerId in attackers) {
    final name = typeNames[attackerId];
    if (name == null) continue;
    final m = multiplierByAttacker[attackerId]!;
    if (m == 0) {
      immune.add(name);
    } else if (m >= 4) {
      x4.add(name);
    } else if (m >= 2) {
      x2.add(name);
    } else if (m <= 0.25) {
      quarter.add(name);
    } else if (m <= 0.5) {
      half.add(name);
    }
  }
  return TypeMatchups(
    x4: x4,
    x2: x2,
    half: half,
    quarter: quarter,
    immune: immune,
  );
}

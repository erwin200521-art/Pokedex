import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex/features/pokemon/domain/entities/pokemon_detail.dart';
import 'package:pokedex/features/pokemon/domain/services/evolution_tree_builder.dart';
import 'package:pokedex/features/pokemon/domain/services/matchup_calculator.dart';

void main() {
  group('computeMatchups (RF-DET-06)', () {
    // 1 = grass, 2 = poison, 3 = fire, 4 = ground
    const names = {1: 'grass', 2: 'poison', 3: 'fire', 4: 'ground'};
    const table = [
      // fuego contra planta x2 y contra veneno x1
      TypeEfficacy(attackTypeId: 3, defenseTypeId: 1, damagePercent: 200),
      TypeEfficacy(attackTypeId: 3, defenseTypeId: 2, damagePercent: 100),
      // tierra contra planta x0.5 y contra veneno x2
      TypeEfficacy(attackTypeId: 4, defenseTypeId: 1, damagePercent: 50),
      TypeEfficacy(attackTypeId: 4, defenseTypeId: 2, damagePercent: 200),
      // planta contra planta x0.5 y contra veneno x0.5 → x0.25
      TypeEfficacy(attackTypeId: 1, defenseTypeId: 1, damagePercent: 50),
      TypeEfficacy(attackTypeId: 1, defenseTypeId: 2, damagePercent: 50),
    ];

    test('combina dos tipos: x2, x1 neutro, x0.25', () {
      final m = computeMatchups(
        defenderTypeIds: [1, 2],
        efficacies: table,
        typeNames: names,
      );
      expect(m.x2, ['fire']);
      expect(m.quarter, ['grass']);
      expect(m.half, isEmpty);
      expect(m.x4, isEmpty);
    });

    test('x4 cuando ambos tipos son débiles y ×0 es inmunidad', () {
      final m = computeMatchups(
        defenderTypeIds: [1, 2],
        efficacies: const [
          TypeEfficacy(attackTypeId: 3, defenseTypeId: 1, damagePercent: 200),
          TypeEfficacy(attackTypeId: 3, defenseTypeId: 2, damagePercent: 200),
          TypeEfficacy(attackTypeId: 4, defenseTypeId: 1, damagePercent: 0),
          TypeEfficacy(attackTypeId: 4, defenseTypeId: 2, damagePercent: 200),
        ],
        typeNames: names,
      );
      expect(m.x4, ['fire']);
      expect(m.immune, ['ground']);
    });

    test('sin tabla de efectividades devuelve vacío', () {
      final m = computeMatchups(
        defenderTypeIds: [1],
        efficacies: const [],
        typeNames: names,
      );
      expect(m.isEmpty, isTrue);
    });
  });

  group('buildEvolutionTree (RF-DET-04)', () {
    EvolutionLink link(int from, int to, {int? level}) => EvolutionLink(
          fromId: from,
          toId: to,
          fromName: 'p$from',
          toName: 'p$to',
          requirement: EvolutionRequirement.from(
            trigger: 'level-up',
            minLevel: level,
          ),
        );

    test('sin aristas la especie no evoluciona', () {
      expect(buildEvolutionTree(const []), isNull);
    });

    test('línea simple de tres etapas', () {
      final tree =
          buildEvolutionTree([link(1, 2, level: 16), link(2, 3, level: 32)])!;
      expect(tree.speciesId, 1);
      expect(tree.children.single.speciesId, 2);
      expect(tree.children.single.children.single.speciesId, 3);
      expect(tree.children.single.requirement!.kind, EvolutionKind.level);
      expect(tree.children.single.requirement!.level, 16);
    });

    test('ramas (Eevee): varios hijos de la raíz', () {
      final tree =
          buildEvolutionTree([link(133, 134), link(133, 135), link(133, 136)])!;
      expect(tree.children.map((c) => c.speciesId), [134, 135, 136]);
    });

    test('disparadores: intercambio, objeto y amistad', () {
      expect(
        EvolutionRequirement.from(trigger: 'trade').kind,
        EvolutionKind.trade,
      );
      expect(
        EvolutionRequirement.from(trigger: 'use-item').kind,
        EvolutionKind.item,
      );
      expect(
        EvolutionRequirement.from(trigger: 'level-up', minHappiness: 220).kind,
        EvolutionKind.friendship,
      );
      expect(
        EvolutionRequirement.from(trigger: 'level-up', timeOfDay: 'night').kind,
        EvolutionKind.time,
      );
    });
  });
}

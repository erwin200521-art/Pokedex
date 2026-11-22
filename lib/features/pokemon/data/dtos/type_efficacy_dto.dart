import '../../../../core/error/exceptions.dart';

/// Fila de efectividad entre tipos (porcentaje de daño: 0, 50, 100, 200).
class TypeEfficacyDto {
  const TypeEfficacyDto({
    required this.attackTypeId,
    required this.defenseTypeId,
    required this.damagePercent,
  });

  final int attackTypeId;
  final int defenseTypeId;
  final int damagePercent;

  factory TypeEfficacyDto.fromJson(Map<String, dynamic> json) {
    try {
      return TypeEfficacyDto(
        attackTypeId: json['damage_type_id'] as int,
        defenseTypeId: json['target_type_id'] as int,
        damagePercent: json['damage_factor'] as int,
      );
    } on Object catch (e) {
      throw InvalidResponseException('Efectividad inválida: $e');
    }
  }
}

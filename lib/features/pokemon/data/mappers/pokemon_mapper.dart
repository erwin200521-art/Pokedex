import 'package:drift/drift.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/database/app_database.dart';
import '../../domain/entities/pokemon.dart';
import '../datasources/pokemon_record.dart';
import '../dtos/pokemon_dto.dart';

/// Mapeadores DTO → fila Drift y fila Drift → entidad del dominio.
abstract final class PokemonMapper {
  /// Convierte el DTO del catálogo en companion de Drift. Solo se informan las
  /// columnas propias del catálogo: así el upsert NO pisa las columnas del
  /// detalle (`eggGroups`, `detailSyncedAt`).
  static PokemonsCompanion toCompanion(PokemonDto dto, DateTime now) {
    return PokemonsCompanion(
      id: Value(dto.id),
      name: Value(dto.name),
      // En PokeAPI el id de un Pokémon por defecto coincide con su número de
      // Pokédex nacional (las formas alternativas se filtran con id < 10000).
      nationalDexNumber: Value(dto.id),
      height: Value(dto.height),
      weight: Value(dto.weight),
      spriteUrl: Value(AppConfig.spriteUrl(dto.id)),
      artworkUrl: Value(AppConfig.artworkUrl(dto.id)),
      updatedAt: Value(now),
      speciesId: Value(dto.id),
      isDefault: const Value(true),
      generation: Value(dto.generation),
      baseStatTotal: Value(dto.baseStatTotal),
    );
  }

  static Pokemon toEntity(PokemonRecord record) {
    final row = record.row;
    return Pokemon(
      id: row.id,
      name: row.name,
      nationalDexNumber: row.nationalDexNumber,
      types: record.typeNames,
      spriteUrl: row.spriteUrl,
      artworkUrl: row.artworkUrl,
      generation: row.generation,
      baseStatTotal: row.baseStatTotal,
    );
  }
}

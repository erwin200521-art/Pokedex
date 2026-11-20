import '../../../../core/config/app_config.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/graphql_client.dart';
import '../dtos/pokemon_detail_dto.dart';
import '../dtos/pokemon_dto.dart';
import '../dtos/type_efficacy_dto.dart';
import 'pokemon_graphql_queries.dart';

/// Fuente de datos remota (abstracción sustituible en pruebas, RNF-MAN-03).
abstract interface class PokemonRemoteDataSource {
  /// Descarga una página del catálogo. Lanza [RemoteException] si falla.
  Future<List<PokemonDto>> fetchCatalogPage({
    required int offset,
    required int limit,
  });

  /// Descarga el detalle completo de un Pokémon.
  Future<PokemonDetailDto> fetchDetail(int pokemonId);

  /// Descarga la tabla completa de efectividades de tipos.
  Future<List<TypeEfficacyDto>> fetchTypeEfficacies();
}

class GraphQlPokemonRemoteDataSource implements PokemonRemoteDataSource {
  GraphQlPokemonRemoteDataSource(this._client);

  final GraphQlClient _client;

  @override
  Future<List<PokemonDto>> fetchCatalogPage({
    required int offset,
    required int limit,
  }) async {
    final data = await _client.query(
      PokemonGraphQlQueries.catalogPage,
      operationName: PokemonGraphQlQueries.catalogPageOperation,
      variables: {
        'limit': limit,
        'offset': offset,
        'maxId': AppConfig.firstAlternateFormId,
      },
    );
    final raw = _list(data, 'pokemon');
    return _parse(
      raw,
      (m) => PokemonDto.fromJson(m),
      'Lista de Pokémon inválida',
    );
  }

  @override
  Future<PokemonDetailDto> fetchDetail(int pokemonId) async {
    final data = await _client.query(
      PokemonGraphQlQueries.detail,
      operationName: PokemonGraphQlQueries.detailOperation,
      variables: {
        'id': pokemonId,
        'languageId': AppConfig.abilityLanguageId,
        'versionGroups': AppConfig.moveVersionGroups,
      },
    );
    final raw = _list(data, 'pokemon');
    if (raw.isEmpty) {
      throw InvalidResponseException('No existe el Pokémon $pokemonId');
    }
    return PokemonDetailDto.fromJson(
        Map<String, dynamic>.from(raw.first as Map));
  }

  @override
  Future<List<TypeEfficacyDto>> fetchTypeEfficacies() async {
    final data = await _client.query(
      PokemonGraphQlQueries.typeEfficacy,
      operationName: PokemonGraphQlQueries.efficacyOperation,
    );
    final raw = _list(data, 'typeefficacy');
    final result = _parse(
      raw,
      (m) => TypeEfficacyDto.fromJson(m),
      'Efectividades inválidas',
    );
    if (result.isEmpty) {
      throw const InvalidResponseException(
          'La tabla de efectividades llegó vacía');
    }
    return result;
  }

  List<dynamic> _list(Map<String, dynamic> data, String field) {
    final raw = data[field];
    if (raw is! List) {
      throw InvalidResponseException('Falta la lista "$field"');
    }
    return raw;
  }

  List<T> _parse<T>(
    List<dynamic> raw,
    T Function(Map<String, dynamic>) parse,
    String message,
  ) {
    try {
      return [
        for (final item in raw) parse(Map<String, dynamic>.from(item as Map)),
      ];
    } on RemoteException {
      rethrow;
    } on Object catch (e) {
      throw InvalidResponseException('$message: $e');
    }
  }
}

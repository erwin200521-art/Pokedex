import 'dart:async';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/error/failure_mapper.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/connectivity_monitor.dart';
import '../../../../core/preferences/preferences_store.dart';
import '../../../../core/sync/retry_policy.dart';
import '../../../../core/sync/sync_coordinator.dart';
import '../../../../core/sync/sync_state.dart';
import '../../domain/entities/catalog_filter.dart';
import '../../domain/entities/catalog_progress.dart';
import '../../domain/entities/pokemon.dart';
import '../../domain/entities/pokemon_detail.dart';
import '../../domain/repositories/pokemon_repository.dart';
import '../datasources/pokemon_local_data_source.dart';
import '../datasources/pokemon_remote_data_source.dart';
import '../mappers/pokemon_mapper.dart';

/// Implementación del repositorio (OF-18).
///
/// * Lectura: SIEMPRE desde la base local (P-01, OF-16, OF-17).
/// * Actualización del catálogo: delega en el [SyncCoordinator].
/// * Detalle: lectura local inmediata; al abrirlo se intenta refrescar con la
///   versión remota (Online-Preferred) y se sobrescribe en una transacción.
/// * Traduce errores de infraestructura a [Failure] del dominio (RNF-CAL-03).
class PokemonRepositoryImpl implements PokemonRepository {
  PokemonRepositoryImpl({
    required PokemonLocalDataSource local,
    required PokemonRemoteDataSource remote,
    required SyncCoordinator coordinator,
    required PreferencesStore preferences,
    required ServiceAvailability Function() availability,
    RetryPolicy retryPolicy = const RetryPolicy(),
  })  : _local = local,
        _remote = remote,
        _coordinator = coordinator,
        _preferences = preferences,
        _availability = availability,
        _retry = retryPolicy;

  static const _kType = 'catalog.filter.type';
  static const _kGeneration = 'catalog.filter.generation';
  static const _kSort = 'catalog.filter.sort';
  static const _kDescending = 'catalog.filter.descending';

  final PokemonLocalDataSource _local;
  final PokemonRemoteDataSource _remote;
  final SyncCoordinator _coordinator;
  final PreferencesStore _preferences;
  final ServiceAvailability Function() _availability;
  final RetryPolicy _retry;

  @override
  Stream<List<Pokemon>> watchCatalog(CatalogFilter filter) {
    return _local
        .watchCatalog(filter)
        .map(
          (records) =>
              records.map(PokemonMapper.toEntity).toList(growable: false),
        )
        .transform(_failureMapper<List<Pokemon>>());
  }

  @override
  Stream<List<String>> watchTypes() =>
      _local.watchTypeNames().transform(_failureMapper<List<String>>());

  @override
  Stream<CatalogProgress> watchCatalogProgress() =>
      _local.watchProgress().transform(_failureMapper<CatalogProgress>());

  @override
  Stream<PokemonDetail?> watchDetail(int pokemonId) =>
      _local.watchDetail(pokemonId).transform(_failureMapper<PokemonDetail?>());

  @override
  Future<Result<void>> refreshCatalog() async {
    final outcome = await _coordinator.syncAll(
      force: true,
      reason: 'actualización manual',
      resetBackoff: true,
    );
    return switch (outcome) {
      SyncCompleted() => const Ok<void>(null),
      SyncSkipped(:final availability) => Err<void>(
          availability == ServiceAvailability.offline
              ? const OfflineFailure()
              : const ServiceUnavailableFailure(),
        ),
      SyncFailed(:final failure) => Err<void>(failure),
    };
  }

  @override
  Future<Result<void>> refreshDetail(int pokemonId) async {
    switch (_availability()) {
      case ServiceAvailability.offline:
        return const Err<void>(OfflineFailure());
      case ServiceAvailability.serviceUnavailable:
        return const Err<void>(ServiceUnavailableFailure());
      case ServiceAvailability.online:
      case ServiceAvailability.verifying:
        break;
    }
    try {
      final dto = await _retry.run(
        () => _remote.fetchDetail(pokemonId),
        isRetryable: (e) => e is RemoteException && e.isRetryable,
      );
      await _local.saveDetail(dto);
      return const Ok<void>(null);
    } on Object catch (error) {
      return Err<void>(mapToFailure(error));
    }
  }

  @override
  Future<CatalogFilter> loadSavedFilter() async {
    try {
      final type = await _preferences.read(_kType);
      final generation =
          int.tryParse(await _preferences.read(_kGeneration) ?? '');
      final sortName = await _preferences.read(_kSort);
      final sort = PokemonSort.values.firstWhere(
        (s) => s.name == sortName,
        orElse: () => PokemonSort.number,
      );
      return CatalogFilter(
        typeName: (type == null || type.isEmpty) ? null : type,
        generation: generation,
        sort: sort,
        descending: (await _preferences.read(_kDescending)) == 'true',
      );
    } on Object {
      return const CatalogFilter();
    }
  }

  @override
  Future<void> saveFilter(CatalogFilter filter) async {
    try {
      await _preferences.write(_kType, filter.typeName ?? '');
      await _preferences.write(
          _kGeneration, filter.generation?.toString() ?? '');
      await _preferences.write(_kSort, filter.sort.name);
      await _preferences.write(_kDescending, filter.descending.toString());
    } on Object {
      // Guardar preferencias es de mejor esfuerzo: no debe romper la UI.
    }
  }

  StreamTransformer<T, T> _failureMapper<T>() =>
      StreamTransformer<T, T>.fromHandlers(
        handleError: (error, stack, sink) =>
            sink.addError(mapToFailure(error), stack),
      );
}

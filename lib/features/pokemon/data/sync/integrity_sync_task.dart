import '../../../../core/config/app_config.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/sync/retry_policy.dart';
import '../../../../core/sync/sync_metadata.dart';
import '../../../../core/sync/sync_task.dart';
import '../../../../core/utils/app_log.dart';
import '../datasources/pokemon_local_data_source.dart';
import '../datasources/pokemon_remote_data_source.dart';

/// Verificación de integridad del catálogo (OF-19, OF-20, PS-12, PA-16).
///
/// Con conexión, vuelve a leer el catálogo remoto en páginas grandes y
/// RESTAURA cualquier fila local que difiera (nombre, tipos, generación o
/// estadísticas). Así, si los datos locales se alteran, la próxima
/// sincronización vuelve a dejarlos como el servidor. Es independiente de la
/// vigencia de 6 h del catálogo: corre como máximo cada
/// [AppConfig.integrityMinInterval] (al abrir la app o recuperar conexión).
///
/// Los datos del usuario (favoritos, trivia, preferencias) viven en otras
/// tablas y NO se tocan (PS-11).
class IntegritySyncTask implements SyncTask {
  IntegritySyncTask({
    required PokemonRemoteDataSource remote,
    required PokemonLocalDataSource local,
    required SyncMetadataStore metadataStore,
    int pageSize = AppConfig.integrityPageSize,
    Duration minInterval = AppConfig.integrityMinInterval,
    RetryPolicy retryPolicy = const RetryPolicy(),
    DateTime Function()? clock,
  })  : _remote = remote,
        _local = local,
        _store = metadataStore,
        _pageSize = pageSize,
        _minInterval = minInterval,
        _retry = retryPolicy,
        _clock = clock ?? DateTime.now;

  static const String key = 'integrity';

  final PokemonRemoteDataSource _remote;
  final PokemonLocalDataSource _local;
  final SyncMetadataStore _store;
  final int _pageSize;
  final Duration _minInterval;
  final RetryPolicy _retry;
  final DateTime Function() _clock;

  @override
  String get resourceKey => key;

  /// Solo tiene sentido verificar si ya hay catálogo local y pasó el intervalo
  /// mínimo desde la última verificación.
  @override
  Future<bool> needsSync() async {
    final catalog = await _store.read('catalog');
    if (catalog == null || catalog.status != SyncStatus.completed) return false;
    final meta = await _store.read(key);
    final last = meta?.lastSuccessAt;
    if (last == null) return true;
    return _clock().difference(last) >= _minInterval;
  }

  @override
  Future<void> run() async {
    try {
      await _store.markInProgress(key, cursor: 0);
      var offset = 0;
      var corrected = 0;
      while (true) {
        final requestOffset = offset;
        final page = await _retry.run(
          () =>
              _remote.fetchCatalogPage(offset: requestOffset, limit: _pageSize),
          isRetryable: (e) => e is RemoteException && e.isRetryable,
          onRetry: (attempt, delay, error) => appLog(
            'Integrity',
            'reintento $attempt de offset=$requestOffset por: $error',
          ),
        );
        if (page.isEmpty) break;
        corrected += await _local.restoreSnapshot(page);
        if (page.length < _pageSize) break;
        offset += page.length;
      }
      await _store.markCompleted(key, _clock());
      appLog(
        'Integrity',
        corrected == 0
            ? 'catálogo íntegro: nada que restaurar'
            : 'catálogo restaurado: $corrected Pokémon corregidos',
      );
    } catch (error) {
      try {
        await _store.markFailed(key, error.toString());
      } catch (_) {}
      rethrow;
    }
  }
}

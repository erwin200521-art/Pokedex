import '../../../../core/config/app_config.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/sync/retry_policy.dart';
import '../../../../core/sync/sync_metadata.dart';
import '../../../../core/sync/sync_task.dart';
import '../../../../core/utils/app_log.dart';
import '../datasources/pokemon_local_data_source.dart';
import '../datasources/pokemon_remote_data_source.dart';

/// Descarga la tabla de efectividades entre tipos (debilidades y
/// resistencias, RF-DET-06). Cambia muy rara vez: se refresca cada
/// [AppConfig.typeEfficacyStaleAfter] o si la tabla local está vacía.
class TypeEfficacySyncTask implements SyncTask {
  TypeEfficacySyncTask({
    required PokemonRemoteDataSource remote,
    required PokemonLocalDataSource local,
    required SyncMetadataStore metadataStore,
    Duration staleAfter = AppConfig.typeEfficacyStaleAfter,
    RetryPolicy retryPolicy = const RetryPolicy(),
    DateTime Function()? clock,
  })  : _remote = remote,
        _local = local,
        _store = metadataStore,
        _staleAfter = staleAfter,
        _retry = retryPolicy,
        _clock = clock ?? DateTime.now;

  static const String key = 'type_efficacy';

  final PokemonRemoteDataSource _remote;
  final PokemonLocalDataSource _local;
  final SyncMetadataStore _store;
  final Duration _staleAfter;
  final RetryPolicy _retry;
  final DateTime Function() _clock;

  @override
  String get resourceKey => key;

  @override
  Future<bool> needsSync() async {
    if (await _local.countEfficacies() == 0) return true;
    final meta = await _store.read(key);
    final last = meta?.lastSuccessAt;
    if (meta == null || meta.status != SyncStatus.completed || last == null) {
      return true;
    }
    return _clock().difference(last) >= _staleAfter;
  }

  @override
  Future<void> run() async {
    try {
      await _store.markInProgress(key, cursor: 0);
      final rows = await _retry.run(
        _remote.fetchTypeEfficacies,
        isRetryable: (e) => e is RemoteException && e.isRetryable,
      );
      await _local.replaceEfficacies(rows);
      await _store.markCompleted(key, _clock());
      appLog('Efficacy', '${rows.length} efectividades guardadas');
    } catch (error) {
      try {
        await _store.markFailed(key, error.toString());
      } catch (_) {}
      rethrow;
    }
  }
}

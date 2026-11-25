import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/debug/database_inspector.dart';
import '../../../core/providers.dart';

/// Herramientas para la defensa y las pruebas de aceptación:
///
/// * Conteo de filas por tabla (PA-13: sin duplicados tras repetir la sync).
/// * Estado de la sincronización por recurso (PS-09).
/// * Simulación de API caída con red activa (PA-08).
/// * Alteración controlada del catálogo local y re-sincronización (PA-16).
class DebugToolsPage extends ConsumerStatefulWidget {
  const DebugToolsPage({super.key});

  @override
  ConsumerState<DebugToolsPage> createState() => _DebugToolsPageState();
}

class _DebugToolsPageState extends ConsumerState<DebugToolsPage> {
  List<TableCount> _counts = const [];
  List<String> _metadata = const [];
  String? _message;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final inspector = ref.read(databaseInspectorProvider);
    final counts = await inspector.countRows();
    final metadata = await inspector.describeSyncMetadata();
    if (!mounted) return;
    setState(() {
      _counts = counts;
      _metadata = metadata;
    });
  }

  Future<void> _tamper() async {
    final description =
        await ref.read(databaseInspectorProvider).tamperCatalog();
    if (!mounted) return;
    setState(() => _message = description);
    await _load();
  }

  Future<void> _syncNow() async {
    setState(() => _message = 'Sincronizando…');
    final outcome = await ref.read(syncCoordinatorProvider).syncAll(
          force: true,
          reason: 'herramientas de depuración',
          resetBackoff: true,
        );
    if (!mounted) return;
    setState(() => _message = 'Resultado: ${outcome.runtimeType}');
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final simulation = ref.watch(apiSimulationProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Herramientas de depuración'),
        actions: [
          IconButton(
            tooltip: 'Actualizar',
            icon: const Icon(Icons.refresh),
            onPressed: _load,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ValueListenableBuilder<bool>(
            valueListenable: simulation,
            builder: (context, down, _) => SwitchListTile(
              title: const Text('Simular API caída (PA-08)'),
              subtitle: const Text('La red sigue activa; el servicio "falla".'),
              value: down,
              onChanged: (value) {
                simulation.value = value;
                unawaited(ref.read(connectivityMonitorProvider).check());
              },
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: _syncNow,
                icon: const Icon(Icons.sync),
                label: const Text('Sincronizar ahora'),
              ),
              OutlinedButton.icon(
                onPressed: _tamper,
                icon: const Icon(Icons.edit_off_outlined),
                label: const Text('Alterar catálogo local (PA-16)'),
              ),
            ],
          ),
          if (_message != null) ...[
            const SizedBox(height: 12),
            Text(_message!, style: theme.textTheme.bodyMedium),
          ],
          const SizedBox(height: 24),
          Text('Filas por tabla (PA-13)', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final c in _counts)
            ListTile(
              dense: true,
              title: Text(c.table),
              trailing: Text('${c.rows}'),
            ),
          const SizedBox(height: 24),
          Text('Metadatos de sincronización',
              style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final line in _metadata)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Text(line, style: theme.textTheme.bodySmall),
            ),
        ],
      ),
    );
  }
}

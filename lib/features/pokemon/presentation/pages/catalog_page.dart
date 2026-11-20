import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/result.dart';
import '../../../../core/l10n/app_strings.dart';
import '../../../../core/providers.dart';
import '../../pokemon_providers.dart';
import '../state/catalog_providers.dart';
import '../state/catalog_ui_state.dart';
import '../widgets/catalog_state_views.dart';
import '../widgets/failure_message.dart';
import '../widgets/catalog_filter_sheet.dart';
import '../widgets/pokemon_list_view.dart';

/// Pantalla del catálogo (RF-CAT-01, RF-CAT-03, RF-CAT-04, RF-FIL). Solo
/// observa el estado derivado de la base local; no conoce GraphQL ni Drift
/// (§8.1).
class CatalogPage extends ConsumerStatefulWidget {
  const CatalogPage({super.key});

  @override
  ConsumerState<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends ConsumerState<CatalogPage> {
  static const _debounce = Duration(milliseconds: 400);

  final _controller = TextEditingController();
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  /// Búsqueda con retardo de 400 ms: no consulta la base en cada tecla.
  void _onChanged(String text) {
    setState(() {}); // actualiza el botón de borrar
    _timer?.cancel();
    _timer = Timer(_debounce, () {
      ref.read(catalogFilterProvider.notifier).setQuery(text);
    });
  }

  void _clear() {
    _timer?.cancel();
    _controller.clear();
    setState(() {});
    ref.read(catalogFilterProvider.notifier).setQuery('');
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(catalogUiStateProvider);
    final filter = ref.watch(catalogFilterProvider);
    final progress = ref.watch(catalogProgressProvider).valueOrNull;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appTitle),
        actions: const [_DebugMenu()],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onChanged: _onChanged,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: AppStrings.searchHint,
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _controller.text.isEmpty
                          ? null
                          : IconButton(
                              tooltip: AppStrings.clearSearch,
                              icon: const Icon(Icons.close),
                              onPressed: _clear,
                            ),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(28)),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Badge(
                  isLabelVisible: filter.activeCount > 0,
                  label: Text('${filter.activeCount}'),
                  child: IconButton.filledTonal(
                    tooltip: AppStrings.filters,
                    icon: const Icon(Icons.tune),
                    onPressed: () => showCatalogFilterSheet(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          if (progress != null && progress.isPartial)
            MaterialBanner(
              content: Text(AppStrings.partialCatalog(progress.downloaded)),
              leading: const Icon(Icons.info_outline),
              actions: const [SizedBox.shrink()],
            ),
          Expanded(
            child: switch (state) {
              CatalogLoading(:final downloading) =>
                CatalogLoadingView(downloading: downloading),
              CatalogLoaded(:final pokemon) => RefreshIndicator(
                  onRefresh: () => _refresh(context, ref),
                  child: PokemonListView(pokemon: pokemon),
                ),
              CatalogEmpty(:final reason) => CatalogEmptyView(
                  reason: reason,
                  onRetry: () => unawaited(_refresh(context, ref)),
                ),
              CatalogError(:final failure) => CatalogErrorView(
                  failure: failure,
                  onRetry: () => unawaited(_refresh(context, ref)),
                ),
            },
          ),
        ],
      ),
    );
  }

  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await ref.read(refreshCatalogProvider)();
    if (result case Err<void>(:final failure)) {
      messenger.showSnackBar(SnackBar(content: Text(failureMessage(failure))));
    }
  }
}

/// Menú de depuración: sincronización manual (PS-04) y simulación de caída de
/// la API con red activa (PA-08).
class _DebugMenu extends ConsumerWidget {
  const _DebugMenu();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final simulation = ref.watch(apiSimulationProvider);
    return ValueListenableBuilder<bool>(
      valueListenable: simulation,
      builder: (context, apiDown, _) => PopupMenuButton<String>(
        tooltip: 'Menú de depuración',
        onSelected: (value) {
          switch (value) {
            case 'sync':
              unawaited(
                ref.read(syncCoordinatorProvider).syncAll(
                      force: true,
                      reason: 'menú',
                      resetBackoff: true,
                    ),
              );
            case 'simulate':
              simulation.value = !simulation.value;
              // Re-evalúa la disponibilidad real al instante; al volver a
              // estar online el coordinador sincroniza por sí solo.
              unawaited(ref.read(connectivityMonitorProvider).check());
          }
        },
        itemBuilder: (context) => [
          const PopupMenuItem<String>(
            value: 'sync',
            child: Text(AppStrings.syncNow),
          ),
          CheckedPopupMenuItem<String>(
            value: 'simulate',
            checked: apiDown,
            child: const Text(AppStrings.simulateApiDown),
          ),
        ],
      ),
    );
  }
}

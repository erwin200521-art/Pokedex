import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Pestañas principales de la aplicación. Vive en `core` para que cualquier
/// pantalla pueda pedir un cambio de pestaña sin depender de otra funcionalidad
/// (por ejemplo, el estado vacío de favoritos que lleva al catálogo).
enum HomeTab { catalog, favorites, trivia, settings }

final homeTabProvider =
    NotifierProvider<HomeTabNotifier, HomeTab>(HomeTabNotifier.new);

class HomeTabNotifier extends Notifier<HomeTab> {
  @override
  HomeTab build() => HomeTab.catalog;

  void select(HomeTab tab) => state = tab;
}

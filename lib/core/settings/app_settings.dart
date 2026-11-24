import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';

/// Ajustes persistentes del usuario (tema e idioma), guardados en la tabla
/// `user_preferences` y restaurados al abrir la app (RF-COM-06, RF-TRV-06).

const _kTheme = 'settings.theme';
const _kLanguage = 'settings.language';

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    ref.read(preferencesStoreProvider).read(_kTheme).then((value) {
      final saved = ThemeMode.values.where((m) => m.name == value);
      if (saved.isNotEmpty) state = saved.first;
    });
    return ThemeMode.system;
  }

  Future<void> set(ThemeMode mode) async {
    state = mode;
    await ref.read(preferencesStoreProvider).write(_kTheme, mode.name);
  }
}

/// Idiomas soportados por la trivia.
enum AppLanguage { es, en }

final languageProvider =
    NotifierProvider<LanguageNotifier, AppLanguage>(LanguageNotifier.new);

class LanguageNotifier extends Notifier<AppLanguage> {
  @override
  AppLanguage build() {
    ref.read(preferencesStoreProvider).read(_kLanguage).then((value) {
      final saved = AppLanguage.values.where((l) => l.name == value);
      if (saved.isNotEmpty) state = saved.first;
    });
    return AppLanguage.es;
  }

  Future<void> set(AppLanguage language) async {
    state = language;
    await ref.read(preferencesStoreProvider).write(_kLanguage, language.name);
  }
}

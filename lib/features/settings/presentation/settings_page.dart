import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/settings/app_settings.dart';
import 'debug_tools_page.dart';

/// Ajustes: tema claro/oscuro (RF-COM-06), idioma de la trivia (RF-TRV-06) y
/// acceso a las herramientas de depuración.
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    final language = ref.watch(languageProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.settings)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(AppStrings.theme, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(
                value: ThemeMode.system,
                icon: Icon(Icons.brightness_auto),
                label: Text(AppStrings.themeSystem),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                icon: Icon(Icons.light_mode),
                label: Text(AppStrings.themeLight),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                icon: Icon(Icons.dark_mode),
                label: Text(AppStrings.themeDark),
              ),
            ],
            selected: {mode},
            onSelectionChanged: (v) =>
                ref.read(themeModeProvider.notifier).set(v.first),
          ),
          const SizedBox(height: 24),
          Text(AppStrings.language, style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          const Text(AppStrings.languageHint),
          const SizedBox(height: 8),
          SegmentedButton<AppLanguage>(
            segments: const [
              ButtonSegment(value: AppLanguage.es, label: Text('Español')),
              ButtonSegment(value: AppLanguage.en, label: Text('English')),
            ],
            selected: {language},
            onSelectionChanged: (v) =>
                ref.read(languageProvider.notifier).set(v.first),
          ),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.bug_report_outlined),
              title: const Text(AppStrings.debugTools),
              subtitle: const Text(AppStrings.debugToolsHint),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const DebugToolsPage()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

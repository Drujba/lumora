import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/app_language.dart';
import 'settings_providers.dart';

/// Drives `MaterialApp.router`'s `locale`. `null` means "let Flutter
/// resolve the device locale against `supportedLocales`", matching
/// [AppLanguage.system].
class LocaleController extends Notifier<Locale?> {
  @override
  Locale? build() {
    return ref.watch(settingsRepositoryProvider).getLanguage().locale;
  }

  Future<void> setLanguage(AppLanguage language) async {
    await ref.read(settingsRepositoryProvider).setLanguage(language);
    state = language.locale;
  }
}

final localeControllerProvider = NotifierProvider<LocaleController, Locale?>(
  LocaleController.new,
);

/// The current [AppLanguage] selection (for UI display), derived from
/// [localeControllerProvider] rather than stored separately.
final currentAppLanguageProvider = Provider<AppLanguage>((ref) {
  final locale = ref.watch(localeControllerProvider);
  return AppLanguage.values.firstWhere(
    (language) => language.locale == locale,
    orElse: () => AppLanguage.system,
  );
});

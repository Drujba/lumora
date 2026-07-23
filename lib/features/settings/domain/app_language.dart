import 'package:flutter/material.dart';

/// The app's UI and story-generation language.
///
/// [system] follows the device locale (falling back to English for any
/// locale other than Russian, since those are the only two supported).
enum AppLanguage {
  system(null, 'System Default'),
  english(Locale('en'), 'English'),
  russian(Locale('ru'), 'Русский');

  const AppLanguage(this.locale, this.nativeName);

  /// `null` for [system], meaning "let Flutter resolve the device locale".
  final Locale? locale;

  /// Each language's name in its own script — conventionally not
  /// translated, unlike [AppLanguage.system]'s label (see
  /// `settingsLanguageSystemDefault` in the ARB files).
  final String nativeName;
}

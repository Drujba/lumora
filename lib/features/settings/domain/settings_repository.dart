import 'app_language.dart';

abstract interface class SettingsRepository {
  /// Reads synchronously since the underlying store is already resolved
  /// by the time providers are built (see `main.dart`).
  AppLanguage getLanguage();

  Future<void> setLanguage(AppLanguage language);
}

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/app_language.dart';
import '../domain/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl(this._preferences);

  final SharedPreferences _preferences;

  static const _languageKey = 'app_language';

  @override
  AppLanguage getLanguage() {
    final stored = _preferences.getString(_languageKey);
    return AppLanguage.values.firstWhere(
      (language) => language.name == stored,
      orElse: () => AppLanguage.system,
    );
  }

  @override
  Future<void> setLanguage(AppLanguage language) {
    return _preferences.setString(_languageKey, language.name);
  }
}

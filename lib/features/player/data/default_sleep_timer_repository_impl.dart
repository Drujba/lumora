import 'package:shared_preferences/shared_preferences.dart';

import '../domain/default_sleep_timer_repository.dart';
import '../domain/sleep_timer_option.dart';

class DefaultSleepTimerRepositoryImpl implements DefaultSleepTimerRepository {
  const DefaultSleepTimerRepositoryImpl(this._preferences);

  final SharedPreferences _preferences;

  static const _key = 'default_sleep_timer_option';

  @override
  SleepTimerOption get() {
    final stored = _preferences.getString(_key);
    return SleepTimerOption.values.firstWhere(
      (option) => option.name == stored,
      orElse: () => SleepTimerOption.off,
    );
  }

  @override
  Future<void> set(SleepTimerOption option) {
    return _preferences.setString(_key, option.name);
  }
}

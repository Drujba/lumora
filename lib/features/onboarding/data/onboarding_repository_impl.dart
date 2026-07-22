import 'package:shared_preferences/shared_preferences.dart';

import '../domain/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  const OnboardingRepositoryImpl(this._preferences);

  final SharedPreferences _preferences;

  static const _hasCompletedOnboardingKey = 'has_completed_onboarding';

  @override
  Future<bool> hasCompletedOnboarding() async {
    return _preferences.getBool(_hasCompletedOnboardingKey) ?? false;
  }

  @override
  Future<void> completeOnboarding() async {
    await _preferences.setBool(_hasCompletedOnboardingKey, true);
  }
}

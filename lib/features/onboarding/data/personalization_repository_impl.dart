import 'package:shared_preferences/shared_preferences.dart';

import '../domain/onboarding_intent.dart';
import '../domain/personalization_profile.dart';
import '../domain/personalization_repository.dart';

class PersonalizationRepositoryImpl implements PersonalizationRepository {
  const PersonalizationRepositoryImpl(this._preferences);

  final SharedPreferences _preferences;

  static const _intentKey = 'personalization_intent';
  static const _interestsKey = 'personalization_interests';
  static const _narratorKey = 'personalization_narrator_voice_id';
  static const _bedtimeKey = 'personalization_bedtime_minutes';

  @override
  PersonalizationProfile? get() {
    final narratorVoiceId = _preferences.getString(_narratorKey);
    if (narratorVoiceId == null) return null;

    final intentName = _preferences.getString(_intentKey);
    final intent = OnboardingIntent.values.firstWhere(
      (value) => value.name == intentName,
      orElse: () => OnboardingIntent.mix,
    );

    return PersonalizationProfile(
      intent: intent,
      interests: _preferences.getStringList(_interestsKey) ?? const [],
      narratorVoiceId: narratorVoiceId,
      bedtimeMinutesSinceMidnight: _preferences.getInt(_bedtimeKey),
    );
  }

  @override
  Future<void> save(PersonalizationProfile profile) async {
    await _preferences.setString(_intentKey, profile.intent.name);
    await _preferences.setStringList(_interestsKey, profile.interests);
    await _preferences.setString(_narratorKey, profile.narratorVoiceId);
    final bedtime = profile.bedtimeMinutesSinceMidnight;
    if (bedtime != null) {
      await _preferences.setInt(_bedtimeKey, bedtime);
    }
  }
}

import 'onboarding_intent.dart';

/// What onboarding collects about the user. Local-only for now (see
/// [PersonalizationRepository]) — syncing this to a backend profile is
/// future work once there's a recommendation service to feed it.
class PersonalizationProfile {
  const PersonalizationProfile({
    required this.intent,
    required this.interests,
    required this.narratorVoiceId,
    this.bedtimeMinutesSinceMidnight,
  });

  final OnboardingIntent intent;
  final List<String> interests;
  final String narratorVoiceId;

  /// e.g. 22:30 → 1350. `null` if the user skipped this step.
  final int? bedtimeMinutesSinceMidnight;

  static const empty = PersonalizationProfile(
    intent: OnboardingIntent.mix,
    interests: [],
    narratorVoiceId: '',
  );
}

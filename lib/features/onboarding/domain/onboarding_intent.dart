import '../../../l10n/generated/app_localizations.dart';

/// Why the user opened the app — sets initial pillar-weighting for
/// recommendations before any listening history exists.
enum OnboardingIntent {
  troubleSleeping,
  relax,
  learn,
  news,
  mix;

  String label(AppLocalizations l10n) => switch (this) {
    OnboardingIntent.troubleSleeping => l10n.onboardingIntentTroubleSleeping,
    OnboardingIntent.relax => l10n.onboardingIntentRelax,
    OnboardingIntent.learn => l10n.onboardingIntentLearn,
    OnboardingIntent.news => l10n.onboardingIntentNews,
    OnboardingIntent.mix => l10n.onboardingIntentMix,
  };
}

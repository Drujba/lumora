import '../../../l10n/generated/app_localizations.dart';

/// Stable English values for the story-generation form. These shape the
/// OpenAI prompt directly (unlike background sound/voice, which only
/// matter once audio generation exists, so they're deferred to that
/// feature) — the prompt itself is always written in English regardless
/// of the app's display language, so these values never change. Only the
/// *displayed* chip label is localized, via the `*Label` functions below.
const List<String> storyMoods = [
  'Calm',
  'Adventurous',
  'Whimsical',
  'Uplifting',
];

const List<String> storyThemes = [
  'Enchanted Forest',
  'Ocean Voyage',
  'Outer Space',
  'Cozy Cottage',
  'Mountain Journey',
];

const List<String> storyNarrators = [
  'Gentle Guide',
  'Wise Old Owl',
  'Your Own Adventure',
];

const List<String> storyAgeRanges = [
  'Toddler (2-4)',
  'Young Child (5-7)',
  'Older Child (8-11)',
  'Teen & Adult',
];

const List<int> storyLengths = [5, 10, 15, 20];

String moodLabel(AppLocalizations l10n, String mood) => switch (mood) {
  'Calm' => l10n.moodCalm,
  'Adventurous' => l10n.moodAdventurous,
  'Whimsical' => l10n.moodWhimsical,
  'Uplifting' => l10n.moodUplifting,
  _ => mood,
};

String themeLabel(AppLocalizations l10n, String theme) => switch (theme) {
  'Enchanted Forest' => l10n.themeEnchantedForest,
  'Ocean Voyage' => l10n.themeOceanVoyage,
  'Outer Space' => l10n.themeOuterSpace,
  'Cozy Cottage' => l10n.themeCozyCottage,
  'Mountain Journey' => l10n.themeMountainJourney,
  _ => theme,
};

String narratorLabel(AppLocalizations l10n, String narrator) =>
    switch (narrator) {
      'Gentle Guide' => l10n.narratorGentleGuide,
      'Wise Old Owl' => l10n.narratorWiseOldOwl,
      'Your Own Adventure' => l10n.narratorYourOwnAdventure,
      _ => narrator,
    };

String ageRangeLabel(AppLocalizations l10n, String ageRange) =>
    switch (ageRange) {
      'Toddler (2-4)' => l10n.ageToddler,
      'Young Child (5-7)' => l10n.ageYoungChild,
      'Older Child (8-11)' => l10n.ageOlderChild,
      'Teen & Adult' => l10n.ageTeenAdult,
      _ => ageRange,
    };

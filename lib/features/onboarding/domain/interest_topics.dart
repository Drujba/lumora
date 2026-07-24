import '../../../l10n/generated/app_localizations.dart';

/// Stable English values for the interest taxonomy — used as generation
/// input (e.g. seeding Compose suggestions and Surprise Me topic choice),
/// so these never change with the app's display language. Only the
/// displayed chip label is localized, via [interestTopicLabel].
const List<String> interestTopics = [
  'Ancient Greece',
  'Roman Empire',
  'Egyptian Mythology',
  'Japanese Culture',
  'Ocean Mysteries',
  'Space Exploration',
  'Dinosaurs',
  'Psychology',
  'Nature',
  'Philosophy',
  'Wildlife',
  'Mountains',
  'Meditation',
  'Mindfulness',
  'Travel',
  'History',
  'Astronomy',
  'Science',
];

String interestTopicLabel(AppLocalizations l10n, String topic) => switch (topic) {
  'Ancient Greece' => l10n.interestAncientGreece,
  'Roman Empire' => l10n.interestRomanEmpire,
  'Egyptian Mythology' => l10n.interestEgyptianMythology,
  'Japanese Culture' => l10n.interestJapaneseCulture,
  'Ocean Mysteries' => l10n.interestOceanMysteries,
  'Space Exploration' => l10n.interestSpaceExploration,
  'Dinosaurs' => l10n.interestDinosaurs,
  'Psychology' => l10n.interestPsychology,
  'Nature' => l10n.interestNature,
  'Philosophy' => l10n.interestPhilosophy,
  'Wildlife' => l10n.interestWildlife,
  'Mountains' => l10n.interestMountains,
  'Meditation' => l10n.interestMeditation,
  'Mindfulness' => l10n.interestMindfulness,
  'Travel' => l10n.interestTravel,
  'History' => l10n.interestHistory,
  'Astronomy' => l10n.interestAstronomy,
  'Science' => l10n.interestScience,
  _ => topic,
};

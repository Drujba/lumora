import 'dart:math';

import '../presentation/story_options.dart';
import 'story.dart';
import 'story_generation_request.dart';

/// Builds a request for "Surprise Me" — no user input at all.
///
/// Lightweight, honest personalization from data the app already has, not
/// a fabricated recommendation model: mostly draws from the topics the
/// user said they're curious about during onboarding (as free text, so it
/// isn't limited to the fixed theme catalog), falls back to a theme
/// they've actually generated before, and occasionally picks something
/// different on purpose so the feed doesn't calcify into one topic.
/// Length defaults to whatever they've picked most often.
StoryGenerationRequest buildSurpriseRequest({
  required List<Story> pastStories,
  required String languageCode,
  List<String> interests = const [],
  Random? random,
}) {
  final rng = random ?? Random();

  final theme = interests.isNotEmpty && rng.nextDouble() < 0.6
      ? interests[rng.nextInt(interests.length)]
      : _weightedTheme(pastStories, rng);
  final mood = storyMoods[rng.nextInt(storyMoods.length)];
  final lengthMinutes = _mostCommonLength(pastStories) ?? _randomLength(rng);

  return StoryGenerationRequest(
    mood: mood,
    theme: theme,
    narrator: 'Gentle Guide',
    ageRange: 'Teen & Adult',
    lengthMinutes: lengthMinutes,
    languageCode: languageCode,
  );
}

/// ~70% of the time, re-picks a theme the user has generated before
/// (favoring the most common one); ~30% of the time, deliberately picks a
/// theme they haven't tried, so recommendations keep exploring.
String _weightedTheme(List<Story> pastStories, Random rng) {
  final playedThemes = pastStories
      .map((story) => story.theme)
      .where(storyThemes.contains);

  if (playedThemes.isEmpty || rng.nextDouble() > 0.7) {
    final unexplored = storyThemes
        .where((theme) => !playedThemes.contains(theme))
        .toList();
    final pool = unexplored.isNotEmpty ? unexplored : storyThemes;
    return pool[rng.nextInt(pool.length)];
  }

  final counts = <String, int>{};
  for (final theme in playedThemes) {
    counts[theme] = (counts[theme] ?? 0) + 1;
  }
  final favorite = counts.entries.reduce(
    (a, b) => b.value > a.value ? b : a,
  );
  return favorite.key;
}

int? _mostCommonLength(List<Story> pastStories) {
  if (pastStories.isEmpty) return null;
  final counts = <int, int>{};
  for (final story in pastStories) {
    counts[story.lengthMinutes] = (counts[story.lengthMinutes] ?? 0) + 1;
  }
  return counts.entries.reduce((a, b) => b.value > a.value ? b : a).key;
}

int _randomLength(Random rng) => storyLengths[rng.nextInt(storyLengths.length)];

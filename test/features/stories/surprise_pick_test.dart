import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:lumora/features/stories/domain/story.dart';
import 'package:lumora/features/stories/domain/surprise_pick.dart';
import 'package:lumora/features/stories/presentation/story_options.dart';

Story _story({required String theme, required int lengthMinutes}) {
  return Story(
    id: 'id-$theme-$lengthMinutes-${identityHashCode(theme)}',
    userId: 'user-1',
    title: 'Title',
    summary: 'Summary',
    content: 'Content',
    mood: 'Calm',
    theme: theme,
    narrator: 'Gentle Guide',
    ageRange: 'Teen & Adult',
    lengthMinutes: lengthMinutes,
    status: StoryStatus.completed,
    createdAt: DateTime(2026),
  );
}

void main() {
  group('buildSurpriseRequest', () {
    test('with no history, always returns a valid mood/theme/length', () {
      final request = buildSurpriseRequest(
        pastStories: const [],
        languageCode: 'en',
        random: Random(1),
      );

      expect(storyMoods, contains(request.mood));
      expect(storyThemes, contains(request.theme));
      expect(storyLengths, contains(request.lengthMinutes));
      expect(request.languageCode, 'en');
    });

    test('reuses the most common past length', () {
      final pastStories = [
        _story(theme: 'Ocean Voyage', lengthMinutes: 15),
        _story(theme: 'Ocean Voyage', lengthMinutes: 15),
        _story(theme: 'Outer Space', lengthMinutes: 5),
      ];

      final request = buildSurpriseRequest(
        pastStories: pastStories,
        languageCode: 'en',
        random: Random(1),
      );

      expect(request.lengthMinutes, 15);
    });

    test('mostly favors a theme the user has generated before', () {
      final pastStories = List.generate(
        5,
        (_) => _story(theme: 'Enchanted Forest', lengthMinutes: 10),
      );

      final picks = List.generate(
        50,
        (i) => buildSurpriseRequest(
          pastStories: pastStories,
          languageCode: 'en',
          random: Random(i),
        ).theme,
      );

      final favoriteCount = picks.where((t) => t == 'Enchanted Forest').length;
      // ~70% weighting — allow statistical slack either side.
      expect(favoriteCount, greaterThan(20));
    });
  });
}

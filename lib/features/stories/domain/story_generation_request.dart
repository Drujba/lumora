/// The user's selections that shape the generated story's text.
class StoryGenerationRequest {
  const StoryGenerationRequest({
    required this.mood,
    required this.theme,
    required this.narrator,
    required this.ageRange,
    required this.lengthMinutes,
  });

  final String mood;
  final String theme;
  final String narrator;
  final String ageRange;
  final int lengthMinutes;
}

import '../../../core/network/result.dart';
import 'story_generation_request.dart';

/// Raw AI output, before it's wrapped into a persisted [Story].
class GeneratedStoryContent {
  const GeneratedStoryContent({
    required this.title,
    required this.summary,
    required this.content,
  });

  final String title;
  final String summary;
  final String content;
}

abstract interface class StoryGeneratorService {
  Future<Result<GeneratedStoryContent>> generateStory(
    StoryGenerationRequest request,
  );
}

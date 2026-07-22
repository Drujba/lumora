import '../../../core/network/result.dart';
import 'story.dart';

abstract interface class StoryRepository {
  Future<Result<Story>> createStory({
    required String userId,
    required String title,
    required String summary,
    required String content,
    required String mood,
    required String theme,
    required String narrator,
    required String ageRange,
    required int lengthMinutes,
  });

  Future<Result<List<Story>>> getMyStories();
}

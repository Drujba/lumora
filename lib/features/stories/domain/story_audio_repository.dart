import '../../../core/network/result.dart';
import 'story_audio.dart';

abstract interface class StoryAudioRepository {
  Future<Result<StoryAudio>> createStoryAudio({
    required String storyId,
    required String voice,
    required String audioPath,
  });

  Future<Result<StoryAudio?>> getStoryAudio(String storyId);
}

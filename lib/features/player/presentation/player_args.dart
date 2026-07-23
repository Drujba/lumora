import '../../stories/domain/story.dart';
import '../../stories/domain/story_audio.dart';

/// Navigation payload for the Player route.
class PlayerArgs {
  const PlayerArgs({required this.story, required this.audio});

  final Story story;
  final StoryAudio audio;
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_audio.freezed.dart';
part 'story_audio.g.dart';

@freezed
abstract class StoryAudio with _$StoryAudio {
  const factory StoryAudio({
    required String id,
    @JsonKey(name: 'story_id') required String storyId,
    required String voice,

    /// Storage object path (e.g. "{userId}/{storyId}.mp3"), not a playable
    /// URL — the bucket is private, so a fresh signed URL is generated on
    /// demand right before playback.
    @JsonKey(name: 'audio_url') required String audioPath,
    @JsonKey(name: 'background_sound') String? backgroundSound,
    @JsonKey(name: 'duration_seconds') int? durationSeconds,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _StoryAudio;

  factory StoryAudio.fromJson(Map<String, dynamic> json) =>
      _$StoryAudioFromJson(json);
}

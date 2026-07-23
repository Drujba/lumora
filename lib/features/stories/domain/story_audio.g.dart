// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_audio.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StoryAudio _$StoryAudioFromJson(Map<String, dynamic> json) => _StoryAudio(
  id: json['id'] as String,
  storyId: json['story_id'] as String,
  voice: json['voice'] as String,
  audioPath: json['audio_url'] as String,
  backgroundSound: json['background_sound'] as String?,
  durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$StoryAudioToJson(_StoryAudio instance) =>
    <String, dynamic>{
      'id': instance.id,
      'story_id': instance.storyId,
      'voice': instance.voice,
      'audio_url': instance.audioPath,
      'background_sound': instance.backgroundSound,
      'duration_seconds': instance.durationSeconds,
      'created_at': instance.createdAt.toIso8601String(),
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Story _$StoryFromJson(Map<String, dynamic> json) => _Story(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  title: json['title'] as String,
  summary: json['summary'] as String,
  content: json['content'] as String,
  mood: json['mood'] as String,
  theme: json['theme'] as String,
  narrator: json['narrator'] as String,
  ageRange: json['age_range'] as String,
  lengthMinutes: (json['length_minutes'] as num).toInt(),
  imageUrl: json['image_url'] as String?,
  status: $enumDecode(_$StoryStatusEnumMap, json['status']),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$StoryToJson(_Story instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'title': instance.title,
  'summary': instance.summary,
  'content': instance.content,
  'mood': instance.mood,
  'theme': instance.theme,
  'narrator': instance.narrator,
  'age_range': instance.ageRange,
  'length_minutes': instance.lengthMinutes,
  'image_url': instance.imageUrl,
  'status': _$StoryStatusEnumMap[instance.status]!,
  'created_at': instance.createdAt.toIso8601String(),
};

const _$StoryStatusEnumMap = {
  StoryStatus.pending: 'pending',
  StoryStatus.generating: 'generating',
  StoryStatus.completed: 'completed',
  StoryStatus.failed: 'failed',
};

import 'package:freezed_annotation/freezed_annotation.dart';

part 'story.freezed.dart';
part 'story.g.dart';

enum StoryStatus { pending, generating, completed, failed }

@freezed
abstract class Story with _$Story {
  const factory Story({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String title,
    required String summary,
    required String content,
    required String mood,
    required String theme,
    required String narrator,
    @JsonKey(name: 'age_range') required String ageRange,
    @JsonKey(name: 'length_minutes') required int lengthMinutes,
    @JsonKey(name: 'image_url') String? imageUrl,
    required StoryStatus status,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _Story;

  factory Story.fromJson(Map<String, dynamic> json) => _$StoryFromJson(json);
}

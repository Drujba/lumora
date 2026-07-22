// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Story {

 String get id;@JsonKey(name: 'user_id') String get userId; String get title; String get summary; String get content; String get mood; String get theme; String get narrator;@JsonKey(name: 'age_range') String get ageRange;@JsonKey(name: 'length_minutes') int get lengthMinutes;@JsonKey(name: 'image_url') String? get imageUrl; StoryStatus get status;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of Story
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoryCopyWith<Story> get copyWith => _$StoryCopyWithImpl<Story>(this as Story, _$identity);

  /// Serializes this Story to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Story&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.content, content) || other.content == content)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.narrator, narrator) || other.narrator == narrator)&&(identical(other.ageRange, ageRange) || other.ageRange == ageRange)&&(identical(other.lengthMinutes, lengthMinutes) || other.lengthMinutes == lengthMinutes)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,title,summary,content,mood,theme,narrator,ageRange,lengthMinutes,imageUrl,status,createdAt);

@override
String toString() {
  return 'Story(id: $id, userId: $userId, title: $title, summary: $summary, content: $content, mood: $mood, theme: $theme, narrator: $narrator, ageRange: $ageRange, lengthMinutes: $lengthMinutes, imageUrl: $imageUrl, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $StoryCopyWith<$Res>  {
  factory $StoryCopyWith(Story value, $Res Function(Story) _then) = _$StoryCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String title, String summary, String content, String mood, String theme, String narrator,@JsonKey(name: 'age_range') String ageRange,@JsonKey(name: 'length_minutes') int lengthMinutes,@JsonKey(name: 'image_url') String? imageUrl, StoryStatus status,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$StoryCopyWithImpl<$Res>
    implements $StoryCopyWith<$Res> {
  _$StoryCopyWithImpl(this._self, this._then);

  final Story _self;
  final $Res Function(Story) _then;

/// Create a copy of Story
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? title = null,Object? summary = null,Object? content = null,Object? mood = null,Object? theme = null,Object? narrator = null,Object? ageRange = null,Object? lengthMinutes = null,Object? imageUrl = freezed,Object? status = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String,narrator: null == narrator ? _self.narrator : narrator // ignore: cast_nullable_to_non_nullable
as String,ageRange: null == ageRange ? _self.ageRange : ageRange // ignore: cast_nullable_to_non_nullable
as String,lengthMinutes: null == lengthMinutes ? _self.lengthMinutes : lengthMinutes // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StoryStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Story].
extension StoryPatterns on Story {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Story value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Story() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Story value)  $default,){
final _that = this;
switch (_that) {
case _Story():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Story value)?  $default,){
final _that = this;
switch (_that) {
case _Story() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String title,  String summary,  String content,  String mood,  String theme,  String narrator, @JsonKey(name: 'age_range')  String ageRange, @JsonKey(name: 'length_minutes')  int lengthMinutes, @JsonKey(name: 'image_url')  String? imageUrl,  StoryStatus status, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Story() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.summary,_that.content,_that.mood,_that.theme,_that.narrator,_that.ageRange,_that.lengthMinutes,_that.imageUrl,_that.status,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String title,  String summary,  String content,  String mood,  String theme,  String narrator, @JsonKey(name: 'age_range')  String ageRange, @JsonKey(name: 'length_minutes')  int lengthMinutes, @JsonKey(name: 'image_url')  String? imageUrl,  StoryStatus status, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _Story():
return $default(_that.id,_that.userId,_that.title,_that.summary,_that.content,_that.mood,_that.theme,_that.narrator,_that.ageRange,_that.lengthMinutes,_that.imageUrl,_that.status,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId,  String title,  String summary,  String content,  String mood,  String theme,  String narrator, @JsonKey(name: 'age_range')  String ageRange, @JsonKey(name: 'length_minutes')  int lengthMinutes, @JsonKey(name: 'image_url')  String? imageUrl,  StoryStatus status, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Story() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.summary,_that.content,_that.mood,_that.theme,_that.narrator,_that.ageRange,_that.lengthMinutes,_that.imageUrl,_that.status,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Story implements Story {
  const _Story({required this.id, @JsonKey(name: 'user_id') required this.userId, required this.title, required this.summary, required this.content, required this.mood, required this.theme, required this.narrator, @JsonKey(name: 'age_range') required this.ageRange, @JsonKey(name: 'length_minutes') required this.lengthMinutes, @JsonKey(name: 'image_url') this.imageUrl, required this.status, @JsonKey(name: 'created_at') required this.createdAt});
  factory _Story.fromJson(Map<String, dynamic> json) => _$StoryFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override final  String title;
@override final  String summary;
@override final  String content;
@override final  String mood;
@override final  String theme;
@override final  String narrator;
@override@JsonKey(name: 'age_range') final  String ageRange;
@override@JsonKey(name: 'length_minutes') final  int lengthMinutes;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override final  StoryStatus status;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of Story
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoryCopyWith<_Story> get copyWith => __$StoryCopyWithImpl<_Story>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Story&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.content, content) || other.content == content)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.narrator, narrator) || other.narrator == narrator)&&(identical(other.ageRange, ageRange) || other.ageRange == ageRange)&&(identical(other.lengthMinutes, lengthMinutes) || other.lengthMinutes == lengthMinutes)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,title,summary,content,mood,theme,narrator,ageRange,lengthMinutes,imageUrl,status,createdAt);

@override
String toString() {
  return 'Story(id: $id, userId: $userId, title: $title, summary: $summary, content: $content, mood: $mood, theme: $theme, narrator: $narrator, ageRange: $ageRange, lengthMinutes: $lengthMinutes, imageUrl: $imageUrl, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$StoryCopyWith<$Res> implements $StoryCopyWith<$Res> {
  factory _$StoryCopyWith(_Story value, $Res Function(_Story) _then) = __$StoryCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String title, String summary, String content, String mood, String theme, String narrator,@JsonKey(name: 'age_range') String ageRange,@JsonKey(name: 'length_minutes') int lengthMinutes,@JsonKey(name: 'image_url') String? imageUrl, StoryStatus status,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$StoryCopyWithImpl<$Res>
    implements _$StoryCopyWith<$Res> {
  __$StoryCopyWithImpl(this._self, this._then);

  final _Story _self;
  final $Res Function(_Story) _then;

/// Create a copy of Story
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? title = null,Object? summary = null,Object? content = null,Object? mood = null,Object? theme = null,Object? narrator = null,Object? ageRange = null,Object? lengthMinutes = null,Object? imageUrl = freezed,Object? status = null,Object? createdAt = null,}) {
  return _then(_Story(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String,narrator: null == narrator ? _self.narrator : narrator // ignore: cast_nullable_to_non_nullable
as String,ageRange: null == ageRange ? _self.ageRange : ageRange // ignore: cast_nullable_to_non_nullable
as String,lengthMinutes: null == lengthMinutes ? _self.lengthMinutes : lengthMinutes // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StoryStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on

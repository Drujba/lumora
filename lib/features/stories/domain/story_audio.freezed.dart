// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_audio.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StoryAudio {

 String get id;@JsonKey(name: 'story_id') String get storyId; String get voice;/// Storage object path (e.g. "{userId}/{storyId}.mp3"), not a playable
/// URL — the bucket is private, so a fresh signed URL is generated on
/// demand right before playback.
@JsonKey(name: 'audio_url') String get audioPath;@JsonKey(name: 'background_sound') String? get backgroundSound;@JsonKey(name: 'duration_seconds') int? get durationSeconds;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of StoryAudio
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoryAudioCopyWith<StoryAudio> get copyWith => _$StoryAudioCopyWithImpl<StoryAudio>(this as StoryAudio, _$identity);

  /// Serializes this StoryAudio to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoryAudio&&(identical(other.id, id) || other.id == id)&&(identical(other.storyId, storyId) || other.storyId == storyId)&&(identical(other.voice, voice) || other.voice == voice)&&(identical(other.audioPath, audioPath) || other.audioPath == audioPath)&&(identical(other.backgroundSound, backgroundSound) || other.backgroundSound == backgroundSound)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,storyId,voice,audioPath,backgroundSound,durationSeconds,createdAt);

@override
String toString() {
  return 'StoryAudio(id: $id, storyId: $storyId, voice: $voice, audioPath: $audioPath, backgroundSound: $backgroundSound, durationSeconds: $durationSeconds, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $StoryAudioCopyWith<$Res>  {
  factory $StoryAudioCopyWith(StoryAudio value, $Res Function(StoryAudio) _then) = _$StoryAudioCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'story_id') String storyId, String voice,@JsonKey(name: 'audio_url') String audioPath,@JsonKey(name: 'background_sound') String? backgroundSound,@JsonKey(name: 'duration_seconds') int? durationSeconds,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$StoryAudioCopyWithImpl<$Res>
    implements $StoryAudioCopyWith<$Res> {
  _$StoryAudioCopyWithImpl(this._self, this._then);

  final StoryAudio _self;
  final $Res Function(StoryAudio) _then;

/// Create a copy of StoryAudio
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? storyId = null,Object? voice = null,Object? audioPath = null,Object? backgroundSound = freezed,Object? durationSeconds = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,storyId: null == storyId ? _self.storyId : storyId // ignore: cast_nullable_to_non_nullable
as String,voice: null == voice ? _self.voice : voice // ignore: cast_nullable_to_non_nullable
as String,audioPath: null == audioPath ? _self.audioPath : audioPath // ignore: cast_nullable_to_non_nullable
as String,backgroundSound: freezed == backgroundSound ? _self.backgroundSound : backgroundSound // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [StoryAudio].
extension StoryAudioPatterns on StoryAudio {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoryAudio value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoryAudio() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoryAudio value)  $default,){
final _that = this;
switch (_that) {
case _StoryAudio():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoryAudio value)?  $default,){
final _that = this;
switch (_that) {
case _StoryAudio() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'story_id')  String storyId,  String voice, @JsonKey(name: 'audio_url')  String audioPath, @JsonKey(name: 'background_sound')  String? backgroundSound, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoryAudio() when $default != null:
return $default(_that.id,_that.storyId,_that.voice,_that.audioPath,_that.backgroundSound,_that.durationSeconds,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'story_id')  String storyId,  String voice, @JsonKey(name: 'audio_url')  String audioPath, @JsonKey(name: 'background_sound')  String? backgroundSound, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _StoryAudio():
return $default(_that.id,_that.storyId,_that.voice,_that.audioPath,_that.backgroundSound,_that.durationSeconds,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'story_id')  String storyId,  String voice, @JsonKey(name: 'audio_url')  String audioPath, @JsonKey(name: 'background_sound')  String? backgroundSound, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _StoryAudio() when $default != null:
return $default(_that.id,_that.storyId,_that.voice,_that.audioPath,_that.backgroundSound,_that.durationSeconds,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoryAudio implements StoryAudio {
  const _StoryAudio({required this.id, @JsonKey(name: 'story_id') required this.storyId, required this.voice, @JsonKey(name: 'audio_url') required this.audioPath, @JsonKey(name: 'background_sound') this.backgroundSound, @JsonKey(name: 'duration_seconds') this.durationSeconds, @JsonKey(name: 'created_at') required this.createdAt});
  factory _StoryAudio.fromJson(Map<String, dynamic> json) => _$StoryAudioFromJson(json);

@override final  String id;
@override@JsonKey(name: 'story_id') final  String storyId;
@override final  String voice;
/// Storage object path (e.g. "{userId}/{storyId}.mp3"), not a playable
/// URL — the bucket is private, so a fresh signed URL is generated on
/// demand right before playback.
@override@JsonKey(name: 'audio_url') final  String audioPath;
@override@JsonKey(name: 'background_sound') final  String? backgroundSound;
@override@JsonKey(name: 'duration_seconds') final  int? durationSeconds;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of StoryAudio
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoryAudioCopyWith<_StoryAudio> get copyWith => __$StoryAudioCopyWithImpl<_StoryAudio>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoryAudioToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoryAudio&&(identical(other.id, id) || other.id == id)&&(identical(other.storyId, storyId) || other.storyId == storyId)&&(identical(other.voice, voice) || other.voice == voice)&&(identical(other.audioPath, audioPath) || other.audioPath == audioPath)&&(identical(other.backgroundSound, backgroundSound) || other.backgroundSound == backgroundSound)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,storyId,voice,audioPath,backgroundSound,durationSeconds,createdAt);

@override
String toString() {
  return 'StoryAudio(id: $id, storyId: $storyId, voice: $voice, audioPath: $audioPath, backgroundSound: $backgroundSound, durationSeconds: $durationSeconds, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$StoryAudioCopyWith<$Res> implements $StoryAudioCopyWith<$Res> {
  factory _$StoryAudioCopyWith(_StoryAudio value, $Res Function(_StoryAudio) _then) = __$StoryAudioCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'story_id') String storyId, String voice,@JsonKey(name: 'audio_url') String audioPath,@JsonKey(name: 'background_sound') String? backgroundSound,@JsonKey(name: 'duration_seconds') int? durationSeconds,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$StoryAudioCopyWithImpl<$Res>
    implements _$StoryAudioCopyWith<$Res> {
  __$StoryAudioCopyWithImpl(this._self, this._then);

  final _StoryAudio _self;
  final $Res Function(_StoryAudio) _then;

/// Create a copy of StoryAudio
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? storyId = null,Object? voice = null,Object? audioPath = null,Object? backgroundSound = freezed,Object? durationSeconds = freezed,Object? createdAt = null,}) {
  return _then(_StoryAudio(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,storyId: null == storyId ? _self.storyId : storyId // ignore: cast_nullable_to_non_nullable
as String,voice: null == voice ? _self.voice : voice // ignore: cast_nullable_to_non_nullable
as String,audioPath: null == audioPath ? _self.audioPath : audioPath // ignore: cast_nullable_to_non_nullable
as String,backgroundSound: freezed == backgroundSound ? _self.backgroundSound : backgroundSound // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on

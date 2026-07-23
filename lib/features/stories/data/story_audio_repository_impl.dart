import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/network/failure.dart';
import '../../../core/network/result.dart';
import '../domain/story_audio.dart';
import '../domain/story_audio_repository.dart';

class StoryAudioRepositoryImpl implements StoryAudioRepository {
  const StoryAudioRepositoryImpl(this._client);

  final SupabaseClient _client;

  @override
  Future<Result<StoryAudio>> createStoryAudio({
    required String storyId,
    required String voice,
    required String audioPath,
  }) async {
    try {
      final row = await _client
          .from('story_audio')
          .insert({
            'story_id': storyId,
            'voice': voice,
            'audio_url': audioPath,
          })
          .select()
          .single();

      return Ok(StoryAudio.fromJson(row));
    } on PostgrestException catch (error) {
      return Err(ServerFailure(error.message));
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  @override
  Future<Result<StoryAudio?>> getStoryAudio(String storyId) async {
    try {
      final row = await _client
          .from('story_audio')
          .select()
          .eq('story_id', storyId)
          .order('created_at', ascending: false)
          .limit(1)
          .maybeSingle();

      return Ok(row == null ? null : StoryAudio.fromJson(row));
    } on PostgrestException catch (error) {
      return Err(ServerFailure(error.message));
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }
}

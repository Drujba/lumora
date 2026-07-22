import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/network/failure.dart';
import '../../../core/network/result.dart';
import '../domain/story.dart';
import '../domain/story_repository.dart';

class StoryRepositoryImpl implements StoryRepository {
  const StoryRepositoryImpl(this._client);

  final SupabaseClient _client;

  @override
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
  }) async {
    try {
      final row = await _client
          .from('stories')
          .insert({
            'user_id': userId,
            'title': title,
            'summary': summary,
            'content': content,
            'mood': mood,
            'theme': theme,
            'narrator': narrator,
            'age_range': ageRange,
            'length_minutes': lengthMinutes,
            'status': StoryStatus.completed.name,
          })
          .select()
          .single();

      return Ok(Story.fromJson(row));
    } on PostgrestException catch (error) {
      return Err(ServerFailure(error.message));
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }
}

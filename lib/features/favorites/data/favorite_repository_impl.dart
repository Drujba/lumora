import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/network/failure.dart';
import '../../../core/network/result.dart';
import '../domain/favorite_repository.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  const FavoriteRepositoryImpl(this._client);

  final SupabaseClient _client;

  @override
  Future<Result<Set<String>>> getFavoriteStoryIds() async {
    try {
      final userId = _client.auth.currentUser?.id;
      if (userId == null) return const Ok(<String>{});

      final rows = await _client
          .from('favorites')
          .select('story_id')
          .eq('user_id', userId);

      final ids = (rows as List<dynamic>)
          .map((row) => (row as Map<String, dynamic>)['story_id'] as String)
          .toSet();

      return Ok(ids);
    } on PostgrestException catch (error) {
      return Err(ServerFailure(error.message));
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  @override
  Future<Result<String>> addFavorite(String storyId) async {
    try {
      final userId = _client.auth.currentUser?.id;
      if (userId == null) {
        return const Err(AuthFailure('You must be signed in.'));
      }

      await _client.from('favorites').insert({
        'user_id': userId,
        'story_id': storyId,
      });

      return Ok(storyId);
    } on PostgrestException catch (error) {
      return Err(ServerFailure(error.message));
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  @override
  Future<Result<String>> removeFavorite(String storyId) async {
    try {
      final userId = _client.auth.currentUser?.id;
      if (userId == null) {
        return const Err(AuthFailure('You must be signed in.'));
      }

      await _client
          .from('favorites')
          .delete()
          .eq('user_id', userId)
          .eq('story_id', storyId);

      return Ok(storyId);
    } on PostgrestException catch (error) {
      return Err(ServerFailure(error.message));
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }
}

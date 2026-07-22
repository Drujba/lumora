import '../../../core/network/result.dart';

abstract interface class FavoriteRepository {
  Future<Result<Set<String>>> getFavoriteStoryIds();

  /// Returns the story id on success, for symmetry with [removeFavorite].
  Future<Result<String>> addFavorite(String storyId);

  Future<Result<String>> removeFavorite(String storyId);
}

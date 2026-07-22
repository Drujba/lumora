import 'package:lumora/core/network/failure.dart';
import 'package:lumora/core/network/result.dart';
import 'package:lumora/features/favorites/domain/favorite_repository.dart';

class FakeFavoriteRepository implements FavoriteRepository {
  final Set<String> _favoriteIds = {};

  /// When true, the next add/remove call fails without mutating state.
  bool shouldFail = false;

  @override
  Future<Result<Set<String>>> getFavoriteStoryIds() async {
    return Ok({..._favoriteIds});
  }

  @override
  Future<Result<String>> addFavorite(String storyId) async {
    if (shouldFail) return const Err(UnknownFailure());
    _favoriteIds.add(storyId);
    return Ok(storyId);
  }

  @override
  Future<Result<String>> removeFavorite(String storyId) async {
    if (shouldFail) return const Err(UnknownFailure());
    _favoriteIds.remove(storyId);
    return Ok(storyId);
  }
}

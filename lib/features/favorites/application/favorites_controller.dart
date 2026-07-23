import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/result.dart';
import 'favorite_providers.dart';

/// Holds the current user's favorited story ids. Toggling updates
/// optimistically and reverts if the write fails.
class FavoritesController extends AsyncNotifier<Set<String>> {
  @override
  FutureOr<Set<String>> build() async {
    final result = await ref
        .read(favoriteRepositoryProvider)
        .getFavoriteStoryIds();
    return result.when(ok: (ids) => ids, err: (failure) => throw failure);
  }

  Future<void> toggle(String storyId) async {
    final current = state.value ?? <String>{};
    final repository = ref.read(favoriteRepositoryProvider);
    final isFavorite = current.contains(storyId);

    final optimistic = {...current};
    if (isFavorite) {
      optimistic.remove(storyId);
    } else {
      optimistic.add(storyId);
    }
    state = AsyncData(optimistic);

    final result = isFavorite
        ? await repository.removeFavorite(storyId)
        : await repository.addFavorite(storyId);

    if (result.isErr) {
      state = AsyncData(current);
    }
  }
}

final favoritesControllerProvider =
    AsyncNotifierProvider<FavoritesController, Set<String>>(
      FavoritesController.new,
    );

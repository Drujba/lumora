import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/failure.dart';
import '../../../core/network/result.dart';
import '../../auth/application/auth_providers.dart';
import '../domain/story.dart';
import '../domain/story_generation_request.dart';
import 'story_providers.dart';

/// Drives the generate → save pipeline. `state` holds the resulting
/// [Story] once both steps succeed.
class StoryGenerationController extends AsyncNotifier<Story?> {
  @override
  FutureOr<Story?> build() => null;

  /// Returns the generated [Story] on success, `null` on failure (`state`
  /// carries the failure either way, for callers that only watch it).
  Future<Story?> generate(StoryGenerationRequest request) async {
    state = const AsyncLoading();

    final user = ref.read(authRepositoryProvider).currentUser;
    if (user == null) {
      state = AsyncError<Story?>(
        const AuthFailure('You must be signed in to create a story.'),
        StackTrace.current,
      );
      return null;
    }

    final generated = await ref
        .read(storyGeneratorServiceProvider)
        .generateStory(request);

    switch (generated) {
      case Err(:final failure):
        state = AsyncError<Story?>(failure, StackTrace.current);
        return null;
      case Ok(:final value):
        final saved = await ref
            .read(storyRepositoryProvider)
            .createStory(
              userId: user.id,
              title: value.title,
              summary: value.summary,
              content: value.content,
              mood: request.mood,
              theme: request.theme,
              narrator: request.narrator,
              ageRange: request.ageRange,
              lengthMinutes: request.lengthMinutes,
            );

        state = saved.when(
          ok: (story) => AsyncData(story),
          err: (failure) => AsyncError<Story?>(failure, StackTrace.current),
        );
        if (saved.isOk) ref.invalidate(myStoriesProvider);
        return saved.when(ok: (story) => story, err: (_) => null);
    }
  }
}

final storyGenerationControllerProvider =
    AsyncNotifierProvider<StoryGenerationController, Story?>(
      StoryGenerationController.new,
    );

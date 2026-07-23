import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/failure.dart';
import '../../../core/network/result.dart';
import '../../auth/application/auth_providers.dart';
import '../domain/story.dart';
import '../domain/story_audio.dart';
import 'story_providers.dart';

/// Drives the generate → upload → save pipeline for narration audio.
/// `state` holds the resulting [StoryAudio] once all three steps succeed.
class AudioGenerationController extends AsyncNotifier<StoryAudio?> {
  @override
  FutureOr<StoryAudio?> build() => null;

  Future<void> generate({
    required Story story,
    required String voiceId,
    required String voiceName,
  }) async {
    state = const AsyncLoading();

    final user = ref.read(authRepositoryProvider).currentUser;
    if (user == null) {
      state = AsyncError<StoryAudio?>(
        const AuthFailure('You must be signed in to generate audio.'),
        StackTrace.current,
      );
      return;
    }

    final narration = await ref
        .read(audioGeneratorServiceProvider)
        .generateNarration(text: story.content, voiceId: voiceId);

    switch (narration) {
      case Err(:final failure):
        state = AsyncError<StoryAudio?>(failure, StackTrace.current);
        return;
      case Ok(:final value):
        final uploaded = await ref
            .read(audioStorageServiceProvider)
            .uploadNarration(userId: user.id, storyId: story.id, bytes: value);

        switch (uploaded) {
          case Err(:final failure):
            state = AsyncError<StoryAudio?>(failure, StackTrace.current);
            return;
          case Ok(value: final path):
            final saved = await ref
                .read(storyAudioRepositoryProvider)
                .createStoryAudio(
                  storyId: story.id,
                  voice: voiceName,
                  audioPath: path,
                );

            state = saved.when(
              ok: (audio) => AsyncData(audio),
              err: (failure) =>
                  AsyncError<StoryAudio?>(failure, StackTrace.current),
            );
            if (saved.isOk) ref.invalidate(storyAudioProvider(story.id));
        }
    }
  }
}

final audioGenerationControllerProvider =
    AsyncNotifierProvider<AudioGenerationController, StoryAudio?>(
      AudioGenerationController.new,
    );

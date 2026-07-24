import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/failure.dart';
import '../../onboarding/application/personalization_providers.dart';
import '../../player/presentation/player_args.dart';
import '../domain/surprise_pick.dart';
import '../presentation/voice_options.dart';
import 'audio_generation_controller.dart';
import 'compose_preferences_provider.dart';
import 'story_generation_controller.dart';
import 'story_providers.dart';

/// Drives the "Surprise Me" flow end to end: pick a topic, generate the
/// story, generate its narration with the user's default voice, and hand
/// back everything the player needs — no user decisions in between.
class SurpriseMeController extends AsyncNotifier<PlayerArgs?> {
  @override
  FutureOr<PlayerArgs?> build() => null;

  Future<void> generate({required String languageCode}) async {
    state = const AsyncLoading();

    final pastStories = ref.read(myStoriesProvider).value ?? const [];
    final interests = ref.read(personalizationControllerProvider)?.interests;
    final request = buildSurpriseRequest(
      pastStories: pastStories,
      languageCode: languageCode,
      interests: interests ?? const [],
    );

    final story = await ref
        .read(storyGenerationControllerProvider.notifier)
        .generate(request);

    if (story == null) {
      state = AsyncError<PlayerArgs?>(
        ref.read(storyGenerationControllerProvider).error ??
            const UnknownFailure(),
        StackTrace.current,
      );
      return;
    }

    final voiceId = ref.read(selectedVoiceIdProvider);
    final voice = voiceOptions.firstWhere(
      (option) => option.id == voiceId,
      orElse: () => voiceOptions.first,
    );

    final audio = await ref
        .read(audioGenerationControllerProvider.notifier)
        .generate(
          story: story,
          voiceId: voice.elevenLabsVoiceId,
          voiceName: voice.id,
        );

    if (audio == null) {
      state = AsyncError<PlayerArgs?>(
        ref.read(audioGenerationControllerProvider).error ??
            const UnknownFailure(),
        StackTrace.current,
      );
      return;
    }

    state = AsyncData(PlayerArgs(story: story, audio: audio));
  }
}

final surpriseMeControllerProvider =
    AsyncNotifierProvider<SurpriseMeController, PlayerArgs?>(
      SurpriseMeController.new,
    );

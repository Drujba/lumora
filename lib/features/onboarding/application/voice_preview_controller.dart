import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/network/result.dart';
import '../../stories/application/story_providers.dart';

/// Plays a short, real TTS sample per narrator voice so onboarding's "meet
/// your narrator" step is an actual audition, not a static list. Samples
/// are generated on first tap and cached to a temp file for the rest of
/// the session so re-tapping the same voice doesn't re-call the API.
class VoicePreviewController extends Notifier<String?> {
  final _player = AudioPlayer();
  final _cachedFilePaths = <String, String>{};

  /// The voice id currently playing (or being fetched), `null` if idle.
  @override
  String? build() {
    ref.onDispose(_player.dispose);
    return null;
  }

  Future<void> play({
    required String voiceId,
    required String elevenLabsVoiceId,
    required String previewText,
  }) async {
    state = voiceId;
    await _player.stop();

    final cachedPath = _cachedFilePaths[voiceId];
    if (cachedPath != null) {
      await _player.setFilePath(cachedPath);
      await _player.play();
      return;
    }

    final result = await ref
        .read(audioGeneratorServiceProvider)
        .generateNarration(text: previewText, voiceId: elevenLabsVoiceId);

    switch (result) {
      case Ok(:final value):
        final dir = await getTemporaryDirectory();
        final path = '${dir.path}/voice_preview_$voiceId.mp3';
        await File(path).writeAsBytes(value);
        _cachedFilePaths[voiceId] = path;
        await _player.setFilePath(path);
        await _player.play();
      case Err():
        if (state == voiceId) state = null;
    }
  }
}

final voicePreviewControllerProvider =
    NotifierProvider<VoicePreviewController, String?>(
      VoicePreviewController.new,
    );

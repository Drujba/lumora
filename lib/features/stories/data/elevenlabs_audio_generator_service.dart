import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../../../core/config/env_config.dart';
import '../../../core/network/failure.dart';
import '../../../core/network/result.dart';
import '../domain/audio_generator_service.dart';

/// Generates narration audio via ElevenLabs' text-to-speech API.
///
/// Very long stories may exceed a single request's character limit —
/// chunking long text across multiple calls is a known limitation, not
/// handled yet, matching this app's usual practice of shipping the
/// straightforward path first.
class ElevenLabsAudioGeneratorService implements AudioGeneratorService {
  const ElevenLabsAudioGeneratorService(this._client);

  final http.Client _client;

  static const _modelId = 'eleven_turbo_v2_5';

  @override
  Future<Result<Uint8List>> generateNarration({
    required String text,
    required String voiceId,
  }) async {
    if (EnvConfig.elevenLabsApiKey.isEmpty) {
      return const Err(
        UnknownFailure('Audio generation is not configured yet.'),
      );
    }

    try {
      final response = await _client.post(
        Uri.parse('https://api.elevenlabs.io/v1/text-to-speech/$voiceId'),
        headers: {
          'xi-api-key': EnvConfig.elevenLabsApiKey,
          'Content-Type': 'application/json',
          'Accept': 'audio/mpeg',
        },
        body: jsonEncode({
          'text': text,
          'model_id': _modelId,
          'voice_settings': {'stability': 0.5, 'similarity_boost': 0.75},
        }),
      );

      if (response.statusCode != 200) {
        return Err(
          ServerFailure('Audio generation failed (${response.statusCode}).'),
        );
      }

      return Ok(response.bodyBytes);
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }
}

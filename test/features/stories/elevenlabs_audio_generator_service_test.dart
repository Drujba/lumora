import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:lumora/core/network/result.dart';
import 'package:lumora/features/stories/data/elevenlabs_audio_generator_service.dart';

void main() {
  test('returns a friendly failure when no API key is configured', () async {
    dotenv.loadFromString(envString: '', isOptional: true);

    final service = ElevenLabsAudioGeneratorService(
      MockClient((_) async => http.Response.bytes([], 500)),
    );

    final result = await service.generateNarration(
      text: 'Once upon a time...',
      voiceId: 'voice-1',
    );

    expect(result, isA<Err<dynamic>>());
  });

  test('returns the raw audio bytes on success', () async {
    dotenv.loadFromString(envString: 'ELEVENLABS_API_KEY=test-key');

    final fakeAudioBytes = [1, 2, 3, 4, 5];
    final mockClient = MockClient((request) async {
      expect(request.url.path, contains('/text-to-speech/voice-1'));
      expect(request.headers['xi-api-key'], 'test-key');
      return http.Response.bytes(fakeAudioBytes, 200);
    });

    final service = ElevenLabsAudioGeneratorService(mockClient);
    final result = await service.generateNarration(
      text: 'Once upon a time...',
      voiceId: 'voice-1',
    );

    switch (result) {
      case Ok(:final value):
        expect(value, fakeAudioBytes);
      case Err():
        fail('Expected a successful result');
    }
  });

  test(
    'returns a failure when ElevenLabs responds with an error status',
    () async {
      dotenv.loadFromString(envString: 'ELEVENLABS_API_KEY=test-key');

      final mockClient = MockClient((_) async => http.Response.bytes([], 401));
      final service = ElevenLabsAudioGeneratorService(mockClient);

      final result = await service.generateNarration(
        text: 'Once upon a time...',
        voiceId: 'voice-1',
      );

      expect(result, isA<Err<dynamic>>());
    },
  );
}

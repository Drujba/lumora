import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:lumora/core/network/result.dart';
import 'package:lumora/features/stories/data/openai_story_generator_service.dart';
import 'package:lumora/features/stories/domain/story_generation_request.dart';

void main() {
  const request = StoryGenerationRequest(
    mood: 'Calm',
    theme: 'Ocean Voyage',
    narrator: 'Gentle Guide',
    ageRange: 'Young Child (5-7)',
    lengthMinutes: 5,
  );

  test('returns a friendly failure when no API key is configured', () async {
    dotenv.loadFromString(envString: '', isOptional: true);

    final service = OpenAiStoryGeneratorService(
      MockClient((_) async => http.Response('', 500)),
    );

    final result = await service.generateStory(request);

    expect(result, isA<Err<dynamic>>());
  });

  test('parses a successful chat completion response', () async {
    dotenv.loadFromString(envString: 'OPENAI_API_KEY=test-key');

    final mockClient = MockClient((req) async {
      final body = jsonEncode({
        'choices': [
          {
            'message': {
              'content': jsonEncode({
                'title': 'The Whispering Tide',
                'summary': 'A gentle journey across a moonlit sea.',
                'story': 'Once upon a calm night...',
              }),
            },
          },
        ],
      });
      return http.Response(body, 200);
    });

    final service = OpenAiStoryGeneratorService(mockClient);
    final result = await service.generateStory(request);

    switch (result) {
      case Ok(:final value):
        expect(value.title, 'The Whispering Tide');
        expect(value.summary, 'A gentle journey across a moonlit sea.');
        expect(value.content, 'Once upon a calm night...');
      case Err():
        fail('Expected a successful result');
    }
  });

  test('returns a failure when OpenAI responds with an error status', () async {
    dotenv.loadFromString(envString: 'OPENAI_API_KEY=test-key');

    final mockClient = MockClient((_) async => http.Response('', 401));
    final service = OpenAiStoryGeneratorService(mockClient);

    final result = await service.generateStory(request);

    expect(result, isA<Err<dynamic>>());
  });
}

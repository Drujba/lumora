import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../core/config/env_config.dart';
import '../../../core/network/failure.dart';
import '../../../core/network/result.dart';
import '../domain/story_generation_request.dart';
import '../domain/story_generator_service.dart';

/// Generates story text via OpenAI's chat completions API in JSON mode.
///
/// Image and audio generation are separate, later features (ElevenLabs for
/// audio; images are out of scope for now) — this service only produces
/// title/summary/story text.
class OpenAiStoryGeneratorService implements StoryGeneratorService {
  const OpenAiStoryGeneratorService(this._client);

  final http.Client _client;

  static const _endpoint = 'https://api.openai.com/v1/chat/completions';
  static const _model = 'gpt-4o-mini';

  static const _systemPrompt =
      'You are a gentle bedtime story writer for a sleep app called Lumora. '
      'Write calm, soothing stories with gentle pacing, appropriate for the '
      'requested age range — no violence, peril, or scary content. Respond '
      'with ONLY a JSON object with exactly these keys: "title" (short, '
      'evocative), "summary" (one or two sentences), and "story" (the full '
      'story, written to be read aloud).';

  @override
  Future<Result<GeneratedStoryContent>> generateStory(
    StoryGenerationRequest request,
  ) async {
    if (EnvConfig.openAiApiKey.isEmpty) {
      return const Err(
        UnknownFailure('Story generation is not configured yet.'),
      );
    }

    try {
      final response = await _client.post(
        Uri.parse(_endpoint),
        headers: {
          'Authorization': 'Bearer ${EnvConfig.openAiApiKey}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'model': _model,
          'temperature': 0.9,
          'response_format': {'type': 'json_object'},
          'messages': [
            {'role': 'system', 'content': _systemPrompt},
            {'role': 'user', 'content': _buildUserPrompt(request)},
          ],
        }),
      );

      if (response.statusCode != 200) {
        return Err(
          ServerFailure('Story generation failed (${response.statusCode}).'),
        );
      }

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final choices = decoded['choices'] as List<dynamic>;
      final message =
          (choices.first as Map<String, dynamic>)['message']
              as Map<String, dynamic>;
      final rawContent = message['content'] as String;
      final parsed = jsonDecode(rawContent) as Map<String, dynamic>;

      return Ok(
        GeneratedStoryContent(
          title: parsed['title'] as String,
          summary: parsed['summary'] as String,
          content: parsed['story'] as String,
        ),
      );
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  String _buildUserPrompt(StoryGenerationRequest request) {
    final targetWords = request.lengthMinutes * 130;
    return 'Write a bedtime story.\n'
        'Mood: ${request.mood}\n'
        'Theme: ${request.theme}\n'
        'Narrator style: ${request.narrator}\n'
        'Age range: ${request.ageRange}\n'
        'Target length: approximately $targetWords words '
        '(about ${request.lengthMinutes} minutes read aloud).\n'
        'Language: write the title, summary, and story entirely in '
        '${_languageName(request.languageCode)}.';
  }

  String _languageName(String languageCode) => switch (languageCode) {
    'ru' => 'Russian',
    _ => 'English',
  };
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../../core/config/supabase_config.dart';
import '../../../core/network/result.dart';
import '../data/openai_story_generator_service.dart';
import '../data/story_repository_impl.dart';
import '../domain/story.dart';
import '../domain/story_generator_service.dart';
import '../domain/story_repository.dart';

final storyGeneratorServiceProvider = Provider<StoryGeneratorService>((ref) {
  return OpenAiStoryGeneratorService(http.Client());
});

final storyRepositoryProvider = Provider<StoryRepository>((ref) {
  return StoryRepositoryImpl(SupabaseConfig.client);
});

final myStoriesProvider = FutureProvider<List<Story>>((ref) async {
  final result = await ref.watch(storyRepositoryProvider).getMyStories();
  return result.when(ok: (stories) => stories, err: (failure) => throw failure);
});

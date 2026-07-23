import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../../core/config/supabase_config.dart';
import '../../../core/network/result.dart';
import '../data/elevenlabs_audio_generator_service.dart';
import '../data/openai_story_generator_service.dart';
import '../data/story_audio_repository_impl.dart';
import '../data/story_repository_impl.dart';
import '../data/supabase_audio_storage_service.dart';
import '../domain/audio_generator_service.dart';
import '../domain/audio_storage_service.dart';
import '../domain/story.dart';
import '../domain/story_audio.dart';
import '../domain/story_audio_repository.dart';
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

final audioGeneratorServiceProvider = Provider<AudioGeneratorService>((ref) {
  return ElevenLabsAudioGeneratorService(http.Client());
});

final audioStorageServiceProvider = Provider<AudioStorageService>((ref) {
  return SupabaseAudioStorageService(SupabaseConfig.client);
});

final storyAudioRepositoryProvider = Provider<StoryAudioRepository>((ref) {
  return StoryAudioRepositoryImpl(SupabaseConfig.client);
});

final storyAudioProvider = FutureProvider.family<StoryAudio?, String>((
  ref,
  storyId,
) async {
  final result = await ref
      .watch(storyAudioRepositoryProvider)
      .getStoryAudio(storyId);
  return result.when(ok: (audio) => audio, err: (failure) => throw failure);
});

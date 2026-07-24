import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/shared_preferences_provider.dart';
import '../data/offline_audio_repository_impl.dart';
import '../domain/offline_audio_repository.dart';

final offlineAudioRepositoryProvider = Provider<OfflineAudioRepository>((ref) {
  return OfflineAudioRepositoryImpl(ref.watch(sharedPreferencesProvider));
});

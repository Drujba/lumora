import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../onboarding/application/personalization_providers.dart';
import '../presentation/voice_options.dart';

/// The narration voice most recently chosen on the Compose screen,
/// carried over as the default preselection in `NarrationSection` —
/// in-memory only, not persisted across app restarts. Defaults to the
/// narrator picked during onboarding, if any.
class SelectedVoiceController extends Notifier<String> {
  @override
  String build() {
    final profile = ref.watch(personalizationControllerProvider);
    final narratorVoiceId = profile?.narratorVoiceId;
    if (narratorVoiceId != null &&
        voiceOptions.any((option) => option.id == narratorVoiceId)) {
      return narratorVoiceId;
    }
    return voiceOptions.first.id;
  }

  void select(String voiceId) => state = voiceId;
}

final selectedVoiceIdProvider =
    NotifierProvider<SelectedVoiceController, String>(
      SelectedVoiceController.new,
    );

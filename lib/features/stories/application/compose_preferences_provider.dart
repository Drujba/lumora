import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../presentation/voice_options.dart';

/// The narration voice most recently chosen on the Compose screen,
/// carried over as the default preselection in `NarrationSection` —
/// in-memory only, not persisted across app restarts.
class SelectedVoiceController extends Notifier<String> {
  @override
  String build() => voiceOptions.first.id;

  void select(String voiceId) => state = voiceId;
}

final selectedVoiceIdProvider =
    NotifierProvider<SelectedVoiceController, String>(
      SelectedVoiceController.new,
    );

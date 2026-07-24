import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/network/failure.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/selectable_chip_group.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../player/presentation/player_args.dart';
import '../../application/audio_generation_controller.dart';
import '../../application/compose_preferences_provider.dart';
import '../../domain/story.dart';
import '../../domain/story_audio.dart';
import '../voice_options.dart';

/// Shows a "Generate Narration" voice picker if no audio exists yet for
/// this story, or a "Play" button if it does.
class NarrationSection extends ConsumerStatefulWidget {
  const NarrationSection({
    super.key,
    required this.story,
    required this.existingAudio,
  });

  final Story story;
  final StoryAudio? existingAudio;

  @override
  ConsumerState<NarrationSection> createState() => _NarrationSectionState();
}

class _NarrationSectionState extends ConsumerState<NarrationSection> {
  late String _voiceId;

  @override
  void initState() {
    super.initState();
    // Defaults to whatever was picked on the Compose screen, if anything.
    _voiceId = ref.read(selectedVoiceIdProvider);
  }

  void _generate() {
    final selected = voiceOptions.firstWhere((voice) => voice.id == _voiceId);
    ref
        .read(audioGenerationControllerProvider.notifier)
        .generate(
          story: widget.story,
          voiceId: selected.elevenLabsVoiceId,
          voiceName: selected.id,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    ref.listen(audioGenerationControllerProvider, (previous, next) {
      next.whenOrNull(
        data: (audio) {
          if (audio != null && context.mounted) {
            context.push(
              RoutePaths.player,
              extra: PlayerArgs(story: widget.story, audio: audio),
            );
          }
        },
        error: (error, _) {
          if (error is Failure && context.mounted) {
            context.showSnackBar(error.message);
          }
        },
      );
    });

    final existingAudio = widget.existingAudio;
    if (existingAudio != null) {
      return PrimaryButton(
        label: l10n.play,
        onPressed: () => context.push(
          RoutePaths.player,
          extra: PlayerArgs(story: widget.story, audio: existingAudio),
        ),
      );
    }

    final isLoading = ref.watch(audioGenerationControllerProvider).isLoading;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SelectableChipGroup<String>(
          label: l10n.voiceLabel,
          options: voiceOptions.map((voice) => voice.id).toList(),
          selected: _voiceId,
          labelBuilder: (value) => value,
          onSelected: (value) => setState(() => _voiceId = value),
        ),
        const SizedBox(height: AppSpacing.md),
        PrimaryButton(
          label: l10n.generateNarration,
          isLoading: isLoading,
          onPressed: _generate,
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../stories/presentation/voice_options.dart';
import '../../application/voice_preview_controller.dart';

/// A single narrator option during onboarding: tap to hear a real ~short
/// TTS sample and select it as the favorite in one action.
class NarratorPreviewCard extends ConsumerWidget {
  const NarratorPreviewCard({
    super.key,
    required this.voice,
    required this.selected,
    required this.onSelected,
  });

  final VoiceOption voice;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final playingVoiceId = ref.watch(voicePreviewControllerProvider);
    final isPlaying = playingVoiceId == voice.id;

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.large),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.large),
        onTap: () {
          onSelected();
          ref
              .read(voicePreviewControllerProvider.notifier)
              .play(
                voiceId: voice.id,
                elevenLabsVoiceId: voice.elevenLabsVoiceId,
                previewText: l10n.narratorPreviewText,
              );
        },
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.large),
            border: Border.all(
              color: selected ? AppColors.accentPrimary : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: selected
                    ? AppColors.accentPrimary
                    : AppColors.surfaceElevated,
                child: Icon(
                  isPlaying ? Icons.volume_up_rounded : Icons.play_arrow_rounded,
                  color: selected
                      ? AppColors.accentOnPrimary
                      : AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  voice.id,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (selected)
                const Icon(Icons.check_circle_rounded, color: AppColors.accentPrimary),
            ],
          ),
        ),
      ),
    );
  }
}

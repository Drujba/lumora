import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/route_paths.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/network/failure.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/context_extensions.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/section_overline.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../onboarding/application/personalization_providers.dart';
import '../application/compose_preferences_provider.dart';
import '../application/story_generation_controller.dart';
import '../domain/story_generation_request.dart';
import 'background_options.dart';
import 'story_options.dart';
import 'voice_options.dart';

/// Free-text story prompt, replacing the old fixed mood/theme/narrator/age
/// chip pickers — mood/narrator/age still exist on [StoryGenerationRequest]
/// (and the `stories` table) but are no longer user-facing; they're set to
/// neutral defaults since this screen only asks for what the redesign
/// actually shows: a prompt, length, voice, and background.
class GenerateStoryScreen extends ConsumerStatefulWidget {
  const GenerateStoryScreen({super.key, this.initialMood, this.initialTheme});

  /// Preselected when arriving from a Discover mood or collection tap —
  /// used to seed the prompt field, not shown as separate chips anymore.
  final String? initialMood;
  final String? initialTheme;

  @override
  ConsumerState<GenerateStoryScreen> createState() =>
      _GenerateStoryScreenState();
}

/// Shown when the user hasn't picked any onboarding interests to draw
/// personalized suggestions from.
const _fallbackSuggestions = [
  'Ancient Greece',
  'Black Holes',
  'Vikings',
  'Stoicism',
  'Leonardo da Vinci',
  'Dinosaurs',
];

class _GenerateStoryScreenState extends ConsumerState<GenerateStoryScreen> {
  late final _promptController = TextEditingController(
    text: widget.initialTheme ?? widget.initialMood ?? '',
  );
  int _lengthMinutes = 20;
  BackgroundSound _background = BackgroundSound.none;

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  void _generate() {
    final prompt = _promptController.text.trim();
    if (prompt.isEmpty) return;

    ref
        .read(storyGenerationControllerProvider.notifier)
        .generate(
          StoryGenerationRequest(
            mood: widget.initialMood ?? 'Calm',
            theme: prompt,
            narrator: 'Gentle Guide',
            ageRange: 'Teen & Adult',
            lengthMinutes: _lengthMinutes,
            languageCode: Localizations.localeOf(context).languageCode,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(storyGenerationControllerProvider, (previous, next) {
      next.whenOrNull(
        data: (story) {
          if (story != null && context.mounted) {
            context.push(RoutePaths.storyPreview, extra: story);
          }
        },
        error: (error, _) {
          if (error is Failure && context.mounted) {
            context.showSnackBar(error.message);
          }
        },
      );
    });

    final isLoading = ref.watch(storyGenerationControllerProvider).isLoading;
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final selectedVoiceId = ref.watch(selectedVoiceIdProvider);
    final femaleVoice = voiceOptions.first;
    final maleVoice = voiceOptions.last;
    final interests = ref.watch(personalizationControllerProvider)?.interests;
    final suggestions = interests != null && interests.isNotEmpty
        ? interests
        : _fallbackSuggestions;

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: AppBar(automaticallyImplyLeading: true),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionOverline(l10n.composeOverline),
              const SizedBox(height: AppSpacing.xxs),
              Text(l10n.composeHeadline, style: textTheme.headlineLarge),
              const SizedBox(height: AppSpacing.lg),
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.large),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _promptController,
                      maxLines: 4,
                      minLines: 3,
                      style: textTheme.bodyLarge,
                      decoration: InputDecoration(
                        hintText: l10n.composeHint,
                        filled: false,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: [
                        for (final suggestion in suggestions)
                          _SuggestionChip(
                            label: suggestion,
                            onTap: () => setState(
                              () => _promptController.text = suggestion,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              SectionOverline(l10n.lengthLabel, muted: true),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  for (final length in storyLengths) ...[
                    Expanded(
                      child: _PillOption(
                        label: l10n.minutesShort(length),
                        selected: length == _lengthMinutes,
                        onTap: () => setState(() => _lengthMinutes = length),
                      ),
                    ),
                    if (length != storyLengths.last)
                      const SizedBox(width: AppSpacing.xs),
                  ],
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              SectionOverline(l10n.voiceLabel, muted: true),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: _PillOption(
                      label: l10n.voiceFemale,
                      selected: selectedVoiceId == femaleVoice.id,
                      onTap: () => ref
                          .read(selectedVoiceIdProvider.notifier)
                          .select(femaleVoice.id),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: _PillOption(
                      label: l10n.voiceMale,
                      selected: selectedVoiceId == maleVoice.id,
                      onTap: () => ref
                          .read(selectedVoiceIdProvider.notifier)
                          .select(maleVoice.id),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              SectionOverline(l10n.backgroundLabel, muted: true),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  for (final sound in BackgroundSound.values.skip(1)) ...[
                    Expanded(
                      child: _BackgroundOption(
                        sound: sound,
                        selected: sound == _background,
                        onTap: () => setState(() => _background = sound),
                      ),
                    ),
                    if (sound != BackgroundSound.values.last)
                      const SizedBox(width: AppSpacing.xs),
                  ],
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              PrimaryButton(
                label: l10n.generateStory,
                isLoading: isLoading,
                onPressed: _generate,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  const _SuggestionChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceElevated,
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xxs,
          ),
          child: Text(label, style: Theme.of(context).textTheme.bodySmall),
        ),
      ),
    );
  }
}

class _PillOption extends StatelessWidget {
  const _PillOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: selected ? AppColors.accentPrimary : AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Center(
            child: Text(
              label,
              style: textTheme.labelLarge?.copyWith(
                color: selected
                    ? AppColors.accentOnPrimary
                    : AppColors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BackgroundOption extends StatelessWidget {
  const _BackgroundOption({
    required this.sound,
    required this.selected,
    required this.onTap,
  });

  final BackgroundSound sound;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.medium),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.medium),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.medium),
            border: Border.all(
              color: selected ? AppColors.accentPrimary : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              Icon(
                sound.icon,
                color: selected
                    ? AppColors.accentPrimary
                    : AppColors.textSecondary,
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(sound.label(l10n), style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

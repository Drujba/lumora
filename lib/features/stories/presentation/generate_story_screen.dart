import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/route_paths.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/network/failure.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/context_extensions.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/selectable_chip_group.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/story_generation_controller.dart';
import '../domain/story_generation_request.dart';
import 'story_options.dart';

class GenerateStoryScreen extends ConsumerStatefulWidget {
  const GenerateStoryScreen({super.key});

  @override
  ConsumerState<GenerateStoryScreen> createState() =>
      _GenerateStoryScreenState();
}

class _GenerateStoryScreenState extends ConsumerState<GenerateStoryScreen> {
  String _mood = storyMoods.first;
  String _theme = storyThemes.first;
  String _narrator = storyNarrators.first;
  String _ageRange = storyAgeRanges.first;
  int _lengthMinutes = storyLengths.first;

  void _generate() {
    ref
        .read(storyGenerationControllerProvider.notifier)
        .generate(
          StoryGenerationRequest(
            mood: _mood,
            theme: _theme,
            narrator: _narrator,
            ageRange: _ageRange,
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

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: AppBar(title: Text(l10n.createAStory)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SelectableChipGroup<String>(
                label: l10n.moodLabel,
                options: storyMoods,
                selected: _mood,
                labelBuilder: (value) => moodLabel(l10n, value),
                onSelected: (value) => setState(() => _mood = value),
              ),
              const SizedBox(height: AppSpacing.lg),
              SelectableChipGroup<String>(
                label: l10n.themeLabel,
                options: storyThemes,
                selected: _theme,
                labelBuilder: (value) => themeLabel(l10n, value),
                onSelected: (value) => setState(() => _theme = value),
              ),
              const SizedBox(height: AppSpacing.lg),
              SelectableChipGroup<String>(
                label: l10n.narratorLabel,
                options: storyNarrators,
                selected: _narrator,
                labelBuilder: (value) => narratorLabel(l10n, value),
                onSelected: (value) => setState(() => _narrator = value),
              ),
              const SizedBox(height: AppSpacing.lg),
              SelectableChipGroup<String>(
                label: l10n.ageLabel,
                options: storyAgeRanges,
                selected: _ageRange,
                labelBuilder: (value) => ageRangeLabel(l10n, value),
                onSelected: (value) => setState(() => _ageRange = value),
              ),
              const SizedBox(height: AppSpacing.lg),
              SelectableChipGroup<int>(
                label: l10n.lengthLabel,
                options: storyLengths,
                selected: _lengthMinutes,
                labelBuilder: (value) => l10n.minutesShort(value),
                onSelected: (value) => setState(() => _lengthMinutes = value),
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

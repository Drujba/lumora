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

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: AppBar(title: const Text('Create a Story')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SelectableChipGroup<String>(
                label: 'Mood',
                options: storyMoods,
                selected: _mood,
                labelBuilder: (value) => value,
                onSelected: (value) => setState(() => _mood = value),
              ),
              const SizedBox(height: AppSpacing.lg),
              SelectableChipGroup<String>(
                label: 'Theme',
                options: storyThemes,
                selected: _theme,
                labelBuilder: (value) => value,
                onSelected: (value) => setState(() => _theme = value),
              ),
              const SizedBox(height: AppSpacing.lg),
              SelectableChipGroup<String>(
                label: 'Narrator',
                options: storyNarrators,
                selected: _narrator,
                labelBuilder: (value) => value,
                onSelected: (value) => setState(() => _narrator = value),
              ),
              const SizedBox(height: AppSpacing.lg),
              SelectableChipGroup<String>(
                label: 'Age',
                options: storyAgeRanges,
                selected: _ageRange,
                labelBuilder: (value) => value,
                onSelected: (value) => setState(() => _ageRange = value),
              ),
              const SizedBox(height: AppSpacing.lg),
              SelectableChipGroup<int>(
                label: 'Length',
                options: storyLengths,
                selected: _lengthMinutes,
                labelBuilder: (value) => '$value min',
                onSelected: (value) => setState(() => _lengthMinutes = value),
              ),
              const SizedBox(height: AppSpacing.xl),
              PrimaryButton(
                label: 'Generate Story',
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

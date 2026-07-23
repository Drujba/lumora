import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/story_providers.dart';
import '../domain/story.dart';
import 'widgets/narration_section.dart';

class StoryPreviewScreen extends ConsumerWidget {
  const StoryPreviewScreen({super.key, required this.story});

  final Story story;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final audioAsync = ref.watch(storyAudioProvider(story.id));
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: AppBar(title: Text(l10n.yourStory)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(story.title, style: textTheme.displayMedium),
              const SizedBox(height: AppSpacing.sm),
              Text(story.summary, style: textTheme.bodyMedium),
              const SizedBox(height: AppSpacing.lg),
              audioAsync.when(
                data: (audio) =>
                    NarrationSection(story: story, existingAudio: audio),
                loading: () => const Center(child: LoadingIndicator()),
                error: (error, _) =>
                    NarrationSection(story: story, existingAudio: null),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                story.content,
                style: textTheme.bodyLarge?.copyWith(height: 1.8),
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}

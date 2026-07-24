import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/route_paths.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/section_overline.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../stories/application/story_providers.dart';
import '../../stories/presentation/generate_story_args.dart';
import '../../stories/presentation/story_options.dart';
import '../../stories/presentation/widgets/story_cover_art.dart';

/// Browse entry point into story generation: collections group the
/// user's own stories by theme, moods jump straight into Compose with
/// that mood preselected. Real data throughout — no invented library of
/// stories that don't exist.
class DiscoverScreen extends ConsumerWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final storiesAsync = ref.watch(myStoriesProvider);

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            SectionOverline(l10n.navDiscover),
            const SizedBox(height: AppSpacing.xxs),
            Text(l10n.discoverHeadline, style: textTheme.headlineLarge),
            const SizedBox(height: AppSpacing.xl),
            SectionOverline(l10n.collectionsSectionLabel, muted: true),
            const SizedBox(height: AppSpacing.sm),
            for (final theme in storyThemes) ...[
              _CollectionCard(
                theme: theme,
                count: storiesAsync.maybeWhen(
                  data: (stories) =>
                      stories.where((story) => story.theme == theme).length,
                  orElse: () => 0,
                ),
                onTap: () => context.push(
                  RoutePaths.generateStory,
                  extra: GenerateStoryArgs(theme: theme),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            const SizedBox(height: AppSpacing.sm),
            SectionOverline(l10n.moodsSectionLabel, muted: true),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                for (final mood in storyMoods)
                  _MoodChip(
                    label: moodLabel(l10n, mood),
                    onTap: () => context.push(
                      RoutePaths.generateStory,
                      extra: GenerateStoryArgs(mood: mood),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CollectionCard extends StatelessWidget {
  const _CollectionCard({
    required this.theme,
    required this.count,
    required this.onTap,
  });

  final String theme;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.large),
      onTap: onTap,
      child: SizedBox(
        height: 140,
        child: Stack(
          fit: StackFit.expand,
          children: [
            StoryCoverArt(theme: theme),
            DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.large),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.65),
                  ],
                ),
              ),
            ),
            Positioned(
              left: AppSpacing.md,
              right: AppSpacing.md,
              bottom: AppSpacing.md,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(themeLabel(l10n, theme), style: textTheme.titleLarge),
                  Text(
                    l10n.storyCountPlural(count).toUpperCase(),
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MoodChip extends StatelessWidget {
  const _MoodChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        side: const BorderSide(color: AppColors.surfaceElevated),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ),
    );
  }
}

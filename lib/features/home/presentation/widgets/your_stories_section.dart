import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/section_overline.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../favorites/application/favorites_controller.dart';
import '../../../stories/application/story_providers.dart';
import '../../../stories/presentation/widgets/story_list_tile.dart';

class YourStoriesSection extends ConsumerWidget {
  const YourStoriesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storiesAsync = ref.watch(myStoriesProvider);
    final favoriteIds =
        ref.watch(favoritesControllerProvider).value ?? const <String>{};
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionOverline(l10n.recentStories, muted: true),
        const SizedBox(height: AppSpacing.sm),
        storiesAsync.when(
          data: (stories) {
            if (stories.isEmpty) {
              return Text(l10n.noStoriesYet, style: textTheme.bodyMedium);
            }
            return Column(
              children: stories
                  .map(
                    (story) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: StoryListTile(
                        story: story,
                        isFavorite: favoriteIds.contains(story.id),
                        onToggleFavorite: () => ref
                            .read(favoritesControllerProvider.notifier)
                            .toggle(story.id),
                        onTap: () =>
                            context.push(RoutePaths.storyPreview, extra: story),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: Center(child: LoadingIndicator()),
          ),
          error: (error, _) =>
              Text(l10n.couldNotLoadStories, style: textTheme.bodyMedium),
        ),
      ],
    );
  }
}

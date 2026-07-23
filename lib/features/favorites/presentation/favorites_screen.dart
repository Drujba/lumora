import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/route_paths.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../stories/application/story_providers.dart';
import '../../stories/presentation/widgets/story_list_tile.dart';
import '../application/favorites_controller.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storiesAsync = ref.watch(myStoriesProvider);
    final favoritesAsync = ref.watch(favoritesControllerProvider);
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.favorites, style: textTheme.headlineLarge),
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child: storiesAsync.when(
                  data: (stories) {
                    final favoriteIds =
                        favoritesAsync.value ?? const <String>{};
                    final favoriteStories = stories
                        .where((story) => favoriteIds.contains(story.id))
                        .toList();

                    if (favoriteStories.isEmpty) {
                      return Center(
                        child: Text(
                          l10n.noFavoritesYet,
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium,
                        ),
                      );
                    }

                    return ListView.separated(
                      itemCount: favoriteStories.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: AppSpacing.sm),
                      itemBuilder: (context, index) {
                        final story = favoriteStories[index];
                        return StoryListTile(
                          story: story,
                          isFavorite: true,
                          onToggleFavorite: () => ref
                              .read(favoritesControllerProvider.notifier)
                              .toggle(story.id),
                          onTap: () => context.push(
                            RoutePaths.storyPreview,
                            extra: story,
                          ),
                        );
                      },
                    );
                  },
                  loading: () => const Center(child: LoadingIndicator()),
                  error: (error, _) => Center(
                    child: Text(
                      l10n.couldNotLoadFavorites,
                      style: textTheme.bodyMedium,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

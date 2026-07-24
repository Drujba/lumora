import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/section_overline.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../favorites/application/favorites_controller.dart';
import '../../../stories/domain/story.dart';
import '../../../stories/presentation/story_options.dart';
import '../../../stories/presentation/widgets/story_list_tile.dart';

/// Groups the user's own stories by their most-repeated theme — real
/// grouping over their own history, not a fabricated recommendation model.
/// Only rendered when at least two stories share a theme.
class BecauseYouLikeSection extends ConsumerWidget {
  const BecauseYouLikeSection({super.key, required this.stories});

  final List<Story> stories;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final favoriteIds =
        ref.watch(favoritesControllerProvider).value ?? const <String>{};

    final counts = <String, int>{};
    for (final story in stories) {
      counts[story.theme] = (counts[story.theme] ?? 0) + 1;
    }
    final repeated = counts.entries.where((entry) => entry.value >= 2).toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    if (repeated.isEmpty) return const SizedBox.shrink();

    final topTheme = repeated.first.key;
    final matches = stories
        .where((story) => story.theme == topTheme)
        .take(3)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionOverline(
          l10n.becauseYouLike(themeLabel(l10n, topTheme)),
          muted: true,
        ),
        const SizedBox(height: AppSpacing.sm),
        for (final story in matches)
          Padding(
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
      ],
    );
  }
}

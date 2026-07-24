import 'package:flutter/material.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/story.dart';
import '../story_options.dart' show themeLabel;
import 'story_cover_art.dart';

/// A single card in the Library grid: cover art with a favorite toggle
/// and play badge overlaid, title and theme/length underneath.
class StoryGridTile extends StatelessWidget {
  const StoryGridTile({
    super.key,
    required this.story,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onTap,
  });

  final Story story;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.large),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Stack(
              children: [
                Positioned.fill(child: StoryCoverArt(theme: story.theme)),
                Positioned(
                  right: AppSpacing.xxs,
                  top: AppSpacing.xxs,
                  child: _RoundIconButton(
                    icon: isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: isFavorite ? AppColors.error : Colors.white,
                    onPressed: onToggleFavorite,
                  ),
                ),
                Positioned(
                  right: AppSpacing.xxs,
                  bottom: AppSpacing.xxs,
                  child: _RoundIconButton(
                    icon: Icons.play_arrow_rounded,
                    background: AppColors.accentPrimary,
                    color: AppColors.accentOnPrimary,
                    onPressed: onTap,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            story.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleMedium,
          ),
          Text(
            '${themeLabel(l10n, story.theme)} · ${l10n.minutesShort(story.lengthMinutes)}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({
    required this.icon,
    required this.onPressed,
    this.color = Colors.white,
    this.background,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final Color color;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background ?? Colors.black.withValues(alpha: 0.35),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 18, color: color),
        ),
      ),
    );
  }
}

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
import '../../stories/application/surprise_me_controller.dart';
import 'widgets/because_you_like_section.dart';
import 'widgets/continue_listening_card.dart';
import 'widgets/surprise_me_card.dart';
import 'widgets/your_stories_section.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final storiesAsync = ref.watch(myStoriesProvider);
    final stories = storiesAsync.value ?? const [];

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.md),
              SectionOverline(l10n.tonightOverline),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                _greetingForHour(l10n, DateTime.now().hour),
                style: textTheme.headlineLarge,
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(l10n.homeSubtitle, style: textTheme.bodyMedium),
              const SizedBox(height: AppSpacing.lg),
              _SearchBar(hint: l10n.homeSearchHint),
              const SizedBox(height: AppSpacing.lg),
              SurpriseMeCard(
                onTap: () => _startSurpriseMe(context, ref),
              ),
              if (stories.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xl),
                SectionOverline(l10n.continueListening, muted: true),
                const SizedBox(height: AppSpacing.sm),
                ContinueListeningCard(
                  story: stories.first,
                  onTap: () => context.push(
                    RoutePaths.storyPreview,
                    extra: stories.first,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                BecauseYouLikeSection(stories: stories),
              ],
              const SizedBox(height: AppSpacing.xl),
              const YourStoriesSection(),
            ],
          ),
        ),
      ),
    );
  }

  void _startSurpriseMe(BuildContext context, WidgetRef ref) {
    ref
        .read(surpriseMeControllerProvider.notifier)
        .generate(languageCode: Localizations.localeOf(context).languageCode);
    context.push(RoutePaths.surpriseMe);
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.hint});

  final String hint;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        onTap: () => context.push(RoutePaths.generateStory),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              const Icon(Icons.search_rounded, color: AppColors.textMuted),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  hint,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _greetingForHour(AppLocalizations l10n, int hour) {
  if (hour < 12) return l10n.greetingMorning;
  if (hour < 17) return l10n.greetingAfternoon;
  return l10n.greetingEvening;
}

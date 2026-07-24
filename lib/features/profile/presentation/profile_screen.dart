import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/route_paths.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/section_overline.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/application/auth_providers.dart';
import '../../onboarding/application/personalization_providers.dart';
import '../../player/application/default_sleep_timer_provider.dart';
import '../../player/domain/sleep_timer_option.dart';
import '../../stories/application/story_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateChangesProvider).value;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final label = (user == null || user.isAnonymous)
        ? l10n.profileGuest
        : (user.email ?? l10n.profileSignedIn);
    final stories = ref.watch(myStoriesProvider).value ?? const [];
    final totalMinutes = stories.fold<int>(
      0,
      (sum, story) => sum + story.lengthMinutes,
    );
    final defaultSleepTimer = ref.watch(defaultSleepTimerProvider);
    final interestsCount =
        ref.watch(personalizationControllerProvider)?.interests.length ?? 0;

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            SectionOverline(l10n.profileTitle),
            const SizedBox(height: AppSpacing.xxs),
            Text(l10n.profileHeadline, style: textTheme.headlineLarge),
            const SizedBox(height: AppSpacing.lg),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.medium),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: AppColors.accentPrimary,
                    child: Icon(
                      Icons.person_rounded,
                      color: AppColors.accentOnPrimary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(label, style: textTheme.titleMedium),
                        Text(
                          l10n.profileStats(
                            l10n.storyCountPlural(stories.length),
                            l10n.hoursOfStories((totalMinutes / 60).round()),
                          ),
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            _PremiumCard(l10n: l10n),
            const SizedBox(height: AppSpacing.lg),
            _SettingsListTile(
              icon: Icons.auto_awesome_rounded,
              label: l10n.interests,
              trailing: l10n.topicCountPlural(interestsCount),
              onTap: () => context.push(RoutePaths.editInterests),
            ),
            _SettingsListTile(
              icon: Icons.bedtime_outlined,
              label: l10n.defaultSleepTimer,
              trailing: defaultSleepTimer.label(l10n),
              onTap: () => _showDefaultSleepTimerSheet(context, ref, l10n),
            ),
            _SettingsListTile(
              icon: Icons.notifications_outlined,
              label: l10n.bedtimeReminder,
              onTap: () =>
                  _showComingSoon(context, l10n, l10n.bedtimeReminder),
            ),
            _SettingsListTile(
              icon: Icons.language_rounded,
              label: l10n.settingsLanguage,
              onTap: () => context.push(RoutePaths.settings),
            ),
            _SettingsListTile(
              icon: Icons.help_outline_rounded,
              label: l10n.helpAndFeedback,
              onTap: () => showDialog<void>(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(l10n.helpAndFeedback),
                  content: Text(l10n.helpAndFeedbackBody),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              ),
            ),
            _SettingsListTile(
              icon: Icons.logout_rounded,
              label: l10n.signOut,
              onTap: () => ref.read(authRepositoryProvider).signOut(),
            ),
          ],
        ),
      ),
    );
  }
}

void _showComingSoon(BuildContext context, AppLocalizations l10n, String title) {
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(l10n.comingSoonBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}

void _showDefaultSleepTimerSheet(
  BuildContext context,
  WidgetRef ref,
  AppLocalizations l10n,
) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppRadius.large),
      ),
    ),
    builder: (sheetContext) => SafeArea(
      child: RadioGroup<SleepTimerOption>(
        groupValue: ref.read(defaultSleepTimerProvider),
        onChanged: (value) {
          if (value == null) return;
          ref.read(defaultSleepTimerProvider.notifier).select(value);
          Navigator.of(sheetContext).pop();
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSpacing.md),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Text(
                l10n.defaultSleepTimer,
                style: Theme.of(sheetContext).textTheme.titleMedium,
              ),
            ),
            for (final option in SleepTimerOption.values)
              RadioListTile<SleepTimerOption>(
                title: Text(option.label(l10n)),
                value: option,
                activeColor: AppColors.accentPrimary,
              ),
            const SizedBox(height: AppSpacing.sm),
          ],
        ),
      ),
    ),
  );
}

class _PremiumCard extends StatelessWidget {
  const _PremiumCard({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.surfaceElevated,
            AppColors.surfaceElevated.withValues(alpha: 0.6),
          ],
        ),
        borderRadius: BorderRadius.circular(AppRadius.large),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.workspace_premium_rounded, color: AppColors.accentGlow),
              const SizedBox(width: AppSpacing.xs),
              Text(
                l10n.premiumTitle.toUpperCase(),
                style: textTheme.labelSmall,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(l10n.premiumHeadline, style: textTheme.titleLarge),
          const SizedBox(height: AppSpacing.md),
          PrimaryButton(
            label: l10n.premiumCta,
            onPressed: () => showDialog<void>(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(l10n.premiumTitle),
                content: Text(l10n.premiumComingSoonBody),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('OK'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsListTile extends StatelessWidget {
  const _SettingsListTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final String? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppColors.textSecondary),
      title: Text(label, style: textTheme.bodyLarge),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing != null) ...[
            Text(trailing!, style: textTheme.bodyMedium),
            const SizedBox(width: AppSpacing.xxs),
          ],
          const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
        ],
      ),
      onTap: onTap,
    );
  }
}

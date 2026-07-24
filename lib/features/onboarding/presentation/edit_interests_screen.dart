import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../stories/presentation/voice_options.dart';
import '../application/personalization_providers.dart';
import '../domain/onboarding_intent.dart';
import '../domain/personalization_profile.dart';
import 'widgets/interests_grid.dart';

/// Lets the user revisit their onboarding interests afterward — saves on
/// every toggle, no separate "Save" step, matching how the rest of
/// Profile's settings behave.
class EditInterestsScreen extends ConsumerWidget {
  const EditInterestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final profile = ref.watch(personalizationControllerProvider);
    final interests = profile?.interests.toSet() ?? const <String>{};

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: AppBar(title: Text(l10n.editInterestsTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: InterestsGrid(
            selected: interests,
            onToggle: (topic) {
              final updated = {...interests};
              if (!updated.add(topic)) updated.remove(topic);

              final current = profile;
              final next = PersonalizationProfile(
                intent: current?.intent ?? OnboardingIntent.mix,
                interests: updated.toList(),
                narratorVoiceId:
                    current?.narratorVoiceId ?? voiceOptions.first.id,
                bedtimeMinutesSinceMidnight:
                    current?.bedtimeMinutesSinceMidnight,
              );
              ref.read(personalizationControllerProvider.notifier).save(next);
            },
          ),
        ),
      ),
    );
  }
}

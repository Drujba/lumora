import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/route_paths.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/gradient_background.dart';
import '../../../core/widgets/page_indicator.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../stories/presentation/voice_options.dart';
import '../application/onboarding_providers.dart';
import '../application/personalization_providers.dart';
import '../domain/onboarding_intent.dart';
import '../domain/personalization_profile.dart';
import 'widgets/interests_grid.dart';
import 'widgets/narrator_preview_card.dart';

const _stepCount = 5;

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  int _step = 0;
  OnboardingIntent? _intent;
  final Set<String> _interests = {};
  String? _narratorVoiceId;
  int? _bedtimeMinutes;

  bool get _canProceed => switch (_step) {
    1 => _intent != null,
    2 => _interests.length >= 3,
    3 => _narratorVoiceId != null,
    _ => true,
  };

  void _next() {
    if (_step < _stepCount - 1) {
      setState(() => _step++);
    } else {
      _complete();
    }
  }

  void _back() => setState(() => _step--);

  Future<void> _complete() async {
    final profile = PersonalizationProfile(
      intent: _intent ?? OnboardingIntent.mix,
      interests: _interests.toList(),
      narratorVoiceId: _narratorVoiceId ?? voiceOptions.first.id,
      bedtimeMinutesSinceMidnight: _bedtimeMinutes,
    );
    await ref.read(personalizationControllerProvider.notifier).save(profile);
    await ref.read(onboardingRepositoryProvider).completeOnboarding();
    if (mounted) context.go(RoutePaths.auth);
  }

  Future<void> _pickBedtime() async {
    final initial = _bedtimeMinutes != null
        ? TimeOfDay(hour: _bedtimeMinutes! ~/ 60, minute: _bedtimeMinutes! % 60)
        : const TimeOfDay(hour: 22, minute: 0);

    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked != null) {
      setState(() => _bedtimeMinutes = picked.hour * 60 + picked.minute);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs,
                ),
                child: Row(
                  children: [
                    if (_step > 0)
                      IconButton(
                        onPressed: _back,
                        icon: const Icon(Icons.arrow_back_rounded),
                      )
                    else
                      const SizedBox(width: 48),
                    const Spacer(),
                    if (_step < _stepCount - 1)
                      TextButton(
                        onPressed: _complete,
                        child: Text(l10n.onboardingSkipAll),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                  child: switch (_step) {
                    0 => _WelcomeStep(l10n: l10n),
                    1 => _IntentStep(
                      l10n: l10n,
                      selected: _intent,
                      onSelected: (value) => setState(() => _intent = value),
                    ),
                    2 => _InterestsStep(l10n: l10n, grid: InterestsGrid(
                        selected: _interests,
                        onToggle: (topic) => setState(() {
                          if (!_interests.add(topic)) _interests.remove(topic);
                        }),
                      )),
                    3 => _NarratorStep(
                      l10n: l10n,
                      selectedVoiceId: _narratorVoiceId,
                      onSelected: (id) => setState(() => _narratorVoiceId = id),
                    ),
                    _ => _BedtimeStep(
                      l10n: l10n,
                      bedtimeMinutes: _bedtimeMinutes,
                      onTap: _pickBedtime,
                    ),
                  },
                ),
              ),
              PageIndicator(pageCount: _stepCount, currentPage: _step),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: PrimaryButton(
                  label: _step == _stepCount - 1
                      ? l10n.onboardingGetStarted
                      : l10n.onboardingNext,
                  onPressed: _canProceed ? _next : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeStep extends StatelessWidget {
  const _WelcomeStep({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: AppColors.moonGlowGradient),
          ),
          child: const Icon(Icons.nights_stay_rounded, size: 56, color: Colors.white),
        ),
        const SizedBox(height: AppSpacing.xxl),
        Text(
          l10n.onboardingSlide1Title,
          textAlign: TextAlign.center,
          style: textTheme.headlineLarge,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.onboardingSlide1Description,
          textAlign: TextAlign.center,
          style: textTheme.bodyLarge,
        ),
      ],
    );
  }
}

class _StepHeader extends StatelessWidget {
  const _StepHeader({required this.question, this.hint});

  final String question;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(question, style: textTheme.headlineMedium),
          if (hint != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(hint!, style: textTheme.bodyMedium),
          ],
        ],
      ),
    );
  }
}

class _IntentStep extends StatelessWidget {
  const _IntentStep({
    required this.l10n,
    required this.selected,
    required this.onSelected,
  });

  final AppLocalizations l10n;
  final OnboardingIntent? selected;
  final ValueChanged<OnboardingIntent> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _StepHeader(question: l10n.onboardingIntentQuestion),
          for (final intent in OnboardingIntent.values)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: _SelectableRow(
                label: intent.label(l10n),
                selected: selected == intent,
                onTap: () => onSelected(intent),
              ),
            ),
        ],
      ),
    );
  }
}

class _InterestsStep extends StatelessWidget {
  const _InterestsStep({required this.l10n, required this.grid});

  final AppLocalizations l10n;
  final Widget grid;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _StepHeader(
            question: l10n.onboardingInterestsQuestion,
            hint: l10n.onboardingInterestsHint,
          ),
          grid,
        ],
      ),
    );
  }
}

class _NarratorStep extends StatelessWidget {
  const _NarratorStep({
    required this.l10n,
    required this.selectedVoiceId,
    required this.onSelected,
  });

  final AppLocalizations l10n;
  final String? selectedVoiceId;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _StepHeader(
            question: l10n.onboardingNarratorQuestion,
            hint: l10n.onboardingNarratorHint,
          ),
          for (final voice in voiceOptions)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: NarratorPreviewCard(
                voice: voice,
                selected: selectedVoiceId == voice.id,
                onSelected: () => onSelected(voice.id),
              ),
            ),
        ],
      ),
    );
  }
}

class _BedtimeStep extends StatelessWidget {
  const _BedtimeStep({
    required this.l10n,
    required this.bedtimeMinutes,
    required this.onTap,
  });

  final AppLocalizations l10n;
  final int? bedtimeMinutes;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = bedtimeMinutes != null
        ? TimeOfDay(
            hour: bedtimeMinutes! ~/ 60,
            minute: bedtimeMinutes! % 60,
          ).format(context)
        : '--:--';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _StepHeader(
          question: l10n.onboardingBedtimeQuestion,
          hint: l10n.onboardingBedtimeHint,
        ),
        const SizedBox(height: AppSpacing.lg),
        Material(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.large),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.large),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.bedtime_outlined, color: AppColors.accentPrimary),
                  const SizedBox(width: AppSpacing.sm),
                  Text(label, style: Theme.of(context).textTheme.headlineMedium),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SelectableRow extends StatelessWidget {
  const _SelectableRow({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.large),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.large),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.large),
            border: Border.all(
              color: selected ? AppColors.accentPrimary : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(label, style: Theme.of(context).textTheme.titleMedium),
              ),
              if (selected)
                const Icon(Icons.check_circle_rounded, color: AppColors.accentPrimary),
            ],
          ),
        ),
      ),
    );
  }
}

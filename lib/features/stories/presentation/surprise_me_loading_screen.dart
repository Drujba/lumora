import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/route_paths.dart';
import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/surprise_me_controller.dart';

/// Shown while "Surprise Me" generates a story and its narration.
///
/// No progress bar or percentage — there isn't real granular progress to
/// report across two sequential AI calls, so this leans on a calm visual
/// and slowly rotating reassurance instead of a technical-feeling spinner.
class SurpriseMeLoadingScreen extends ConsumerStatefulWidget {
  const SurpriseMeLoadingScreen({super.key});

  @override
  ConsumerState<SurpriseMeLoadingScreen> createState() =>
      _SurpriseMeLoadingScreenState();
}

class _SurpriseMeLoadingScreenState
    extends ConsumerState<SurpriseMeLoadingScreen> {
  late final Timer _phraseTimer;
  int _phraseIndex = 0;

  @override
  void initState() {
    super.initState();
    _phraseTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (mounted) setState(() => _phraseIndex = (_phraseIndex + 1) % 3);
    });
  }

  @override
  void dispose() {
    _phraseTimer.cancel();
    super.dispose();
  }

  void _retry() {
    ref
        .read(surpriseMeControllerProvider.notifier)
        .generate(languageCode: Localizations.localeOf(context).languageCode);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final phrases = [
      l10n.surpriseMeLoading1,
      l10n.surpriseMeLoading2,
      l10n.surpriseMeLoading3,
    ];

    ref.listen(surpriseMeControllerProvider, (previous, next) {
      next.whenOrNull(
        data: (args) {
          if (args != null && context.mounted) {
            context.pushReplacement(RoutePaths.player, extra: args);
          }
        },
      );
    });

    final hasError = ref.watch(surpriseMeControllerProvider).hasError;

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: hasError
                ? _ErrorState(message: l10n.surpriseMeError, onRetry: _retry)
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                            width: 120,
                            height: 120,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: AppColors.moonGlowGradient,
                              ),
                            ),
                            child: const Icon(
                              Icons.auto_awesome_rounded,
                              size: 48,
                              color: AppColors.accentOnPrimary,
                            ),
                          )
                          .animate(onPlay: (controller) => controller.repeat(reverse: true))
                          .scale(
                            begin: const Offset(0.92, 0.92),
                            end: const Offset(1.05, 1.05),
                            duration: AppDurations.slow * 3,
                            curve: Curves.easeInOut,
                          ),
                      const SizedBox(height: AppSpacing.xl),
                      AnimatedSwitcher(
                        duration: AppDurations.medium,
                        child: Text(
                          phrases[_phraseIndex],
                          key: ValueKey(_phraseIndex),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.nights_stay_outlined,
          color: AppColors.textMuted,
          size: 40,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          message,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: AppSpacing.lg),
        PrimaryButton(label: l10n.tryAgain, onPressed: onRetry),
      ],
    );
  }
}

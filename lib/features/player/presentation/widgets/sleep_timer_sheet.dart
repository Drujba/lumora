import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/sleep_timer_controller.dart';
import '../../domain/sleep_timer_option.dart';

/// Bottom sheet for picking how long narration keeps playing before it
/// fades out. Opened from [PlayerScreen]'s sleep-timer app bar action.
class SleepTimerSheet extends ConsumerWidget {
  const SleepTimerSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.lg),
        ),
      ),
      builder: (_) => const SleepTimerSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(
      sleepTimerControllerProvider.select((state) => state.option),
    );
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      child: RadioGroup<SleepTimerOption>(
        groupValue: selected,
        onChanged: (value) {
          if (value == null) return;
          final controller = ref.read(sleepTimerControllerProvider.notifier);
          if (value == SleepTimerOption.off) {
            controller.cancel();
          } else {
            controller.start(value);
          }
          Navigator.of(context).pop();
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSpacing.md),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Text(
                l10n.sleepTimerTitle,
                style: Theme.of(context).textTheme.titleMedium,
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
    );
  }
}

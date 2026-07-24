import 'package:flutter/material.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/generated/app_localizations.dart';

/// The flagship "we choose for you" action — a single tap generates and
/// narrates a story with zero configuration.
class SurpriseMeCard extends StatelessWidget {
  const SurpriseMeCard({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(AppRadius.large),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.large),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: AppColors.moonGlowGradient),
            borderRadius: BorderRadius.circular(AppRadius.large),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.auto_awesome_rounded,
                color: AppColors.accentOnPrimary,
                size: 32,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.surpriseMeTitle,
                      style: textTheme.titleLarge?.copyWith(
                        color: AppColors.accentOnPrimary,
                      ),
                    ),
                    Text(
                      l10n.surpriseMeSubtitle,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.accentOnPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.accentOnPrimary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

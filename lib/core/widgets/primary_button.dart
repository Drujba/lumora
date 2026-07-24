import 'package:flutter/material.dart';

import '../constants/app_durations.dart';
import '../theme/app_colors.dart';
import 'loading_indicator.dart';

/// Full-width primary call-to-action button with a built-in loading state.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        child: AnimatedSwitcher(
          duration: AppDurations.fast,
          child: isLoading
              ? const LoadingIndicator(
                  size: 20,
                  color: AppColors.accentOnPrimary,
                )
              : Text(label, key: ValueKey(label)),
        ),
      ),
    );
  }
}

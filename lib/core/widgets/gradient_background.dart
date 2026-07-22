import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Full-bleed night-sky gradient used behind splash, onboarding, and auth.
class GradientBackground extends StatelessWidget {
  const GradientBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: AppColors.nightGradient,
        ),
      ),
      child: child,
    );
  }
}

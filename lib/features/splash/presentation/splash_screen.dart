import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_config.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/gradient_background.dart';
import '../application/splash_controller.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(splashDestinationProvider, (previous, next) {
      next.whenData((destination) {
        if (context.mounted) context.go(destination);
      });
    });

    return Scaffold(
      body: GradientBackground(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                  const Icon(
                    Icons.nights_stay_rounded,
                    size: 64,
                    color: AppColors.accentGlow,
                  )
                  .animate()
                  .fadeIn(duration: 600.ms)
                  .scale(
                    begin: const Offset(0.85, 0.85),
                    end: const Offset(1, 1),
                    curve: Curves.easeOutCubic,
                  ),
              const SizedBox(height: AppSpacing.md),
              Text(
                AppConfig.appName,
                style: Theme.of(context).textTheme.headlineLarge,
              ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
            ],
          ),
        ),
      ),
    );
  }
}

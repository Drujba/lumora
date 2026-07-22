import 'package:flutter/material.dart';

import '../../../core/widgets/gradient_background.dart';

/// Temporary routing target — replaced when the onboarding feature is built.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: Center(
          child: Text(
            'Onboarding',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/widgets/gradient_background.dart';

/// Temporary routing target — replaced when the authentication feature is built.
class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: Center(
          child: Text(
            'Sign In',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
    );
  }
}

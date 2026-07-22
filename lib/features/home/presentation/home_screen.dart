import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Temporary routing target — replaced when the home feature is built.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: Center(
        child: Text('Home', style: Theme.of(context).textTheme.headlineMedium),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Temporary tab content — favorites depends on the stories feature, which
/// hasn't been built yet.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: Center(
        child: Text(
          'Favorites',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}

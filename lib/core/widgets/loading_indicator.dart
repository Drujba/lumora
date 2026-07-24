import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// App-wide loading spinner, sized for inline or full-screen use.
class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key, this.size = 28, this.color});

  final double size;

  /// Defaults to [AppColors.accentPrimary], which reads well on dark
  /// backgrounds. Pass [AppColors.accentOnPrimary] when placing this on
  /// top of an accent-filled surface instead (e.g. inside [PrimaryButton]).
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: 2.5,
        valueColor: AlwaysStoppedAnimation<Color>(
          color ?? AppColors.accentPrimary,
        ),
      ),
    );
  }
}

class FullScreenLoading extends StatelessWidget {
  const FullScreenLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: LoadingIndicator(size: 36)));
  }
}

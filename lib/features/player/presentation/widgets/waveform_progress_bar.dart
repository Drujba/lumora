import 'dart:math';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Stylized bar-based progress control.
///
/// Bar heights are a deterministic pseudo-random pattern seeded from
/// [seed] (the story id) — decorative, not derived from the audio's real
/// amplitude, since this app doesn't analyze the audio file.
class WaveformProgressBar extends StatelessWidget {
  const WaveformProgressBar({
    super.key,
    required this.seed,
    required this.progress,
    required this.onSeek,
  });

  final String seed;

  /// 0.0-1.0.
  final double progress;

  /// Called with the seeked fraction (0.0-1.0) on tap or drag.
  final ValueChanged<double> onSeek;

  static const _barCount = 40;

  List<double> _heights() {
    final random = Random(seed.hashCode);
    return List.generate(_barCount, (_) => 0.25 + random.nextDouble() * 0.75);
  }

  @override
  Widget build(BuildContext context) {
    final heights = _heights();
    final progressBarIndex = (progress.clamp(0.0, 1.0) * _barCount).floor();

    return LayoutBuilder(
      builder: (context, constraints) {
        void seekFromLocalX(double localX) {
          onSeek((localX / constraints.maxWidth).clamp(0.0, 1.0));
        }

        return GestureDetector(
          onTapDown: (details) => seekFromLocalX(details.localPosition.dx),
          onHorizontalDragUpdate: (details) =>
              seekFromLocalX(details.localPosition.dx),
          child: SizedBox(
            height: 40,
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                for (var i = 0; i < _barCount; i++) ...[
                  if (i != 0) const SizedBox(width: 2),
                  Expanded(
                    child: FractionallySizedBox(
                      heightFactor: heights[i],
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: i <= progressBarIndex
                              ? AppColors.accentPrimary
                              : AppColors.surfaceElevated,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Small-caps, letter-spaced section label.
///
/// Defaults to the accent-colored screen-level overline (e.g. "YOUR
/// LIBRARY" above "Saved stories"). Pass [muted] for a quieter subsection
/// heading within a screen (e.g. "COLLECTIONS", "MOODS").
class SectionOverline extends StatelessWidget {
  const SectionOverline(this.label, {super.key, this.muted = false});

  final String label;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelSmall;
    return Text(
      label.toUpperCase(),
      style: muted ? style?.copyWith(color: AppColors.textMuted) : style,
    );
  }
}

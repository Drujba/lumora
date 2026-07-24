import 'package:flutter/material.dart';

/// Dark-first palette: deep night backgrounds with a warm gold moon-glow
/// accent. Inspired by Calm, Headspace, and Endel.
abstract final class AppColors {
  // Backgrounds
  static const Color backgroundPrimary = Color(0xFF0A0D14);
  static const Color backgroundSecondary = Color(0xFF10141F);
  static const Color surface = Color(0xFF161B27);
  static const Color surfaceElevated = Color(0xFF212739);

  // Brand / accent
  static const Color accentPrimary = Color(0xFFEFC875);
  static const Color accentSecondary = Color(0xFFC9A96C);
  static const Color accentGlow = Color(0xFFF7D48C);

  /// Text/icon color placed on top of an [accentPrimary]-filled surface
  /// (buttons, the play-button circle) — [accentPrimary] is light, so a
  /// dark foreground is needed for contrast instead of white.
  static const Color accentOnPrimary = Color(0xFF241C0A);

  // Text
  static const Color textPrimary = Color(0xFFF5F1E6);
  static const Color textSecondary = Color(0xFFAFA99B);
  static const Color textMuted = Color(0xFF7A7568);

  // Semantic
  static const Color success = Color(0xFF6FCF97);
  static const Color error = Color(0xFFEF6C6C);
  static const Color warning = Color(0xFFF2C572);

  // Gradients
  static const List<Color> nightGradient = [
    Color(0xFF0A0D14),
    Color(0xFF10131D),
    Color(0xFF161A26),
  ];

  static const List<Color> moonGlowGradient = [
    Color(0xFFF7D48C),
    Color(0xFFD9A857),
  ];
}

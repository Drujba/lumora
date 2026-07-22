import 'package:flutter/material.dart';

/// Dark-first palette: deep night backgrounds with a soft moon-glow accent.
/// Inspired by Calm, Headspace, and Endel.
abstract final class AppColors {
  // Backgrounds
  static const Color backgroundPrimary = Color(0xFF0B0E1A);
  static const Color backgroundSecondary = Color(0xFF12162A);
  static const Color surface = Color(0xFF1A1F35);
  static const Color surfaceElevated = Color(0xFF232945);

  // Brand / accent
  static const Color accentPrimary = Color(0xFF8B7FF0);
  static const Color accentSecondary = Color(0xFF5FA8E8);
  static const Color accentGlow = Color(0xFFF5C97B);

  // Text
  static const Color textPrimary = Color(0xFFF4F3F9);
  static const Color textSecondary = Color(0xFFA9AABF);
  static const Color textMuted = Color(0xFF6D6E85);

  // Semantic
  static const Color success = Color(0xFF6FCF97);
  static const Color error = Color(0xFFEF6C6C);
  static const Color warning = Color(0xFFF2C572);

  // Gradients
  static const List<Color> nightGradient = [
    Color(0xFF0B0E1A),
    Color(0xFF1A1240),
    Color(0xFF2C1B4D),
  ];

  static const List<Color> moonGlowGradient = [
    Color(0xFF8B7FF0),
    Color(0xFF5FA8E8),
  ];
}

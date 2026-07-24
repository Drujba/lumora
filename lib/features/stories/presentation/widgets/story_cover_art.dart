import 'package:flutter/material.dart';

import '../../../../core/constants/app_radius.dart';

/// Deterministic gradient-and-icon placeholder standing in for the AI
/// cover art the product spec describes but this app doesn't generate
/// yet — the same [theme] always renders the same look, so it reads as
/// a stable "cover" per story rather than random noise.
class StoryCoverArt extends StatelessWidget {
  const StoryCoverArt({super.key, required this.theme, this.borderRadius});

  final String theme;
  final BorderRadius? borderRadius;

  static const _palettes = <String, List<Color>>{
    'Enchanted Forest': [Color(0xFF1F3A2E), Color(0xFF3D6B4F)],
    'Ocean Voyage': [Color(0xFF0E2A3D), Color(0xFF1F6F8B)],
    'Outer Space': [Color(0xFF161235), Color(0xFF3B2F6B)],
    'Cozy Cottage': [Color(0xFF3A2417), Color(0xFF7A5233)],
    'Mountain Journey': [Color(0xFF23303D), Color(0xFF4C6B7A)],
  };

  static const _icons = <String, IconData>{
    'Enchanted Forest': Icons.forest_rounded,
    'Ocean Voyage': Icons.waves_rounded,
    'Outer Space': Icons.auto_awesome_rounded,
    'Cozy Cottage': Icons.cottage_rounded,
    'Mountain Journey': Icons.terrain_rounded,
  };

  static const _fallbackPalette = [Color(0xFF1A1F2E), Color(0xFF2E3A50)];

  @override
  Widget build(BuildContext context) {
    final colors = _palettes[theme] ?? _fallbackPalette;
    final icon = _icons[theme] ?? Icons.nights_stay_rounded;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? BorderRadius.circular(AppRadius.large),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: Center(
        child: Icon(icon, color: Colors.white.withValues(alpha: 0.85), size: 32),
      ),
    );
  }
}

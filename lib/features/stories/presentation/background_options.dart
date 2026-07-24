import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';

/// A selectable ambient background sound for narration.
///
/// Picking one here only records the user's intent — actual mixed
/// playback needs a real ambient audio asset per option, which this app
/// doesn't ship yet. The player's background-sound mixer is where this
/// would plug in once those assets exist.
enum BackgroundSound {
  none,
  rain,
  ocean,
  forest,
  fireplace;

  IconData get icon => switch (this) {
    BackgroundSound.none => Icons.not_interested_rounded,
    BackgroundSound.rain => Icons.water_drop_rounded,
    BackgroundSound.ocean => Icons.waves_rounded,
    BackgroundSound.forest => Icons.forest_rounded,
    BackgroundSound.fireplace => Icons.local_fire_department_rounded,
  };

  String label(AppLocalizations l10n) => switch (this) {
    BackgroundSound.none => l10n.backgroundNone,
    BackgroundSound.rain => l10n.backgroundRain,
    BackgroundSound.ocean => l10n.backgroundOcean,
    BackgroundSound.forest => l10n.backgroundForest,
    BackgroundSound.fireplace => l10n.backgroundFireplace,
  };
}

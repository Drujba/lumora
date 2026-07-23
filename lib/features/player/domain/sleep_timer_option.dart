import '../../../l10n/generated/app_localizations.dart';

/// A selectable sleep-timer duration for the player screen.
enum SleepTimerOption {
  off(null),
  fiveMinutes(Duration(minutes: 5)),
  fifteenMinutes(Duration(minutes: 15)),
  thirtyMinutes(Duration(minutes: 30)),
  fortyFiveMinutes(Duration(minutes: 45)),
  sixtyMinutes(Duration(minutes: 60));

  const SleepTimerOption(this.duration);

  /// Countdown length, or `null` for [off].
  final Duration? duration;

  String label(AppLocalizations l10n) {
    final duration = this.duration;
    return duration == null
        ? l10n.sleepTimerOff
        : l10n.sleepTimerMinutes(duration.inMinutes);
  }
}

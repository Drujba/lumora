/// A selectable sleep-timer duration for the player screen.
enum SleepTimerOption {
  off(null, 'Off'),
  fiveMinutes(Duration(minutes: 5), '5 minutes'),
  fifteenMinutes(Duration(minutes: 15), '15 minutes'),
  thirtyMinutes(Duration(minutes: 30), '30 minutes'),
  fortyFiveMinutes(Duration(minutes: 45), '45 minutes'),
  sixtyMinutes(Duration(minutes: 60), '60 minutes');

  const SleepTimerOption(this.duration, this.label);

  /// Countdown length, or `null` for [off].
  final Duration? duration;

  final String label;
}

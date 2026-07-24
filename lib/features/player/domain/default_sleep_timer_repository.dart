import 'sleep_timer_option.dart';

abstract interface class DefaultSleepTimerRepository {
  SleepTimerOption get();

  Future<void> set(SleepTimerOption option);
}

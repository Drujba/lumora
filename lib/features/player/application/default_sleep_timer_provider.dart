import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/shared_preferences_provider.dart';
import '../data/default_sleep_timer_repository_impl.dart';
import '../domain/default_sleep_timer_repository.dart';
import '../domain/sleep_timer_option.dart';

final defaultSleepTimerRepositoryProvider =
    Provider<DefaultSleepTimerRepository>((ref) {
      return DefaultSleepTimerRepositoryImpl(
        ref.watch(sharedPreferencesProvider),
      );
    });

/// The user's preferred sleep-timer duration, shown and edited from
/// Profile. Purely a stored preference for now — it isn't read by
/// [SleepTimerController] yet, so picking one here doesn't auto-start a
/// timer when a story is opened.
class DefaultSleepTimerController extends Notifier<SleepTimerOption> {
  @override
  SleepTimerOption build() {
    return ref.watch(defaultSleepTimerRepositoryProvider).get();
  }

  Future<void> select(SleepTimerOption option) async {
    await ref.read(defaultSleepTimerRepositoryProvider).set(option);
    state = option;
  }
}

final defaultSleepTimerProvider =
    NotifierProvider<DefaultSleepTimerController, SleepTimerOption>(
      DefaultSleepTimerController.new,
    );

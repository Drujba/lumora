import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lumora/features/player/application/sleep_timer_controller.dart';
import 'package:lumora/features/player/domain/sleep_timer_option.dart';

void main() {
  test('counts down and signals expiry once the duration elapses', () {
    fakeAsync((async) {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      container.listen(sleepTimerControllerProvider, (_, _) {});

      container
          .read(sleepTimerControllerProvider.notifier)
          .start(SleepTimerOption.fiveMinutes);

      expect(
        container.read(sleepTimerControllerProvider).remaining,
        const Duration(minutes: 5),
      );

      async.elapse(const Duration(minutes: 4, seconds: 59));
      expect(
        container.read(sleepTimerControllerProvider).remaining,
        const Duration(seconds: 1),
      );

      final expiredBefore = container
          .read(sleepTimerControllerProvider)
          .expiredToken;

      async.elapse(const Duration(seconds: 1));

      final state = container.read(sleepTimerControllerProvider);
      expect(state.remaining, isNull);
      expect(state.option, SleepTimerOption.off);
      expect(state.expiredToken, expiredBefore + 1);
    });
  });

  test('cancel stops the countdown and resets to off', () {
    fakeAsync((async) {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      container.listen(sleepTimerControllerProvider, (_, _) {});

      container
          .read(sleepTimerControllerProvider.notifier)
          .start(SleepTimerOption.fifteenMinutes);
      async.elapse(const Duration(minutes: 1));

      container.read(sleepTimerControllerProvider.notifier).cancel();

      final state = container.read(sleepTimerControllerProvider);
      expect(state.option, SleepTimerOption.off);
      expect(state.remaining, isNull);

      async.elapse(const Duration(minutes: 20));
      expect(container.read(sleepTimerControllerProvider).expiredToken, 0);
    });
  });
}

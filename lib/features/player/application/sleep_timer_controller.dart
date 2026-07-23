import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/sleep_timer_option.dart';

/// Immutable snapshot of the sleep timer.
///
/// [expiredToken] increments each time a countdown reaches zero —
/// `remaining` alone can't distinguish "just expired" from "never
/// started", so [PlayerScreen] watches this token to trigger a fade-out.
class SleepTimerState {
  const SleepTimerState({
    this.option = SleepTimerOption.off,
    this.remaining,
    this.expiredToken = 0,
  });

  final SleepTimerOption option;
  final Duration? remaining;
  final int expiredToken;
}

/// Counts down from a chosen [SleepTimerOption] and signals expiry via
/// [SleepTimerState.expiredToken].
///
/// Providers are auto-disposed by default in Riverpod 3, so the countdown
/// is cancelled the moment the player screen is left, matching the
/// current single-screen player.
class SleepTimerController extends Notifier<SleepTimerState> {
  Timer? _ticker;

  @override
  SleepTimerState build() {
    ref.onDispose(() => _ticker?.cancel());
    return const SleepTimerState();
  }

  void start(SleepTimerOption option) {
    _ticker?.cancel();

    final duration = option.duration;
    if (duration == null) {
      state = SleepTimerState(expiredToken: state.expiredToken);
      return;
    }

    state = SleepTimerState(
      option: option,
      remaining: duration,
      expiredToken: state.expiredToken,
    );
    _ticker = Timer.periodic(const Duration(seconds: 1), _tick);
  }

  void cancel() {
    _ticker?.cancel();
    state = SleepTimerState(expiredToken: state.expiredToken);
  }

  void _tick(Timer timer) {
    final remaining = state.remaining! - const Duration(seconds: 1);
    if (remaining <= Duration.zero) {
      timer.cancel();
      state = SleepTimerState(expiredToken: state.expiredToken + 1);
    } else {
      state = SleepTimerState(
        option: state.option,
        remaining: remaining,
        expiredToken: state.expiredToken,
      );
    }
  }
}

final sleepTimerControllerProvider =
    NotifierProvider<SleepTimerController, SleepTimerState>(
      SleepTimerController.new,
    );

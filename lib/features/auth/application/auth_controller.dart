import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/result.dart';
import 'auth_providers.dart';

/// Drives sign-in/sign-up/anonymous submissions.
///
/// `state` reflects the current submission only (loading/error/success) —
/// actual session changes are observed separately via
/// [authStateChangesProvider], which is what the UI should navigate on.
class AuthController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> signIn({required String email, required String password}) {
    return _run(
      () => ref
          .read(authRepositoryProvider)
          .signInWithPassword(email: email, password: password),
    );
  }

  Future<void> signUp({required String email, required String password}) {
    return _run(
      () => ref
          .read(authRepositoryProvider)
          .signUpWithPassword(email: email, password: password),
    );
  }

  Future<void> signInAnonymously() {
    return _run(() => ref.read(authRepositoryProvider).signInAnonymously());
  }

  Future<void> _run<T>(Future<Result<T>> Function() action) async {
    state = const AsyncLoading();
    final result = await action();
    state = result.when(
      ok: (_) => const AsyncData(null),
      err: (failure) => AsyncError<void>(failure, StackTrace.current),
    );
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, void>(
  AuthController.new,
);

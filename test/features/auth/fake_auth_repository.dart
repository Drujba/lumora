import 'dart:async';

import 'package:lumora/core/network/failure.dart';
import 'package:lumora/core/network/result.dart';
import 'package:lumora/features/auth/domain/app_user.dart';
import 'package:lumora/features/auth/domain/auth_repository.dart';

/// In-memory [AuthRepository] double for widget tests — never touches
/// Supabase.
class FakeAuthRepository implements AuthRepository {
  final _controller = StreamController<AppUser?>.broadcast();
  AppUser? _currentUser;

  /// When true, every sign-in/sign-up attempt fails with [failureMessage].
  bool shouldFail = false;
  String failureMessage = 'Something went wrong.';

  @override
  AppUser? get currentUser => _currentUser;

  @override
  Stream<AppUser?> authStateChanges() => _controller.stream;

  @override
  Future<Result<AppUser>> signInWithPassword({
    required String email,
    required String password,
  }) => _signIn(email: email);

  @override
  Future<Result<AppUser>> signUpWithPassword({
    required String email,
    required String password,
  }) => _signIn(email: email);

  @override
  Future<Result<AppUser>> signInAnonymously() =>
      _signIn(email: null, isAnonymous: true);

  @override
  Future<void> signOut() async {
    _currentUser = null;
    _controller.add(null);
  }

  Future<Result<AppUser>> _signIn({
    required String? email,
    bool isAnonymous = false,
  }) async {
    if (shouldFail) return Err(AuthFailure(failureMessage));

    final user = AppUser(
      id: 'test-user-id',
      email: email,
      isAnonymous: isAnonymous,
    );
    _currentUser = user;
    _controller.add(user);
    return Ok(user);
  }

  void dispose() => _controller.close();
}

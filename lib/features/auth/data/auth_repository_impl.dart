import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/network/failure.dart';
import '../../../core/network/result.dart';
import '../domain/app_user.dart';
import '../domain/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._client);

  final SupabaseClient _client;

  @override
  AppUser? get currentUser => _toAppUser(_client.auth.currentUser);

  @override
  Stream<AppUser?> authStateChanges() {
    return _client.auth.onAuthStateChange.map(
      (state) => _toAppUser(state.session?.user),
    );
  }

  @override
  Future<Result<AppUser>> signUpWithPassword({
    required String email,
    required String password,
  }) {
    return _guard(
      () => _client.auth.signUp(email: email, password: password),
      onNoUser: 'Sign up failed. Please try again.',
    );
  }

  @override
  Future<Result<AppUser>> signInWithPassword({
    required String email,
    required String password,
  }) {
    return _guard(
      () => _client.auth.signInWithPassword(email: email, password: password),
      onNoUser: 'Sign in failed. Please try again.',
    );
  }

  @override
  Future<Result<AppUser>> signInAnonymously() {
    return _guard(
      () => _client.auth.signInAnonymously(),
      onNoUser: 'Could not continue as guest. Please try again.',
    );
  }

  @override
  Future<void> signOut() => _client.auth.signOut();

  Future<Result<AppUser>> _guard(
    Future<AuthResponse> Function() action, {
    required String onNoUser,
  }) async {
    try {
      final response = await action();
      final user = _toAppUser(response.user);
      if (user == null) return Err(AuthFailure(onNoUser));
      return Ok(user);
    } on AuthException catch (error) {
      return Err(AuthFailure(error.message));
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  AppUser? _toAppUser(User? user) {
    if (user == null) return null;
    return AppUser(
      id: user.id,
      email: user.email,
      isAnonymous: user.isAnonymous,
    );
  }
}

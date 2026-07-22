import '../../../core/network/result.dart';
import 'app_user.dart';

abstract interface class AuthRepository {
  AppUser? get currentUser;

  Stream<AppUser?> authStateChanges();

  Future<Result<AppUser>> signUpWithPassword({
    required String email,
    required String password,
  });

  Future<Result<AppUser>> signInWithPassword({
    required String email,
    required String password,
  });

  Future<Result<AppUser>> signInAnonymously();

  Future<void> signOut();
}

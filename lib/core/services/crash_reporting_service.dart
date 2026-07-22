import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Wraps Firebase Crashlytics.
///
/// Every method no-ops when Firebase hasn't been initialized (e.g. before
/// `flutterfire configure` has been run for this project), so the crash
/// reporting pipeline can be wired up in `main()` today and will start
/// working the moment a Firebase project is connected — no code changes
/// required later.
class CrashReportingService {
  const CrashReportingService();

  bool get _isAvailable => Firebase.apps.isNotEmpty;

  void recordFlutterError(FlutterErrorDetails details) {
    if (!_isAvailable) return;
    FirebaseCrashlytics.instance.recordFlutterFatalError(details);
  }

  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    bool fatal = false,
  }) async {
    if (!_isAvailable) return;
    await FirebaseCrashlytics.instance.recordError(
      error,
      stackTrace,
      fatal: fatal,
    );
  }

  Future<void> setUserId(String userId) async {
    if (!_isAvailable) return;
    await FirebaseCrashlytics.instance.setUserIdentifier(userId);
  }

  Future<void> log(String message) async {
    if (!_isAvailable) return;
    await FirebaseCrashlytics.instance.log(message);
  }
}

final crashReportingServiceProvider = Provider<CrashReportingService>((ref) {
  return const CrashReportingService();
});

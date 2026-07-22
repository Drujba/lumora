import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Wraps Firebase Analytics.
///
/// Every method no-ops when Firebase hasn't been initialized yet, so this
/// service is safe to call from anywhere in the app before a Firebase
/// project is connected via `flutterfire configure`.
class AnalyticsService {
  const AnalyticsService();

  bool get _isAvailable => Firebase.apps.isNotEmpty;

  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    if (!_isAvailable) return;
    await FirebaseAnalytics.instance.logEvent(
      name: name,
      parameters: parameters,
    );
  }

  Future<void> logScreenView(String screenName) async {
    if (!_isAvailable) return;
    await FirebaseAnalytics.instance.logScreenView(screenName: screenName);
  }

  Future<void> setUserId(String? userId) async {
    if (!_isAvailable) return;
    await FirebaseAnalytics.instance.setUserId(id: userId);
  }
}

final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  return const AnalyticsService();
});

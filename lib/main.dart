import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/config/supabase_config.dart';
import 'core/services/crash_reporting_service.dart';
import 'core/services/shared_preferences_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');
  await _initializeFirebase();
  await SupabaseConfig.initialize();
  final sharedPreferences = await SharedPreferences.getInstance();

  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(sharedPreferences),
    ],
  );
  final crashReporting = container.read(crashReportingServiceProvider);

  FlutterError.onError = crashReporting.recordFlutterError;
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    crashReporting.recordError(error, stackTrace, fatal: true);
    return true;
  };

  runApp(
    UncontrolledProviderScope(container: container, child: const LumoraApp()),
  );
}

/// Firebase requires either native config files (`google-services.json` /
/// `GoogleService-Info.plist`) or a generated `firebase_options.dart` from
/// `flutterfire configure`. Neither exists yet for this project, so this is
/// guarded to keep the app runnable — it will start working automatically
/// once a Firebase project is connected, with no code changes needed here.
Future<void> _initializeFirebase() async {
  try {
    await Firebase.initializeApp();
  } catch (error) {
    debugPrint('Firebase initialization skipped: $error');
  }
}

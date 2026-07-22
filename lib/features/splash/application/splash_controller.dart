import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/router/route_paths.dart';
import '../../../core/config/env_config.dart';
import '../../../core/config/supabase_config.dart';
import '../../../core/constants/app_durations.dart';

/// Resolves where the splash screen should navigate to next.
///
/// Enforces a minimum on-screen duration for brand perception, then checks
/// for an active Supabase session. Onboarding-once persistence will be added
/// once the onboarding feature itself is built.
final splashDestinationProvider = FutureProvider<String>((ref) async {
  final minimumDelay = Future<void>.delayed(AppDurations.splashMinimum);

  final hasSession =
      EnvConfig.isSupabaseConfigured &&
      SupabaseConfig.client.auth.currentSession != null;

  await minimumDelay;

  return hasSession ? RoutePaths.home : RoutePaths.onboarding;
});

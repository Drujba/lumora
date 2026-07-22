import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/router/route_paths.dart';
import '../../../core/config/env_config.dart';
import '../../../core/config/supabase_config.dart';
import '../../../core/constants/app_durations.dart';
import '../../onboarding/application/onboarding_providers.dart';

/// Resolves where the splash screen should navigate to next.
///
/// Enforces a minimum on-screen duration for brand perception, then checks
/// whether onboarding has been completed and, if so, whether an active
/// Supabase session exists.
final splashDestinationProvider = FutureProvider<String>((ref) async {
  final minimumDelay = Future<void>.delayed(AppDurations.splashMinimum);

  final hasCompletedOnboarding = await ref
      .watch(onboardingRepositoryProvider)
      .hasCompletedOnboarding();

  final hasSession =
      EnvConfig.isSupabaseConfigured &&
      SupabaseConfig.client.auth.currentSession != null;

  await minimumDelay;

  if (!hasCompletedOnboarding) return RoutePaths.onboarding;
  return hasSession ? RoutePaths.home : RoutePaths.auth;
});

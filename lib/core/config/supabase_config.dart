import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'env_config.dart';

/// Bootstraps and exposes the Supabase client.
///
/// [initialize] is called once from `main()`, before the widget tree exists,
/// so it cannot depend on Riverpod providers.
abstract final class SupabaseConfig {
  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize() async {
    if (!EnvConfig.isSupabaseConfigured) {
      debugPrint(
        'Supabase credentials are missing. '
        'Add SUPABASE_URL and SUPABASE_ANON_KEY to .env to enable it.',
      );
      return;
    }

    await Supabase.initialize(
      url: EnvConfig.supabaseUrl,
      publishableKey: EnvConfig.supabaseAnonKey,
    );
  }
}

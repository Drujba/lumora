import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Typed access to values loaded from `.env` via [dotenv].
abstract final class EnvConfig {
  static String get supabaseUrl => dotenv.env['SUPABASE_URL'] ?? '';
  static String get supabaseAnonKey => dotenv.env['SUPABASE_ANON_KEY'] ?? '';

  static String get openAiApiKey => dotenv.env['OPENAI_API_KEY'] ?? '';
  static String get elevenLabsApiKey => dotenv.env['ELEVENLABS_API_KEY'] ?? '';

  static String get revenueCatIosApiKey =>
      dotenv.env['REVENUECAT_IOS_API_KEY'] ?? '';
  static String get revenueCatAndroidApiKey =>
      dotenv.env['REVENUECAT_ANDROID_API_KEY'] ?? '';

  static bool get isSupabaseConfigured =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
}

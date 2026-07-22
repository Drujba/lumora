enum AppEnvironment { development, staging, production }

/// Static, build-time application configuration.
abstract final class AppConfig {
  static const String appName = 'Lumora';
  static const AppEnvironment environment = AppEnvironment.development;

  static bool get isProduction => environment == AppEnvironment.production;
  static bool get isDevelopment => environment == AppEnvironment.development;
}

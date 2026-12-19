import 'package:serverpod_flutter/serverpod_flutter.dart';

/// Supported runtime environments for the SAFAR Flutter application.
enum SafarEnvironment {
  development,
  staging,
  production;

  /// Parses an environment name from `--dart-define=SAFAR_ENV=...`.
  static SafarEnvironment fromString(String raw) {
    switch (raw.trim().toLowerCase()) {
      case 'staging':
        return SafarEnvironment.staging;
      case 'production':
      case 'prod':
        return SafarEnvironment.production;
      case 'development':
      case 'dev':
      default:
        return SafarEnvironment.development;
    }
  }
}

/// Environment-specific configuration for SAFAR.
class AppConfig {
  final SafarEnvironment environment;
  final String serverUrl;
  final Duration requestTimeout;
  final String appName;
  final String tagline;

  const AppConfig({
    required this.environment,
    required this.serverUrl,
    this.requestTimeout = const Duration(seconds: 25),
    this.appName = 'SAFAR',
    this.tagline = 'Your journey, shared.',
  });

  static const String _rawEnv = String.fromEnvironment(
    'SAFAR_ENV',
    defaultValue: 'development',
  );

  /// Loads configuration using `--dart-define=SAFAR_ENV`, `--dart-define=SERVER_URL`,
  /// and Serverpod's `assets/config.json` fallback.
  static Future<AppConfig> load() async {
    final resolvedUrl = await getServerUrl();
    final normalizedUrl = resolvedUrl.endsWith('/')
        ? resolvedUrl
        : '$resolvedUrl/';

    return AppConfig(
      environment: SafarEnvironment.fromString(_rawEnv),
      serverUrl: normalizedUrl,
    );
  }
}

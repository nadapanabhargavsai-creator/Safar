import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Application version reported by health checks.
const String kSafarServerVersion = '0.1.0';

/// Performs health and PostgreSQL readiness checks for the SAFAR backend.
class HealthService {
  const HealthService._();

  /// Checks database connectivity and returns a structured [BackendHealth].
  static Future<BackendHealth> check(Session session) async {
    final stopwatch = Stopwatch()..start();
    final runMode = session.serverpod.runMode;
    final nowUtc = DateTime.now().toUtc();

    try {
      final connected = await session.db.testConnection();
      stopwatch.stop();
      final latencyMs = stopwatch.elapsedMilliseconds;

      if (!connected) {
        session.log(
          'Health check degraded: PostgreSQL connection test returned false.',
          level: LogLevel.warning,
        );
        return BackendHealth(
          status: 'degraded',
          service: 'safar_server',
          environment: runMode,
          databaseConnected: false,
          databaseLatencyMs: null,
          serverTimeUtc: nowUtc,
          version: kSafarServerVersion,
          message: 'PostgreSQL connection check failed.',
        );
      }

      session.log(
        'Health check ok (env=$runMode, dbLatencyMs=$latencyMs).',
        level: LogLevel.info,
      );
      return BackendHealth(
        status: 'ok',
        service: 'safar_server',
        environment: runMode,
        databaseConnected: true,
        databaseLatencyMs: latencyMs,
        serverTimeUtc: nowUtc,
        version: kSafarServerVersion,
        message: 'SAFAR backend and PostgreSQL are healthy.',
      );
    } catch (error, stackTrace) {
      stopwatch.stop();
      session.log(
        'Health check failed due to a database error.',
        level: LogLevel.error,
        exception: error,
        stackTrace: stackTrace,
      );
      return BackendHealth(
        status: 'degraded',
        service: 'safar_server',
        environment: runMode,
        databaseConnected: false,
        databaseLatencyMs: null,
        serverTimeUtc: nowUtc,
        version: kSafarServerVersion,
        message: 'PostgreSQL is unreachable. Check server logs for details.',
      );
    }
  }
}

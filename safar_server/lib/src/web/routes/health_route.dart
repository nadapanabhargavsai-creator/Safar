import 'package:serverpod/serverpod.dart';

import '../../health/health_service.dart';

/// JSON payload widget for the HTTP `/health` web server route.
class HealthJsonWidget extends JsonWidget {
  HealthJsonWidget({
    required String status,
    required String service,
    required String environment,
    required bool databaseConnected,
    required int? databaseLatencyMs,
    required String serverTimeUtc,
    required String version,
    required String message,
  }) : super(
         object: {
           'status': status,
           'service': service,
           'environment': environment,
           'databaseConnected': databaseConnected,
           'databaseLatencyMs': ?databaseLatencyMs,
           'serverTimeUtc': serverTimeUtc,
           'version': version,
           'message': message,
         },
       );
}

/// Exposes `GET /health` on the Serverpod web server for HTTP health probes.
class HealthRoute extends WidgetRoute {
  @override
  Future<WebWidget> build(Session session, Request request) async {
    final result = await HealthService.check(session);
    return HealthJsonWidget(
      status: result.status,
      service: result.service,
      environment: result.environment,
      databaseConnected: result.databaseConnected,
      databaseLatencyMs: result.databaseLatencyMs,
      serverTimeUtc: result.serverTimeUtc.toIso8601String(),
      version: result.version,
      message: result.message,
    );
  }
}

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'health_service.dart';

/// Exposes health and database readiness diagnostics to Serverpod clients.
class HealthEndpoint extends Endpoint {
  /// Returns the current backend and PostgreSQL health status.
  Future<BackendHealth> check(Session session) async {
    return HealthService.check(session);
  }
}

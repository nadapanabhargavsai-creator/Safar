import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Health endpoint', (sessionBuilder, endpoints) {
    test(
      'when calling `check` then returns ok status and connected PostgreSQL',
      () async {
        final status = await endpoints.health.check(sessionBuilder);

        expect(status.status, 'ok');
        expect(status.service, 'safar_server');
        expect(status.environment, 'test');
        expect(status.databaseConnected, isTrue);
        expect(status.databaseLatencyMs, isNotNull);
        expect(status.databaseLatencyMs!, greaterThanOrEqualTo(0));
        expect(status.version, isNotEmpty);
        expect(status.message, contains('healthy'));
      },
    );
  });
}

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safar/main.dart';
import 'package:safar/src/animations/animated_ride_button.dart';
import 'package:safar/src/animations/ride_arrival_and_success.dart';
import 'package:safar/src/animations/ride_searching_animation.dart';
import 'package:safar/src/animations/route_driving_animation.dart';
import 'package:safar/src/animations/safari_animated_car.dart';
import 'package:safar/src/config/app_config.dart';
import 'package:safar/src/services/location_service.dart';
import 'package:safar/src/services/safar_backend_client.dart';
import 'package:safar_client/safar_client.dart';

class _FakeBackendGateway implements SafarBackendGateway {
  @override
  final AppConfig config;

  _FakeBackendGateway()
    : config = const AppConfig(
        environment: SafarEnvironment.development,
        serverUrl: 'http://localhost:8080/',
      );

  @override
  Future<BackendHealth> checkHealth() async {
    return BackendHealth(
      status: 'ok',
      service: 'safar_server',
      environment: 'development',
      databaseConnected: true,
      databaseLatencyMs: 3,
      serverTimeUtc: DateTime.utc(2026, 12, 19),
      version: '0.1.0',
      message: 'SAFAR backend and PostgreSQL are healthy.',
    );
  }

  @override
  Future<Greeting> sayHello(String name) async {
    return Greeting(
      message: 'Hello $name',
      author: 'Serverpod',
      timestamp: DateTime.utc(2026, 12, 19),
    );
  }
}

class _FakeHyderabadLocationGateway implements SafarLocationGateway {
  @override
  Future<SafarLocationResult> fetchCurrentLocation() async {
    return const SafarLocationResult(
      granted: true,
      latitude: 17.4920,
      longitude: 78.3950,
      accuracyMeters: 12,
      message: 'Live GPS location active',
    );
  }
}

void main() {
  testWidgets(
    'splash drives car before showing logo, signs in, and verifies offer ride bike option',
    (tester) async {
      final gateway = _FakeBackendGateway();
      final locGateway = _FakeHyderabadLocationGateway();

      await tester.pumpWidget(
        SafarApp(
          backend: gateway,
          locationGateway: locGateway,
          splashDuration: const Duration(milliseconds: 2000),
        ),
      );

      expect(find.byType(SafariAnimatedCar), findsOneWidget);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1150));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 700));
      expect(find.text('Safar.'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Continue to Safar'), findsOneWidget);

      await tester.ensureVisible(
        find.text('Fill Preview Student Credentials'),
      );
      await tester.tap(find.text('Fill Preview Student Credentials'));
      await tester.pump();

      await tester.ensureVisible(find.text('Continue to Safar'));
      await tester.tap(find.text('Continue to Safar'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 260));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 320));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Offer Ride'), findsOneWidget);
      await tester.tap(find.text('Offer Ride'));
      await tester.pump();

      expect(find.text('DRIVER CORRIDOR PREVIEW'), findsOneWidget);
      expect(find.byType(RouteDrivingAnimation), findsOneWidget);
      expect(find.byType(AnimatedRideButton), findsWidgets);

      await tester.ensureVisible(find.text('Bike / Two-Wheeler'));
      await tester.tap(find.text('Bike / Two-Wheeler'));
      await tester.pump();

      expect(find.text('Pillion Seat (Locked to 1)'), findsOneWidget);
      expect(find.text('Publish Bike Pillion Ride'), findsOneWidget);
    },
  );

  testWidgets(
    'kukatpally search on Explore, GPS activation, and bike pillion search flow',
    (tester) async {
      final gateway = _FakeBackendGateway();
      final locGateway = _FakeHyderabadLocationGateway();

      await tester.pumpWidget(
        SafarApp(
          backend: gateway,
          locationGateway: locGateway,
          splashDuration: const Duration(milliseconds: 20),
          initiallyAuthenticated: true,
        ),
      );

      await tester.pump(const Duration(milliseconds: 50));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      // Search "kukatpally" in Explore search bar -> finds Hyderabad rides
      final searchField = find.byType(TextField).first;
      await tester.enterText(searchField, 'kukatpally');
      await tester.pump();

      expect(find.text('Riya Reddy'), findsOneWidget);
      final sheetScrollable = find.ancestor(
        of: find.text('Riya Reddy'),
        matching: find.byType(Scrollable),
      );
      await tester.scrollUntilVisible(
        find.text('Rohan Varma'),
        180,
        scrollable: sheetScrollable,
      );
      expect(find.text('Rohan Varma'), findsOneWidget);

      await tester.enterText(searchField, '');
      await tester.pump();

      // Activate GPS on Explore screen (Hyderabad Kukatpally coords)
      await tester.tap(find.text('Use GPS'));
      await tester.pump();
      await tester.pump();

      expect(find.text('GPS On'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.textContaining('Rides Sorted by GPS'),
        -200,
        scrollable: sheetScrollable,
      );
      expect(find.textContaining('Rides Sorted by GPS'), findsOneWidget);

      // Go to Find Ride, choose Bike / Pillion, and search
      await tester.tap(find.text('Find Ride'));
      await tester.pump();

      await tester.ensureVisible(find.text('Bike / Pillion'));
      await tester.tap(find.text('Bike / Pillion'));
      await tester.pump();
      expect(find.text('Bikes carry 1 pillion rider'), findsOneWidget);

      await tester.ensureVisible(find.text('Search Bike Pillion Rides'));
      await tester.tap(find.text('Search Bike Pillion Rides'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 260));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 360));

      expect(find.byType(RideSearchingAnimation), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump();

      expect(find.byType(MatchSuccessAnimation), findsOneWidget);
      expect(find.text('Rohan Varma'), findsOneWidget);

      await tester.ensureVisible(find.text('Rohan Varma').first);
      await tester.tap(find.text('Rohan Varma').first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Optimized Route'), findsOneWidget);
      expect(find.text('Bike · Pillion'), findsWidgets);

      await tester.tap(find.text('Confirm & Request Seat'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 260));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 450));

      expect(find.text('Ride Confirmed'), findsOneWidget);
      expect(find.text('Your seat is reserved!'), findsOneWidget);
    },
  );

  testWidgets(
    'respects reduced-motion accessibility setting across splash and search',
    (tester) async {
      final gateway = _FakeBackendGateway();
      final locGateway = _FakeHyderabadLocationGateway();

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: SafarApp(
            backend: gateway,
            locationGateway: locGateway,
            splashDuration: const Duration(milliseconds: 40),
            initiallyAuthenticated: true,
          ),
        ),
      );

      expect(find.text('Safar.'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 80));
      await tester.pump();

      await tester.tap(find.text('Find Ride'));
      await tester.pump();

      await tester.ensureVisible(find.text('Search Compatible Rides'));
      await tester.tap(find.text('Search Compatible Rides'));
      await tester.pump();
      await tester.pump();

      expect(find.byType(MatchSuccessAnimation), findsOneWidget);
      expect(find.textContaining('Compatible Drivers Found'), findsOneWidget);
    },
  );
}

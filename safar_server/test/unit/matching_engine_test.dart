import 'package:safar_server/src/generated/protocol.dart';
import 'package:safar_server/src/services/matching_engine.dart';
import 'package:safar_server/src/services/routing_provider.dart';
import 'package:test/test.dart';

void main() {
  group('DemoRoadRoutingProvider', () {
    const routing = DemoRoadRoutingProvider();

    test('never presents straight-line Haversine as road distance for arbitrary coords', () {
      const a = RouteWaypoint(label: 'Custom Kukatpally', lat: 17.4948, lng: 78.3996);
      const b = RouteWaypoint(label: 'Custom Gachibowli', lat: 17.4401, lng: 78.3489);

      final proximity = routing.approximateProximityKm(a, b);
      final leg = routing.estimateLeg(a, b);

      expect(routing.isSimulated, isTrue);
      expect(leg.isDemoEstimate, isTrue);
      expect(leg.haversineProximityKm, closeTo(proximity, 0.05));
      expect(leg.roadDistanceKm, greaterThan(proximity));
    });
  });

  group('SafarMatchingEngine - 10 Core Scenarios', () {
    final baseTime = DateTime.utc(2026, 12, 20, 9, 0);

    User buildUser(int id, String name, {String college = 'NIT'}) => User(
      id: id,
      name: name,
      email: 'u$id@campus.edu',
      college: college,
      verificationStatus: VerificationStatus.verified,
      rating: 4.9,
      createdAt: baseTime,
    );

    Vehicle buildVehicle(int ownerId) => Vehicle(
      id: 20,
      ownerId: ownerId,
      vehicleType: 'Sedan',
      vehicleModel: 'Honda City',
      registrationNumber: 'TS09AB1234',
      totalSeats: 4,
      createdAt: baseTime,
    );

    Ride buildRide({
      String pickup = 'College A',
      String dest = 'Home',
      int seats = 3,
      double maxDetourKm = 3.0,
      int flexMin = 15,
      RideStatus status = RideStatus.active,
    }) {
      return Ride(
        id: 1,
        driverId: 10,
        vehicleId: 20,
        pickupLocation: pickup,
        destination: dest,
        departureTime: baseTime,
        flexibleMinutes: flexMin,
        availableSeats: seats,
        maximumDetourKm: maxDetourKm,
        status: status,
        createdAt: baseTime,
      );
    }

    PassengerRequest buildRequest({
      int id = 100,
      int passengerId = 99,
      String pickup = 'College A',
      String dest = 'Home',
      int count = 1,
      int flexMin = 15,
      DateTime? departure,
    }) {
      return PassengerRequest(
        id: id,
        passengerId: passengerId,
        pickupLocation: pickup,
        destination: dest,
        departureTime: departure ?? baseTime,
        flexibleMinutes: flexMin,
        passengerCount: count,
        status: PassengerRequestStatus.searching,
        createdAt: baseTime,
      );
    }

    test('1. Same pickup and destination yields optimal match', () {
      final result = SafarMatchingEngine.calculateCompatibility(
        ride: buildRide(pickup: 'College A', dest: 'Home'),
        request: buildRequest(pickup: 'College A', dest: 'Home'),
      );

      expect(result.suitable, isTrue);
      expect(result.detourKm, 0.0);
      expect(result.originalDistanceKm, 8.6);
      expect(result.estimatedDistanceKm, 8.6);
      expect(result.compatibilityScore, greaterThan(85.0));
      expect(result.explanation, contains('Compatible'));
    });

    test('2. Different colleges, same destination (College B -> Home)', () {
      final ride = buildRide(pickup: 'College A', dest: 'Home', maxDetourKm: 2.0);
      final req = buildRequest(pickup: 'College B', dest: 'Home');

      final result = SafarMatchingEngine.calculateCompatibility(
        ride: ride,
        request: req,
      );
      final route = SafarMatchingEngine.optimizeSharedRoute(
        ride: ride,
        requests: [req],
      );

      expect(result.suitable, isTrue);
      expect(result.detourKm, closeTo(0.1, 0.05));
      expect(route.optimizedStops, ['College A', 'College B', 'Home']);
    });

    test('3. Same college, different destinations (College A -> Shopping Mall)', () {
      final ride = buildRide(pickup: 'College A', dest: 'Home', maxDetourKm: 2.0);
      final req = buildRequest(pickup: 'College A', dest: 'Shopping Mall');

      final result = SafarMatchingEngine.calculateCompatibility(
        ride: ride,
        request: req,
      );
      final route = SafarMatchingEngine.optimizeSharedRoute(
        ride: ride,
        requests: [req],
      );

      expect(result.suitable, isTrue);
      expect(result.detourKm, closeTo(0.4, 0.05));
      expect(route.optimizedStops, ['College A', 'Shopping Mall', 'Home']);
    });

    test('4. Insufficient vehicle capacity overrides score and rejects', () {
      final result = SafarMatchingEngine.calculateCompatibility(
        ride: buildRide(seats: 1),
        request: buildRequest(count: 2),
      );

      expect(result.suitable, isFalse);
      expect(
        result.reasons.any((r) => r.contains('Capacity insufficient')),
        isTrue,
      );
    });

    test('5. Excessive detour violates hard constraint and rejects', () {
      final ride = buildRide(
        pickup: 'College A',
        dest: 'Home',
        maxDetourKm: 0.2,
      );
      // College A -> Uppal -> LB Nagar adds major east-Hyderabad detour
      final req = buildRequest(
        pickup: 'Uppal',
        dest: 'LB Nagar',
      );

      final result = SafarMatchingEngine.calculateCompatibility(
        ride: ride,
        request: req,
      );

      expect(result.suitable, isFalse);
      expect(result.detourKm, greaterThan(0.2));
      expect(result.reasons.any((r) => r.contains('exceeds')), isTrue);
    });

    test('6. Incompatible departure times fail hard constraint', () {
      final result = SafarMatchingEngine.calculateCompatibility(
        ride: buildRide(flexMin: 10),
        request: buildRequest(
          flexMin: 10,
          departure: baseTime.add(const Duration(minutes: 45)),
        ),
      );

      expect(result.suitable, isFalse);
      expect(result.timeDeltaMinutes, 45);
    });

    test('7. Flexible departure windows allow compatible offset departures', () {
      final result = SafarMatchingEngine.calculateCompatibility(
        ride: buildRide(flexMin: 20),
        request: buildRequest(
          flexMin: 15,
          departure: baseTime.add(const Duration(minutes: 30)),
        ),
      );

      expect(result.suitable, isTrue);
      expect(result.timeDeltaMinutes, 30);
    });

    test('8. Pickup always happens before drop-off across multi-stop sequences', () {
      final ride = buildRide(seats: 3, maxDetourKm: 5.0);
      final requests = [
        buildRequest(id: 1, passengerId: 101, pickup: 'College A', dest: 'Home'),
        buildRequest(id: 2, passengerId: 102, pickup: 'College B', dest: 'Home'),
        buildRequest(
          id: 3,
          passengerId: 103,
          pickup: 'College A',
          dest: 'Shopping Mall',
        ),
      ];

      final route = SafarMatchingEngine.optimizeSharedRoute(
        ride: ride,
        requests: requests,
      );

      for (final req in requests) {
        final pickupStop = route.stops.firstWhere(
          (s) =>
              s.passengerId == req.passengerId &&
              s.stopType == StopType.passengerPickup,
        );
        final dropoffStop = route.stops.firstWhere(
          (s) =>
              s.passengerId == req.passengerId &&
              s.stopType == StopType.passengerDropoff,
        );
        expect(pickupStop.stopSequence, lessThan(dropoffStop.stopSequence));
      }
    });

    test('9. Multiple passengers with different destinations bundle into 1 vehicle', () {
      final driver = buildUser(10, 'Driver Kabir', college: 'College A');
      final vehicle = buildVehicle(10);
      final ride = buildRide(
        pickup: 'College A',
        dest: 'Home',
        seats: 3,
        maxDetourKm: 3.0,
      );

      final p1 = buildUser(101, 'Passenger 1', college: 'College A');
      final p2 = buildUser(102, 'Passenger 2', college: 'College B');
      final p3 = buildUser(103, 'Passenger 3', college: 'College A');

      final requests = [
        buildRequest(id: 1, passengerId: 101, pickup: 'College A', dest: 'Home'),
        buildRequest(id: 2, passengerId: 102, pickup: 'College B', dest: 'Home'),
        buildRequest(
          id: 3,
          passengerId: 103,
          pickup: 'College A',
          dest: 'Shopping Mall',
        ),
      ];

      final plan = SafarMatchingEngine.planBestMultiPassengerBundle(
        ride: ride,
        driver: driver,
        vehicle: vehicle,
        candidateRequests: requests,
        usersById: {101: p1, 102: p2, 103: p3},
      );

      expect(plan, isNotNull);
      expect(plan!.requests.length, 3);
      expect(plan.additionalDistanceKm, lessThanOrEqualTo(ride.maximumDetourKm));
      expect(plan.optimizedRouteDistanceKm, greaterThanOrEqualTo(plan.originalRouteDistanceKm));
      expect(plan.costShares.length, 3);
      expect(plan.routingProvider, 'DEMO_ROAD_ROUTING');
      expect(plan.isSimulatedRouting, isTrue);
      // Optimal sequence visits College A -> College B -> Shopping Mall -> Home
      expect(
        plan.optimizedStops,
        ['College A', 'College B', 'Shopping Mall', 'Home'],
      );
    });

    test('10. No compatible matches returns null / unsuitable for opposite directions', () {
      final driver = buildUser(10, 'Driver Kabir');
      final vehicle = buildVehicle(10);
      final ride = buildRide(pickup: 'College A', dest: 'Home');

      final reverseReq = buildRequest(
        id: 201,
        passengerId: 201,
        pickup: 'Home',
        dest: 'College A',
      );

      final single = SafarMatchingEngine.calculateCompatibility(
        ride: ride,
        request: reverseReq,
      );
      expect(single.suitable, isFalse);

      final plan = SafarMatchingEngine.planBestMultiPassengerBundle(
        ride: ride,
        driver: driver,
        vehicle: vehicle,
        candidateRequests: [reverseReq],
        usersById: {201: buildUser(201, 'Reverse Rider')},
      );
      expect(plan, isNull);
    });

    test('Enforces MVP bound of max 3 additional passenger requests', () {
      final ride = buildRide(seats: 4, maxDetourKm: 10.0);
      final tooMany = [
        buildRequest(id: 1, passengerId: 101),
        buildRequest(id: 2, passengerId: 102),
        buildRequest(id: 3, passengerId: 103),
        buildRequest(id: 4, passengerId: 104),
      ];

      expect(
        () => SafarMatchingEngine.optimizeSharedRoute(
          ride: ride,
          requests: tooMany,
        ),
        throwsA(isA<SafarException>()),
      );
    });

    test('Two-wheeler matching uses lower petrol split and pillion notice', () {
      final ride = buildRide(pickup: 'College A', dest: 'Home', seats: 1);
      final req = buildRequest(pickup: 'College A', dest: 'Home', count: 1);

      final carCost = SafarMatchingEngine.calculateCompatibility(
        ride: ride,
        request: req,
        isTwoWheeler: false,
      );
      final bikeCost = SafarMatchingEngine.calculateCompatibility(
        ride: ride,
        request: req,
        isTwoWheeler: true,
      );

      expect(bikeCost.suitable, isTrue);
      expect(bikeCost.estimatedCost, lessThan(carCost.estimatedCost));
      expect(
        bikeCost.reasons.any((r) => r.contains('Two-wheeler pillion')),
        isTrue,
      );
    });

    test('Explicit GPS coordinates drive proximity and direction matching', () {
      final gpsRide = Ride(
        id: 2,
        driverId: 10,
        vehicleId: 20,
        pickupLocation: 'Kukatpally GPS Start',
        destination: 'Gachibowli End',
        pickupLat: 17.4948,
        pickupLng: 78.3996,
        destinationLat: 17.4401,
        destinationLng: 78.3489,
        departureTime: baseTime,
        flexibleMinutes: 20,
        availableSeats: 2,
        maximumDetourKm: 4.0,
        status: RideStatus.active,
        createdAt: baseTime,
      );
      final gpsReq = PassengerRequest(
        id: 202,
        passengerId: 55,
        pickupLocation: 'My Current GPS (Kondapur)',
        destination: 'Gachibowli End',
        pickupLat: 17.4622,
        pickupLng: 78.3568,
        destinationLat: 17.4401,
        destinationLng: 78.3489,
        departureTime: baseTime,
        flexibleMinutes: 15,
        passengerCount: 1,
        status: PassengerRequestStatus.searching,
        createdAt: baseTime,
      );

      final result = SafarMatchingEngine.calculateCompatibility(
        ride: gpsRide,
        request: gpsReq,
      );

      expect(result.suitable, isTrue);
      expect(result.directionAlignment, greaterThan(0.85));
    });
  });
}

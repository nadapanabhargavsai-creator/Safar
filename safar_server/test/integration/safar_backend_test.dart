import 'package:safar_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given SAFAR backend endpoints', (sessionBuilder, endpoints) {
    final baseTime = DateTime.utc(2026, 12, 20, 9, 0);

    TestSessionBuilder asUser(int userId) => sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '$userId',
        {},
        authId: 'test-$userId',
      ),
    );

    test('user registration, login, and authorization enforcement', () async {
      final driverAuth = await endpoints.user.registerUser(
        sessionBuilder,
        'Riya Reddy',
        'riya@jntuh.ac.in',
        'JNTUH Hyderabad',
        'secret123',
      );
      expect(driverAuth.user.id, isNotNull);
      expect(driverAuth.user.verificationStatus, VerificationStatus.verified);
      expect(driverAuth.token, isNotEmpty);

      await expectLater(
        endpoints.user.registerUser(
          sessionBuilder,
          'Duplicate',
          'riya@jntuh.ac.in',
          'JNTUH',
          'secret123',
        ),
        throwsA(isA<SafarException>()),
      );

      final login = await endpoints.user.loginUser(
        sessionBuilder,
        'riya@jntuh.ac.in',
        'secret123',
      );
      expect(login.user.id, driverAuth.user.id);

      await expectLater(
        endpoints.user.loginUser(
          sessionBuilder,
          'riya@jntuh.ac.in',
          'wrongpass',
        ),
        throwsA(isA<SafarException>()),
      );

      // Unauthenticated profile lookup must be rejected.
      await expectLater(
        endpoints.user.getUserProfile(sessionBuilder),
        throwsA(isA<SafarException>()),
      );

      final updated = await endpoints.user.updateUserProfile(
        asUser(driverAuth.user.id!),
        college: 'NIT School of Computing',
      );
      expect(updated.college, 'NIT School of Computing');
    });

    test(
      'full carpool flow: vehicle -> ride -> request -> match -> accept -> capacity & cancel',
      () async {
        final driverAuth = await endpoints.user.registerUser(
          sessionBuilder,
          'Kabir Driver',
          'kabir@campus.edu',
          'NIT',
          'driverpass',
        );
        final passenger1Auth = await endpoints.user.registerUser(
          sessionBuilder,
          'Aarav Passenger',
          'aarav@campus.edu',
          'NIT',
          'pass1234',
        );
        final passenger2Auth = await endpoints.user.registerUser(
          sessionBuilder,
          'Neha Passenger',
          'neha@campus.edu',
          'NIT',
          'pass5678',
        );

        final driverId = driverAuth.user.id!;
        final p1Id = passenger1Auth.user.id!;
        final p2Id = passenger2Auth.user.id!;

        final driverSession = asUser(driverId);
        final p1Session = asUser(p1Id);
        final p2Session = asUser(p2Id);

        // Add vehicle & enforce ownership on update
        final vehicle = await endpoints.vehicle.addVehicle(
          driverSession,
          'Sedan',
          'Honda City',
          'TS09AB1234',
          3,
        );
        expect(vehicle.ownerId, driverId);

        await expectLater(
          endpoints.vehicle.updateVehicle(
            p1Session,
            vehicle.id!,
            vehicleModel: 'Hacked',
          ),
          throwsA(isA<SafarException>()),
        );

        // Driver creates ride with 2 open seats
        final ride = await endpoints.ride.createRide(
          driverSession,
          vehicle.id!,
          'Kukatpally',
          'Gachibowli',
          baseTime,
          20,
          2,
          4.0,
        );
        expect(ride.availableSeats, 2);

        // Passenger 1 creates compatible 1-seat request
        final req1 = await endpoints.passenger.createPassengerRequest(
          p1Session,
          'Kondapur',
          'Gachibowli',
          baseTime.add(const Duration(minutes: 5)),
          20,
          1,
        );

        // Passenger 2 creates compatible 2-seat request (too large once P1 is accepted)
        final req2 = await endpoints.passenger.createPassengerRequest(
          p2Session,
          'Kondapur',
          'Gachibowli',
          baseTime.add(const Duration(minutes: 8)),
          20,
          2,
        );

        final candidates = await endpoints.matching.findMatches(
          p1Session,
          req1.id!,
        );
        expect(candidates, isNotEmpty);
        expect(candidates.first.ride.id, ride.id);

        // Both passengers request to join while 2 seats are open
        final match1 = await endpoints.rideMatch.requestToJoin(
          p1Session,
          ride.id!,
          req1.id!,
        );
        final match2 = await endpoints.rideMatch.requestToJoin(
          p2Session,
          ride.id!,
          req2.id!,
        );

        // Non-driver cannot accept request
        await expectLater(
          endpoints.rideMatch.acceptRequest(p1Session, match1.id!),
          throwsA(isA<SafarException>()),
        );

        // Driver accepts match1 (1 seat) -> 1 seat remains
        final accepted1 = await endpoints.rideMatch.acceptRequest(
          driverSession,
          match1.id!,
        );
        expect(accepted1.status, RideMatchStatus.accepted);

        // Driver cannot accept match2 (2 seats) when only 1 seat remains!
        await expectLater(
          endpoints.rideMatch.acceptRequest(driverSession, match2.id!),
          throwsA(
            predicate<SafarException>((e) => e.code == 'CAPACITY_EXCEEDED'),
          ),
        );

        final details = await endpoints.ride.getRideDetails(
          driverSession,
          ride.id!,
        );
        expect(details.ride.availableSeats, 1);
        expect(details.confirmedPassengers.map((u) => u.id), [p1Id]);
        expect(details.stops.length, greaterThanOrEqualTo(4));

        // Confirmed passengers list authorized for driver & confirmed passenger, forbidden for p2
        final confirmed = await endpoints.rideMatch.getConfirmedPassengers(
          p1Session,
          ride.id!,
        );
        expect(confirmed.length, 1);
        await expectLater(
          endpoints.rideMatch.getConfirmedPassengers(p2Session, ride.id!),
          throwsA(isA<SafarException>()),
        );

        // Driver cancels ride safely -> match1 cancelled & req1 restored to searching
        final cancelledRide = await endpoints.ride.cancelRide(
          driverSession,
          ride.id!,
        );
        expect(cancelledRide.status, RideStatus.cancelled);

        final p1Reqs = await endpoints.passenger.getPassengerRequests(
          p1Session,
        );
        expect(p1Reqs.first.status, PassengerRequestStatus.searching);
      },
    );

    test(
      'planMultiPassengerRide bundles 3 passengers across College A, College B, Shopping Mall, and Home',
      () async {
        final driverAuth = await endpoints.user.registerUser(
          sessionBuilder,
          'Driver Rohan',
          'rohan@collegea.edu',
          'College A',
          'driver123',
        );
        final p1Auth = await endpoints.user.registerUser(
          sessionBuilder,
          'Student One',
          's1@collegea.edu',
          'College A',
          'pass1111',
        );
        final p2Auth = await endpoints.user.registerUser(
          sessionBuilder,
          'Student Two',
          's2@collegeb.edu',
          'College B',
          'pass2222',
        );
        final p3Auth = await endpoints.user.registerUser(
          sessionBuilder,
          'Student Three',
          's3@collegea.edu',
          'College A',
          'pass3333',
        );

        final driverSession = asUser(driverAuth.user.id!);
        final vehicle = await endpoints.vehicle.addVehicle(
          driverSession,
          'SUV',
          'Tata Nexon',
          'KA05ZZ9999',
          4,
        );
        final ride = await endpoints.ride.createRide(
          driverSession,
          vehicle.id!,
          'College A',
          'Home',
          baseTime,
          20,
          3,
          3.0,
        );

        await endpoints.passenger.createPassengerRequest(
          asUser(p1Auth.user.id!),
          'College A',
          'Home',
          baseTime,
          15,
          1,
        );
        await endpoints.passenger.createPassengerRequest(
          asUser(p2Auth.user.id!),
          'College B',
          'Home',
          baseTime.add(const Duration(minutes: 5)),
          15,
          1,
        );
        await endpoints.passenger.createPassengerRequest(
          asUser(p3Auth.user.id!),
          'College A',
          'Shopping Mall',
          baseTime.add(const Duration(minutes: 8)),
          15,
          1,
        );

        final plan = await endpoints.matching.planMultiPassengerRide(
          driverSession,
          ride.id!,
        );

        expect(plan, isNotNull);
        expect(plan!.requests.length, 3);
        expect(plan.costShares.length, 3);
        expect(plan.additionalDistanceKm, lessThanOrEqualTo(3.0));
        expect(
          plan.optimizedStops,
          ['College A', 'College B', 'Shopping Mall', 'Home'],
        );
      },
    );

    test(
      'bike / two-wheeler rides enforce 1 pillion seat limit and GPS coordinates',
      () async {
        final riderAuth = await endpoints.user.registerUser(
          sessionBuilder,
          'Rohan Biker',
          'biker@collegea.edu',
          'College A',
          'bike1234',
        );
        final pillionAuth = await endpoints.user.registerUser(
          sessionBuilder,
          'Meera Pillion',
          'meera@collegea.edu',
          'College A',
          'pillion1',
        );

        final riderSession = asUser(riderAuth.user.id!);
        final pillionSession = asUser(pillionAuth.user.id!);

        final bike = await endpoints.vehicle.addVehicle(
          riderSession,
          'Bike / Two-Wheeler',
          'Royal Enfield Classic 350',
          'TS07BK2026',
          2,
        );

        // Cannot offer 2 passenger seats on a two-wheeler
        await expectLater(
          endpoints.ride.createRide(
            riderSession,
            bike.id!,
            'Kukatpally GPS',
            'HITEC City',
            baseTime,
            15,
            2,
            2.0,
            pickupLat: 17.4948,
            pickupLng: 78.3996,
            destinationLat: 17.4435,
            destinationLng: 78.3772,
          ),
          throwsA(
            predicate<SafarException>((e) => e.code == 'CAPACITY_EXCEEDED'),
          ),
        );

        // Offering 1 pillion seat with GPS coords succeeds
        final bikeRide = await endpoints.ride.createRide(
          riderSession,
          bike.id!,
          'Kukatpally GPS',
          'HITEC City',
          baseTime,
          15,
          1,
          2.5,
          pickupLat: 17.4948,
          pickupLng: 78.3996,
          destinationLat: 17.4435,
          destinationLng: 78.3772,
        );
        expect(bikeRide.availableSeats, 1);

        final req = await endpoints.passenger.createPassengerRequest(
          pillionSession,
          'Madhapur',
          'HITEC City',
          baseTime,
          15,
          1,
          pickupLat: 17.4580,
          pickupLng: 78.3870,
          destinationLat: 17.4435,
          destinationLng: 78.3772,
        );

        final matches = await endpoints.matching.findMatches(
          pillionSession,
          req.id!,
        );
        expect(matches, isNotEmpty);
        expect(
          matches.first.compatibility.reasons.any(
            (r) => r.contains('Two-wheeler pillion'),
          ),
          isTrue,
        );
      },
    );

    test(
      'end-to-end driver and passenger journey endpoints: dashboard, privacy, duplicate guard, reject, self-cancel, and complete',
      () async {
        final driverAuth = await endpoints.user.registerUser(
          sessionBuilder,
          'Riya Driver',
          'riya.driver@jntuh.ac.in',
          'JNTUH Hyderabad',
          'driverpass1',
        );
        final p1Auth = await endpoints.user.registerUser(
          sessionBuilder,
          'Arjun Passenger',
          'arjun.p@jntuh.ac.in',
          'JNTUH Hyderabad',
          'passpass1',
        );
        final p2Auth = await endpoints.user.registerUser(
          sessionBuilder,
          'Sneha Passenger',
          'sneha.p@iiit.ac.in',
          'IIIT Hyderabad',
          'passpass2',
        );

        final driverSession = asUser(driverAuth.user.id!);
        final p1Session = asUser(p1Auth.user.id!);
        final p2Session = asUser(p2Auth.user.id!);

        final car = await endpoints.vehicle.addVehicle(
          driverSession,
          'Car',
          'Hyundai i20 Sportz',
          'TS09EX4821',
          4,
        );
        final ride = await endpoints.ride.createRide(
          driverSession,
          car.id!,
          'Kukatpally (KPHB)',
          'HITEC City (Madhapur)',
          baseTime,
          20,
          2,
          3.5,
          pickupLat: 17.4948,
          pickupLng: 78.3996,
          destinationLat: 17.4435,
          destinationLng: 78.3772,
        );

        // Explore cards expose driver/vehicle without leaking confirmedPassengers
        final exploreCards = await endpoints.ride.getAvailableRideCards(
          p1Session,
          minSeats: 1,
        );
        expect(exploreCards.any((c) => c.ride.id == ride.id), isTrue);
        expect(
          exploreCards.firstWhere((c) => c.ride.id == ride.id).confirmedPassengers,
          isEmpty,
        );

        // P1 searches and requests to join
        final req1 = await endpoints.passenger.createPassengerRequest(
          p1Session,
          'JNTUH Kukatpally',
          'HITEC City (Madhapur)',
          baseTime.add(const Duration(minutes: 5)),
          20,
          1,
          pickupLat: 17.4933,
          pickupLng: 78.3914,
          destinationLat: 17.4435,
          destinationLng: 78.3772,
        );
        final match1 = await endpoints.rideMatch.requestToJoin(
          p1Session,
          ride.id!,
          req1.id!,
        );

        // Duplicate request by same user on same ride (even with a second PassengerRequest) is blocked
        final req1Dup = await endpoints.passenger.createPassengerRequest(
          p1Session,
          'JNTUH Kukatpally',
          'HITEC City (Madhapur)',
          baseTime,
          20,
          1,
          pickupLat: 17.4933,
          pickupLng: 78.3914,
          destinationLat: 17.4435,
          destinationLng: 78.3772,
        );
        await expectLater(
          endpoints.rideMatch.requestToJoin(p1Session, ride.id!, req1Dup.id!),
          throwsA(predicate<SafarException>((e) => e.code == 'CONFLICT')),
        );

        // P2 also requests to join
        final req2 = await endpoints.passenger.createPassengerRequest(
          p2Session,
          'Kondapur',
          'HITEC City (Madhapur)',
          baseTime.add(const Duration(minutes: 8)),
          20,
          1,
          pickupLat: 17.4622,
          pickupLng: 78.3568,
          destinationLat: 17.4435,
          destinationLng: 78.3772,
        );
        final match2 = await endpoints.rideMatch.requestToJoin(
          p2Session,
          ride.id!,
          req2.id!,
        );

        // Driver sees both incoming requests & proposed MultiPassengerPlan
        final driverSummaries = await endpoints.ride.getMyDriverRides(
          driverSession,
        );
        expect(driverSummaries.length, 1);
        expect(driverSummaries.first.incomingRequests.length, 2);
        expect(driverSummaries.first.multiPassengerPlan, isNotNull);

        // Driver accepts P1 and rejects P2
        await endpoints.rideMatch.acceptRequest(driverSession, match1.id!);
        await endpoints.rideMatch.rejectRequest(driverSession, match2.id!);

        final updatedDriverSummaries = await endpoints.ride.getMyDriverRides(
          driverSession,
        );
        expect(updatedDriverSummaries.first.ride.availableSeats, 1);
        expect(
          updatedDriverSummaries.first.confirmedPassengers.map((u) => u.id),
          [p1Auth.user.id],
        );

        // P1 sees ACCEPTED status and stops scoped strictly to P1 / driver endpoints
        final p1Journeys = await endpoints.passenger.getMyPassengerJourneys(
          p1Session,
        );
        expect(
          p1Journeys.any(
            (j) =>
                j.match?.id == match1.id &&
                j.match?.status == RideMatchStatus.accepted,
          ),
          isTrue,
        );
        final p1Stops = p1Journeys
            .firstWhere((j) => j.match?.id == match1.id)
            .stops;
        expect(
          p1Stops.every(
            (s) => s.passengerId == null || s.passengerId == p1Auth.user.id,
          ),
          isTrue,
        );

        // P2 clearly sees REJECTED status in their My Rides
        final p2Journeys = await endpoints.passenger.getMyPassengerJourneys(
          p2Session,
        );
        expect(p2Journeys.first.match?.status, RideMatchStatus.rejected);

        // P1 cancels own accepted join request -> seat restored cleanly to 2
        await endpoints.rideMatch.cancelJoinRequest(p1Session, match1.id!);
        final afterCancelSummaries = await endpoints.ride.getMyDriverRides(
          driverSession,
        );
        expect(afterCancelSummaries.first.ride.availableSeats, 2);
        expect(afterCancelSummaries.first.confirmedPassengers, isEmpty);

        // Driver completes the ride
        final completed = await endpoints.ride.completeRide(
          driverSession,
          ride.id!,
        );
        expect(completed.status, RideStatus.completed);
      },
    );

    test(
      'DemoEndpoint idempotently seeds Hyderabad Car & Bike rides and logs in demo student',
      () async {
        final demoAuth1 = await endpoints.demo.enterHyderabadDemoMode(
          sessionBuilder,
        );
        final demoAuth2 = await endpoints.demo.enterHyderabadDemoMode(
          sessionBuilder,
        );
        expect(demoAuth1.user.id, demoAuth2.user.id);
        expect(demoAuth1.token, isNotEmpty);

        final demoSession = asUser(demoAuth1.user.id!);
        final cards = await endpoints.ride.getAvailableRideCards(
          demoSession,
          minSeats: 1,
        );
        expect(cards.length, greaterThanOrEqualTo(4));
        expect(
          cards.any((c) => c.vehicle.vehicleType.toLowerCase().contains('bike')),
          isTrue,
        );
        expect(
          cards.any((c) => c.ride.pickupLocation.contains('Kukatpally')),
          isTrue,
        );
      },
    );
  });
}

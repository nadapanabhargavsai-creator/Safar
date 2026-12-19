import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_service.dart';
import '../services/ride_stop_service.dart';

/// Seeds clearly labelled Hyderabad DEMO MODE data into PostgreSQL so judges
/// can test multi-passenger matching, Car & Bike rides, and Driver/Passenger
/// workflows immediately without manual setup.
class DemoEndpoint extends Endpoint {
  /// Idempotently seeds Hyderabad Car & Bike rides into PostgreSQL and returns
  /// the number of active demo rides currently available.
  Future<int> seedHyderabadRides(Session session) async {
    return _ensureDemoDataset(session);
  }

  /// Idempotently seeds the Hyderabad DEMO MODE dataset and returns an
  /// authenticated [AuthSessionResult] for the demo student (`aarav.reddy@cmrec.ac.in`).
  Future<AuthSessionResult> enterHyderabadDemoMode(Session session) async {
    await _ensureDemoDataset(session);
    final demoUser = await _migrateOrUpsertDemoUser(
      session,
      legacyEmails: const ['aarav.reddy@jntuh.ac.in'],
      name: 'Aarav Reddy (Demo)',
      email: 'aarav.reddy@cmrec.ac.in',
      college: 'CMR Engineering College (CMREC), Kandlakoya',
      rating: 4.9,
      password: 'safar2026',
    );
    final authSession = await SafarAuthService.createSession(
      session,
      demoUser.id!,
    );
    session.log('Entered DEMO MODE as user=${demoUser.id}');
    return AuthSessionResult(
      user: demoUser,
      token: authSession.token,
      expiresAt: authSession.expiresAt,
    );
  }

  Future<int> _ensureDemoDataset(Session session) async {
    final baseTime = DateTime.now().toUtc().add(const Duration(minutes: 45));

    // Main demo drivers (Bhargav, Deepak, Umesh, Diya) + additional drivers.
    // All use @cmrec.ac.in emails; legacy demo accounts migrate cleanly in place.
    final bhargav = await _migrateOrUpsertDemoUser(
      session,
      legacyEmails: const ['riya.demo@jntuh.ac.in'],
      name: 'Bhargav Sai',
      email: 'bhargav@cmrec.ac.in',
      college: 'CMR Engineering College (CMREC)',
      rating: 4.9,
      password: 'safar2026',
    );
    final deepak = await _migrateOrUpsertDemoUser(
      session,
      legacyEmails: const ['rohan.demo@iiit.ac.in'],
      name: 'Deepak Reddy',
      email: 'deepak@cmrec.ac.in',
      college: 'CMR Engineering College (CMREC)',
      rating: 4.9,
      password: 'safar2026',
    );
    final umesh = await _migrateOrUpsertDemoUser(
      session,
      legacyEmails: const ['sneha.demo@cbit.ac.in'],
      name: 'Umesh Kumar',
      email: 'umesh@cmrec.ac.in',
      college: 'CMR Engineering College (CMREC)',
      rating: 4.8,
      password: 'safar2026',
    );
    final diya = await _migrateOrUpsertDemoUser(
      session,
      legacyEmails: const ['karthik.demo@ou.ac.in'],
      name: 'Diya Sharma',
      email: 'diya@cmrec.ac.in',
      college: 'CMR Engineering College (CMREC)',
      rating: 4.9,
      password: 'safar2026',
    );
    final rohan = await _migrateOrUpsertDemoUser(
      session,
      name: 'Rohan Varma',
      email: 'rohan.varma@cmrec.ac.in',
      college: 'CMR Engineering College (CMREC)',
      rating: 4.8,
      password: 'safar2026',
    );
    final sneha = await _migrateOrUpsertDemoUser(
      session,
      name: 'Sneha Kulkarni',
      email: 'sneha.kulkarni@cmrec.ac.in',
      college: 'CMR Engineering College (CMREC)',
      rating: 4.7,
      password: 'safar2026',
    );

    final vBhargav = await _upsertVehicle(
      session,
      ownerId: bhargav.id!,
      vehicleType: 'Car',
      vehicleModel: 'Hyundai i20 Sportz',
      registrationNumber: 'TS09EX4821',
      totalSeats: 4,
    );
    final vDeepak = await _upsertVehicle(
      session,
      ownerId: deepak.id!,
      vehicleType: 'Bike / Two-Wheeler',
      vehicleModel: 'Royal Enfield Hunter 350',
      registrationNumber: 'TS07BK9012',
      totalSeats: 2,
    );
    final vUmesh = await _upsertVehicle(
      session,
      ownerId: umesh.id!,
      vehicleType: 'Car',
      vehicleModel: 'Tata Nexon EV',
      registrationNumber: 'TS08EV2240',
      totalSeats: 4,
    );
    final vDiya = await _upsertVehicle(
      session,
      ownerId: diya.id!,
      vehicleType: 'Bike / Two-Wheeler',
      vehicleModel: 'Honda Activa 6G',
      registrationNumber: 'TS10SC3318',
      totalSeats: 2,
    );
    final vRohan = await _upsertVehicle(
      session,
      ownerId: rohan.id!,
      vehicleType: 'Bike / Two-Wheeler',
      vehicleModel: 'Yamaha FZ-S V4',
      registrationNumber: 'TS09TW8842',
      totalSeats: 2,
    );
    final vSneha = await _upsertVehicle(
      session,
      ownerId: sneha.id!,
      vehicleType: 'Car',
      vehicleModel: 'Maruti Baleno',
      registrationNumber: 'TS07EF2044',
      totalSeats: 4,
    );

    var seededCount = 0;
    seededCount += await _ensureActiveRide(
      session,
      driverId: bhargav.id!,
      vehicleId: vBhargav.id!,
      pickupLocation: 'Kukatpally (KPHB)',
      destination: 'HITEC City (Madhapur)',
      pickupLat: 17.4948,
      pickupLng: 78.3996,
      destinationLat: 17.4435,
      destinationLng: 78.3772,
      departureTime: baseTime,
      flexibleMinutes: 30,
      availableSeats: 3,
      maximumDetourKm: 4.0,
    );
    seededCount += await _ensureActiveRide(
      session,
      driverId: deepak.id!,
      vehicleId: vDeepak.id!,
      pickupLocation: 'Kukatpally (KPHB)',
      destination: 'HITEC City (Madhapur)',
      pickupLat: 17.4948,
      pickupLng: 78.3996,
      destinationLat: 17.4435,
      destinationLng: 78.3772,
      departureTime: baseTime.add(const Duration(minutes: 10)),
      flexibleMinutes: 25,
      availableSeats: 1,
      maximumDetourKm: 2.5,
    );
    seededCount += await _ensureActiveRide(
      session,
      driverId: umesh.id!,
      vehicleId: vUmesh.id!,
      pickupLocation: 'Kukatpally (KPHB)',
      destination: 'CMREC Kandlakoya',
      pickupLat: 17.4948,
      pickupLng: 78.3996,
      destinationLat: 17.6048,
      destinationLng: 78.4867,
      departureTime: baseTime.add(const Duration(minutes: 15)),
      flexibleMinutes: 30,
      availableSeats: 3,
      maximumDetourKm: 4.5,
    );
    seededCount += await _ensureActiveRide(
      session,
      driverId: diya.id!,
      vehicleId: vDiya.id!,
      pickupLocation: 'Ameerpet Metro',
      destination: 'Gachibowli (IIIT-H)',
      pickupLat: 17.4375,
      pickupLng: 78.4483,
      destinationLat: 17.4401,
      destinationLng: 78.3489,
      departureTime: baseTime.add(const Duration(minutes: 20)),
      flexibleMinutes: 30,
      availableSeats: 1,
      maximumDetourKm: 3.0,
    );
    seededCount += await _ensureActiveRide(
      session,
      driverId: rohan.id!,
      vehicleId: vRohan.id!,
      pickupLocation: 'Miyapur Metro Hub',
      destination: 'CMREC Kandlakoya',
      pickupLat: 17.4968,
      pickupLng: 78.3614,
      destinationLat: 17.6048,
      destinationLng: 78.4867,
      departureTime: baseTime.add(const Duration(minutes: 25)),
      flexibleMinutes: 30,
      availableSeats: 1,
      maximumDetourKm: 3.5,
    );
    seededCount += await _ensureActiveRide(
      session,
      driverId: sneha.id!,
      vehicleId: vSneha.id!,
      pickupLocation: 'Kompally',
      destination: 'CMREC Kandlakoya',
      pickupLat: 17.5372,
      pickupLng: 78.4847,
      destinationLat: 17.6048,
      destinationLng: 78.4867,
      departureTime: baseTime.add(const Duration(minutes: 12)),
      flexibleMinutes: 25,
      availableSeats: 3,
      maximumDetourKm: 3.5,
    );

    return seededCount;
  }

  Future<User> _migrateOrUpsertDemoUser(
    Session session, {
    List<String> legacyEmails = const [],
    required String name,
    required String email,
    required String college,
    required double rating,
    required String password,
  }) async {
    final existing = await User.db.findFirstRow(
      session,
      where: (t) => t.email.equals(email),
    );
    if (existing != null) return existing;

    for (final legacyEmail in legacyEmails) {
      final legacy = await User.db.findFirstRow(
        session,
        where: (t) => t.email.equals(legacyEmail),
      );
      if (legacy != null) {
        return User.db.updateRow(
          session,
          legacy.copyWith(
            name: name,
            email: email,
            college: college,
            rating: rating,
          ),
        );
      }
    }

    return _upsertDemoUser(
      session,
      name: name,
      email: email,
      college: college,
      rating: rating,
      password: password,
    );
  }

  Future<User> _upsertDemoUser(
    Session session, {
    required String name,
    required String email,
    required String college,
    required double rating,
    required String password,
  }) async {
    final existing = await User.db.findFirstRow(
      session,
      where: (t) => t.email.equals(email),
    );
    if (existing != null) return existing;

    final now = DateTime.now().toUtc();
    final salt = SafarAuthService.generateSalt();
    final hash = SafarAuthService.hashPassword(password, salt);

    return session.db.transaction((transaction) async {
      final user = await User.db.insertRow(
        session,
        User(
          name: name,
          email: email,
          college: college,
          verificationStatus: VerificationStatus.verified,
          rating: rating,
          createdAt: now,
        ),
        transaction: transaction,
      );
      await UserCredential.db.insertRow(
        session,
        UserCredential(
          userId: user.id!,
          passwordHash: hash,
          salt: salt,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      return user;
    });
  }

  Future<Vehicle> _upsertVehicle(
    Session session, {
    required int ownerId,
    required String vehicleType,
    required String vehicleModel,
    required String registrationNumber,
    required int totalSeats,
  }) async {
    final existing = await Vehicle.db.findFirstRow(
      session,
      where: (t) => t.registrationNumber.equals(registrationNumber),
    );
    if (existing != null) return existing;

    return Vehicle.db.insertRow(
      session,
      Vehicle(
        ownerId: ownerId,
        vehicleType: vehicleType,
        vehicleModel: vehicleModel,
        registrationNumber: registrationNumber,
        totalSeats: totalSeats,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<int> _ensureActiveRide(
    Session session, {
    required int driverId,
    required int vehicleId,
    required String pickupLocation,
    required String destination,
    required double pickupLat,
    required double pickupLng,
    required double destinationLat,
    required double destinationLng,
    required DateTime departureTime,
    required int flexibleMinutes,
    required int availableSeats,
    required double maximumDetourKm,
  }) async {
    final existing = await Ride.db.findFirstRow(
      session,
      where: (t) =>
          t.driverId.equals(driverId) &
          t.vehicleId.equals(vehicleId) &
          t.status.equals(RideStatus.active),
    );
    if (existing != null) {
      // Refresh stale demo departures so repeat judge demos always stay current.
      if (existing.departureTime.isBefore(
        DateTime.now().toUtc().add(const Duration(minutes: 10)),
      )) {
        await Ride.db.updateRow(
          session,
          existing.copyWith(departureTime: departureTime),
        );
      }
      return 1;
    }

    await session.db.transaction((transaction) async {
      final inserted = await Ride.db.insertRow(
        session,
        Ride(
          driverId: driverId,
          vehicleId: vehicleId,
          pickupLocation: pickupLocation,
          destination: destination,
          pickupLat: pickupLat,
          pickupLng: pickupLng,
          destinationLat: destinationLat,
          destinationLng: destinationLng,
          departureTime: departureTime,
          flexibleMinutes: flexibleMinutes,
          availableSeats: availableSeats,
          maximumDetourKm: maximumDetourKm,
          status: RideStatus.active,
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
      await RideStopService.rebuildStops(
        session,
        inserted,
        transaction: transaction,
      );
    });
    return 1;
  }
}

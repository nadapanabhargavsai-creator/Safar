import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_service.dart';
import '../services/matching_engine.dart';
import '../services/validation_service.dart';

/// Exposes SAFAR's route compatibility and multi-passenger optimization engine.
class MatchingEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Finds and ranks compatible active rides for a passenger's [passengerRequestId].
  Future<List<MatchCandidate>> findMatches(
    Session session,
    int passengerRequestId,
  ) async {
    final callerId = SafarAuthService.requireUserId(session);
    final request = await PassengerRequest.db.findById(
      session,
      passengerRequestId,
    );
    if (request == null) {
      throw SafarException(
        code: 'NOT_FOUND',
        message: 'Passenger request not found.',
      );
    }
    SafarAuthService.requireOwnership(
      session,
      request.passengerId,
      'passenger request',
    );

    if (request.status == PassengerRequestStatus.cancelled ||
        request.status == PassengerRequestStatus.expired) {
      throw SafarException(
        code: 'INVALID_STATE',
        message: 'Cannot find matches for a ${request.status.name} request.',
      );
    }

    final passenger = await User.db.findById(session, request.passengerId);
    final candidateRides = await Ride.db.find(
      session,
      where: (t) =>
          t.status.equals(RideStatus.active) &
          (t.availableSeats >= request.passengerCount) &
          t.driverId.notEquals(callerId),
    );

    final matches = <MatchCandidate>[];
    for (final ride in candidateRides) {
      final driver = await User.db.findById(session, ride.driverId);
      final vehicle = await Vehicle.db.findById(session, ride.vehicleId);
      if (driver == null || vehicle == null) continue;

      final isTwoWheeler =
          SafarValidation.isTwoWheelerType(vehicle.vehicleType);

      final compatibility = SafarMatchingEngine.calculateCompatibility(
        ride: ride,
        request: request,
        isTwoWheeler: isTwoWheeler,
        preferences: MatchPreferenceContext(
          driverCollege: driver.college,
          driverRating: driver.rating,
          driverVerified:
              driver.verificationStatus == VerificationStatus.verified,
          passengerCollege: passenger?.college,
          passengerVerified:
              passenger?.verificationStatus == VerificationStatus.verified,
        ),
      );
      if (!compatibility.suitable) continue;

      final optimized = SafarMatchingEngine.optimizeSharedRoute(
        ride: ride,
        requests: [request],
        isTwoWheeler: isTwoWheeler,
      );

      matches.add(
        MatchCandidate(
          ride: ride,
          driver: driver,
          vehicle: vehicle,
          compatibility: compatibility,
          optimizedRoute: optimized,
        ),
      );
    }

    matches.sort(
      (a, b) => b.compatibility.compatibilityScore.compareTo(
        a.compatibility.compatibilityScore,
      ),
    );

    return matches;
  }

  /// Calculates detailed compatibility between [rideId] and [passengerRequestId].
  Future<CompatibilityBreakdown> calculateCompatibility(
    Session session,
    int rideId,
    int passengerRequestId,
  ) async {
    final callerId = SafarAuthService.requireUserId(session);
    final ride = await Ride.db.findById(session, rideId);
    final request = await PassengerRequest.db.findById(
      session,
      passengerRequestId,
    );

    if (ride == null || request == null) {
      throw SafarException(
        code: 'NOT_FOUND',
        message: 'Ride or passenger request not found.',
      );
    }

    if (callerId != ride.driverId && callerId != request.passengerId) {
      throw SafarException(
        code: 'FORBIDDEN',
        message: 'Not authorized to inspect compatibility for this pair.',
      );
    }

    final driver = await User.db.findById(session, ride.driverId);
    final vehicle = await Vehicle.db.findById(session, ride.vehicleId);
    final passenger = await User.db.findById(session, request.passengerId);
    final isTwoWheeler = vehicle != null &&
        SafarValidation.isTwoWheelerType(vehicle.vehicleType);

    return SafarMatchingEngine.calculateCompatibility(
      ride: ride,
      request: request,
      isTwoWheeler: isTwoWheeler,
      preferences: MatchPreferenceContext(
        driverCollege: driver?.college,
        driverRating: driver?.rating ?? 5.0,
        driverVerified:
            driver?.verificationStatus == VerificationStatus.verified,
        passengerCollege: passenger?.college,
        passengerVerified:
            passenger?.verificationStatus == VerificationStatus.verified,
      ),
    );
  }

  /// Optimizes stop order, distance, duration, and split cost for [rideId]
  /// combined with up to 3 [passengerRequestIds].
  Future<RouteOptimizationResult> optimizeSharedRoute(
    Session session,
    int rideId,
    List<int> passengerRequestIds,
  ) async {
    final callerId = SafarAuthService.requireUserId(session);
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw SafarException(code: 'NOT_FOUND', message: 'Ride not found.');
    }

    final reqIdSet = passengerRequestIds.toSet();
    final requests = reqIdSet.isEmpty
        ? <PassengerRequest>[]
        : await PassengerRequest.db.find(
            session,
            where: (t) => t.id.inSet(reqIdSet),
          );

    final isInvolvedPassenger = requests.any((r) => r.passengerId == callerId);
    if (callerId != ride.driverId && !isInvolvedPassenger) {
      throw SafarException(
        code: 'FORBIDDEN',
        message: 'Not authorized to optimize route for this ride.',
      );
    }

    final vehicle = await Vehicle.db.findById(session, ride.vehicleId);
    final isTwoWheeler = vehicle != null &&
        SafarValidation.isTwoWheelerType(vehicle.vehicleType);

    return SafarMatchingEngine.optimizeSharedRoute(
      ride: ride,
      requests: requests,
      isTwoWheeler: isTwoWheeler,
    );
  }

  /// Finds the optimal multi-passenger bundle (up to 3 compatible student
  /// requests) for a driver's [rideId], computing stop sequence, distances,
  /// explanations, and per-passenger petrol splits.
  Future<MultiPassengerPlan?> planMultiPassengerRide(
    Session session,
    int rideId,
  ) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw SafarException(code: 'NOT_FOUND', message: 'Ride not found.');
    }
    SafarAuthService.requireOwnership(session, ride.driverId, 'ride');

    final driver = await User.db.findById(session, ride.driverId);
    final vehicle = await Vehicle.db.findById(session, ride.vehicleId);
    if (driver == null || vehicle == null) {
      throw SafarException(
        code: 'NOT_FOUND',
        message: 'Associated driver or vehicle not found.',
      );
    }

    final openRequests = await PassengerRequest.db.find(
      session,
      where: (t) =>
          t.status.equals(PassengerRequestStatus.searching) &
          t.passengerId.notEquals(ride.driverId),
    );
    if (openRequests.isEmpty) return null;

    final userIds = openRequests.map((r) => r.passengerId).toSet();
    final users = await User.db.find(
      session,
      where: (t) => t.id.inSet(userIds),
    );
    final usersById = {for (final u in users) u.id!: u};

    return SafarMatchingEngine.planBestMultiPassengerBundle(
      ride: ride,
      driver: driver,
      vehicle: vehicle,
      candidateRequests: openRequests,
      usersById: usersById,
    );
  }
}

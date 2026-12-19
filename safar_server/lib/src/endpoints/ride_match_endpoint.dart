import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_service.dart';
import '../services/matching_engine.dart';
import '../services/ride_stop_service.dart';
import '../services/validation_service.dart';

/// Manages passenger join requests, driver accept/reject decisions with atomic
/// capacity validation, and confirmed passenger lookups.
class RideMatchEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Creates a pending [RideMatch] requesting to join [rideId] for [passengerRequestId].
  Future<RideMatch> requestToJoin(
    Session session,
    int rideId,
    int passengerRequestId,
  ) async {
    final callerId = SafarAuthService.requireUserId(session);

    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw SafarException(code: 'NOT_FOUND', message: 'Ride not found.');
    }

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

    if (ride.driverId == callerId) {
      throw SafarException(
        code: 'INVALID_INPUT',
        message: 'Drivers cannot join their own ride as a passenger.',
      );
    }

    if (ride.status != RideStatus.active) {
      throw SafarException(
        code: 'INVALID_STATE',
        message: 'This ride is not accepting requests (status: ${ride.status.name}).',
      );
    }

    if (request.status == PassengerRequestStatus.cancelled ||
        request.status == PassengerRequestStatus.expired ||
        request.status == PassengerRequestStatus.confirmed) {
      throw SafarException(
        code: 'INVALID_STATE',
        message: 'Cannot use a ${request.status.name} passenger request.',
      );
    }

    if (ride.availableSeats < request.passengerCount) {
      throw SafarException(
        code: 'CAPACITY_EXCEEDED',
        message:
            'Requested ${request.passengerCount} seat(s), but only ${ride.availableSeats} available.',
      );
    }

    final existingMatches = await RideMatch.db.find(
      session,
      where: (t) =>
          t.rideId.equals(rideId) &
          (t.status.equals(RideMatchStatus.pending) |
              t.status.equals(RideMatchStatus.accepted)),
    );
    final duplicateForUser = existingMatches.any(
      (m) =>
          m.passengerRequestId == passengerRequestId ||
          m.passengerIds.contains(callerId),
    );
    if (duplicateForUser) {
      throw SafarException(
        code: 'CONFLICT',
        message: 'You already have an active join request or confirmed seat on this ride.',
      );
    }

    final vehicle = await Vehicle.db.findById(session, ride.vehicleId);
    final isTwoWheeler = vehicle != null &&
        SafarValidation.isTwoWheelerType(vehicle.vehicleType);
    final driver = await User.db.findById(session, ride.driverId);
    final passenger = await User.db.findById(session, request.passengerId);

    final compatibility = SafarMatchingEngine.calculateCompatibility(
      ride: ride,
      request: request,
      isTwoWheeler: isTwoWheeler,
      preferences: MatchPreferenceContext(
        driverCollege: driver?.college,
        driverRating: driver?.rating ?? 5.0,
        driverVerified: driver?.verificationStatus == VerificationStatus.verified,
        passengerCollege: passenger?.college,
        passengerVerified:
            passenger?.verificationStatus == VerificationStatus.verified,
      ),
    );
    if (!compatibility.suitable) {
      throw SafarException(
        code: 'INCOMPATIBLE_ROUTE',
        message: compatibility.reasons.join(' '),
      );
    }

    final optimized = SafarMatchingEngine.optimizeSharedRoute(
      ride: ride,
      requests: [request],
      isTwoWheeler: isTwoWheeler,
    );

    final match = await session.db.transaction((transaction) async {
      final inserted = await RideMatch.db.insertRow(
        session,
        RideMatch(
          rideId: rideId,
          passengerRequestId: passengerRequestId,
          passengerIds: [callerId],
          optimizedStops: optimized.optimizedStops,
          estimatedDistance: optimized.estimatedDistance,
          estimatedDuration: optimized.estimatedDuration,
          estimatedCost: compatibility.estimatedCost,
          compatibilityScore: compatibility.compatibilityScore,
          status: RideMatchStatus.pending,
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );

      await PassengerRequest.db.updateRow(
        session,
        request.copyWith(status: PassengerRequestStatus.matched),
        transaction: transaction,
      );

      return inserted;
    });

    session.log(
      'Created join request matchId=${match.id} ride=$rideId passenger=$callerId',
    );
    return match;
  }

  /// Driver accepts a pending [RideMatch]. Atomically validates and decrements
  /// [Ride.availableSeats] under row-level locking so capacity can never be exceeded.
  Future<RideMatch> acceptRequest(Session session, int matchId) async {
    final accepted = await session.db.transaction((transaction) async {
      final match = await RideMatch.db.findFirstRow(
        session,
        where: (t) => t.id.equals(matchId),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (match == null) {
        throw SafarException(
          code: 'NOT_FOUND',
          message: 'Ride match not found.',
        );
      }

      final ride = await Ride.db.findFirstRow(
        session,
        where: (t) => t.id.equals(match.rideId),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (ride == null) {
        throw SafarException(code: 'NOT_FOUND', message: 'Ride not found.');
      }

      SafarAuthService.requireOwnership(session, ride.driverId, 'ride');

      if (match.status != RideMatchStatus.pending) {
        throw SafarException(
          code: 'INVALID_STATE',
          message: 'Only pending requests can be accepted.',
        );
      }

      if (ride.status != RideStatus.active) {
        throw SafarException(
          code: 'CAPACITY_EXCEEDED',
          message: 'Ride is no longer active (status: ${ride.status.name}).',
        );
      }

      PassengerRequest? req;
      var seatsNeeded = match.passengerIds.isEmpty ? 1 : match.passengerIds.length;
      if (match.passengerRequestId != null) {
        req = await PassengerRequest.db.findFirstRow(
          session,
          where: (t) => t.id.equals(match.passengerRequestId!),
          transaction: transaction,
          lockMode: LockMode.forUpdate,
        );
        if (req == null || req.status == PassengerRequestStatus.cancelled) {
          throw SafarException(
            code: 'INVALID_STATE',
            message: 'The passenger request is no longer active.',
          );
        }
        seatsNeeded = req.passengerCount;
      }

      if (ride.availableSeats < seatsNeeded) {
        throw SafarException(
          code: 'CAPACITY_EXCEEDED',
          message:
              'Cannot accept $seatsNeeded seat(s): only ${ride.availableSeats} remaining.',
        );
      }

      final remainingSeats = ride.availableSeats - seatsNeeded;
      final updatedRide = await Ride.db.updateRow(
        session,
        ride.copyWith(
          availableSeats: remainingSeats,
          status: remainingSeats == 0 ? RideStatus.full : RideStatus.active,
        ),
        transaction: transaction,
      );

      final updatedMatch = await RideMatch.db.updateRow(
        session,
        match.copyWith(status: RideMatchStatus.accepted),
        transaction: transaction,
      );

      if (req != null) {
        await PassengerRequest.db.updateRow(
          session,
          req.copyWith(status: PassengerRequestStatus.confirmed),
          transaction: transaction,
        );
      }

      await RideStopService.rebuildStops(
        session,
        updatedRide,
        transaction: transaction,
      );

      return updatedMatch;
    });

    session.log('Accepted matchId=$matchId');
    return accepted;
  }

  /// Driver rejects a pending [RideMatch].
  Future<RideMatch> rejectRequest(Session session, int matchId) async {
    return session.db.transaction((transaction) async {
      final match = await RideMatch.db.findFirstRow(
        session,
        where: (t) => t.id.equals(matchId),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (match == null) {
        throw SafarException(
          code: 'NOT_FOUND',
          message: 'Ride match not found.',
        );
      }

      final ride = await Ride.db.findById(
        session,
        match.rideId,
        transaction: transaction,
      );
      if (ride == null) {
        throw SafarException(code: 'NOT_FOUND', message: 'Ride not found.');
      }
      SafarAuthService.requireOwnership(session, ride.driverId, 'ride');

      if (match.status != RideMatchStatus.pending) {
        throw SafarException(
          code: 'INVALID_STATE',
          message: 'Only pending requests can be rejected.',
        );
      }

      final updated = await RideMatch.db.updateRow(
        session,
        match.copyWith(status: RideMatchStatus.rejected),
        transaction: transaction,
      );

      if (match.passengerRequestId != null) {
        final req = await PassengerRequest.db.findById(
          session,
          match.passengerRequestId!,
          transaction: transaction,
        );
        if (req != null && req.status == PassengerRequestStatus.matched) {
          await PassengerRequest.db.updateRow(
            session,
            req.copyWith(status: PassengerRequestStatus.searching),
            transaction: transaction,
          );
        }
      }

      return updated;
    });
  }

  /// Returns details for a [RideMatch] if caller is the driver or a matched passenger.
  Future<RideMatch> getMatchDetails(Session session, int matchId) async {
    final callerId = SafarAuthService.requireUserId(session);
    final match = await RideMatch.db.findById(session, matchId);
    if (match == null) {
      throw SafarException(
        code: 'NOT_FOUND',
        message: 'Ride match not found.',
      );
    }

    final ride = await Ride.db.findById(session, match.rideId);
    if (ride == null) {
      throw SafarException(code: 'NOT_FOUND', message: 'Ride not found.');
    }

    final isAuthorized =
        callerId == ride.driverId || match.passengerIds.contains(callerId);
    if (!isAuthorized) {
      throw SafarException(
        code: 'FORBIDDEN',
        message: 'You do not have access to this ride match.',
      );
    }

    return match;
  }

  /// Returns all confirmed passengers for [rideId] (accessible to the driver
  /// and confirmed passengers of the ride).
  Future<List<User>> getConfirmedPassengers(
    Session session,
    int rideId,
  ) async {
    final callerId = SafarAuthService.requireUserId(session);
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw SafarException(code: 'NOT_FOUND', message: 'Ride not found.');
    }

    final acceptedMatches = await RideMatch.db.find(
      session,
      where: (t) =>
          t.rideId.equals(rideId) & t.status.equals(RideMatchStatus.accepted),
    );
    final passengerIds = acceptedMatches
        .expand((m) => m.passengerIds)
        .toSet();

    if (callerId != ride.driverId && !passengerIds.contains(callerId)) {
      throw SafarException(
        code: 'FORBIDDEN',
        message: 'Only the driver or confirmed passengers can view this list.',
      );
    }

    if (passengerIds.isEmpty) return const [];
    return User.db.find(
      session,
      where: (t) => t.id.inSet(passengerIds),
      orderBy: (t) => t.name,
    );
  }

  /// Allows the requesting passenger to cancel their own pending or accepted
  /// join request, restoring ride seats if previously accepted.
  Future<RideMatch> cancelJoinRequest(Session session, int matchId) async {
    final cancelled = await session.db.transaction((transaction) async {
      final match = await RideMatch.db.findFirstRow(
        session,
        where: (t) => t.id.equals(matchId),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (match == null) {
        throw SafarException(
          code: 'NOT_FOUND',
          message: 'Join request not found.',
        );
      }

      final callerId = SafarAuthService.requireUserId(session);
      if (!match.passengerIds.contains(callerId)) {
        throw SafarException(
          code: 'FORBIDDEN',
          message: 'You can only cancel your own join request.',
        );
      }

      if (match.status == RideMatchStatus.cancelled ||
          match.status == RideMatchStatus.rejected) {
        return match;
      }

      final wasAccepted = match.status == RideMatchStatus.accepted;
      final updatedMatch = await RideMatch.db.updateRow(
        session,
        match.copyWith(status: RideMatchStatus.cancelled),
        transaction: transaction,
      );

      var seatsToRestore = match.passengerIds.isEmpty ? 1 : match.passengerIds.length;
      if (match.passengerRequestId != null) {
        final req = await PassengerRequest.db.findFirstRow(
          session,
          where: (t) => t.id.equals(match.passengerRequestId!),
          transaction: transaction,
          lockMode: LockMode.forUpdate,
        );
        if (req != null) {
          seatsToRestore = req.passengerCount;
          if (req.status != PassengerRequestStatus.cancelled) {
            await PassengerRequest.db.updateRow(
              session,
              req.copyWith(status: PassengerRequestStatus.cancelled),
              transaction: transaction,
            );
          }
        }
      }

      if (wasAccepted) {
        final ride = await Ride.db.findFirstRow(
          session,
          where: (t) => t.id.equals(match.rideId),
          transaction: transaction,
          lockMode: LockMode.forUpdate,
        );
        if (ride != null &&
            ride.status != RideStatus.cancelled &&
            ride.status != RideStatus.completed) {
          final restored = ride.availableSeats + seatsToRestore;
          final updatedRide = await Ride.db.updateRow(
            session,
            ride.copyWith(
              availableSeats: restored,
              status: restored > 0 ? RideStatus.active : ride.status,
            ),
            transaction: transaction,
          );
          await RideStopService.rebuildStops(
            session,
            updatedRide,
            transaction: transaction,
          );
        }
      }

      return updatedMatch;
    });

    session.log('Cancelled join request matchId=$matchId.');
    return cancelled;
  }
}

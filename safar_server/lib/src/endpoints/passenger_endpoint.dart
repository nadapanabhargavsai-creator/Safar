import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_service.dart';
import '../services/ride_stop_service.dart';
import '../services/validation_service.dart';

/// Manages passenger carpool requests and safe cancellation.
class PassengerEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Creates a new passenger ride request for the authenticated student.
  Future<PassengerRequest> createPassengerRequest(
    Session session,
    String pickupLocation,
    String destination,
    DateTime departureTime,
    int flexibleMinutes,
    int passengerCount, {
    double? pickupLat,
    double? pickupLng,
    double? destinationLat,
    double? destinationLng,
  }) async {
    final callerId = SafarAuthService.requireUserId(session);
    final cleanPickup = SafarValidation.requireText(
      pickupLocation,
      'Pickup location',
    );
    final cleanDest = SafarValidation.requireText(destination, 'Destination');
    SafarValidation.validateDistinctLocations(cleanPickup, cleanDest);
    SafarValidation.validateCoordinates(pickupLat, pickupLng, 'pickup');
    SafarValidation.validateCoordinates(
      destinationLat,
      destinationLng,
      'destination',
    );
    SafarValidation.validateFlexibleMinutes(flexibleMinutes);
    SafarValidation.validateSeats(
      passengerCount,
      fieldName: 'Passenger count',
      max: 6,
    );

    final request = await PassengerRequest.db.insertRow(
      session,
      PassengerRequest(
        passengerId: callerId,
        pickupLocation: cleanPickup,
        destination: cleanDest,
        pickupLat: pickupLat,
        pickupLng: pickupLng,
        destinationLat: destinationLat,
        destinationLng: destinationLng,
        departureTime: departureTime.toUtc(),
        flexibleMinutes: flexibleMinutes,
        passengerCount: passengerCount,
        status: PassengerRequestStatus.searching,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    session.log(
      'Created passenger request id=${request.id} for user=$callerId',
    );
    return request;
  }

  /// Lists passenger requests owned by the authenticated student.
  Future<List<PassengerRequest>> getPassengerRequests(
    Session session, {
    PassengerRequestStatus? status,
  }) async {
    final callerId = SafarAuthService.requireUserId(session);
    return PassengerRequest.db.find(
      session,
      where: (t) {
        var expr = t.passengerId.equals(callerId);
        if (status != null) {
          expr = expr & t.status.equals(status);
        }
        return expr;
      },
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Safely cancels a passenger request, releasing any reserved seats on an
  /// accepted ride and rebuilding its stops.
  Future<PassengerRequest> cancelPassengerRequest(
    Session session,
    int requestId,
  ) async {
    final cancelled = await session.db.transaction((transaction) async {
      final request = await PassengerRequest.db.findFirstRow(
        session,
        where: (t) => t.id.equals(requestId),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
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

      if (request.status == PassengerRequestStatus.cancelled) {
        return request;
      }

      final updatedRequest = await PassengerRequest.db.updateRow(
        session,
        request.copyWith(status: PassengerRequestStatus.cancelled),
        transaction: transaction,
      );

      final linkedMatches = await RideMatch.db.find(
        session,
        where: (t) =>
            t.passengerRequestId.equals(requestId) &
            (t.status.equals(RideMatchStatus.pending) |
                t.status.equals(RideMatchStatus.accepted)),
        transaction: transaction,
      );

      for (final match in linkedMatches) {
        final wasAccepted = match.status == RideMatchStatus.accepted;
        await RideMatch.db.updateRow(
          session,
          match.copyWith(status: RideMatchStatus.cancelled),
          transaction: transaction,
        );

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
            final restoredSeats = ride.availableSeats + request.passengerCount;
            final updatedRide = await Ride.db.updateRow(
              session,
              ride.copyWith(
                availableSeats: restoredSeats,
                status: restoredSeats > 0 ? RideStatus.active : ride.status,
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
      }

      return updatedRequest;
    });

    session.log('Cancelled passenger request id=$requestId');
    return cancelled;
  }

  /// Returns passenger-scoped journeys owned by the caller, containing only
  /// their own request, latest match status, assigned driver/vehicle, and
  /// stops relevant to them.
  Future<List<PassengerJourneyView>> getMyPassengerJourneys(
    Session session,
  ) async {
    final callerId = SafarAuthService.requireUserId(session);
    final requests = await PassengerRequest.db.find(
      session,
      where: (t) => t.passengerId.equals(callerId),
      orderBy: (t) => t.createdAt.desc(),
    );
    if (requests.isEmpty) return const [];

    final reqIds = requests.map((r) => r.id!).toSet();
    final allMatches = await RideMatch.db.find(
      session,
      where: (t) => t.passengerRequestId.inSet(reqIds),
      orderBy: (t) => t.createdAt.desc(),
    );

    final matchesByReqId = <int, List<RideMatch>>{};
    for (final m in allMatches) {
      final rid = m.passengerRequestId;
      if (rid == null) continue;
      matchesByReqId.putIfAbsent(rid, () => []).add(m);
    }

    final rideIds = allMatches.map((m) => m.rideId).toSet();
    final rides = rideIds.isEmpty
        ? <Ride>[]
        : await Ride.db.find(session, where: (t) => t.id.inSet(rideIds));
    final ridesById = {for (final r in rides) r.id!: r};

    final driverIds = rides.map((r) => r.driverId).toSet();
    final vehicleIds = rides.map((r) => r.vehicleId).toSet();
    final drivers = driverIds.isEmpty
        ? <User>[]
        : await User.db.find(session, where: (t) => t.id.inSet(driverIds));
    final vehicles = vehicleIds.isEmpty
        ? <Vehicle>[]
        : await Vehicle.db.find(session, where: (t) => t.id.inSet(vehicleIds));
    final driversById = {for (final d in drivers) d.id!: d};
    final vehiclesById = {for (final v in vehicles) v.id!: v};

    final journeys = <PassengerJourneyView>[];
    for (final req in requests) {
      final reqMatches = matchesByReqId[req.id!] ?? const <RideMatch>[];
      if (reqMatches.isEmpty) {
        journeys.add(
          PassengerJourneyView(
            passengerRequest: req,
            stops: const [],
          ),
        );
        continue;
      }

      // Show each join attempt (accepted/pending/rejected/cancelled) so
      // passengers see rejections and confirmations clearly, while scoping
      // stops strictly to the driver route endpoints and caller's own stops.
      for (final match in reqMatches) {
        final ride = ridesById[match.rideId];
        final driver = ride != null ? driversById[ride.driverId] : null;
        final vehicle = ride != null ? vehiclesById[ride.vehicleId] : null;

        final allStops = ride == null
            ? const <RideStop>[]
            : await RideStop.db.find(
                session,
                where: (t) => t.rideId.equals(ride.id!),
                orderBy: (t) => t.stopSequence,
              );
        final relevantStops = allStops
            .where((s) => s.passengerId == null || s.passengerId == callerId)
            .toList();

        journeys.add(
          PassengerJourneyView(
            passengerRequest: req,
            match: match,
            ride: ride,
            driver: driver,
            vehicle: vehicle,
            stops: relevantStops,
          ),
        );
      }
    }

    return journeys;
  }
}

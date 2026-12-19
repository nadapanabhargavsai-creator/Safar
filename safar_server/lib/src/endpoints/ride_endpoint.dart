import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_service.dart';
import '../services/matching_engine.dart';
import '../services/ride_stop_service.dart';
import '../services/validation_service.dart';

/// Manages driver ride offers, availability queries, updates, and safe cancellation.
class RideEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Creates a new ride offer using a vehicle owned by the caller.
  Future<Ride> createRide(
    Session session,
    int vehicleId,
    String pickupLocation,
    String destination,
    DateTime departureTime,
    int flexibleMinutes,
    int availableSeats,
    double maximumDetourKm, {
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
    SafarValidation.validateDetourKm(maximumDetourKm);

    final vehicle = await Vehicle.db.findById(session, vehicleId);
    if (vehicle == null) {
      throw SafarException(
        code: 'NOT_FOUND',
        message: 'Selected vehicle was not found.',
      );
    }
    SafarAuthService.requireOwnership(session, vehicle.ownerId, 'vehicle');

    final maxPassengerSeats =
        SafarValidation.maxPassengerCapacityForVehicle(vehicle);
    if (availableSeats < 1 || availableSeats > maxPassengerSeats) {
      throw SafarException(
        code: 'CAPACITY_EXCEEDED',
        message: SafarValidation.isTwoWheelerType(vehicle.vehicleType)
            ? 'Two-wheelers can carry at most 1 pillion passenger.'
            : 'Available seats must be between 1 and $maxPassengerSeats.',
      );
    }

    final ride = await session.db.transaction((transaction) async {
      final inserted = await Ride.db.insertRow(
        session,
        Ride(
          driverId: callerId,
          vehicleId: vehicleId,
          pickupLocation: cleanPickup,
          destination: cleanDest,
          pickupLat: pickupLat,
          pickupLng: pickupLng,
          destinationLat: destinationLat,
          destinationLng: destinationLng,
          departureTime: departureTime.toUtc(),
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
      return inserted;
    });

    session.log('Created ride id=${ride.id} by driver=$callerId');
    return ride;
  }

  /// Lists active rides with open seats, optionally filtered by route keywords.
  Future<List<Ride>> getAvailableRides(
    Session session, {
    String? pickupFilter,
    String? destinationFilter,
    int minSeats = 1,
  }) async {
    SafarAuthService.requireUserId(session);
    SafarValidation.validateSeats(minSeats, fieldName: 'Minimum seats', max: 8);

    final rides = await Ride.db.find(
      session,
      where: (t) =>
          t.status.equals(RideStatus.active) & (t.availableSeats >= minSeats),
      orderBy: (t) => t.departureTime,
    );

    final pFilter = pickupFilter?.trim().toLowerCase();
    final dFilter = destinationFilter?.trim().toLowerCase();

    return rides.where((r) {
      if (pFilter != null &&
          pFilter.isNotEmpty &&
          !r.pickupLocation.toLowerCase().contains(pFilter)) {
        return false;
      }
      if (dFilter != null &&
          dFilter.isNotEmpty &&
          !r.destination.toLowerCase().contains(dFilter)) {
        return false;
      }
      return true;
    }).toList();
  }

  /// Returns complete ride details including driver, vehicle, ordered stops,
  /// and confirmed passengers.
  Future<RideDetailsResult> getRideDetails(Session session, int rideId) async {
    SafarAuthService.requireUserId(session);

    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw SafarException(code: 'NOT_FOUND', message: 'Ride not found.');
    }

    final driver = await User.db.findById(session, ride.driverId);
    final vehicle = await Vehicle.db.findById(session, ride.vehicleId);
    if (driver == null || vehicle == null) {
      throw SafarException(
        code: 'NOT_FOUND',
        message: 'Associated driver or vehicle not found.',
      );
    }

    final stops = await RideStop.db.find(
      session,
      where: (t) => t.rideId.equals(rideId),
      orderBy: (t) => t.stopSequence,
    );

    final acceptedMatches = await RideMatch.db.find(
      session,
      where: (t) =>
          t.rideId.equals(rideId) & t.status.equals(RideMatchStatus.accepted),
    );
    final passengerIds = acceptedMatches
        .expand((m) => m.passengerIds)
        .toSet();
    final passengers = passengerIds.isEmpty
        ? <User>[]
        : await User.db.find(
            session,
            where: (t) => t.id.inSet(passengerIds),
          );

    return RideDetailsResult(
      ride: ride,
      driver: driver,
      vehicle: vehicle,
      stops: stops,
      confirmedPassengers: passengers,
    );
  }

  /// Updates an active ride owned by the caller.
  Future<Ride> updateRide(
    Session session,
    int rideId, {
    String? pickupLocation,
    String? destination,
    DateTime? departureTime,
    int? flexibleMinutes,
    int? availableSeats,
    double? maximumDetourKm,
  }) async {
    return session.db.transaction((transaction) async {
      final ride = await Ride.db.findFirstRow(
        session,
        where: (t) => t.id.equals(rideId),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (ride == null) {
        throw SafarException(code: 'NOT_FOUND', message: 'Ride not found.');
      }
      SafarAuthService.requireOwnership(session, ride.driverId, 'ride');

      if (ride.status == RideStatus.cancelled ||
          ride.status == RideStatus.completed) {
        throw SafarException(
          code: 'INVALID_STATE',
          message: 'Cannot update a ${ride.status.name} ride.',
        );
      }

      final nextPickup = pickupLocation != null
          ? SafarValidation.requireText(pickupLocation, 'Pickup location')
          : ride.pickupLocation;
      final nextDest = destination != null
          ? SafarValidation.requireText(destination, 'Destination')
          : ride.destination;
      SafarValidation.validateDistinctLocations(nextPickup, nextDest);

      if (flexibleMinutes != null) {
        SafarValidation.validateFlexibleMinutes(flexibleMinutes);
      }
      if (maximumDetourKm != null) {
        SafarValidation.validateDetourKm(maximumDetourKm);
      }

      final vehicle = await Vehicle.db.findById(
        session,
        ride.vehicleId,
        transaction: transaction,
      );
      final maxSeats = vehicle != null
          ? SafarValidation.maxPassengerCapacityForVehicle(vehicle)
          : 8;

      int nextSeats = ride.availableSeats;
      RideStatus nextStatus = ride.status;
      if (availableSeats != null) {
        if (availableSeats < 0 || availableSeats > maxSeats) {
          throw SafarException(
            code: 'CAPACITY_EXCEEDED',
            message: 'Available seats must be between 0 and $maxSeats.',
          );
        }
        nextSeats = availableSeats;
        nextStatus = nextSeats == 0 ? RideStatus.full : RideStatus.active;
      }

      final updated = await Ride.db.updateRow(
        session,
        ride.copyWith(
          pickupLocation: nextPickup,
          destination: nextDest,
          departureTime: departureTime?.toUtc() ?? ride.departureTime,
          flexibleMinutes: flexibleMinutes ?? ride.flexibleMinutes,
          availableSeats: nextSeats,
          maximumDetourKm: maximumDetourKm ?? ride.maximumDetourKm,
          status: nextStatus,
        ),
        transaction: transaction,
      );

      await RideStopService.rebuildStops(
        session,
        updated,
        transaction: transaction,
      );
      return updated;
    });
  }

  /// Safely cancels a ride owned by the caller, cancelling pending/accepted
  /// matches and restoring linked passenger requests to searching.
  Future<Ride> cancelRide(Session session, int rideId) async {
    final cancelled = await session.db.transaction((transaction) async {
      final ride = await Ride.db.findFirstRow(
        session,
        where: (t) => t.id.equals(rideId),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (ride == null) {
        throw SafarException(code: 'NOT_FOUND', message: 'Ride not found.');
      }
      SafarAuthService.requireOwnership(session, ride.driverId, 'ride');

      if (ride.status == RideStatus.completed) {
        throw SafarException(
          code: 'INVALID_STATE',
          message: 'Completed rides cannot be cancelled.',
        );
      }
      if (ride.status == RideStatus.cancelled) {
        return ride;
      }

      final updatedRide = await Ride.db.updateRow(
        session,
        ride.copyWith(status: RideStatus.cancelled),
        transaction: transaction,
      );

      final matches = await RideMatch.db.find(
        session,
        where: (t) =>
            t.rideId.equals(rideId) &
            (t.status.equals(RideMatchStatus.pending) |
                t.status.equals(RideMatchStatus.accepted)),
        transaction: transaction,
      );

      for (final match in matches) {
        await RideMatch.db.updateRow(
          session,
          match.copyWith(status: RideMatchStatus.cancelled),
          transaction: transaction,
        );

        final reqId = match.passengerRequestId;
        if (reqId != null) {
          final req = await PassengerRequest.db.findById(
            session,
            reqId,
            transaction: transaction,
          );
          if (req != null &&
              req.status != PassengerRequestStatus.cancelled &&
              req.status != PassengerRequestStatus.expired) {
            await PassengerRequest.db.updateRow(
              session,
              req.copyWith(status: PassengerRequestStatus.searching),
              transaction: transaction,
            );
          }
        }
      }

      return updatedRide;
    });

    session.log('Cancelled ride id=$rideId safely.');
    return cancelled;
  }

  /// Marks an owned active or full ride as completed.
  Future<Ride> completeRide(Session session, int rideId) async {
    final completed = await session.db.transaction((transaction) async {
      final ride = await Ride.db.findFirstRow(
        session,
        where: (t) => t.id.equals(rideId),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (ride == null) {
        throw SafarException(code: 'NOT_FOUND', message: 'Ride not found.');
      }
      SafarAuthService.requireOwnership(session, ride.driverId, 'ride');

      if (ride.status == RideStatus.cancelled) {
        throw SafarException(
          code: 'INVALID_STATE',
          message: 'Cancelled rides cannot be marked as completed.',
        );
      }
      if (ride.status == RideStatus.completed) {
        return ride;
      }

      return Ride.db.updateRow(
        session,
        ride.copyWith(status: RideStatus.completed),
        transaction: transaction,
      );
    });

    session.log('Completed ride id=$rideId.');
    return completed;
  }

  /// Lists active rides enriched with driver & vehicle metadata for Explore.
  /// Leaves [confirmedPassengers] empty so unrelated users only see public offer info.
  Future<List<RideDetailsResult>> getAvailableRideCards(
    Session session, {
    String? pickupFilter,
    String? destinationFilter,
    int minSeats = 1,
  }) async {
    final rides = await getAvailableRides(
      session,
      pickupFilter: pickupFilter,
      destinationFilter: destinationFilter,
      minSeats: minSeats,
    );
    if (rides.isEmpty) return const [];

    final driverIds = rides.map((r) => r.driverId).toSet();
    final vehicleIds = rides.map((r) => r.vehicleId).toSet();
    final drivers = await User.db.find(
      session,
      where: (t) => t.id.inSet(driverIds),
    );
    final vehicles = await Vehicle.db.find(
      session,
      where: (t) => t.id.inSet(vehicleIds),
    );
    final driversById = {for (final d in drivers) d.id!: d};
    final vehiclesById = {for (final v in vehicles) v.id!: v};

    final results = <RideDetailsResult>[];
    for (final ride in rides) {
      final driver = driversById[ride.driverId];
      final vehicle = vehiclesById[ride.vehicleId];
      if (driver == null || vehicle == null) continue;
      results.add(
        RideDetailsResult(
          ride: ride,
          driver: driver,
          vehicle: vehicle,
          stops: const [],
          confirmedPassengers: const [],
        ),
      );
    }
    return results;
  }

  /// Lists all rides offered by the authenticated driver together with incoming
  /// passenger requests, confirmed passengers, stops, and multi-passenger plan.
  Future<List<DriverRideSummary>> getMyDriverRides(Session session) async {
    final callerId = SafarAuthService.requireUserId(session);
    final driver = await User.db.findById(session, callerId);
    if (driver == null) {
      throw SafarException(
        code: 'NOT_FOUND',
        message: 'Driver profile not found.',
      );
    }

    final rides = await Ride.db.find(
      session,
      where: (t) => t.driverId.equals(callerId),
      orderBy: (t) => t.createdAt.desc(),
    );
    if (rides.isEmpty) return const [];

    final vehicleIds = rides.map((r) => r.vehicleId).toSet();
    final vehicles = await Vehicle.db.find(
      session,
      where: (t) => t.id.inSet(vehicleIds),
    );
    final vehiclesById = {for (final v in vehicles) v.id!: v};

    final openSearchingRequests = await PassengerRequest.db.find(
      session,
      where: (t) =>
          (t.status.equals(PassengerRequestStatus.searching) |
              t.status.equals(PassengerRequestStatus.matched)) &
          t.passengerId.notEquals(callerId),
    );

    final summaries = <DriverRideSummary>[];
    for (final ride in rides) {
      final rideId = ride.id!;
      final vehicle = vehiclesById[ride.vehicleId];
      if (vehicle == null) continue;

      final stops = await RideStop.db.find(
        session,
        where: (t) => t.rideId.equals(rideId),
        orderBy: (t) => t.stopSequence,
      );

      final matches = await RideMatch.db.find(
        session,
        where: (t) => t.rideId.equals(rideId),
        orderBy: (t) => t.createdAt.desc(),
      );

      final reqIds = matches
          .map((m) => m.passengerRequestId)
          .whereType<int>()
          .toSet();
      final matchedRequests = reqIds.isEmpty
          ? <PassengerRequest>[]
          : await PassengerRequest.db.find(
              session,
              where: (t) => t.id.inSet(reqIds),
            );
      final reqById = {for (final r in matchedRequests) r.id!: r};

      final userIds = <int>{
        ...matches.expand((m) => m.passengerIds),
        ...openSearchingRequests.map((r) => r.passengerId),
      };
      final users = userIds.isEmpty
          ? <User>[]
          : await User.db.find(
              session,
              where: (t) => t.id.inSet(userIds),
            );
      final usersById = {for (final u in users) u.id!: u};

      final incomingRequests = <DriverJoinRequestView>[];
      final confirmedPassengers = <User>[];
      final seenConfirmed = <int>{};
      final optimizationCandidates = <PassengerRequest>[];

      for (final match in matches) {
        if (match.status == RideMatchStatus.cancelled) continue;
        final primaryPid = match.passengerIds.isNotEmpty
            ? match.passengerIds.first
            : null;
        final passenger = primaryPid != null ? usersById[primaryPid] : null;
        if (passenger == null) continue;

        final linkedReq = match.passengerRequestId != null
            ? reqById[match.passengerRequestId!]
            : null;

        incomingRequests.add(
          DriverJoinRequestView(
            match: match,
            passenger: passenger,
            passengerRequest: linkedReq,
          ),
        );

        if (match.status == RideMatchStatus.accepted) {
          for (final pid in match.passengerIds) {
            final u = usersById[pid];
            if (u != null && seenConfirmed.add(pid)) {
              confirmedPassengers.add(u);
            }
          }
        }
        if ((match.status == RideMatchStatus.pending ||
                match.status == RideMatchStatus.accepted) &&
            linkedReq != null) {
          optimizationCandidates.add(linkedReq);
        }
      }

      MultiPassengerPlan? plan;
      if (ride.status == RideStatus.active) {
        final combinedRequests = <PassengerRequest>[
          ...optimizationCandidates,
          ...openSearchingRequests.where(
            (r) => !optimizationCandidates.any((c) => c.id == r.id),
          ),
        ];
        if (combinedRequests.isNotEmpty) {
          plan = SafarMatchingEngine.planBestMultiPassengerBundle(
            ride: ride,
            driver: driver,
            vehicle: vehicle,
            candidateRequests: combinedRequests,
            usersById: usersById,
          );
        }
      }

      summaries.add(
        DriverRideSummary(
          ride: ride,
          vehicle: vehicle,
          stops: stops,
          incomingRequests: incomingRequests,
          confirmedPassengers: confirmedPassengers,
          multiPassengerPlan: plan,
        ),
      );
    }

    return summaries;
  }
}

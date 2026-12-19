import 'dart:math' as math;

import 'package:safar_client/safar_client.dart';

import '../data/preview_data.dart';
import '../models/safar_models.dart';
import 'location_service.dart';

/// Maps Serverpod protocol DTOs to SAFAR Flutter domain/UI models.
class SafarBackendMapper {
  const SafarBackendMapper._();

  static bool isTwoWheelerType(String vehicleType) {
    final lower = vehicleType.toLowerCase();
    return lower.contains('bike') ||
        lower.contains('scooter') ||
        lower.contains('two') ||
        lower.contains('2w') ||
        lower.contains('motorcycle');
  }

  static VehicleInfo mapVehicle(Vehicle v) {
    final isBike = isTwoWheelerType(v.vehicleType);
    return VehicleInfo(
      backendVehicleId: v.id,
      category: isBike ? VehicleCategory.bike : VehicleCategory.car,
      model: v.vehicleModel,
      color: isBike ? 'Matte Graphite' : 'Graphite',
      plateNumber: v.registrationNumber,
      fuelType: 'Petrol',
      totalSeats: v.totalSeats,
      helmetProvided: isBike,
    );
  }

  static StudentProfile mapUserProfile(
    User user, {
    Vehicle? primaryVehicle,
    StudentProfile? previous,
    int? completedTripsOverride,
  }) {
    final verified = user.verificationStatus == VerificationStatus.verified;
    return StudentProfile(
      id: 'user_${user.id ?? 0}',
      fullName: user.name,
      collegeEmail: user.email,
      collegeName: user.college,
      departmentYear: previous?.departmentYear ?? 'Verified Student Commuter',
      rating: user.rating,
      completedTrips: completedTripsOverride ?? previous?.completedTrips ?? 0,
      totalPetrolSavedInr: previous?.totalPetrolSavedInr ?? 0,
      co2SavedKg: previous?.co2SavedKg ?? 0,
      verifiedStudent: verified,
      acPreferred: previous?.acPreferred ?? true,
      musicFriendly: previous?.musicFriendly ?? true,
      quietRide: previous?.quietRide ?? false,
      campusOnly: previous?.campusOnly ?? verified,
      profileImage: user.profileImage,
      vehicle: primaryVehicle != null ? mapVehicle(primaryVehicle) : previous?.vehicle,
    );
  }

  static CampusStop resolveStop({
    required String label,
    double? lat,
    double? lng,
    List<CampusStop> knownStops = SafarPreviewData.stops,
  }) {
    final trimmed = label.trim();
    final lower = trimmed.toLowerCase();

    for (final stop in knownStops) {
      if (stop.name.toLowerCase() == lower ||
          stop.id.toLowerCase() == lower ||
          (lat != null &&
              lng != null &&
              SafarLocationService.haversineKm(
                    stop.latitude,
                    stop.longitude,
                    lat,
                    lng,
                  ) <
                  0.45)) {
        return CampusStop(
          id: stop.id,
          name: trimmed.isNotEmpty ? trimmed : stop.name,
          area: stop.area,
          mapX: stop.mapX,
          mapY: stop.mapY,
          latitude: lat ?? stop.latitude,
          longitude: lng ?? stop.longitude,
          activeCommuters: stop.activeCommuters,
        );
      }
    }

    if (lat != null && lng != null) {
      final mapX = ((lng - 78.30) / 0.28).clamp(0.08, 0.92).toDouble();
      final mapY = (1.0 - ((lat - 17.33) / 0.22)).clamp(0.10, 0.92).toDouble();
      return CampusStop(
        id: 'coord_${lat.toStringAsFixed(4)}_${lng.toStringAsFixed(4)}',
        name: trimmed.isEmpty ? 'Hyderabad Location' : trimmed,
        area: 'Hyderabad (${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)})',
        mapX: mapX,
        mapY: mapY,
        latitude: lat,
        longitude: lng,
        activeCommuters: 12,
      );
    }

    return SafarPreviewData.resolveLocationInput(trimmed, knownStops);
  }

  static RideOfferPreview mapRideOffer({
    required Ride ride,
    required User driver,
    required Vehicle vehicle,
    List<RideStop> stops = const [],
    List<CampusStop> knownStops = SafarPreviewData.stops,
  }) {
    final pickup = resolveStop(
      label: ride.pickupLocation,
      lat: ride.pickupLat,
      lng: ride.pickupLng,
      knownStops: knownStops,
    );
    final destination = resolveStop(
      label: ride.destination,
      lat: ride.destinationLat,
      lng: ride.destinationLng,
      knownStops: knownStops,
    );

    final mappedVehicle = mapVehicle(vehicle);
    final rawDist = SafarLocationService.haversineKm(
      pickup.latitude,
      pickup.longitude,
      destination.latitude,
      destination.longitude,
    );
    final distanceKm = double.parse(
      math.max(2.5, rawDist * 1.28).toStringAsFixed(1),
    );
    final durationMin = math.max(
      8,
      (distanceKm * (mappedVehicle.isBike ? 1.7 : 2.1)).round(),
    );
    final fuelRate = mappedVehicle.isBike ? 4.0 : 12.0;
    final rawFuelInr = math.max(
      mappedVehicle.isBike ? 15.0 : 35.0,
      distanceKm * fuelRate,
    );
    final totalFuelInr = rawFuelInr.round();
    // Match SafarMatchingEngine's exact unrounded division before rounding so
    // Explore cards match calculateCompatibility / Request Sent rupee-for-rupee.
    final perSeatInr = math.max(
      mappedVehicle.isBike ? 10 : 20,
      (rawFuelInr / 2.0).round(),
    );

    final waypointStops = stops
        .where((s) => s.passengerId != null)
        .map(
          (s) => resolveStop(
            label: s.location,
            knownStops: knownStops,
          ),
        )
        .toList();

    return RideOfferPreview(
      id: 'ride_${ride.id ?? 0}',
      backendRideId: ride.id,
      backendDriverId: ride.driverId,
      driverName: driver.name,
      driverCollege: driver.college,
      driverRating: driver.rating,
      driverTrips: 12,
      verifiedVehicle: driver.verificationStatus == VerificationStatus.verified,
      vehicle: mappedVehicle,
      pickup: pickup,
      destination: destination,
      waypoints: waypointStops,
      departureTime: ride.departureTime.toLocal(),
      flexibilityMinutes: ride.flexibleMinutes,
      totalSeats: mappedVehicle.isBike ? 1 : math.max(1, vehicle.totalSeats - 1),
      availableSeats: ride.availableSeats,
      maxDetourKm: ride.maximumDetourKm,
      routeDistanceKm: distanceKm,
      estimatedDurationMin: durationMin,
      estimatedTotalFuelInr: totalFuelInr,
      perSeatContributionInr: perSeatInr,
      tags: [
        if (mappedVehicle.isBike) 'Bike · Pillion' else 'Car',
        if (driver.verificationStatus == VerificationStatus.verified)
          'Verified Student',
        if (ride.status == RideStatus.full) 'Full',
      ],
    );
  }

  static RideMatchPreview mapMatchCandidate({
    required MatchCandidate candidate,
    required RideSearchQuery query,
    required int passengerRequestId,
    List<CampusStop> knownStops = SafarPreviewData.stops,
  }) {
    final offer = mapRideOffer(
      ride: candidate.ride,
      driver: candidate.driver,
      vehicle: candidate.vehicle,
      knownStops: knownStops,
    );
    final compat = candidate.compatibility;
    final opt = candidate.optimizedRoute;
    final co2Kg = double.parse(
      (compat.originalDistanceKm * (offer.vehicle.isBike ? 0.06 : 0.14))
          .toStringAsFixed(1),
    );

    return RideMatchPreview(
      backendRequestId: passengerRequestId,
      ride: offer,
      passengerPickup: query.pickup,
      passengerDropoff: query.destination,
      compatibilityScore: compat.compatibilityScore.round().clamp(1, 99),
      estimatedCostContributionInr: compat.estimatedCost.round(),
      passengerCount: query.passengers,
      estimatedPickupTime: candidate.ride.departureTime.toLocal().add(
        Duration(minutes: math.max(0, compat.timeDeltaMinutes ~/ 2)),
      ),
      estimatedArrivalTime: compat.estimatedArrivalTime.toLocal(),
      detourKm: double.parse(compat.detourKm.toStringAsFixed(1)),
      matchReasons: compat.reasons.isNotEmpty
          ? compat.reasons
          : [compat.explanation],
      optimizedStops: opt.optimizedStops,
      explanation: compat.explanation,
      co2SavedKg: co2Kg,
    );
  }

  static JourneyRecord mapDriverSummary(
    DriverRideSummary summary, {
    required User driver,
    List<CampusStop> knownStops = SafarPreviewData.stops,
  }) {
    final ride = summary.ride;
    final offer = mapRideOffer(
      ride: ride,
      driver: driver,
      vehicle: summary.vehicle,
      stops: summary.stops,
      knownStops: knownStops,
    );

    final status = switch (ride.status) {
      RideStatus.cancelled => JourneyStatus.cancelled,
      RideStatus.completed => JourneyStatus.completed,
      RideStatus.active || RideStatus.full || RideStatus.inProgress =>
        JourneyStatus.upcoming,
    };

    final plan = summary.multiPassengerPlan;
    final optimizedStops = plan?.optimizedStops ??
        summary.stops.map((s) => '${s.stopSequence}. ${s.location}').toList();

    final match = RideMatchPreview(
      ride: offer,
      passengerPickup: offer.pickup,
      passengerDropoff: offer.destination,
      compatibilityScore: (plan?.compatibilityScore.round() ?? 98).clamp(1, 99),
      estimatedCostContributionInr: offer.perSeatContributionInr,
      passengerCount: math.max(1, offer.totalSeats - ride.availableSeats),
      estimatedPickupTime: ride.departureTime.toLocal(),
      estimatedArrivalTime: (plan?.estimatedArrivalTime.toLocal()) ??
          ride.departureTime
              .toLocal()
              .add(Duration(minutes: offer.estimatedDurationMin)),
      detourKm: plan != null
          ? double.parse(plan.additionalDistanceKm.toStringAsFixed(1))
          : 0.0,
      matchReasons: plan != null && plan.reasons.isNotEmpty
          ? plan.reasons
          : ['Driver corridor published in PostgreSQL'],
      optimizedStops: optimizedStops,
      explanation: plan?.explanation ??
          '${summary.confirmedPassengers.length} confirmed passenger(s), '
              '${ride.availableSeats} open seat(s).',
      co2SavedKg: double.parse(
        (offer.routeDistanceKm * 0.14).toStringAsFixed(1),
      ),
    );

    return JourneyRecord(
      id: 'driver_ride_${ride.id}',
      backendRideId: ride.id,
      bookingCode: 'DRV-${ride.id ?? 0}',
      role: JourneyRole.driver,
      status: status,
      match: match,
      createdAt: ride.createdAt.toLocal(),
      incomingRequests: summary.incomingRequests,
      confirmedPassengers: summary.confirmedPassengers,
      multiPassengerPlan: summary.multiPassengerPlan,
    );
  }

  static JourneyRecord mapPassengerJourney(
    PassengerJourneyView view, {
    List<CampusStop> knownStops = SafarPreviewData.stops,
  }) {
    final req = view.passengerRequest;
    final match = view.match;
    final ride = view.ride;
    final driver = view.driver;
    final vehicle = view.vehicle;

    final pPickup = resolveStop(
      label: req.pickupLocation,
      lat: req.pickupLat,
      lng: req.pickupLng,
      knownStops: knownStops,
    );
    final pDropoff = resolveStop(
      label: req.destination,
      lat: req.destinationLat,
      lng: req.destinationLng,
      knownStops: knownStops,
    );

    final RideOfferPreview offer;
    if (ride != null && driver != null && vehicle != null) {
      offer = mapRideOffer(
        ride: ride,
        driver: driver,
        vehicle: vehicle,
        stops: view.stops,
        knownStops: knownStops,
      );
    } else {
      offer = RideOfferPreview(
        id: 'req_${req.id ?? 0}',
        driverName: 'Searching Hyderabad Drivers',
        driverCollege: 'SAFAR Matching Engine',
        driverRating: 5.0,
        driverTrips: 0,
        verifiedVehicle: true,
        vehicle: const VehicleInfo(
          model: 'Any compatible Car or Bike',
          color: 'Graphite',
          plateNumber: 'Pending match',
          fuelType: 'Petrol',
          totalSeats: 4,
        ),
        pickup: pPickup,
        destination: pDropoff,
        waypoints: const [],
        departureTime: req.departureTime.toLocal(),
        flexibilityMinutes: req.flexibleMinutes,
        totalSeats: req.passengerCount,
        availableSeats: req.passengerCount,
        maxDetourKm: 4.0,
        routeDistanceKm: double.parse(
          math.max(
            2.5,
            SafarLocationService.haversineKm(
                  pPickup.latitude,
                  pPickup.longitude,
                  pDropoff.latitude,
                  pDropoff.longitude,
                ) *
                1.28,
          ).toStringAsFixed(1),
        ),
        estimatedDurationMin: 20,
        estimatedTotalFuelInr: 80,
        perSeatContributionInr: 40,
      );
    }

    var isRejected = false;
    JourneyStatus status;
    if (req.status == PassengerRequestStatus.cancelled ||
        req.status == PassengerRequestStatus.expired ||
        match?.status == RideMatchStatus.cancelled) {
      status = JourneyStatus.cancelled;
    } else if (match?.status == RideMatchStatus.rejected) {
      status = JourneyStatus.cancelled;
      isRejected = true;
    } else if (ride?.status == RideStatus.completed &&
        match?.status == RideMatchStatus.accepted) {
      status = JourneyStatus.completed;
    } else if (match?.status == RideMatchStatus.accepted ||
        req.status == PassengerRequestStatus.confirmed) {
      status = JourneyStatus.upcoming;
    } else {
      status = JourneyStatus.pending;
    }

    final estCost = match?.estimatedCost.round() ?? offer.perSeatContributionInr;
    final estDur = match?.estimatedDuration ?? offer.estimatedDurationMin;
    final estDist = match?.estimatedDistance ?? offer.routeDistanceKm;
    final depTime = ride?.departureTime.toLocal() ?? req.departureTime.toLocal();

    final preview = RideMatchPreview(
      backendRequestId: req.id,
      backendMatchId: match?.id,
      ride: offer,
      passengerPickup: pPickup,
      passengerDropoff: pDropoff,
      compatibilityScore: (match?.compatibilityScore.round() ?? 85).clamp(1, 99),
      estimatedCostContributionInr: estCost,
      passengerCount: req.passengerCount,
      estimatedPickupTime: depTime,
      estimatedArrivalTime: depTime.add(Duration(minutes: estDur)),
      detourKm: double.parse(
        math.max(0.0, estDist - offer.routeDistanceKm).toStringAsFixed(1),
      ),
      matchReasons: [
        if (isRejected) 'Driver declined this request — you can pick another match.',
        if (match?.status == RideMatchStatus.pending)
          'Awaiting driver confirmation',
        if (match?.status == RideMatchStatus.accepted)
          'Confirmed seat on driver route',
      ],
      optimizedStops: match?.optimizedStops ??
          view.stops.map((s) => '${s.stopSequence}. ${s.location}').toList(),
      co2SavedKg: double.parse((estDist * 0.12).toStringAsFixed(1)),
    );

    return JourneyRecord(
      id: 'passenger_req_${req.id}_match_${match?.id ?? 0}',
      backendRideId: ride?.id,
      backendRequestId: req.id,
      backendMatchId: match?.id,
      bookingCode: match?.id != null ? 'SFR-${match!.id}' : 'REQ-${req.id ?? 0}',
      role: JourneyRole.passenger,
      status: status,
      isRejected: isRejected,
      match: preview,
      createdAt: (match?.createdAt ?? req.createdAt).toLocal(),
    );
  }
}

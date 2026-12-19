import 'dart:math' as math;

import '../generated/protocol.dart';
import 'routing_provider.dart';

/// Configurable ranking weights (defaulting to 40 / 25 / 20 / 15).
class MatchingWeights {
  final double routeCompatibility;
  final double departureTime;
  final double detourEfficiency;
  final double preferences;

  const MatchingWeights({
    this.routeCompatibility = 0.40,
    this.departureTime = 0.25,
    this.detourEfficiency = 0.20,
    this.preferences = 0.15,
  }) : assert(
         routeCompatibility >= 0 &&
             departureTime >= 0 &&
             detourEfficiency >= 0 &&
             preferences >= 0,
       );

  double get totalWeight {
    final sum =
        routeCompatibility + departureTime + detourEfficiency + preferences;
    return sum <= 0 ? 1.0 : sum;
  }
}

/// Optional soft preference context evaluated for the 15% preference weight.
class MatchPreferenceContext {
  final String? driverCollege;
  final double driverRating;
  final bool driverVerified;
  final String? passengerCollege;
  final bool passengerVerified;

  const MatchPreferenceContext({
    this.driverCollege,
    this.driverRating = 5.0,
    this.driverVerified = false,
    this.passengerCollege,
    this.passengerVerified = false,
  });
}

class _StopEvent {
  final int requestIndex;
  final int passengerId;
  final int passengerCount;
  final RouteWaypoint waypoint;
  final StopType stopType;

  const _StopEvent({
    required this.requestIndex,
    required this.passengerId,
    required this.passengerCount,
    required this.waypoint,
    required this.stopType,
  });
}

/// Bounded, deterministic, explainable matching and multi-passenger route
/// optimization engine for SAFAR.
class SafarMatchingEngine {
  const SafarMatchingEngine._();

  /// MVP bound: at most 3 additional passenger requests combined on one ride.
  static const int maxPassengersPerBundle = 3;

  /// Average petrol cost per km used to compute fair student fuel splits (₹/km).
  static const double fuelRatePerKm = 12.0;

  /// Average two-wheeler petrol cost per km (₹/km).
  static const double bikeFuelRatePerKm = 4.0;

  static RouteWaypoint _rideOrigin(Ride ride) => RouteWaypoint(
    label: ride.pickupLocation,
    lat: ride.pickupLat,
    lng: ride.pickupLng,
  );

  static RouteWaypoint _rideDest(Ride ride) => RouteWaypoint(
    label: ride.destination,
    lat: ride.destinationLat,
    lng: ride.destinationLng,
  );

  static RouteWaypoint _reqOrigin(PassengerRequest req) => RouteWaypoint(
    label: req.pickupLocation,
    lat: req.pickupLat,
    lng: req.pickupLng,
  );

  static RouteWaypoint _reqDest(PassengerRequest req) => RouteWaypoint(
    label: req.destination,
    lat: req.destinationLat,
    lng: req.destinationLng,
  );

  /// Evaluates directional alignment, route overlap, hard constraints,
  /// ranking score, and human-readable explanation for a single ride + request.
  static CompatibilityBreakdown calculateCompatibility({
    required Ride ride,
    required PassengerRequest request,
    RoadRoutingProvider routing = const DemoRoadRoutingProvider(),
    MatchingWeights weights = const MatchingWeights(),
    MatchPreferenceContext preferences = const MatchPreferenceContext(),
    bool isTwoWheeler = false,
  }) {
    final driverStart = _rideOrigin(ride);
    final driverEnd = _rideDest(ride);
    final reqPickup = _reqOrigin(request);
    final reqDropoff = _reqDest(request);

    // Step 1 & 2: Directional alignment & road leg estimates
    final dVec = routing.directionVector(driverStart, driverEnd);
    final rVec = routing.directionVector(reqPickup, reqDropoff);
    final dMag = math.sqrt(dVec.dx * dVec.dx + dVec.dy * dVec.dy);
    final rMag = math.sqrt(rVec.dx * rVec.dx + rVec.dy * rVec.dy);

    double cosine = 0.0;
    if (dMag > 1e-6 && rMag > 1e-6) {
      cosine =
          ((dVec.dx * rVec.dx + dVec.dy * rVec.dy) / (dMag * rMag)).clamp(
            -1.0,
            1.0,
          );
    }
    final directionAlignment = ((cosine + 1.0) / 2.0).clamp(0.0, 1.0);

    final originalLeg = routing.estimateLeg(driverStart, driverEnd);
    final passengerLeg = routing.estimateLeg(reqPickup, reqDropoff);

    final optimized = optimizeSharedRoute(
      ride: ride,
      requests: [request],
      routing: routing,
    );

    final originalDist = originalLeg.roadDistanceKm;
    final optimizedDist = optimized.estimatedDistance;
    final additionalDist = optimized.detourKm;

    // Overlap: fraction of passenger's trip aligned along driver's corridor
    final routeOverlapRatio = optimizedDist <= 0
        ? 0.0
        : (math.min(originalDist, passengerLeg.roadDistanceKm) /
                  math.max(originalDist, passengerLeg.roadDistanceKm))
              .clamp(0.0, 1.0);

    // Step 1 & 4: Hard constraints
    final statusOk = ride.status == RideStatus.active;
    final notSelfRide = request.passengerId != ride.driverId;
    final capacityOk =
        request.passengerCount >= 1 &&
        request.passengerCount <= ride.availableSeats;

    final timeDeltaMin =
        ride.departureTime.difference(request.departureTime).inMinutes.abs();
    final combinedFlex = ride.flexibleMinutes + request.flexibleMinutes;
    final timeOk = timeDeltaMin <= combinedFlex;

    final pickupProxKm = routing.approximateProximityKm(driverStart, reqPickup);
    final directProxKm = routing.approximateProximityKm(driverStart, driverEnd);
    final pickupProxLimitKm = math.max(
      12.0,
      directProxKm * 1.6 + ride.maximumDetourKm,
    );
    final pickupProximityOk = pickupProxKm <= pickupProxLimitKm;

    final directionOk = directionAlignment >= 0.45;
    final detourOk = additionalDist <= ride.maximumDetourKm + 1e-6;
    final stopsValid = _verifyStopHardConstraints(
      stops: optimized.stops,
      requests: [request],
      availableSeats: ride.availableSeats,
    );

    final suitable =
        statusOk &&
        notSelfRide &&
        capacityOk &&
        timeOk &&
        pickupProximityOk &&
        directionOk &&
        detourOk &&
        stopsValid;

    // Step 5: Configurable Ranking (40% route, 25% time, 20% detour, 15% preferences)
    final routeComponent =
        (directionAlignment * 0.65 + routeOverlapRatio * 0.35).clamp(0.0, 1.0);

    final timeComponent = combinedFlex <= 0
        ? (timeDeltaMin == 0 ? 1.0 : 0.0)
        : (1.0 - (timeDeltaMin / (combinedFlex + 15.0))).clamp(0.0, 1.0);

    final detourComponent = ride.maximumDetourKm <= 0
        ? (additionalDist == 0 ? 1.0 : 0.0)
        : (1.0 - (additionalDist / (ride.maximumDetourKm + 1.0))).clamp(
            0.0,
            1.0,
          );

    final prefComponent = _computePreferenceScore(preferences);

    final weightedNormalized =
        ((routeComponent * weights.routeCompatibility) +
            (timeComponent * weights.departureTime) +
            (detourComponent * weights.detourEfficiency) +
            (prefComponent * weights.preferences)) /
        weights.totalWeight;

    final score = double.parse(
      (weightedNormalized * 100.0).clamp(0.0, 100.0).toStringAsFixed(1),
    );

    final detourPct = originalDist <= 0
        ? 0
        : ((additionalDist / originalDist) * 100).round();

    final cost = _computePassengerContribution(
      sharedLegKm: passengerLeg.roadDistanceKm,
      totalRouteKm: optimizedDist,
      passengerCount: request.passengerCount,
      totalPassengersOnBoard: request.passengerCount,
      isTwoWheeler: isTwoWheeler,
    );

    final reasons = <String>[
      '${(directionAlignment * 100).round()}% corridor heading alignment (${(routeOverlapRatio * 100).round()}% route overlap)',
      if (isTwoWheeler) 'Two-wheeler pillion ride (1 seat max, helmet required)',
      if (detourOk)
        '+${additionalDist.toStringAsFixed(1)} km additional distance (+$detourPct% detour, within ${ride.maximumDetourKm.toStringAsFixed(1)} km limit)'
      else
        '+${additionalDist.toStringAsFixed(1)} km additional distance exceeds ${ride.maximumDetourKm.toStringAsFixed(1)} km detour limit',
      if (timeOk)
        'Departs $timeDeltaMin min from requested time (within ±$combinedFlex min window)'
      else
        'Time gap of $timeDeltaMin min exceeds ±$combinedFlex min flexible window',
      if (!capacityOk)
        'Capacity insufficient: ${request.passengerCount} requested, ${ride.availableSeats} available',
      if (!pickupProximityOk)
        'Pickup hub is ${pickupProxKm.toStringAsFixed(1)} km away from route corridor',
      if (!statusOk) 'Ride is currently ${ride.status.name}',
      if (!notSelfRide) 'Driver cannot match with their own ride',
      'Estimated petrol split: ₹${cost.toStringAsFixed(0)} (${routing.isSimulated ? "demo routing" : routing.providerName})',
    ];

    final explanation = suitable
        ? 'Compatible ${score.toStringAsFixed(0)}% match: +${additionalDist.toStringAsFixed(1)} km detour, '
              '$timeDeltaMin min time delta, ₹${cost.toStringAsFixed(0)} petrol share.'
        : 'Incompatible match: ${reasons.where((r) => r.contains("exceeds") || r.contains("insufficient") || r.contains("away") || r.contains("currently") || r.contains("own")).join("; ")}';

    return CompatibilityBreakdown(
      compatibilityScore: score,
      directionAlignment: double.parse(directionAlignment.toStringAsFixed(3)),
      routeOverlapRatio: double.parse(routeOverlapRatio.toStringAsFixed(3)),
      preferenceScore: double.parse(prefComponent.toStringAsFixed(3)),
      detourKm: additionalDist,
      timeDeltaMinutes: timeDeltaMin,
      originalDistanceKm: originalDist,
      estimatedDistanceKm: optimizedDist,
      estimatedDurationMin: optimized.estimatedDuration,
      estimatedArrivalTime: optimized.estimatedArrivalTime,
      estimatedCost: cost,
      suitable: suitable,
      routingProvider: routing.providerName,
      explanation: explanation,
      reasons: reasons,
    );
  }

  /// Optimizes pickup and drop-off order for up to [maxPassengersPerBundle]
  /// passengers while enforcing capacity and pickup-before-dropoff constraints.
  static RouteOptimizationResult optimizeSharedRoute({
    required Ride ride,
    required List<PassengerRequest> requests,
    RoadRoutingProvider routing = const DemoRoadRoutingProvider(),
    bool isTwoWheeler = false,
  }) {
    if (requests.length > maxPassengersPerBundle) {
      throw SafarException(
        code: 'OPTIMIZATION_BOUND_EXCEEDED',
        message:
            'MVP optimization supports at most $maxPassengersPerBundle additional passenger requests per ride.',
      );
    }

    final rideId = ride.id ?? 0;
    final driverStart = _rideOrigin(ride);
    final driverEnd = _rideDest(ride);
    final directLeg = routing.estimateLeg(driverStart, driverEnd);
    final originalDistance = directLeg.roadDistanceKm;

    if (requests.isEmpty) {
      final stops = <RideStop>[
        RideStop(
          rideId: rideId,
          passengerId: null,
          location: ride.pickupLocation,
          stopType: StopType.driverStart,
          stopSequence: 1,
        ),
        RideStop(
          rideId: rideId,
          passengerId: null,
          location: ride.destination,
          stopType: StopType.driverEnd,
          stopSequence: 2,
        ),
      ];
      return RouteOptimizationResult(
        optimizedStops: [ride.pickupLocation, ride.destination],
        stops: stops,
        originalDistance: originalDistance,
        estimatedDistance: originalDistance,
        estimatedDuration: directLeg.durationMinutes,
        estimatedArrivalTime: ride.departureTime.add(
          Duration(minutes: directLeg.durationMinutes),
        ),
        estimatedCost: 0.0,
        detourKm: 0.0,
        routingProvider: routing.providerName,
        isSimulatedRouting: routing.isSimulated,
      );
    }

    // Build bounded permutation search over 2k events (pickup_i before dropoff_i).
    final events = <_StopEvent>[];
    for (var i = 0; i < requests.length; i++) {
      final req = requests[i];
      events.add(
        _StopEvent(
          requestIndex: i,
          passengerId: req.passengerId,
          passengerCount: req.passengerCount,
          waypoint: _reqOrigin(req),
          stopType: StopType.passengerPickup,
        ),
      );
      events.add(
        _StopEvent(
          requestIndex: i,
          passengerId: req.passengerId,
          passengerCount: req.passengerCount,
          waypoint: _reqDest(req),
          stopType: StopType.passengerDropoff,
        ),
      );
    }

    List<_StopEvent>? bestOrder;
    double bestDistance = double.infinity;
    int bestDuration = 1 << 30;

    void search({
      required List<_StopEvent> current,
      required List<bool> pickedUp,
      required List<bool> droppedOff,
      required int occupancy,
      required RouteWaypoint lastPoint,
      required double accDistance,
      required int accDuration,
    }) {
      if (accDistance > bestDistance) return;

      if (current.length == events.length) {
        final finalLeg = routing.estimateLeg(lastPoint, driverEnd);
        final totalDist = accDistance + finalLeg.roadDistanceKm;
        final totalDur = accDuration + finalLeg.durationMinutes;
        if (totalDist < bestDistance - 1e-6 ||
            ((totalDist - bestDistance).abs() <= 1e-6 &&
                totalDur < bestDuration)) {
          bestDistance = totalDist;
          bestDuration = totalDur;
          bestOrder = List<_StopEvent>.from(current);
        }
        return;
      }

      for (var i = 0; i < requests.length; i++) {
        // Try picking up request i
        if (!pickedUp[i]) {
          final req = requests[i];
          final nextOcc = occupancy + req.passengerCount;
          if (nextOcc <= ride.availableSeats) {
            final ev = events[i * 2];
            final leg = routing.estimateLeg(lastPoint, ev.waypoint);
            pickedUp[i] = true;
            current.add(ev);
            search(
              current: current,
              pickedUp: pickedUp,
              droppedOff: droppedOff,
              occupancy: nextOcc,
              lastPoint: ev.waypoint,
              accDistance: accDistance + leg.roadDistanceKm,
              accDuration: accDuration + leg.durationMinutes,
            );
            current.removeLast();
            pickedUp[i] = false;
          }
        }

        // Try dropping off request i (ONLY after pickup!)
        if (pickedUp[i] && !droppedOff[i]) {
          final req = requests[i];
          final nextOcc = occupancy - req.passengerCount;
          final ev = events[i * 2 + 1];
          final leg = routing.estimateLeg(lastPoint, ev.waypoint);
          droppedOff[i] = true;
          current.add(ev);
          search(
            current: current,
            pickedUp: pickedUp,
            droppedOff: droppedOff,
            occupancy: nextOcc,
            lastPoint: ev.waypoint,
            accDistance: accDistance + leg.roadDistanceKm,
            accDuration: accDuration + leg.durationMinutes,
          );
          current.removeLast();
          droppedOff[i] = false;
        }
      }
    }

    search(
      current: <_StopEvent>[],
      pickedUp: List<bool>.filled(requests.length, false),
      droppedOff: List<bool>.filled(requests.length, false),
      occupancy: 0,
      lastPoint: driverStart,
      accDistance: 0.0,
      accDuration: 0,
    );

    final chosen = bestOrder ?? events;
    if (bestOrder == null) {
      var prev = driverStart;
      var dist = 0.0;
      var dur = 0;
      for (final ev in chosen) {
        final leg = routing.estimateLeg(prev, ev.waypoint);
        dist += leg.roadDistanceKm;
        dur += leg.durationMinutes;
        prev = ev.waypoint;
      }
      final tail = routing.estimateLeg(prev, driverEnd);
      bestDistance = dist + tail.roadDistanceKm;
      bestDuration = dur + tail.durationMinutes;
    }

    final stops = <RideStop>[
      RideStop(
        rideId: rideId,
        passengerId: null,
        location: ride.pickupLocation,
        stopType: StopType.driverStart,
        stopSequence: 1,
      ),
    ];

    var seq = 2;
    for (final ev in chosen) {
      stops.add(
        RideStop(
          rideId: rideId,
          passengerId: ev.passengerId,
          location: ev.waypoint.label,
          stopType: ev.stopType,
          stopSequence: seq++,
        ),
      );
    }

    stops.add(
      RideStop(
        rideId: rideId,
        passengerId: null,
        location: ride.destination,
        stopType: StopType.driverEnd,
        stopSequence: seq,
      ),
    );

    final optimizedLabels = <String>[];
    for (final stop in stops) {
      if (optimizedLabels.isEmpty ||
          optimizedLabels.last.toLowerCase() != stop.location.toLowerCase()) {
        optimizedLabels.add(stop.location);
      }
    }

    final roundedDist = double.parse(bestDistance.toStringAsFixed(2));
    final additionalKm = double.parse(
      math.max(0.0, roundedDist - originalDistance).toStringAsFixed(2),
    );
    final totalPassengers = requests.fold<int>(
      0,
      (sum, r) => sum + r.passengerCount,
    );
    final totalFuel = math.max(
      isTwoWheeler ? 15.0 : 35.0,
      roundedDist * (isTwoWheeler ? bikeFuelRatePerKm : fuelRatePerKm),
    );
    final perSeatAvg = double.parse(
      (totalFuel / math.max(2, totalPassengers + 1)).toStringAsFixed(2),
    );

    return RouteOptimizationResult(
      optimizedStops: optimizedLabels,
      stops: stops,
      originalDistance: originalDistance,
      estimatedDistance: roundedDist,
      estimatedDuration: bestDuration,
      estimatedArrivalTime: ride.departureTime.add(
        Duration(minutes: bestDuration),
      ),
      estimatedCost: perSeatAvg,
      detourKm: additionalKm,
      routingProvider: routing.providerName,
      isSimulatedRouting: routing.isSimulated,
    );
  }

  /// Finds the best compatible multi-passenger bundle (1 to 3 requests) for
  /// a given [ride] and pool of [candidateRequests].
  static MultiPassengerPlan? planBestMultiPassengerBundle({
    required Ride ride,
    required User driver,
    required Vehicle vehicle,
    required List<PassengerRequest> candidateRequests,
    required Map<int, User> usersById,
    RoadRoutingProvider routing = const DemoRoadRoutingProvider(),
    MatchingWeights weights = const MatchingWeights(),
  }) {
    if (ride.status != RideStatus.active || ride.availableSeats <= 0) {
      return null;
    }

    final isBike =
        vehicle.vehicleType.toLowerCase().contains('bike') ||
        vehicle.vehicleType.toLowerCase().contains('two-wheeler') ||
        vehicle.vehicleType.toLowerCase().contains('two wheeler') ||
        vehicle.vehicleType.toLowerCase().contains('scooter');

    // Step 1: Individual filtering + scoring
    final scoredSingles =
        <({PassengerRequest req, CompatibilityBreakdown breakdown})>[];
    for (final req in candidateRequests) {
      final pUser = usersById[req.passengerId];
      final comp = calculateCompatibility(
        ride: ride,
        request: req,
        routing: routing,
        weights: weights,
        isTwoWheeler: isBike,
        preferences: MatchPreferenceContext(
          driverCollege: driver.college,
          driverRating: driver.rating,
          driverVerified:
              driver.verificationStatus == VerificationStatus.verified,
          passengerCollege: pUser?.college,
          passengerVerified:
              pUser?.verificationStatus == VerificationStatus.verified,
        ),
      );
      if (comp.suitable) {
        scoredSingles.add((req: req, breakdown: comp));
      }
    }

    if (scoredSingles.isEmpty) return null;

    scoredSingles.sort(
      (a, b) => b.breakdown.compatibilityScore.compareTo(
        a.breakdown.compatibilityScore,
      ),
    );

    final pool = scoredSingles.take(8).toList();

    List<({PassengerRequest req, CompatibilityBreakdown breakdown})>? bestGroup;
    RouteOptimizationResult? bestRoute;
    double bestBundleObjective = -1.0;

    void evaluateGroup(
      List<({PassengerRequest req, CompatibilityBreakdown breakdown})> group,
    ) {
      final totalSeats = group.fold<int>(
        0,
        (sum, item) => sum + item.req.passengerCount,
      );
      if (totalSeats > ride.availableSeats) return;

      final reqs = group.map((g) => g.req).toList();
      final route = optimizeSharedRoute(
        ride: ride,
        requests: reqs,
        routing: routing,
        isTwoWheeler: isBike,
      );

      if (route.detourKm > ride.maximumDetourKm + 1e-6) return;
      if (!_verifyStopHardConstraints(
        stops: route.stops,
        requests: reqs,
        availableSeats: ride.availableSeats,
      )) {
        return;
      }

      final avgScore =
          group.fold<double>(
            0.0,
            (sum, g) => sum + g.breakdown.compatibilityScore,
          ) /
          group.length;
      final bundleDetourPenalty = ride.maximumDetourKm <= 0
          ? 0.0
          : (route.detourKm / (ride.maximumDetourKm + 1.0)) * 12.0;

      final objective = avgScore + (group.length * 15.0) - bundleDetourPenalty;

      if (objective > bestBundleObjective) {
        bestBundleObjective = objective;
        bestGroup = List.of(group);
        bestRoute = route;
      }
    }

    for (var i = 0; i < pool.length; i++) {
      evaluateGroup([pool[i]]);
      for (var j = i + 1; j < pool.length; j++) {
        evaluateGroup([pool[i], pool[j]]);
        for (var k = j + 1; k < pool.length; k++) {
          evaluateGroup([pool[i], pool[j], pool[k]]);
        }
      }
    }

    if (bestGroup == null || bestRoute == null) return null;

    final chosenGroup = bestGroup!;
    final chosenRoute = bestRoute!;
    final chosenRequests = chosenGroup.map((g) => g.req).toList();
    final totalBoarded = chosenRequests.fold<int>(
      0,
      (sum, r) => sum + r.passengerCount,
    );

    final costShares = chosenRequests.map((req) {
      final pLeg = routing.estimateLeg(_reqOrigin(req), _reqDest(req));
      final user = usersById[req.passengerId];
      final contribution = _computePassengerContribution(
        sharedLegKm: pLeg.roadDistanceKm,
        totalRouteKm: chosenRoute.estimatedDistance,
        passengerCount: req.passengerCount,
        totalPassengersOnBoard: totalBoarded,
        isTwoWheeler: isBike,
      );
      return PassengerCostBreakdown(
        passengerId: req.passengerId,
        passengerName: user?.name ?? 'Student #${req.passengerId}',
        pickupLocation: req.pickupLocation,
        destination: req.destination,
        sharedDistanceKm: pLeg.roadDistanceKm,
        estimatedPetrolContribution: contribution,
      );
    }).toList();

    final avgScore = double.parse(
      (chosenGroup.fold<double>(
                0.0,
                (sum, g) => sum + g.breakdown.compatibilityScore,
              ) /
              chosenGroup.length)
          .toStringAsFixed(1),
    );

    final passengers = chosenRequests
        .map((r) => usersById[r.passengerId])
        .whereType<User>()
        .toList();

    final reasons = <String>[
      'Bundled ${chosenRequests.length} passenger request(s) ($totalBoarded/${ride.availableSeats} seats used)',
      'Original route: ${chosenRoute.originalDistance} km → Optimized: ${chosenRoute.estimatedDistance} km (+${chosenRoute.detourKm} km detour)',
      'All hard constraints verified: capacity, pickup-before-dropoff, max detour ≤ ${ride.maximumDetourKm} km, and departure windows',
      'Routing mode: ${routing.providerName} (${routing.isSimulated ? "demo road estimates" : "live road routing"})',
    ];

    return MultiPassengerPlan(
      ride: ride,
      driver: driver,
      vehicle: vehicle,
      passengers: passengers,
      requests: chosenRequests,
      optimizedStops: chosenRoute.optimizedStops,
      stops: chosenRoute.stops,
      originalRouteDistanceKm: chosenRoute.originalDistance,
      optimizedRouteDistanceKm: chosenRoute.estimatedDistance,
      additionalDistanceKm: chosenRoute.detourKm,
      estimatedDurationMin: chosenRoute.estimatedDuration,
      estimatedArrivalTime: chosenRoute.estimatedArrivalTime,
      compatibilityScore: avgScore,
      explanation:
          'Shared ${chosenRequests.length}-passenger route across ${chosenRoute.optimizedStops.join(" → ")} '
          'with +${chosenRoute.detourKm} km additional distance.',
      reasons: reasons,
      costShares: costShares,
      routingProvider: routing.providerName,
      isSimulatedRouting: routing.isSimulated,
    );
  }

  static bool _verifyStopHardConstraints({
    required List<RideStop> stops,
    required List<PassengerRequest> requests,
    required int availableSeats,
  }) {
    if (stops.length < 2) return false;
    if (stops.first.stopType != StopType.driverStart ||
        stops.last.stopType != StopType.driverEnd) {
      return false;
    }

    final reqByPassenger = {for (final r in requests) r.passengerId: r};
    final picked = <int>{};
    final dropped = <int>{};
    var occupancy = 0;

    for (final stop in stops) {
      final pid = stop.passengerId;
      if (stop.stopType == StopType.passengerPickup) {
        if (pid == null || picked.contains(pid)) return false;
        final req = reqByPassenger[pid];
        if (req == null) return false;
        occupancy += req.passengerCount;
        if (occupancy > availableSeats) return false;
        picked.add(pid);
      } else if (stop.stopType == StopType.passengerDropoff) {
        if (pid == null || !picked.contains(pid) || dropped.contains(pid)) {
          return false;
        }
        final req = reqByPassenger[pid];
        if (req == null) return false;
        occupancy -= req.passengerCount;
        dropped.add(pid);
      }
    }

    return picked.length == requests.length &&
        dropped.length == requests.length &&
        occupancy == 0;
  }

  static double _computePreferenceScore(MatchPreferenceContext ctx) {
    var score = 0.45;
    if (ctx.driverVerified) score += 0.15;
    if (ctx.passengerVerified) score += 0.10;
    if (ctx.driverCollege != null &&
        ctx.passengerCollege != null &&
        ctx.driverCollege!.trim().toLowerCase() ==
            ctx.passengerCollege!.trim().toLowerCase()) {
      score += 0.20;
    }
    score += ((ctx.driverRating.clamp(0.0, 5.0)) / 5.0) * 0.10;
    return score.clamp(0.0, 1.0);
  }

  static double _computePassengerContribution({
    required double sharedLegKm,
    required double totalRouteKm,
    required int passengerCount,
    required int totalPassengersOnBoard,
    bool isTwoWheeler = false,
  }) {
    final rate = isTwoWheeler ? bikeFuelRatePerKm : fuelRatePerKm;
    final minBase = isTwoWheeler ? 15.0 : 35.0;
    final minContribution = isTwoWheeler ? 10.0 : 20.0;
    final totalFuel = math.max(minBase, totalRouteKm * rate);
    final shareRatio = (sharedLegKm / math.max(1.0, totalRouteKm)).clamp(
      0.25,
      1.0,
    );
    final perSeat =
        (totalFuel / math.max(2, totalPassengersOnBoard + 1)) * shareRatio;
    return double.parse(
      math.max(minContribution, perSeat * passengerCount).toStringAsFixed(2),
    );
  }
}

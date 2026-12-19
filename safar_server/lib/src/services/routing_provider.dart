import 'dart:math' as math;

/// Geographic coordinate pair used for proximity checks and fallback estimation.
class RouteWaypoint {
  final String label;
  final double? lat;
  final double? lng;

  const RouteWaypoint({
    required this.label,
    this.lat,
    this.lng,
  });

  String get normalizedLabel => label.trim().toLowerCase();
}

/// Result of estimating a road leg between two waypoints.
class RoadLegEstimate {
  final double roadDistanceKm;
  final int durationMinutes;
  final double haversineProximityKm;
  final bool isDemoEstimate;

  const RoadLegEstimate({
    required this.roadDistanceKm,
    required this.durationMinutes,
    required this.haversineProximityKm,
    required this.isDemoEstimate,
  });
}

/// Modular routing/distance abstraction so SAFAR can swap between demo route
/// tables and a live road-routing provider (e.g. OSRM / Google Routes) without
/// changing matching logic.
abstract interface class RoadRoutingProvider {
  String get providerName;
  bool get isSimulated;

  /// Approximate straight-line proximity in km (Haversine only).
  double approximateProximityKm(RouteWaypoint a, RouteWaypoint b);

  /// Estimates actual road distance & travel duration between [from] and [to].
  RoadLegEstimate estimateLeg(RouteWaypoint from, RouteWaypoint to);

  /// Computes directional unit vector between [from] and [to] in approximate
  /// planar space for corridor alignment checks.
  ({double dx, double dy}) directionVector(
    RouteWaypoint from,
    RouteWaypoint to,
  );
}

/// Clearly labelled Hyderabad demo road-routing provider for MVP/hackathon
/// execution when no external routing API key is configured.
///
/// Uses curated demo road-segment distances for Hyderabad student corridors and
/// applies a `1.28x` road-circuity multiplier over Haversine proximity for
/// arbitrary coordinates so straight-line distance is never misrepresented as
/// actual road distance.
class DemoRoadRoutingProvider implements RoadRoutingProvider {
  const DemoRoadRoutingProvider();

  @override
  String get providerName => 'DEMO_ROAD_ROUTING';

  @override
  bool get isSimulated => true;

  /// Road circuity factor approximating Hyderabad urban road networks.
  static const double _roadCircuityFactor = 1.28;

  /// Average Hyderabad corridor speed in km/h (~27 km/h).
  static const double _averageSpeedKmPerHour = 27.0;

  static const Map<String, ({double lat, double lng})> _demoHubCoords = {
    // Generic scenario hubs (projected on Hyderabad Kukatpally -> HITEC/Home corridor)
    'college a': (lat: 17.4933, lng: 78.3914),
    'college b': (lat: 17.4622, lng: 78.3568),
    'home': (lat: 17.4401, lng: 78.3489),
    'shopping mall': (lat: 17.4435, lng: 78.3772),
    // Hyderabad Campus & City Hubs
    'kukatpally': (lat: 17.4948, lng: 78.3996),
    'kphb': (lat: 17.4948, lng: 78.3996),
    'jntuh kukatpally': (lat: 17.4933, lng: 78.3914),
    'jntu': (lat: 17.4933, lng: 78.3914),
    'miyapur': (lat: 17.4968, lng: 78.3614),
    'kondapur': (lat: 17.4622, lng: 78.3568),
    'hitec city': (lat: 17.4435, lng: 78.3772),
    'madhapur': (lat: 17.4486, lng: 78.3908),
    'gachibowli': (lat: 17.4401, lng: 78.3489),
    'iiit hyderabad': (lat: 17.4455, lng: 78.3499),
    'cbit gandipet': (lat: 17.3917, lng: 78.3195),
    'ameerpet': (lat: 17.4375, lng: 78.4483),
    'panjagutta': (lat: 17.4259, lng: 78.4512),
    'banjara hills': (lat: 17.4239, lng: 78.4138),
    'jubilee hills': (lat: 17.4326, lng: 78.4071),
    'secunderabad': (lat: 17.4399, lng: 78.4983),
    'osmania university': (lat: 17.4184, lng: 78.5287),
    'uppal': (lat: 17.3984, lng: 78.5583),
    'lb nagar': (lat: 17.3457, lng: 78.5522),
    'dilsukhnagar': (lat: 17.3688, lng: 78.5247),
    'bits pilani hyderabad': (lat: 17.5449, lng: 78.5718),
    'cmrec kandlakoya': (lat: 17.6048, lng: 78.4867),
    'cmrec': (lat: 17.6048, lng: 78.4867),
    'cmr engineering college': (lat: 17.6048, lng: 78.4867),
    'kandlakoya': (lat: 17.6048, lng: 78.4867),
    'medchal': (lat: 17.6297, lng: 78.4814),
    'kompally': (lat: 17.5372, lng: 78.4847),
    'suchitra': (lat: 17.5032, lng: 78.4774),
    'gundlapochampally': (lat: 17.5680, lng: 78.4712),
    'bachupally': (lat: 17.5474, lng: 78.3852),
    'nizampet': (lat: 17.5162, lng: 78.3834),
    'pragathi nagar': (lat: 17.5180, lng: 78.3970),
    'kukatpally housing board': (lat: 17.4932, lng: 78.4018),
    'balanagar': (lat: 17.4682, lng: 78.4488),
    'raidurg': (lat: 17.4422, lng: 78.3770),
    'mindspace': (lat: 17.4416, lng: 78.3812),
  };

  /// Curated demo road-segment distances (km) & durations (min) between hubs.
  static const Map<String, ({double km, int min})> _demoRoadSegments = {
    'college a|college b': (km: 2.3, min: 6),
    'college a|home': (km: 8.6, min: 19),
    'college a|shopping mall': (km: 6.9, min: 16),
    'college b|home': (km: 6.4, min: 15),
    'college b|shopping mall': (km: 4.8, min: 12),
    'shopping mall|home': (km: 2.1, min: 5),
    'kukatpally|hitec city': (km: 8.2, min: 19),
    'kukatpally|gachibowli': (km: 10.4, min: 23),
    'jntuh kukatpally|hitec city': (km: 8.5, min: 20),
    'jntuh kukatpally|gachibowli': (km: 10.2, min: 22),
    'kukatpally|kondapur': (km: 5.8, min: 14),
    'kondapur|gachibowli': (km: 4.2, min: 10),
    'hitec city|gachibowli': (km: 4.6, min: 11),
    'ameerpet|hitec city': (km: 9.8, min: 24),
    'secunderabad|ameerpet': (km: 6.9, min: 17),
    'osmania university|ameerpet': (km: 10.5, min: 25),
    'kukatpally|cmrec kandlakoya': (km: 17.8, min: 34),
    'kompally|cmrec kandlakoya': (km: 8.4, min: 16),
    'miyapur|cmrec kandlakoya': (km: 19.6, min: 38),
  };

  ({double lat, double lng}) _resolveCoords(RouteWaypoint wp) {
    if (wp.lat != null && wp.lng != null) {
      return (lat: wp.lat!, lng: wp.lng!);
    }
    final key = wp.normalizedLabel;
    final exact = _demoHubCoords[key];
    if (exact != null) return exact;

    for (final entry in _demoHubCoords.entries) {
      if (key.contains(entry.key) || entry.key.contains(key)) {
        return entry.value;
      }
    }

    // Deterministic fallback centered in Hyderabad (~10 km radius)
    final hash = key.codeUnits.fold<int>(
      0,
      (acc, c) => (acc * 31 + c) & 0x7fffffff,
    );
    final dLat = ((hash % 1000) / 1000.0 - 0.5) * 0.08;
    final dLng = (((hash ~/ 1000) % 1000) / 1000.0 - 0.5) * 0.08;
    return (lat: 17.44 + dLat, lng: 78.44 + dLng);
  }

  @override
  double approximateProximityKm(RouteWaypoint a, RouteWaypoint b) {
    if (a.normalizedLabel == b.normalizedLabel &&
        a.lat == b.lat &&
        a.lng == b.lng) {
      return 0.0;
    }
    final p1 = _resolveCoords(a);
    final p2 = _resolveCoords(b);
    return _haversineKm(p1.lat, p1.lng, p2.lat, p2.lng);
  }

  @override
  RoadLegEstimate estimateLeg(RouteWaypoint from, RouteWaypoint to) {
    if (from.normalizedLabel == to.normalizedLabel &&
        from.lat == to.lat &&
        from.lng == to.lng) {
      return const RoadLegEstimate(
        roadDistanceKm: 0.0,
        durationMinutes: 0,
        haversineProximityKm: 0.0,
        isDemoEstimate: true,
      );
    }

    final proximityKm = approximateProximityKm(from, to);

    if (from.lat == null && to.lat == null) {
      final k1 = '${from.normalizedLabel}|${to.normalizedLabel}';
      final k2 = '${to.normalizedLabel}|${from.normalizedLabel}';
      final segment = _demoRoadSegments[k1] ?? _demoRoadSegments[k2];
      if (segment != null) {
        return RoadLegEstimate(
          roadDistanceKm: segment.km,
          durationMinutes: segment.min,
          haversineProximityKm: double.parse(proximityKm.toStringAsFixed(2)),
          isDemoEstimate: true,
        );
      }
    }

    final roadKm = double.parse(
      math.max(0.4, proximityKm * _roadCircuityFactor).toStringAsFixed(2),
    );
    final durationMin = math.max(
      2,
      ((roadKm / _averageSpeedKmPerHour) * 60.0).round() + 1,
    );

    return RoadLegEstimate(
      roadDistanceKm: roadKm,
      durationMinutes: durationMin,
      haversineProximityKm: double.parse(proximityKm.toStringAsFixed(2)),
      isDemoEstimate: true,
    );
  }

  @override
  ({double dx, double dy}) directionVector(
    RouteWaypoint from,
    RouteWaypoint to,
  ) {
    final p1 = _resolveCoords(from);
    final p2 = _resolveCoords(to);
    final avgLatRad = ((p1.lat + p2.lat) / 2.0) * (math.pi / 180.0);
    final dx = (p2.lng - p1.lng) * math.cos(avgLatRad);
    final dy = p2.lat - p1.lat;
    return (dx: dx, dy: dy);
  }

  static double _haversineKm(
    double lat1,
    double lng1,
    double lat2,
    double lng2,
  ) {
    const earthRadiusKm = 6371.0;
    final dLat = _toRad(lat2 - lat1);
    final dLng = _toRad(lng2 - lng1);
    final rLat1 = _toRad(lat1);
    final rLat2 = _toRad(lat2);

    final sinLat = math.sin(dLat / 2);
    final sinLng = math.sin(dLng / 2);
    final h = sinLat * sinLat + math.cos(rLat1) * math.cos(rLat2) * sinLng * sinLng;
    final c = 2 * math.atan2(math.sqrt(h), math.sqrt(math.max(0.0, 1.0 - h)));
    return earthRadiusKm * c;
  }

  static double _toRad(double deg) => deg * (math.pi / 180.0);
}

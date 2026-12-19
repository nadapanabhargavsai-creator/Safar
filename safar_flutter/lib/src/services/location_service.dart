import 'dart:math' as math;

import 'package:geolocator/geolocator.dart';

import '../logging/safar_logger.dart';
import '../models/safar_models.dart';

/// Outcome of requesting the user's current device/browser location.
class SafarLocationResult {
  final bool granted;
  final double? latitude;
  final double? longitude;
  final double? accuracyMeters;
  final String message;

  const SafarLocationResult({
    required this.granted,
    this.latitude,
    this.longitude,
    this.accuracyMeters,
    required this.message,
  });
}

/// Abstract location provider so widget tests can mock GPS cleanly.
abstract class SafarLocationGateway {
  Future<SafarLocationResult> fetchCurrentLocation();
}

/// Cross-platform GPS / browser geolocation service powered by `geolocator`.
class SafarLocationService implements SafarLocationGateway {
  const SafarLocationService();

  @override
  Future<SafarLocationResult> fetchCurrentLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const SafarLocationResult(
          granted: false,
          message:
              'Location services are turned off. Enable GPS/browser location or select a hub manually.',
        );
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        return const SafarLocationResult(
          granted: false,
          message:
              'Location permission denied. You can still pick any campus hub.',
        );
      }

      if (permission == LocationPermission.deniedForever) {
        return const SafarLocationResult(
          granted: false,
          message:
              'Location permission permanently denied in browser/device settings.',
        );
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );

      SafarLogger.info(
        'Acquired live location (${pos.latitude.toStringAsFixed(5)}, '
        '${pos.longitude.toStringAsFixed(5)}, ±${pos.accuracy.round()}m).',
      );

      return SafarLocationResult(
        granted: true,
        latitude: pos.latitude,
        longitude: pos.longitude,
        accuracyMeters: pos.accuracy,
        message: 'Live GPS location active',
      );
    } catch (error, stackTrace) {
      SafarLogger.warning('Unable to read device location', error);
      SafarLogger.error(
        'Location read failed',
        error: error,
        stackTrace: stackTrace,
      );
      return const SafarLocationResult(
        granted: false,
        message:
            'Could not acquire GPS signal right now. Using selected hub instead.',
      );
    }
  }

  /// Approximate Haversine distance in kilometers between two GPS points.
  static double haversineKm(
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
    final h =
        sinLat * sinLat + math.cos(rLat1) * math.cos(rLat2) * sinLng * sinLng;
    final c = 2 * math.atan2(math.sqrt(h), math.sqrt(math.max(0.0, 1.0 - h)));
    return earthRadiusKm * c;
  }

  /// Finds the nearest hub in [hubs] to ([lat], [lng]).
  static ({CampusStop stop, double distanceKm}) nearestHub(
    double lat,
    double lng,
    List<CampusStop> hubs,
  ) {
    CampusStop best = hubs.first;
    double bestKm = double.infinity;
    for (final stop in hubs) {
      final d = haversineKm(lat, lng, stop.latitude, stop.longitude);
      if (d < bestKm) {
        bestKm = d;
        best = stop;
      }
    }
    return (stop: best, distanceKm: bestKm);
  }

  /// Builds a dynamic [CampusStop] centered on the user's real GPS coordinates,
  /// projecting relative position onto the interactive map canvas when nearby,
  /// or anchoring neatly near the nearest hub if outside the metro bounds.
  static CampusStop buildCurrentLocationStop({
    required double lat,
    required double lng,
    required List<CampusStop> referenceHubs,
  }) {
    final nearest = nearestHub(lat, lng, referenceHubs);
    final dLat = lat - nearest.stop.latitude;
    final dLng = lng - nearest.stop.longitude;

    final double projectedX;
    final double projectedY;
    if (nearest.distanceKm <= 25.0) {
      projectedX = (nearest.stop.mapX + dLng * 5.5).clamp(0.10, 0.90);
      projectedY = (nearest.stop.mapY - dLat * 6.5).clamp(0.10, 0.90);
    } else {
      projectedX = 0.14;
      projectedY = 0.82;
    }

    return CampusStop(
      id: 'gps_current_location',
      name: 'My Current Location',
      area:
          'GPS (${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)}) • ${nearest.distanceKm.toStringAsFixed(1)} km from ${nearest.stop.name}',
      mapX: projectedX,
      mapY: projectedY,
      latitude: lat,
      longitude: lng,
      activeCommuters: 1,
    );
  }

  static double _toRad(double deg) => deg * (math.pi / 180.0);
}

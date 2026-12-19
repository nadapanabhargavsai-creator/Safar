import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/foundation.dart';

import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../services/location_service.dart';
import '../services/safar_backend_client.dart';

/// Central UI state coordinator for the SAFAR frontend.
///
/// Supports live device/browser GPS location via [SafarLocationGateway],
/// both Car and Bike/Two-Wheeler rides, and live Serverpod health checks.
class SafarAppState extends ChangeNotifier {
  final SafarBackendGateway backend;
  final SafarLocationGateway locationGateway;

  bool _isAuthenticated;
  int _currentTabIndex = 0;

  StudentProfile _profile;
  List<RideOfferPreview> _offers;
  List<JourneyRecord> _journeys;

  CampusStop? _currentLocationStop;
  bool _isLocating = false;
  String? _locationMessage;

  RideSearchQuery? _lastSearchQuery;
  List<RideMatchPreview> _searchResults = const [];

  SafarAppState({
    required this.backend,
    this.locationGateway = const SafarLocationService(),
    bool initiallyAuthenticated = false,
  }) : _isAuthenticated = initiallyAuthenticated,
       _profile = SafarPreviewData.defaultProfile(),
       _offers = SafarPreviewData.initialRideOffers(),
       _journeys = const [] {
    _journeys = SafarPreviewData.initialJourneys(_offers);
  }

  bool get isAuthenticated => _isAuthenticated;
  int get currentTabIndex => _currentTabIndex;
  StudentProfile get profile => _profile;
  List<RideOfferPreview> get offers => List.unmodifiable(_offers);
  List<JourneyRecord> get journeys => List.unmodifiable(_journeys);
  RideSearchQuery? get lastSearchQuery => _lastSearchQuery;
  List<RideMatchPreview> get searchResults => List.unmodifiable(_searchResults);

  CampusStop? get currentLocationStop => _currentLocationStop;
  bool get isLocating => _isLocating;
  String? get locationMessage => _locationMessage;

  /// All campus hubs plus the user's live GPS location stop when acquired.
  List<CampusStop> get availableStops => [
    ?_currentLocationStop,
    ...SafarPreviewData.stops,
  ];

  void setTabIndex(int index) {
    if (index == _currentTabIndex) return;
    _currentTabIndex = index;
    notifyListeners();
  }

  /// Requests live device/browser GPS location and updates [currentLocationStop].
  Future<SafarLocationResult> refreshUserLocation() async {
    _isLocating = true;
    _locationMessage = 'Requesting GPS location...';
    notifyListeners();

    final result = await locationGateway.fetchCurrentLocation();
    _isLocating = false;

    if (result.granted &&
        result.latitude != null &&
        result.longitude != null) {
      _currentLocationStop = SafarLocationService.buildCurrentLocationStop(
        lat: result.latitude!,
        lng: result.longitude!,
        referenceHubs: SafarPreviewData.stops,
      );
      _locationMessage = _currentLocationStop!.area;
    } else {
      _locationMessage = result.message;
    }

    notifyListeners();
    return result;
  }

  /// Sets a chosen Hyderabad locality (e.g. Kukatpally) as the user's current
  /// location when GPS is unavailable or overridden by the user.
  void setManualCurrentLocation(CampusStop stop) {
    _currentLocationStop = CampusStop(
      id: 'gps_current_location',
      name: 'My Current Location (${stop.name})',
      area: '${stop.name} (${stop.latitude.toStringAsFixed(4)}, ${stop.longitude.toStringAsFixed(4)})',
      mapX: stop.mapX,
      mapY: stop.mapY,
      latitude: stop.latitude,
      longitude: stop.longitude,
      activeCommuters: stop.activeCommuters,
    );
    _locationMessage = _currentLocationStop!.area;
    notifyListeners();
  }

  /// Signs into UI preview session with provided student credentials.
  void signInPreview({
    required String email,
    String? fullName,
    String? collegeName,
  }) {
    final derivedName = (fullName != null && fullName.trim().isNotEmpty)
        ? fullName.trim()
        : _deriveNameFromEmail(email);

    _profile = _profile.copyWith(
      fullName: derivedName,
      collegeEmail: email.trim(),
      collegeName: (collegeName != null && collegeName.trim().isNotEmpty)
          ? collegeName.trim()
          : _profile.collegeName,
    );
    _isAuthenticated = true;
    _currentTabIndex = 0;
    notifyListeners();
  }

  void signOut() {
    _isAuthenticated = false;
    _currentTabIndex = 0;
    notifyListeners();
  }

  /// Publishes a new Car or Bike ride offer into UI preview state and My Rides.
  RideOfferPreview publishRideOffer({
    required CampusStop pickup,
    required CampusStop destination,
    required DateTime departureTime,
    required int flexibilityMinutes,
    required int seats,
    required VehicleInfo vehicle,
    required double maxDetourKm,
  }) {
    final effectiveSeats = vehicle.isBike ? 1 : seats.clamp(1, 4);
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
      (distanceKm * (vehicle.isBike ? 1.7 : 2.1)).round(),
    );
    final fuelRate = vehicle.isBike ? 4.0 : 12.0;
    final totalFuelInr = math.max(
      vehicle.isBike ? 20 : 60,
      (distanceKm * fuelRate).round(),
    );
    final perSeatInr = math.max(
      vehicle.isBike ? 15 : 25,
      (totalFuelInr / (effectiveSeats + 1)).round(),
    );

    final waypoints = SafarPreviewData.stops
        .where((s) => s.id != pickup.id && s.id != destination.id)
        .take(2)
        .toList();

    final newOffer = RideOfferPreview(
      id: 'ride_offer_${DateTime.now().millisecondsSinceEpoch}',
      driverName: _profile.fullName,
      driverCollege: _profile.collegeName,
      driverRating: _profile.rating,
      driverTrips: _profile.completedTrips,
      verifiedVehicle: true,
      vehicle: vehicle,
      pickup: pickup,
      destination: destination,
      waypoints: waypoints,
      departureTime: departureTime,
      flexibilityMinutes: flexibilityMinutes,
      totalSeats: effectiveSeats,
      availableSeats: effectiveSeats,
      maxDetourKm: maxDetourKm,
      routeDistanceKm: distanceKm,
      estimatedDurationMin: durationMin,
      estimatedTotalFuelInr: totalFuelInr,
      perSeatContributionInr: perSeatInr,
      tags: [
        'Your Offer',
        if (vehicle.isBike) 'Bike · Pillion' else 'Car',
        if (vehicle.isBike && vehicle.helmetProvided) 'Helmet Provided',
      ],
    );

    _offers = [newOffer, ..._offers];

    final match = SafarPreviewData.buildMatch(
      ride: newOffer,
      query: RideSearchQuery(
        pickup: pickup,
        destination: destination,
        preferredDeparture: departureTime,
        flexibilityMinutes: flexibilityMinutes,
        passengers: 1,
      ),
    );

    _journeys = [
      JourneyRecord(
        id: 'journey_driver_${DateTime.now().millisecondsSinceEpoch}',
        bookingCode:
            'SFR-${(1000 + math.Random().nextInt(8999)).toString()}',
        role: JourneyRole.driver,
        status: JourneyStatus.upcoming,
        match: match,
        createdAt: DateTime.now(),
      ),
      ..._journeys,
    ];

    notifyListeners();
    return newOffer;
  }

  /// Runs preview matching across current offers, filtering by vehicle type &
  /// seat capacity and ranking by GPS/corridor compatibility.
  List<RideMatchPreview> searchMatchingRides(RideSearchQuery query) {
    _lastSearchQuery = query;

    final matches = _offers
        .where((offer) {
          if (offer.availableSeats < query.passengers) return false;
          if (query.vehicleFilter != null &&
              offer.vehicle.category != query.vehicleFilter) {
            return false;
          }
          return true;
        })
        .map(
          (offer) => SafarPreviewData.buildMatch(ride: offer, query: query),
        )
        .toList()
      ..sort(
        (a, b) => b.compatibilityScore.compareTo(a.compatibilityScore),
      );

    _searchResults = matches;
    notifyListeners();
    return matches;
  }

  /// Books seats on a matched ride (updates seat inventory & adds to My Rides).
  JourneyRecord bookMatchedRide(RideMatchPreview match) {
    final offerIndex = _offers.indexWhere((o) => o.id == match.ride.id);
    if (offerIndex != -1) {
      final current = _offers[offerIndex];
      final updatedSeats = math.max(
        0,
        current.availableSeats - match.passengerCount,
      );
      _offers = [
        ..._offers.sublist(0, offerIndex),
        current.copyWith(availableSeats: updatedSeats),
        ..._offers.sublist(offerIndex + 1),
      ];
    }

    final record = JourneyRecord(
      id: 'journey_${DateTime.now().millisecondsSinceEpoch}',
      bookingCode: 'SFR-${(1000 + math.Random().nextInt(8999)).toString()}',
      role: JourneyRole.passenger,
      status: JourneyStatus.upcoming,
      match: match,
      createdAt: DateTime.now(),
    );

    _journeys = [record, ..._journeys];
    notifyListeners();
    return record;
  }

  void updateJourneyStatus(String journeyId, JourneyStatus newStatus) {
    _journeys = _journeys
        .map((j) => j.id == journeyId ? j.copyWith(status: newStatus) : j)
        .toList();
    notifyListeners();
  }

  void updateProfile(StudentProfile updated) {
    _profile = updated;
    notifyListeners();
  }

  String _deriveNameFromEmail(String email) {
    final local = email.split('@').first.trim();
    if (local.isEmpty) return 'Student Rider';
    final parts = local
        .split(RegExp(r'[._-]+'))
        .where((p) => p.isNotEmpty)
        .map((p) => p[0].toUpperCase() + p.substring(1).toLowerCase())
        .toList();
    return parts.isEmpty ? 'Student Rider' : parts.join(' ');
  }
}

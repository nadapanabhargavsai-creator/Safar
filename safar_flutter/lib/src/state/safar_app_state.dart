import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:safar_client/safar_client.dart';

import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../services/location_service.dart';
import '../services/safar_backend_client.dart';
import '../services/safar_backend_mapper.dart';
import '../services/saved_places_storage.dart';

/// Central application state backed by live Serverpod PostgreSQL endpoints.
class SafarAppState extends ChangeNotifier {
  final SafarBackendGateway backend;
  final SafarLocationGateway locationGateway;

  bool _isAuthenticated;
  bool _isDemoMode = false;
  int _currentTabIndex = 0;

  User? _backendUser;
  List<Vehicle> _backendVehicles = const [];
  StudentProfile _profile = SafarPreviewData.defaultProfile();

  List<RideOfferPreview> _offers = const [];
  bool _isLoadingOffers = false;
  String? _offersError;

  List<JourneyRecord> _driverJourneys = const [];
  List<JourneyRecord> _passengerJourneys = const [];
  bool _isLoadingJourneys = false;
  String? _journeysError;

  CampusStop? _currentLocationStop;
  bool _isLocating = false;
  String? _locationMessage;

  final SafarSavedPlacesStorage _placesStorage =
      createSafarSavedPlacesStorage();
  final Map<String, CampusStop> _savedPlaces = {};

  static const String _savedPlacesStorageKey = 'safar_saved_places_v1';

  RideSearchQuery? _lastSearchQuery;
  PassengerRequest? _activePassengerRequest;
  List<RideMatchPreview> _searchResults = const [];
  bool _isSearchingMatches = false;
  String? _searchError;

  SafarAppState({
    required this.backend,
    this.locationGateway = const SafarLocationService(),
    bool initiallyAuthenticated = false,
  }) : _isAuthenticated = initiallyAuthenticated {
    _loadSavedPlaces();
    if (initiallyAuthenticated) {
      Future.microtask(refreshAllData);
    }
  }

  bool get isAuthenticated => _isAuthenticated;
  bool get isDemoMode => _isDemoMode;
  int get currentTabIndex => _currentTabIndex;
  int? get currentUserId => _backendUser?.id;
  User? get backendUser => _backendUser;
  List<Vehicle> get backendVehicles => List.unmodifiable(_backendVehicles);
  StudentProfile get profile => _profile;

  List<RideOfferPreview> get offers => List.unmodifiable(_offers);
  bool get isLoadingOffers => _isLoadingOffers;
  String? get offersError => _offersError;

  List<JourneyRecord> get journeys {
    final merged = <JourneyRecord>[..._driverJourneys, ..._passengerJourneys];
    merged.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return List.unmodifiable(merged);
  }

  bool get isLoadingJourneys => _isLoadingJourneys;
  String? get journeysError => _journeysError;

  RideSearchQuery? get lastSearchQuery => _lastSearchQuery;
  PassengerRequest? get activePassengerRequest => _activePassengerRequest;
  List<RideMatchPreview> get searchResults => List.unmodifiable(_searchResults);
  bool get isSearchingMatches => _isSearchingMatches;
  String? get searchError => _searchError;

  CampusStop? get currentLocationStop => _currentLocationStop;
  bool get isLocating => _isLocating;
  String? get locationMessage => _locationMessage;

  Map<String, CampusStop> get savedPlaces => Map.unmodifiable(_savedPlaces);
  CampusStop? savedPlace(String label) => _savedPlaces[label];

  void _loadSavedPlaces() {
    final raw = _placesStorage.read(_savedPlacesStorageKey);
    if (raw == null || raw.isEmpty) return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        for (final entry in decoded.entries) {
          if (entry.value is Map<String, dynamic>) {
            _savedPlaces[entry.key] = CampusStop.fromJson(
              entry.value as Map<String, dynamic>,
            );
          }
        }
      }
    } catch (_) {}
  }

  void _persistSavedPlaces() {
    final encoded = jsonEncode(
      _savedPlaces.map((key, value) => MapEntry(key, value.toJson())),
    );
    _placesStorage.write(_savedPlacesStorageKey, encoded);
  }

  /// Saves a preferred location under [label] (`Home`, `College`, or `Work`).
  void setSavedPlace(String label, CampusStop stop) {
    final normalized = stop.isCurrentGps
        ? CampusStop(
            id: 'saved_${label.toLowerCase()}',
            name: stop.name.replaceFirst('My Current Location', label),
            area: stop.area,
            mapX: stop.mapX,
            mapY: stop.mapY,
            latitude: stop.latitude,
            longitude: stop.longitude,
            activeCommuters: stop.activeCommuters,
          )
        : stop;
    _savedPlaces[label] = normalized;
    _persistSavedPlaces();
    notifyListeners();
  }

  /// Removes a saved location label (`Home`, `College`, or `Work`).
  void clearSavedPlace(String label) {
    if (_savedPlaces.remove(label) != null) {
      _persistSavedPlaces();
      notifyListeners();
    }
  }

  /// All curated Hyderabad hubs plus the user's live GPS location when acquired.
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

  /// Pins a chosen Hyderabad locality as the user's manual current location.
  void setManualCurrentLocation(CampusStop stop) {
    _currentLocationStop = CampusStop(
      id: 'gps_current_location',
      name: 'My Current Location (${stop.name})',
      area:
          '${stop.name} (${stop.latitude.toStringAsFixed(4)}, ${stop.longitude.toStringAsFixed(4)})',
      mapX: stop.mapX,
      mapY: stop.mapY,
      latitude: stop.latitude,
      longitude: stop.longitude,
      activeCommuters: stop.activeCommuters,
    );
    _locationMessage = _currentLocationStop!.area;
    notifyListeners();
  }

  /// Authenticates an existing student via `UserEndpoint.loginUser`.
  Future<void> loginWithBackend({
    required String email,
    required String password,
  }) async {
    final session = await backend.loginUser(
      email: email.trim(),
      password: password,
    );
    await _hydrateAuthenticatedSession(session);
  }

  /// Registers a new student via `UserEndpoint.registerUser`.
  Future<void> registerWithBackend({
    required String name,
    required String email,
    required String college,
    required String password,
  }) async {
    final session = await backend.registerUser(
      name: name.trim(),
      email: email.trim(),
      college: college.trim(),
      password: password,
    );
    _isDemoMode = false;
    await _hydrateAuthenticatedSession(session);
  }

  /// Idempotently seeds Hyderabad DEMO MODE rides in PostgreSQL and signs into
  /// the demo student account.
  Future<void> enterDemoMode() async {
    final session = await backend.enterHyderabadDemoMode();
    _isDemoMode = true;
    await _hydrateAuthenticatedSession(session);
  }

  /// Idempotently seeds Hyderabad DEMO MODE rides into PostgreSQL while
  /// keeping the current user logged in.
  Future<int> seedHyderabadDemoRides() async {
    final count = await backend.seedHyderabadRides();
    _isDemoMode = true;
    await refreshAvailableRides();
    await refreshMyJourneys();
    return count;
  }

  Future<void> _hydrateAuthenticatedSession(AuthSessionResult session) async {
    _backendUser = session.user;
    _profile = SafarBackendMapper.mapUserProfile(
      session.user,
      previous: _profile,
    );
    _isAuthenticated = true;
    _currentTabIndex = 0;
    _searchResults = const [];
    _activePassengerRequest = null;
    _lastSearchQuery = null;
    _searchError = null;
    notifyListeners();

    await refreshAllData();
  }

  /// Logs out from Serverpod and clears user-scoped session data.
  Future<void> signOut() async {
    try {
      await backend.logoutUser();
    } catch (_) {
      backend.setAuthToken(null);
    }
    _isAuthenticated = false;
    _isDemoMode = false;
    _currentTabIndex = 0;
    _backendUser = null;
    _backendVehicles = const [];
    _offers = const [];
    _driverJourneys = const [];
    _passengerJourneys = const [];
    _activePassengerRequest = null;
    _lastSearchQuery = null;
    _searchResults = const [];
    _searchError = null;
    _offersError = null;
    _journeysError = null;
    notifyListeners();
  }

  /// Refreshes profile, vehicles, Explore rides, driver rides, and passenger
  /// journeys from Serverpod PostgreSQL.
  Future<void> refreshAllData() async {
    await Future.wait([
      refreshProfileAndVehicles(),
      refreshAvailableRides(),
      refreshMyJourneys(),
    ]);
  }

  Future<void> refreshProfileAndVehicles() async {
    try {
      final user = await backend.getUserProfile();
      final vehicles = await backend.getUserVehicles();
      _backendUser = user;
      _backendVehicles = vehicles;
      _syncProfileStats(vehicles.isNotEmpty ? vehicles.first : null);
      notifyListeners();
    } catch (e) {
      if (_backendUser == null) {
        _offersError ??= e.toString();
      }
    }
  }

  void _syncProfileStats(Vehicle? primaryVehicle) {
    final user = _backendUser;
    if (user == null) return;

    final completedCount = journeys
        .where((j) => j.status == JourneyStatus.completed)
        .length;
    final totalSaved = journeys
        .where((j) => j.status == JourneyStatus.completed)
        .fold<double>(
          0,
          (sum, j) => sum + j.match.estimatedCostContributionInr,
        );
    final co2 = journeys
        .where((j) => j.status == JourneyStatus.completed)
        .fold<double>(0, (sum, j) => sum + j.match.co2SavedKg);

    _profile = SafarBackendMapper.mapUserProfile(
      user,
      primaryVehicle: primaryVehicle,
      previous: _profile.copyWith(
        // keep preference switches
      ),
      completedTripsOverride: completedCount,
    );
    _profile = StudentProfile(
      id: _profile.id,
      fullName: _profile.fullName,
      collegeEmail: _profile.collegeEmail,
      collegeName: _profile.collegeName,
      departmentYear: _profile.departmentYear,
      rating: _profile.rating,
      completedTrips: completedCount,
      totalPetrolSavedInr: totalSaved,
      co2SavedKg: co2,
      verifiedStudent: _profile.verifiedStudent,
      acPreferred: _profile.acPreferred,
      musicFriendly: _profile.musicFriendly,
      quietRide: _profile.quietRide,
      campusOnly: _profile.campusOnly,
      profileImage: _profile.profileImage,
      vehicle: _profile.vehicle,
    );
  }

  /// Loads active rides from `RideEndpoint.getAvailableRideCards`.
  Future<void> refreshAvailableRides() async {
    _isLoadingOffers = true;
    _offersError = null;
    notifyListeners();

    try {
      final details = await backend.getAvailableRideCards();
      _offers = details
          .map(
            (d) => SafarBackendMapper.mapRideOffer(
              ride: d.ride,
              driver: d.driver,
              vehicle: d.vehicle,
              stops: d.stops,
              knownStops: availableStops,
            ),
          )
          .toList();
      _offersError = null;
    } catch (e) {
      _offersError = e.toString();
    } finally {
      _isLoadingOffers = false;
      notifyListeners();
    }
  }

  /// Loads both Driver offers/requests and Passenger journeys from PostgreSQL.
  Future<void> refreshMyJourneys() async {
    _isLoadingJourneys = true;
    _journeysError = null;
    notifyListeners();

    try {
      final driverSummariesFuture = backend.getMyDriverRides();
      final passengerViewsFuture = backend.getMyPassengerJourneys();
      final results = await Future.wait<Object>([
        driverSummariesFuture,
        passengerViewsFuture,
      ]);

      final driverSummaries = results[0] as List<DriverRideSummary>;
      final passengerViews = results[1] as List<PassengerJourneyView>;

      final user = _backendUser ??
          User(
            name: _profile.fullName,
            email: _profile.collegeEmail,
            college: _profile.collegeName,
            verificationStatus: _profile.verifiedStudent
                ? VerificationStatus.verified
                : VerificationStatus.pending,
            rating: _profile.rating,
            createdAt: DateTime.now().toUtc(),
          );

      _driverJourneys = driverSummaries
          .map(
            (s) => SafarBackendMapper.mapDriverSummary(
              s,
              driver: user,
              knownStops: availableStops,
            ),
          )
          .toList();

      _passengerJourneys = passengerViews
          .map(
            (v) => SafarBackendMapper.mapPassengerJourney(
              v,
              knownStops: availableStops,
            ),
          )
          .toList();

      _syncProfileStats(
        _backendVehicles.isNotEmpty ? _backendVehicles.first : null,
      );
      _journeysError = null;
    } catch (e) {
      _journeysError = e.toString();
    } finally {
      _isLoadingJourneys = false;
      notifyListeners();
    }
  }

  /// Adds or updates a vehicle in Serverpod PostgreSQL via `VehicleEndpoint`.
  Future<Vehicle> saveVehicle({
    int? existingVehicleId,
    required VehicleCategory category,
    required String model,
    required String registrationNumber,
    required int totalSeats,
  }) async {
    final vehicleType = category == VehicleCategory.bike ? 'Bike' : 'Car';
    final effectiveSeats = category == VehicleCategory.bike ? 2 : totalSeats;
    final cleanReg = registrationNumber.trim().toUpperCase();

    final Vehicle saved;
    if (existingVehicleId != null) {
      saved = await backend.updateVehicle(
        existingVehicleId,
        vehicleType: vehicleType,
        vehicleModel: model.trim(),
        registrationNumber: cleanReg,
        totalSeats: effectiveSeats,
      );
    } else {
      saved = await backend.addVehicle(
        vehicleType: vehicleType,
        vehicleModel: model.trim(),
        registrationNumber: cleanReg,
        totalSeats: effectiveSeats,
      );
    }

    _backendVehicles = await backend.getUserVehicles();
    _syncProfileStats(saved);
    notifyListeners();
    return saved;
  }

  /// Publishes a Car or Bike ride in Serverpod, ensuring the vehicle exists in DB.
  Future<RideOfferPreview> publishRideOfferBackend({
    required CampusStop pickup,
    required CampusStop destination,
    required DateTime departureTime,
    required int flexibilityMinutes,
    required int seats,
    required VehicleInfo vehicle,
    required double maxDetourKm,
  }) async {
    final cleanReg = vehicle.plateNumber.trim().toUpperCase();
    final vehicleType = vehicle.isBike ? 'Bike' : 'Car';
    final totalSeats = vehicle.isBike ? 2 : (seats + 1).clamp(2, 8);
    final availableSeats = vehicle.isBike ? 1 : seats.clamp(1, 6);

    if (_backendVehicles.isEmpty) {
      _backendVehicles = await backend.getUserVehicles();
    }

    Vehicle? matchedVehicle;
    for (final v in _backendVehicles) {
      if (v.id == vehicle.backendVehicleId ||
          v.registrationNumber.toUpperCase() == cleanReg) {
        matchedVehicle = v;
        break;
      }
    }

    if (matchedVehicle == null) {
      matchedVehicle = await backend.addVehicle(
        vehicleType: vehicleType,
        vehicleModel: vehicle.model.trim(),
        registrationNumber: cleanReg,
        totalSeats: totalSeats,
      );
    } else if (matchedVehicle.vehicleModel != vehicle.model.trim() ||
        SafarBackendMapper.isTwoWheelerType(matchedVehicle.vehicleType) !=
            vehicle.isBike ||
        matchedVehicle.totalSeats < availableSeats) {
      matchedVehicle = await backend.updateVehicle(
        matchedVehicle.id!,
        vehicleType: vehicleType,
        vehicleModel: vehicle.model.trim(),
        registrationNumber: cleanReg,
        totalSeats: totalSeats,
      );
    }

    final createdRide = await backend.createRide(
      vehicleId: matchedVehicle.id!,
      pickupLocation: pickup.name,
      destination: destination.name,
      departureTime: departureTime,
      flexibleMinutes: flexibilityMinutes,
      availableSeats: availableSeats,
      maximumDetourKm: maxDetourKm,
      pickupLat: pickup.latitude,
      pickupLng: pickup.longitude,
      destinationLat: destination.latitude,
      destinationLng: destination.longitude,
    );

    await refreshAllData();

    final driver = _backendUser ??
        User(
          name: _profile.fullName,
          email: _profile.collegeEmail,
          college: _profile.collegeName,
          verificationStatus: _profile.verifiedStudent
              ? VerificationStatus.verified
              : VerificationStatus.pending,
          rating: _profile.rating,
          createdAt: DateTime.now().toUtc(),
        );

    return SafarBackendMapper.mapRideOffer(
      ride: createdRide,
      driver: driver,
      vehicle: matchedVehicle,
      knownStops: availableStops,
    );
  }

  /// Creates a real [PassengerRequest] and fetches ranked matches via
  /// `MatchingEndpoint.findMatches`.
  Future<List<RideMatchPreview>> searchMatchingRidesBackend(
    RideSearchQuery query,
  ) async {
    _lastSearchQuery = query;
    _isSearchingMatches = true;
    _searchError = null;
    _searchResults = const [];
    notifyListeners();

    try {
      final effectiveCount =
          query.vehicleFilter == VehicleCategory.bike ? 1 : query.passengers;
      final req = await backend.createPassengerRequest(
        pickupLocation: query.pickup.name,
        destination: query.destination.name,
        departureTime: query.preferredDeparture,
        flexibleMinutes: query.flexibilityMinutes,
        passengerCount: effectiveCount,
        pickupLat: query.pickup.latitude,
        pickupLng: query.pickup.longitude,
        destinationLat: query.destination.latitude,
        destinationLng: query.destination.longitude,
      );
      _activePassengerRequest = req;

      final candidates = await backend.findMatches(req.id!);
      var mapped = candidates
          .map(
            (c) => SafarBackendMapper.mapMatchCandidate(
              candidate: c,
              query: query,
              passengerRequestId: req.id!,
              knownStops: availableStops,
            ),
          )
          .toList();

      if (query.vehicleFilter != null) {
        mapped = mapped
            .where((m) => m.ride.vehicle.category == query.vehicleFilter)
            .toList();
      }

      _searchResults = mapped;
      _searchError = null;
      await refreshMyJourneys();
      return mapped;
    } catch (e) {
      _searchError = e.toString();
      rethrow;
    } finally {
      _isSearchingMatches = false;
      notifyListeners();
    }
  }

  /// Retries matching for the latest query without duplicating if possible.
  Future<List<RideMatchPreview>> retryLastSearch() async {
    final q = _lastSearchQuery;
    if (q == null) return const [];
    return searchMatchingRidesBackend(q);
  }

  /// Returns true if the signed-in passenger already has a pending or
  /// confirmed request on [backendRideId].
  bool hasActiveJoinForRide(int? backendRideId) {
    if (backendRideId == null) return false;
    return _passengerJourneys.any(
      (j) =>
          j.backendRideId == backendRideId &&
          !j.isRejected &&
          (j.status == JourneyStatus.pending ||
              j.status == JourneyStatus.upcoming),
    );
  }

  /// Sends a join request to a driver via `RideMatchEndpoint.requestToJoin`.
  /// Creates a [PassengerRequest] automatically if invoked from Explore.
  Future<JourneyRecord> requestToJoinBackend(RideMatchPreview match) async {
    final rideId = match.ride.backendRideId;
    if (rideId == null) {
      throw const SafarApiException(
        'Cannot request a ride without a valid server ride ID.',
      );
    }

    if (match.ride.backendDriverId != null &&
        match.ride.backendDriverId == currentUserId) {
      throw const SafarApiException(
        'Drivers cannot request to join their own ride.',
      );
    }

    if (hasActiveJoinForRide(rideId)) {
      throw const SafarApiException(
        'You already have an active join request or confirmed seat on this ride.',
      );
    }

    var requestId = match.backendRequestId ?? _activePassengerRequest?.id;
    if (requestId == null ||
        _activePassengerRequest?.status == PassengerRequestStatus.cancelled) {
      final createdReq = await backend.createPassengerRequest(
        pickupLocation: match.passengerPickup.name,
        destination: match.passengerDropoff.name,
        departureTime: match.ride.departureTime,
        flexibleMinutes: match.ride.flexibilityMinutes,
        passengerCount: match.passengerCount,
        pickupLat: match.passengerPickup.latitude,
        pickupLng: match.passengerPickup.longitude,
        destinationLat: match.passengerDropoff.latitude,
        destinationLng: match.passengerDropoff.longitude,
      );
      _activePassengerRequest = createdReq;
      requestId = createdReq.id!;
    }

    final rideMatch = await backend.requestToJoin(rideId, requestId);

    // Build an immediate JourneyRecord for confirmation screen, then refresh DB lists.
    final optimisticRecord = JourneyRecord(
      id: 'passenger_req_${requestId}_match_${rideMatch.id ?? 0}',
      backendRideId: rideId,
      backendRequestId: requestId,
      backendMatchId: rideMatch.id,
      bookingCode: 'SFR-${rideMatch.id ?? requestId}',
      role: JourneyRole.passenger,
      status: JourneyStatus.pending,
      match: RideMatchPreview(
        backendRequestId: requestId,
        backendMatchId: rideMatch.id,
        ride: match.ride,
        passengerPickup: match.passengerPickup,
        passengerDropoff: match.passengerDropoff,
        compatibilityScore: rideMatch.compatibilityScore.round().clamp(1, 99),
        estimatedCostContributionInr: rideMatch.estimatedCost.round(),
        passengerCount: match.passengerCount,
        estimatedPickupTime: match.estimatedPickupTime,
        estimatedArrivalTime: match.estimatedPickupTime.add(
          Duration(minutes: rideMatch.estimatedDuration),
        ),
        detourKm: match.detourKm,
        matchReasons: match.matchReasons,
        optimizedStops: rideMatch.optimizedStops,
        explanation: match.explanation,
        co2SavedKg: match.co2SavedKg,
      ),
      createdAt: rideMatch.createdAt.toLocal(),
    );

    await refreshAllData();

    for (final j in _passengerJourneys) {
      if (j.backendMatchId == rideMatch.id) {
        return j;
      }
    }
    return optimisticRecord;
  }

  /// Driver fetches optimized multi-passenger route from `MatchingEndpoint`.
  Future<MultiPassengerPlan?> fetchMultiPassengerPlan(int rideId) async {
    return backend.planMultiPassengerRide(rideId);
  }

  /// Driver accepts a passenger request and refreshes ride & passenger state.
  Future<void> acceptJoinRequest(int matchId) async {
    await backend.acceptRequest(matchId);
    await refreshAllData();
  }

  /// Driver rejects a passenger request and refreshes ride state.
  Future<void> rejectJoinRequest(int matchId) async {
    await backend.rejectRequest(matchId);
    await refreshAllData();
  }

  /// Driver marks a ride completed and refreshes My Rides / Explore.
  Future<void> completeDriverRide(int rideId) async {
    await backend.completeRide(rideId);
    await refreshAllData();
  }

  /// Driver cancels an offered ride safely and refreshes My Rides / Explore.
  Future<void> cancelDriverRide(int rideId) async {
    await backend.cancelRide(rideId);
    await refreshAllData();
  }

  /// Passenger cancels their own join request (or standalone passenger request)
  /// and refreshes My Rides / Explore seat availability.
  Future<void> cancelPassengerJourney(JourneyRecord journey) async {
    if (journey.backendMatchId != null) {
      await backend.cancelJoinRequest(journey.backendMatchId!);
    } else if (journey.backendRequestId != null) {
      await backend.cancelPassengerRequest(journey.backendRequestId!);
    }
    if (_activePassengerRequest?.id == journey.backendRequestId) {
      _activePassengerRequest = null;
    }
    await refreshAllData();
  }

  /// Updates user name/college/profile photo on Serverpod and local preference toggles.
  Future<void> updateBackendProfile({
    String? name,
    String? college,
    String? profileImage,
    StudentProfile? localPreferences,
  }) async {
    if (localPreferences != null) {
      _profile = localPreferences;
      notifyListeners();
    }
    if (name != null || college != null || profileImage != null) {
      final updated = await backend.updateUserProfile(
        name: name,
        college: college,
        profileImage: profileImage,
      );
      _backendUser = updated;
      _syncProfileStats(
        _backendVehicles.isNotEmpty ? _backendVehicles.first : null,
      );
      notifyListeners();
    }
  }
}

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:safar/main.dart';
import 'package:safar/src/animations/ride_arrival_and_success.dart';
import 'package:safar/src/animations/ride_searching_animation.dart';
import 'package:safar/src/animations/safari_animated_car.dart';
import 'package:safar/src/config/app_config.dart';
import 'package:safar/src/services/location_service.dart';
import 'package:safar/src/services/safar_backend_client.dart';
import 'package:safar_client/safar_client.dart';

/// Stateful in-memory double of the Serverpod SAFAR backend so end-to-end
/// Flutter Driver + Passenger user journeys can be verified deterministically.
class _InMemorySafarBackend implements SafarBackendGateway {
  @override
  final AppConfig config;

  int _nextId = 10;
  final Map<String, ({User user, String password})> _usersByEmail = {};
  final Map<String, int> _tokens = {};
  final Map<int, User> _users = {};
  final Map<int, Vehicle> _vehicles = {};
  final Map<int, Ride> _rides = {};
  final Map<int, PassengerRequest> _requests = {};
  final Map<int, RideMatch> _matches = {};

  String? _currentToken;

  _InMemorySafarBackend({bool seedSampleHyderabadRides = false})
    : config = const AppConfig(
        environment: SafarEnvironment.development,
        serverUrl: 'http://localhost:8080/',
      ) {
    if (seedSampleHyderabadRides) {
      _seedHyderabad();
    }
  }

  void _seedHyderabad() {
    final bhargavId = _nextId++;
    final deepakId = _nextId++;
    final bhargav = User(
      id: bhargavId,
      name: 'Bhargav Sai',
      email: 'bhargav@cmrec.ac.in',
      college: 'CMR Engineering College (CMREC)',
      verificationStatus: VerificationStatus.verified,
      rating: 4.9,
      createdAt: DateTime.utc(2026, 12, 19),
    );
    final deepak = User(
      id: deepakId,
      name: 'Deepak Reddy',
      email: 'deepak@cmrec.ac.in',
      college: 'CMR Engineering College (CMREC)',
      verificationStatus: VerificationStatus.verified,
      rating: 4.8,
      createdAt: DateTime.utc(2026, 12, 19),
    );
    _users[bhargavId] = bhargav;
    _users[deepakId] = deepak;
    _usersByEmail[bhargav.email] = (user: bhargav, password: 'safar2026');
    _usersByEmail[deepak.email] = (user: deepak, password: 'safar2026');

    final carId = _nextId++;
    final bikeId = _nextId++;
    _vehicles[carId] = Vehicle(
      id: carId,
      ownerId: bhargavId,
      vehicleType: 'Car',
      vehicleModel: 'Hyundai i20 Sportz',
      registrationNumber: 'TS09EX4821',
      totalSeats: 4,
      createdAt: DateTime.utc(2026, 12, 19),
    );
    _vehicles[bikeId] = Vehicle(
      id: bikeId,
      ownerId: deepakId,
      vehicleType: 'Bike',
      vehicleModel: 'Royal Enfield Hunter 350',
      registrationNumber: 'TS07BK9012',
      totalSeats: 2,
      createdAt: DateTime.utc(2026, 12, 19),
    );

    final carRideId = _nextId++;
    final bikeRideId = _nextId++;
    final dep = DateTime.now().toUtc().add(const Duration(hours: 1));
    _rides[carRideId] = Ride(
      id: carRideId,
      driverId: bhargavId,
      vehicleId: carId,
      pickupLocation: 'Kukatpally (KPHB)',
      destination: 'HITEC City (Madhapur)',
      pickupLat: 17.4948,
      pickupLng: 78.3996,
      destinationLat: 17.4435,
      destinationLng: 78.3772,
      departureTime: dep,
      flexibleMinutes: 30,
      availableSeats: 3,
      maximumDetourKm: 3.5,
      status: RideStatus.active,
      createdAt: DateTime.utc(2026, 12, 19),
    );
    _rides[bikeRideId] = Ride(
      id: bikeRideId,
      driverId: deepakId,
      vehicleId: bikeId,
      pickupLocation: 'Kukatpally (KPHB)',
      destination: 'HITEC City (Madhapur)',
      pickupLat: 17.4948,
      pickupLng: 78.3996,
      destinationLat: 17.4435,
      destinationLng: 78.3772,
      departureTime: dep,
      flexibleMinutes: 30,
      availableSeats: 1,
      maximumDetourKm: 2.5,
      status: RideStatus.active,
      createdAt: DateTime.utc(2026, 12, 19),
    );

    // Pre-sign in an authenticated student for Explore/Search widget tests.
    final studentId = _nextId++;
    final student = User(
      id: studentId,
      name: 'Aarav Reddy',
      email: 'aarav.reddy@cmrec.ac.in',
      college: 'CMR Engineering College (CMREC)',
      verificationStatus: VerificationStatus.verified,
      rating: 4.9,
      createdAt: DateTime.utc(2026, 12, 19),
    );
    _users[studentId] = student;
    _usersByEmail[student.email] = (user: student, password: 'safar2026');
    _currentToken = 'tok_$studentId';
    _tokens[_currentToken!] = studentId;
  }

  int _requireUserId() {
    final uid = _currentToken != null ? _tokens[_currentToken!] : null;
    if (uid == null) {
      throw const SafarApiException('Unauthorized', code: 'UNAUTHORIZED');
    }
    return uid;
  }

  @override
  String? get authToken => _currentToken;

  @override
  void setAuthToken(String? token) {
    _currentToken = token;
  }

  @override
  Future<BackendHealth> checkHealth() async {
    return BackendHealth(
      status: 'ok',
      service: 'safar_server',
      environment: 'development',
      databaseConnected: true,
      databaseLatencyMs: 2,
      serverTimeUtc: DateTime.utc(2026, 12, 19),
      version: '0.1.0',
      message: 'SAFAR backend and PostgreSQL are healthy.',
    );
  }

  @override
  Future<Greeting> sayHello(String name) async {
    return Greeting(
      message: 'Hello $name',
      author: 'Serverpod',
      timestamp: DateTime.utc(2026, 12, 19),
    );
  }

  @override
  Future<AuthSessionResult> registerUser({
    required String name,
    required String email,
    required String college,
    required String password,
    String? profileImage,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    if (_usersByEmail.containsKey(cleanEmail)) {
      throw const SafarApiException(
        'An account with this email already exists.',
        code: 'CONFLICT',
      );
    }
    final id = _nextId++;
    final user = User(
      id: id,
      name: name.trim(),
      email: cleanEmail,
      college: college.trim(),
      verificationStatus: VerificationStatus.verified,
      rating: 5.0,
      createdAt: DateTime.now().toUtc(),
    );
    _users[id] = user;
    _usersByEmail[cleanEmail] = (user: user, password: password);
    final token = 'tok_$id';
    _tokens[token] = id;
    _currentToken = token;
    return AuthSessionResult(
      user: user,
      token: token,
      expiresAt: DateTime.now().toUtc().add(const Duration(days: 7)),
    );
  }

  @override
  Future<AuthSessionResult> loginUser({
    required String email,
    required String password,
  }) async {
    final entry = _usersByEmail[email.trim().toLowerCase()];
    if (entry == null || entry.password != password) {
      throw const SafarApiException(
        'Invalid email or password.',
        code: 'UNAUTHORIZED',
      );
    }
    final token = 'tok_${entry.user.id}';
    _tokens[token] = entry.user.id!;
    _currentToken = token;
    return AuthSessionResult(
      user: entry.user,
      token: token,
      expiresAt: DateTime.now().toUtc().add(const Duration(days: 7)),
    );
  }

  @override
  Future<AuthSessionResult> enterHyderabadDemoMode() async {
    await seedHyderabadRides();
    return loginUser(
      email: 'aarav.reddy@cmrec.ac.in',
      password: 'safar2026',
    );
  }

  @override
  Future<int> seedHyderabadRides() async {
    if (_rides.isEmpty) {
      _seedHyderabad();
    }
    return _rides.values.where((r) => r.status == RideStatus.active).length;
  }

  @override
  Future<bool> logoutUser() async {
    _currentToken = null;
    return true;
  }

  @override
  Future<User> getUserProfile({int? userId}) async {
    final uid = userId ?? _requireUserId();
    return _users[uid]!;
  }

  @override
  Future<User> updateUserProfile({
    String? name,
    String? college,
    String? profileImage,
  }) async {
    final uid = _requireUserId();
    final updated = _users[uid]!.copyWith(
      name: name ?? _users[uid]!.name,
      college: college ?? _users[uid]!.college,
    );
    _users[uid] = updated;
    return updated;
  }

  @override
  Future<Vehicle> addVehicle({
    required String vehicleType,
    required String vehicleModel,
    required String registrationNumber,
    required int totalSeats,
  }) async {
    final uid = _requireUserId();
    final id = _nextId++;
    final v = Vehicle(
      id: id,
      ownerId: uid,
      vehicleType: vehicleType,
      vehicleModel: vehicleModel,
      registrationNumber: registrationNumber.toUpperCase(),
      totalSeats: totalSeats,
      createdAt: DateTime.now().toUtc(),
    );
    _vehicles[id] = v;
    return v;
  }

  @override
  Future<List<Vehicle>> getUserVehicles() async {
    final uid = _requireUserId();
    return _vehicles.values.where((v) => v.ownerId == uid).toList();
  }

  @override
  Future<Vehicle> updateVehicle(
    int vehicleId, {
    String? vehicleType,
    String? vehicleModel,
    String? registrationNumber,
    int? totalSeats,
  }) async {
    final uid = _requireUserId();
    final cur = _vehicles[vehicleId]!;
    if (cur.ownerId != uid) {
      throw const SafarApiException('Forbidden', code: 'FORBIDDEN');
    }
    final next = cur.copyWith(
      vehicleType: vehicleType ?? cur.vehicleType,
      vehicleModel: vehicleModel ?? cur.vehicleModel,
      registrationNumber: registrationNumber ?? cur.registrationNumber,
      totalSeats: totalSeats ?? cur.totalSeats,
    );
    _vehicles[vehicleId] = next;
    return next;
  }

  @override
  Future<Ride> createRide({
    required int vehicleId,
    required String pickupLocation,
    required String destination,
    required DateTime departureTime,
    required int flexibleMinutes,
    required int availableSeats,
    required double maximumDetourKm,
    double? pickupLat,
    double? pickupLng,
    double? destinationLat,
    double? destinationLng,
  }) async {
    final uid = _requireUserId();
    final v = _vehicles[vehicleId]!;
    if (v.vehicleType.toLowerCase().contains('bike') && availableSeats > 1) {
      throw const SafarApiException(
        'Two-wheelers can carry at most 1 pillion passenger.',
        code: 'CAPACITY_EXCEEDED',
      );
    }
    final id = _nextId++;
    final ride = Ride(
      id: id,
      driverId: uid,
      vehicleId: vehicleId,
      pickupLocation: pickupLocation,
      destination: destination,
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
    );
    _rides[id] = ride;
    return ride;
  }

  @override
  Future<List<RideDetailsResult>> getAvailableRideCards({
    String? pickupFilter,
    String? destinationFilter,
    int minSeats = 1,
  }) async {
    _requireUserId();
    return _rides.values
        .where((r) => r.status == RideStatus.active && r.availableSeats >= minSeats)
        .map(
          (r) => RideDetailsResult(
            ride: r,
            driver: _users[r.driverId]!,
            vehicle: _vehicles[r.vehicleId]!,
            stops: const [],
            confirmedPassengers: const [],
          ),
        )
        .toList();
  }

  @override
  Future<List<DriverRideSummary>> getMyDriverRides() async {
    final uid = _requireUserId();
    final myRides = _rides.values.where((r) => r.driverId == uid).toList();
    return myRides.map((r) {
      final matches = _matches.values
          .where((m) => m.rideId == r.id && m.status != RideMatchStatus.cancelled)
          .toList();
      final incoming = matches
          .map(
            (m) => DriverJoinRequestView(
              match: m,
              passenger: _users[m.passengerIds.first]!,
              passengerRequest: m.passengerRequestId != null
                  ? _requests[m.passengerRequestId!]
                  : null,
            ),
          )
          .toList();
      final confirmed = matches
          .where((m) => m.status == RideMatchStatus.accepted)
          .map((m) => _users[m.passengerIds.first]!)
          .toList();
      final pendingOrAcceptedReqs = matches
          .where(
            (m) =>
                m.status == RideMatchStatus.pending ||
                m.status == RideMatchStatus.accepted,
          )
          .map((m) => _requests[m.passengerRequestId])
          .whereType<PassengerRequest>()
          .toList();

      return DriverRideSummary(
        ride: r,
        vehicle: _vehicles[r.vehicleId]!,
        stops: [
          RideStop(
            rideId: r.id!,
            location: r.pickupLocation,
            stopType: StopType.driverStart,
            stopSequence: 1,
          ),
          RideStop(
            rideId: r.id!,
            location: r.destination,
            stopType: StopType.driverEnd,
            stopSequence: 2,
          ),
        ],
        incomingRequests: incoming,
        confirmedPassengers: confirmed,
        multiPassengerPlan: pendingOrAcceptedReqs.isEmpty
            ? null
            : MultiPassengerPlan(
                ride: r,
                driver: _users[uid]!,
                vehicle: _vehicles[r.vehicleId]!,
                passengers: incoming.map((i) => i.passenger).toList(),
                requests: pendingOrAcceptedReqs,
                optimizedStops: [
                  r.pickupLocation,
                  ...pendingOrAcceptedReqs.map((p) => p.pickupLocation),
                  r.destination,
                ],
                stops: const [],
                originalRouteDistanceKm: 8.2,
                optimizedRouteDistanceKm: 9.1,
                additionalDistanceKm: 0.9,
                estimatedDurationMin: 21,
                estimatedArrivalTime: r.departureTime.add(
                  const Duration(minutes: 21),
                ),
                compatibilityScore: 93,
                explanation:
                    'Bundled ${pendingOrAcceptedReqs.length} passenger(s) within detour budget.',
                reasons: ['Low 0.9 km corridor detour'],
                costShares: pendingOrAcceptedReqs
                    .map(
                      (pr) => PassengerCostBreakdown(
                        passengerId: pr.passengerId,
                        passengerName: _users[pr.passengerId]!.name,
                        pickupLocation: pr.pickupLocation,
                        destination: pr.destination,
                        sharedDistanceKm: 7.4,
                        estimatedPetrolContribution: 36,
                      ),
                    )
                    .toList(),
                routingProvider: 'DEMO_ROAD_ROUTING',
                isSimulatedRouting: true,
              ),
      );
    }).toList();
  }

  @override
  Future<RideDetailsResult> getRideDetails(int rideId) async {
    final r = _rides[rideId]!;
    return RideDetailsResult(
      ride: r,
      driver: _users[r.driverId]!,
      vehicle: _vehicles[r.vehicleId]!,
      stops: const [],
      confirmedPassengers: const [],
    );
  }

  @override
  Future<Ride> cancelRide(int rideId) async {
    final r = _rides[rideId]!.copyWith(status: RideStatus.cancelled);
    _rides[rideId] = r;
    return r;
  }

  @override
  Future<Ride> completeRide(int rideId) async {
    final r = _rides[rideId]!.copyWith(status: RideStatus.completed);
    _rides[rideId] = r;
    return r;
  }

  @override
  Future<PassengerRequest> createPassengerRequest({
    required String pickupLocation,
    required String destination,
    required DateTime departureTime,
    required int flexibleMinutes,
    required int passengerCount,
    double? pickupLat,
    double? pickupLng,
    double? destinationLat,
    double? destinationLng,
  }) async {
    final uid = _requireUserId();
    final id = _nextId++;
    final req = PassengerRequest(
      id: id,
      passengerId: uid,
      pickupLocation: pickupLocation,
      destination: destination,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      destinationLat: destinationLat,
      destinationLng: destinationLng,
      departureTime: departureTime.toUtc(),
      flexibleMinutes: flexibleMinutes,
      passengerCount: passengerCount,
      status: PassengerRequestStatus.searching,
      createdAt: DateTime.now().toUtc(),
    );
    _requests[id] = req;
    return req;
  }

  @override
  Future<List<PassengerJourneyView>> getMyPassengerJourneys() async {
    final uid = _requireUserId();
    final myReqs = _requests.values
        .where((r) => r.passengerId == uid)
        .toList();
    final out = <PassengerJourneyView>[];
    for (final req in myReqs) {
      final matches = _matches.values
          .where((m) => m.passengerRequestId == req.id)
          .toList();
      if (matches.isEmpty) {
        out.add(PassengerJourneyView(passengerRequest: req, stops: const []));
      } else {
        for (final m in matches) {
          final r = _rides[m.rideId];
          out.add(
            PassengerJourneyView(
              passengerRequest: req,
              match: m,
              ride: r,
              driver: r != null ? _users[r.driverId] : null,
              vehicle: r != null ? _vehicles[r.vehicleId] : null,
              stops: const [],
            ),
          );
        }
      }
    }
    return out;
  }

  @override
  Future<PassengerRequest> cancelPassengerRequest(int requestId) async {
    final cur = _requests[requestId]!.copyWith(
      status: PassengerRequestStatus.cancelled,
    );
    _requests[requestId] = cur;
    return cur;
  }

  @override
  Future<List<MatchCandidate>> findMatches(int passengerRequestId) async {
    final uid = _requireUserId();
    final req = _requests[passengerRequestId]!;
    return _rides.values
        .where(
          (r) =>
              r.driverId != uid &&
              r.status == RideStatus.active &&
              r.availableSeats >= req.passengerCount,
        )
        .map((r) {
          final v = _vehicles[r.vehicleId]!;
          final isBike = v.vehicleType.toLowerCase().contains('bike');
          return MatchCandidate(
            ride: r,
            driver: _users[r.driverId]!,
            vehicle: v,
            compatibility: CompatibilityBreakdown(
              compatibilityScore: 92,
              directionAlignment: 0.96,
              routeOverlapRatio: 0.9,
              preferenceScore: 0.95,
              detourKm: 0.8,
              timeDeltaMinutes: 5,
              originalDistanceKm: 8.2,
              estimatedDistanceKm: 9.0,
              estimatedDurationMin: 20,
              estimatedArrivalTime: r.departureTime.add(
                const Duration(minutes: 20),
              ),
              estimatedCost: isBike ? 22 : 38,
              suitable: true,
              routingProvider: 'DEMO_ROAD_ROUTING',
              explanation: 'Aligned Hyderabad corridor',
              reasons: [
                if (isBike) 'Two-wheeler pillion match' else 'High corridor overlap',
              ],
            ),
            optimizedRoute: RouteOptimizationResult(
              optimizedStops: [
                r.pickupLocation,
                req.pickupLocation,
                req.destination,
                r.destination,
              ],
              stops: const [],
              originalDistance: 8.2,
              estimatedDistance: 9.0,
              detourKm: 0.8,
              estimatedDuration: 20,
              estimatedArrivalTime: r.departureTime.add(
                const Duration(minutes: 20),
              ),
              estimatedCost: isBike ? 22 : 38,
              routingProvider: 'DEMO_ROAD_ROUTING',
              isSimulatedRouting: true,
            ),
          );
        })
        .toList();
  }

  @override
  Future<MultiPassengerPlan?> planMultiPassengerRide(int rideId) async {
    final list = await getMyDriverRides();
    for (final s in list) {
      if (s.ride.id == rideId) return s.multiPassengerPlan;
    }
    return null;
  }

  @override
  Future<RouteOptimizationResult> optimizeSharedRoute(
    int rideId,
    List<int> passengerRequestIds,
  ) async {
    final r = _rides[rideId]!;
    return RouteOptimizationResult(
      optimizedStops: [r.pickupLocation, r.destination],
      stops: const [],
      originalDistance: 8.0,
      estimatedDistance: 8.5,
      detourKm: 0.5,
      estimatedDuration: 18,
      estimatedArrivalTime: r.departureTime.add(const Duration(minutes: 18)),
      estimatedCost: 35,
      routingProvider: 'DEMO_ROAD_ROUTING',
      isSimulatedRouting: true,
    );
  }

  @override
  Future<RideMatch> requestToJoin(int rideId, int passengerRequestId) async {
    final uid = _requireUserId();
    final dup = _matches.values.any(
      (m) =>
          m.rideId == rideId &&
          m.passengerIds.contains(uid) &&
          (m.status == RideMatchStatus.pending ||
              m.status == RideMatchStatus.accepted),
    );
    if (dup) {
      throw const SafarApiException(
        'You already have an active join request or confirmed seat on this ride.',
        code: 'CONFLICT',
      );
    }
    final r = _rides[rideId]!;
    final req = _requests[passengerRequestId]!;
    if (r.availableSeats < req.passengerCount) {
      throw const SafarApiException(
        'Insufficient seats available.',
        code: 'CAPACITY_EXCEEDED',
      );
    }
    final id = _nextId++;
    final match = RideMatch(
      id: id,
      rideId: rideId,
      passengerRequestId: passengerRequestId,
      passengerIds: [uid],
      optimizedStops: [
        r.pickupLocation,
        req.pickupLocation,
        req.destination,
        r.destination,
      ],
      estimatedDistance: 8.8,
      estimatedDuration: 20,
      estimatedCost: 36,
      compatibilityScore: 92,
      status: RideMatchStatus.pending,
      createdAt: DateTime.now().toUtc(),
    );
    _matches[id] = match;
    _requests[passengerRequestId] = req.copyWith(
      status: PassengerRequestStatus.matched,
    );
    return match;
  }

  @override
  Future<RideMatch> acceptRequest(int matchId) async {
    final m = _matches[matchId]!;
    final r = _rides[m.rideId]!;
    final req = m.passengerRequestId != null
        ? _requests[m.passengerRequestId!]
        : null;
    final needed = req?.passengerCount ?? 1;
    if (r.availableSeats < needed) {
      throw const SafarApiException(
        'Cannot accept: insufficient remaining seats.',
        code: 'CAPACITY_EXCEEDED',
      );
    }
    final nextSeats = r.availableSeats - needed;
    _rides[r.id!] = r.copyWith(
      availableSeats: nextSeats,
      status: nextSeats == 0 ? RideStatus.full : RideStatus.active,
    );
    final updated = m.copyWith(status: RideMatchStatus.accepted);
    _matches[matchId] = updated;
    if (req != null) {
      _requests[req.id!] = req.copyWith(status: PassengerRequestStatus.confirmed);
    }
    return updated;
  }

  @override
  Future<RideMatch> rejectRequest(int matchId) async {
    final m = _matches[matchId]!;
    final updated = m.copyWith(status: RideMatchStatus.rejected);
    _matches[matchId] = updated;
    return updated;
  }

  @override
  Future<RideMatch> cancelJoinRequest(int matchId) async {
    final m = _matches[matchId]!;
    final wasAccepted = m.status == RideMatchStatus.accepted;
    final updated = m.copyWith(status: RideMatchStatus.cancelled);
    _matches[matchId] = updated;
    final req = m.passengerRequestId != null
        ? _requests[m.passengerRequestId!]
        : null;
    if (req != null) {
      _requests[req.id!] = req.copyWith(
        status: PassengerRequestStatus.cancelled,
      );
      if (wasAccepted) {
        final r = _rides[m.rideId]!;
        _rides[r.id!] = r.copyWith(
          availableSeats: r.availableSeats + req.passengerCount,
          status: RideStatus.active,
        );
      }
    }
    return updated;
  }

  @override
  Future<List<User>> getConfirmedPassengers(int rideId) async {
    return _matches.values
        .where((m) => m.rideId == rideId && m.status == RideMatchStatus.accepted)
        .map((m) => _users[m.passengerIds.first]!)
        .toList();
  }
}

class _FakeHyderabadLocationGateway implements SafarLocationGateway {
  final double latitude;
  final double longitude;

  const _FakeHyderabadLocationGateway({
    this.latitude = 17.4920,
    this.longitude = 78.3950,
  });

  @override
  Future<SafarLocationResult> fetchCurrentLocation() async {
    return SafarLocationResult(
      granted: true,
      latitude: latitude,
      longitude: longitude,
      accuracyMeters: 12,
      message: 'Live GPS location active',
    );
  }
}

Future<void> _pumpFrames(
  WidgetTester tester, [
  int count = 12,
  Duration step = const Duration(milliseconds: 60),
]) async {
  for (var i = 0; i < count; i++) {
    await tester.pump(step);
  }
}

void main() {
  testWidgets(
    'full Driver Flow: register -> offer ride -> receive passenger request -> inspect optimized route -> accept -> complete',
    (tester) async {
      final backend = _InMemorySafarBackend();
      final locGateway = _FakeHyderabadLocationGateway();

      await tester.pumpWidget(
        SafarApp(
          backend: backend,
          locationGateway: locGateway,
          splashDuration: const Duration(milliseconds: 500),
        ),
      );

      expect(find.byType(SafariAnimatedCar), findsOneWidget);
      await _pumpFrames(tester, 18);

      // Step 1: Register as Driver
      await tester.tap(find.text('Student Sign Up'));
      await tester.pump();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Full Name'),
        'Kiran Driver',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'College / University'),
        'JNTUH Hyderabad',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'College Email'),
        'kiran@jntuh.ac.in',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Password'),
        'safar2026',
      );
      await tester.ensureVisible(find.text('Create Student Account'));
      await tester.tap(find.text('Create Student Account'));
      await _pumpFrames(tester, 16);

      // Step 2 & 3: Add vehicle & publish Bike/Car ride on Offer Ride
      expect(find.text('Offer Ride'), findsOneWidget);
      await tester.tap(find.text('Offer Ride'));
      await tester.pump();

      await tester.ensureVisible(find.text('Bike / Two-Wheeler'));
      await tester.tap(find.text('Bike / Two-Wheeler'));
      await tester.pump();
      expect(find.text('Pillion Seat (Locked to 1)'), findsOneWidget);

      await tester.ensureVisible(find.text('Publish Bike Pillion Ride'));
      await tester.tap(find.text('Publish Bike Pillion Ride'));
      await _pumpFrames(tester, 14);

      ScaffoldMessenger.of(
        tester.element(find.byType(Scaffold).first),
      ).clearSnackBars();
      await tester.pump();

      // Driver lands on My Rides showing their active offer
      expect(find.textContaining('DRIVER OFFER'), findsOneWidget);

      // Simulate a student passenger sending a join request in PostgreSQL
      final driverToken = backend.authToken;
      final pAuth = await backend.registerUser(
        name: 'Meera Pillion',
        email: 'meera@iiit.ac.in',
        college: 'IIIT Hyderabad',
        password: 'pillion123',
      );
      final rides = await backend.getAvailableRideCards();
      final pReq = await backend.createPassengerRequest(
        pickupLocation: 'Kukatpally (KPHB)',
        destination: 'HITEC City (Madhapur)',
        departureTime: rides.first.ride.departureTime,
        flexibleMinutes: 20,
        passengerCount: 1,
        pickupLat: 17.4948,
        pickupLng: 78.3996,
        destinationLat: 17.4435,
        destinationLng: 78.3772,
      );
      await backend.requestToJoin(rides.first.ride.id!, pReq.id!);
      expect(pAuth.user.name, 'Meera Pillion');

      // Switch back to Driver token and refresh My Rides
      backend.setAuthToken(driverToken);
      await tester.tap(find.byIcon(LucideIcons.refreshCw));
      await _pumpFrames(tester, 8);

      // Step 4 & 6: Incoming passenger request visible with Accept / Reject
      expect(find.text('Incoming Passenger Requests'), findsOneWidget);
      expect(find.textContaining('Meera Pillion'), findsOneWidget);

      // Step 5: View proposed optimized route
      await tester.drag(find.byType(ListView).first, const Offset(0, -220));
      await tester.pump();
      await tester.ensureVisible(find.text('Optimize').first);
      await tester.tap(find.text('Optimize').first);
      await _pumpFrames(tester, 8);
      expect(find.text('Proposed Optimized Route'), findsOneWidget);
      expect(find.text('Pickup & Drop-off Sequence'), findsOneWidget);
      Navigator.of(tester.element(find.text('Proposed Optimized Route'))).pop();
      await _pumpFrames(tester, 8);

      // Step 6 & 7: Accept request and verify confirmed passenger appears
      await tester.ensureVisible(find.text('Accept').first);
      await tester.tap(find.text('Accept').first);
      await _pumpFrames(tester, 10);

      expect(find.textContaining('Confirmed Passengers (1)'), findsOneWidget);

      ScaffoldMessenger.of(
        tester.element(find.byType(Scaffold).first),
      ).clearSnackBars();
      await _pumpFrames(tester, 6, const Duration(seconds: 1));

      // Step 8: Mark journey completed
      await tester.drag(find.byType(ListView).first, const Offset(0, -180));
      await tester.pump();
      await tester.ensureVisible(find.text('Complete').first);
      await tester.tap(find.text('Complete').first);
      await _pumpFrames(tester, 10);
      expect(find.text('Completed (1)'), findsOneWidget);
    },
  );

  testWidgets(
    'full Passenger Flow: Explore kukatpally -> GPS -> Find Ride -> Match -> Request to Join -> My Rides cancel',
    (tester) async {
      final backend = _InMemorySafarBackend(seedSampleHyderabadRides: true);
      final locGateway = _FakeHyderabadLocationGateway();

      await tester.pumpWidget(
        SafarApp(
          backend: backend,
          locationGateway: locGateway,
          splashDuration: const Duration(milliseconds: 20),
          initiallyAuthenticated: true,
        ),
      );

      await _pumpFrames(tester, 10);

      // Verify clean 3-zone Explore header, quick picks, segmented toggle, subtle caption, and expandable map
      expect(find.text('Safar'), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('College'), findsOneWidget);
      expect(find.text('Work'), findsOneWidget);
      expect(find.text('491 students active nearby'), findsOneWidget);
      expect(find.byTooltip('Expand map'), findsOneWidget);

      // Search "kukatpally" in Explore -> shows Google Maps-style autocomplete & finds rides
      final searchField = find.byType(TextField).first;
      await tester.enterText(searchField, 'kukatpally');
      await tester.pump();

      expect(find.text('Kukatpally Housing Board'), findsOneWidget);
      await tester.tap(find.text('Kukatpally (KPHB)').first);
      await tester.pump();

      await tester.ensureVisible(find.text('Bhargav Sai'));
      expect(find.text('Bhargav Sai'), findsOneWidget);
      final rideListScrollable = find.ancestor(
        of: find.text('Bhargav Sai'),
        matching: find.byType(Scrollable),
      );
      await tester.scrollUntilVisible(
        find.text('Deepak Reddy'),
        180,
        scrollable: rideListScrollable,
      );
      expect(find.text('Deepak Reddy'), findsOneWidget);

      await tester.enterText(find.byType(TextField).first, '');
      await tester.pump();

      // Activate GPS via compact header GPS dot
      await tester.tap(find.byTooltip('Enable GPS location'));
      await _pumpFrames(tester, 6);
      expect(find.byTooltip('GPS active — tap to update'), findsOneWidget);
      ScaffoldMessenger.of(
        tester.element(find.byType(Scaffold).first),
      ).clearSnackBars();
      await _pumpFrames(tester, 6, const Duration(seconds: 1));

      // Switch to Find Ride tab from Explore's filter icon (also directly on main nav)
      await tester.tap(find.byTooltip('Filter departure, time & seats'));
      await _pumpFrames(tester, 8);

      await tester.ensureVisible(find.text('Bike / Pillion'));
      await tester.tap(find.text('Bike / Pillion'));
      await tester.pump();

      await tester.drag(
        find.byType(SingleChildScrollView).last,
        const Offset(0, -240),
      );
      await tester.pump();
      await tester.ensureVisible(find.text('Search Bike Pillion Rides'));
      await tester.tap(find.text('Search Bike Pillion Rides'));
      await _pumpFrames(tester, 11);

      expect(find.byType(RideSearchingAnimation), findsOneWidget);
      await _pumpFrames(tester, 14);

      expect(find.byType(MatchSuccessAnimation), findsOneWidget);
      expect(find.text('Deepak Reddy'), findsOneWidget);

      await tester.ensureVisible(find.text('Deepak Reddy').first);
      await tester.tap(find.text('Deepak Reddy').first);
      await _pumpFrames(tester, 10);

      expect(find.text('Optimized Route'), findsOneWidget);
      expect(find.text('Bike · Pillion'), findsWidgets);

      await tester.tap(find.text('Request Seat (1)'));
      await _pumpFrames(tester, 14);

      // Pending request sent (accurate server status, not fake confirmed)
      expect(find.text('Request Sent'), findsOneWidget);
      expect(find.text('Join request sent to driver!'), findsOneWidget);

      // Navigate to My Rides -> Requests & Pending tab -> Cancel Request
      await tester.drag(find.byType(ListView).first, const Offset(0, -240));
      await tester.pump();
      await tester.ensureVisible(find.text('View in My Rides'));
      await tester.tap(find.text('View in My Rides'));
      await _pumpFrames(tester, 10);

      await tester.tap(find.text('Requests & Pending (1)'));
      await _pumpFrames(tester, 8);
      expect(find.text('PENDING DRIVER'), findsOneWidget);

      await tester.ensureVisible(find.text('Cancel Request').first);
      await tester.tap(find.text('Cancel Request').first);
      await _pumpFrames(tester, 10);
      expect(find.text('Cancelled / Rejected (1)'), findsOneWidget);
    },
  );

  testWidgets(
    'respects reduced-motion accessibility setting across splash and search',
    (tester) async {
      final backend = _InMemorySafarBackend(seedSampleHyderabadRides: true);
      final locGateway = _FakeHyderabadLocationGateway();

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: SafarApp(
            backend: backend,
            locationGateway: locGateway,
            splashDuration: const Duration(milliseconds: 40),
            initiallyAuthenticated: true,
          ),
        ),
      );

      expect(find.text('Safar.'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 80));
      await tester.pump();

      await tester.tap(find.byTooltip('Filter departure, time & seats'));
      await tester.pump();
      await tester.pump();

      await tester.drag(
        find.byType(SingleChildScrollView).last,
        const Offset(0, -240),
      );
      await tester.pump();
      await tester.ensureVisible(find.text('Search Compatible Rides'));
      await tester.tap(find.text('Search Compatible Rides'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump();

      expect(find.byType(MatchSuccessAnimation), findsOneWidget);
      expect(find.textContaining('Compatible Drivers Found'), findsOneWidget);
    },
  );

  testWidgets(
    'adapts layout cleanly across mobile (390x844) and desktop (1280x800) system sizes',
    (tester) async {
      final backend = _InMemorySafarBackend(seedSampleHyderabadRides: true);
      final locGateway = _FakeHyderabadLocationGateway();

      // 1. Mobile phone viewport (390x844) -> bottom NavigationBar
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        SafarApp(
          backend: backend,
          locationGateway: locGateway,
          splashDuration: const Duration(milliseconds: 20),
          initiallyAuthenticated: true,
        ),
      );
      await _pumpFrames(tester, 10);

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.text('Safar'), findsOneWidget);
      expect(find.text('Find Ride'), findsOneWidget);

      // 2. Desktop / wide viewport (1280x800) -> left NavigationRail + full-width Explore
      tester.view.physicalSize = const Size(1280, 800);
      await _pumpFrames(tester, 6);

      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
      expect(find.text('Safar'), findsOneWidget);
      expect(find.text('Find Ride'), findsOneWidget);
      expect(find.text('Bhargav Sai'), findsOneWidget);
    },
  );

  testWidgets(
    'keeps driver hub pickup on Explore cards when user GPS is >14 km off-corridor',
    (tester) async {
      final backend = _InMemorySafarBackend(seedSampleHyderabadRides: true);
      // Simulate user browser GPS ~15 km north (Kandlakoya / Medchal ORR).
      const farNorthGps = _FakeHyderabadLocationGateway(
        latitude: 17.610,
        longitude: 78.485,
      );

      await tester.pumpWidget(
        SafarApp(
          backend: backend,
          locationGateway: farNorthGps,
          splashDuration: const Duration(milliseconds: 20),
          initiallyAuthenticated: true,
        ),
      );
      await _pumpFrames(tester, 12);

      expect(find.text('Kukatpally (KPHB)'), findsWidgets);
      expect(find.text('My Current Location'), findsNothing);

      await tester.tap(find.text('Request').first);
      await _pumpFrames(tester, 12);

      expect(find.text('Request Sent'), findsOneWidget);
    },
  );

  testWidgets(
    'supports Google Maps-style autocomplete and saving Home & College places',
    (tester) async {
      final backend = _InMemorySafarBackend(seedSampleHyderabadRides: true);
      final locGateway = _FakeHyderabadLocationGateway();

      await tester.pumpWidget(
        SafarApp(
          backend: backend,
          locationGateway: locGateway,
          splashDuration: const Duration(milliseconds: 20),
          initiallyAuthenticated: true,
        ),
      );
      await _pumpFrames(tester, 10);

      // Typing "kukat" lists multiple Hyderabad location suggestions.
      final searchField = find.byType(TextField).first;
      await tester.enterText(searchField, 'kukat');
      await tester.pump();
      expect(find.text('Kukatpally (KPHB)'), findsWidgets);
      expect(find.text('Kukatpally Housing Board'), findsOneWidget);
      expect(find.text('Kukatpally Y Junction'), findsOneWidget);

      // Selecting a suggestion populates the search bar and hides dropdown.
      await tester.tap(find.text('Kukatpally Housing Board'));
      await _pumpFrames(tester, 4);
      expect(find.text('Kukatpally Y Junction'), findsNothing);
      expect(find.text('Bhargav Sai'), findsOneWidget);

      // Tapping unset College chip opens sheet to save a location.
      await tester.tap(find.text('College'));
      await _pumpFrames(tester, 8);
      expect(find.text('Set College Location'), findsOneWidget);

      await tester.enterText(find.byType(TextField).last, 'cmrec');
      await tester.pump();
      await tester.tap(find.text('CMREC Kandlakoya').last);
      await _pumpFrames(tester, 8);

      expect(find.text('Saved "CMREC Kandlakoya" as College.'), findsOneWidget);
      // Tapping saved College chip again toggles it off cleanly.
      await tester.tap(find.text('College'));
      await _pumpFrames(tester, 4);
      expect(find.text('Bhargav Sai'), findsOneWidget);
    },
  );
}

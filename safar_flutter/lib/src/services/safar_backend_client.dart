import 'dart:async';

import 'package:safar_client/safar_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import '../config/app_config.dart';
import '../logging/safar_logger.dart';

/// User-facing exception thrown when a SAFAR backend request fails.
class SafarApiException implements Exception {
  final String message;
  final String? code;
  final Object? cause;

  const SafarApiException(this.message, {this.code, this.cause});

  @override
  String toString() => message;
}

class _SafarTokenAuthKeyProvider implements ClientAuthKeyProvider {
  String? _token;

  void setToken(String? token) {
    final cleaned = token?.trim();
    _token = (cleaned == null || cleaned.isEmpty) ? null : cleaned;
  }

  String? get token => _token;

  @override
  Future<String?> get authHeaderValue async {
    final current = _token;
    if (current == null || current.isEmpty) return null;
    return wrapAsBearerAuthHeaderValue(current);
  }
}

/// Abstract backend gateway so UI widgets can run against live Serverpod or
/// deterministic test doubles for end-to-end widget tests.
abstract class SafarBackendGateway {
  AppConfig get config;

  String? get authToken;

  void setAuthToken(String? token);

  Future<BackendHealth> checkHealth();

  Future<Greeting> sayHello(String name);

  // --- Auth & User Profile ---

  Future<AuthSessionResult> registerUser({
    required String name,
    required String email,
    required String college,
    required String password,
    String? profileImage,
  });

  Future<AuthSessionResult> loginUser({
    required String email,
    required String password,
  });

  Future<AuthSessionResult> enterHyderabadDemoMode();

  Future<int> seedHyderabadRides();

  Future<bool> logoutUser();

  Future<User> getUserProfile({int? userId});

  Future<User> updateUserProfile({
    String? name,
    String? college,
    String? profileImage,
  });

  // --- Vehicles ---

  Future<Vehicle> addVehicle({
    required String vehicleType,
    required String vehicleModel,
    required String registrationNumber,
    required int totalSeats,
  });

  Future<List<Vehicle>> getUserVehicles();

  Future<Vehicle> updateVehicle(
    int vehicleId, {
    String? vehicleType,
    String? vehicleModel,
    String? registrationNumber,
    int? totalSeats,
  });

  // --- Rides ---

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
  });

  Future<List<RideDetailsResult>> getAvailableRideCards({
    String? pickupFilter,
    String? destinationFilter,
    int minSeats = 1,
  });

  Future<List<DriverRideSummary>> getMyDriverRides();

  Future<RideDetailsResult> getRideDetails(int rideId);

  Future<Ride> cancelRide(int rideId);

  Future<Ride> completeRide(int rideId);

  // --- Passenger Requests & Matching ---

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
  });

  Future<List<PassengerJourneyView>> getMyPassengerJourneys();

  Future<PassengerRequest> cancelPassengerRequest(int requestId);

  Future<List<MatchCandidate>> findMatches(int passengerRequestId);

  Future<MultiPassengerPlan?> planMultiPassengerRide(int rideId);

  Future<RouteOptimizationResult> optimizeSharedRoute(
    int rideId,
    List<int> passengerRequestIds,
  );

  // --- Ride Match Lifecycle ---

  Future<RideMatch> requestToJoin(int rideId, int passengerRequestId);

  Future<RideMatch> acceptRequest(int matchId);

  Future<RideMatch> rejectRequest(int matchId);

  Future<RideMatch> cancelJoinRequest(int matchId);

  Future<List<User>> getConfirmedPassengers(int rideId);
}

/// Production Serverpod client wrapper with bearer auth, timeouts, logging,
/// and error normalization.
class SafarBackendClient implements SafarBackendGateway {
  @override
  final AppConfig config;

  final Client client;
  final _SafarTokenAuthKeyProvider _authKeyProvider;

  SafarBackendClient._(
    this.config,
    this.client,
    this._authKeyProvider,
  );

  /// Creates and configures a [SafarBackendClient] from [config].
  factory SafarBackendClient.fromConfig(AppConfig config) {
    final authKeyProvider = _SafarTokenAuthKeyProvider();
    final client = Client(
      config.serverUrl,
      connectionTimeout: config.requestTimeout,
      onSucceededCall: (context) {
        SafarLogger.info(
          'RPC succeeded: ${context.endpointName}.${context.methodName}',
        );
      },
      onFailedCall: (context, error, stackTrace) {
        SafarLogger.error(
          'RPC failed: ${context.endpointName}.${context.methodName}',
          error: error,
          stackTrace: stackTrace,
        );
      },
    )
      ..connectivityMonitor = FlutterConnectivityMonitor()
      ..authKeyProvider = authKeyProvider;

    SafarLogger.info(
      'Initialized Serverpod client (env=${config.environment.name}, url=${config.serverUrl}).',
    );

    return SafarBackendClient._(
      config,
      client,
      authKeyProvider,
    );
  }

  @override
  String? get authToken => _authKeyProvider.token;

  @override
  void setAuthToken(String? token) {
    _authKeyProvider.setToken(token);
  }

  @override
  Future<BackendHealth> checkHealth() => _execute(
    operation: 'health.check',
    call: () => client.health.check(),
  );

  @override
  Future<Greeting> sayHello(String name) => _execute(
    operation: 'greeting.hello',
    call: () => client.greeting.hello(name),
  );

  @override
  Future<AuthSessionResult> registerUser({
    required String name,
    required String email,
    required String college,
    required String password,
    String? profileImage,
  }) async {
    final session = await _execute(
      operation: 'user.registerUser',
      call: () => client.user.registerUser(
        name,
        email,
        college,
        password,
        profileImage: profileImage,
      ),
    );
    setAuthToken(session.token);
    return session;
  }

  @override
  Future<AuthSessionResult> loginUser({
    required String email,
    required String password,
  }) async {
    final session = await _execute(
      operation: 'user.loginUser',
      call: () => client.user.loginUser(email, password),
    );
    setAuthToken(session.token);
    return session;
  }

  @override
  Future<AuthSessionResult> enterHyderabadDemoMode() async {
    final session = await _execute(
      operation: 'demo.enterHyderabadDemoMode',
      call: () => client.demo.enterHyderabadDemoMode(),
    );
    setAuthToken(session.token);
    return session;
  }

  @override
  Future<int> seedHyderabadRides() => _execute(
    operation: 'demo.seedHyderabadRides',
    call: () => client.demo.seedHyderabadRides(),
  );

  @override
  Future<bool> logoutUser() async {
    try {
      return await _execute(
        operation: 'user.logoutUser',
        call: () => client.user.logoutUser(),
      );
    } finally {
      setAuthToken(null);
    }
  }

  @override
  Future<User> getUserProfile({int? userId}) => _execute(
    operation: 'user.getUserProfile',
    call: () => client.user.getUserProfile(userId: userId),
  );

  @override
  Future<User> updateUserProfile({
    String? name,
    String? college,
    String? profileImage,
  }) => _execute(
    operation: 'user.updateUserProfile',
    call: () => client.user.updateUserProfile(
      name: name,
      college: college,
      profileImage: profileImage,
    ),
  );

  @override
  Future<Vehicle> addVehicle({
    required String vehicleType,
    required String vehicleModel,
    required String registrationNumber,
    required int totalSeats,
  }) => _execute(
    operation: 'vehicle.addVehicle',
    call: () => client.vehicle.addVehicle(
      vehicleType,
      vehicleModel,
      registrationNumber,
      totalSeats,
    ),
  );

  @override
  Future<List<Vehicle>> getUserVehicles() => _execute(
    operation: 'vehicle.getUserVehicles',
    call: () => client.vehicle.getUserVehicles(),
  );

  @override
  Future<Vehicle> updateVehicle(
    int vehicleId, {
    String? vehicleType,
    String? vehicleModel,
    String? registrationNumber,
    int? totalSeats,
  }) => _execute(
    operation: 'vehicle.updateVehicle',
    call: () => client.vehicle.updateVehicle(
      vehicleId,
      vehicleType: vehicleType,
      vehicleModel: vehicleModel,
      registrationNumber: registrationNumber,
      totalSeats: totalSeats,
    ),
  );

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
  }) => _execute(
    operation: 'ride.createRide',
    call: () => client.ride.createRide(
      vehicleId,
      pickupLocation,
      destination,
      departureTime,
      flexibleMinutes,
      availableSeats,
      maximumDetourKm,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      destinationLat: destinationLat,
      destinationLng: destinationLng,
    ),
  );

  @override
  Future<List<RideDetailsResult>> getAvailableRideCards({
    String? pickupFilter,
    String? destinationFilter,
    int minSeats = 1,
  }) => _execute(
    operation: 'ride.getAvailableRideCards',
    call: () => client.ride.getAvailableRideCards(
      pickupFilter: pickupFilter,
      destinationFilter: destinationFilter,
      minSeats: minSeats,
    ),
  );

  @override
  Future<List<DriverRideSummary>> getMyDriverRides() => _execute(
    operation: 'ride.getMyDriverRides',
    call: () => client.ride.getMyDriverRides(),
  );

  @override
  Future<RideDetailsResult> getRideDetails(int rideId) => _execute(
    operation: 'ride.getRideDetails',
    call: () => client.ride.getRideDetails(rideId),
  );

  @override
  Future<Ride> cancelRide(int rideId) => _execute(
    operation: 'ride.cancelRide',
    call: () => client.ride.cancelRide(rideId),
  );

  @override
  Future<Ride> completeRide(int rideId) => _execute(
    operation: 'ride.completeRide',
    call: () => client.ride.completeRide(rideId),
  );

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
  }) => _execute(
    operation: 'passenger.createPassengerRequest',
    call: () => client.passenger.createPassengerRequest(
      pickupLocation,
      destination,
      departureTime,
      flexibleMinutes,
      passengerCount,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      destinationLat: destinationLat,
      destinationLng: destinationLng,
    ),
  );

  @override
  Future<List<PassengerJourneyView>> getMyPassengerJourneys() => _execute(
    operation: 'passenger.getMyPassengerJourneys',
    call: () => client.passenger.getMyPassengerJourneys(),
  );

  @override
  Future<PassengerRequest> cancelPassengerRequest(int requestId) => _execute(
    operation: 'passenger.cancelPassengerRequest',
    call: () => client.passenger.cancelPassengerRequest(requestId),
  );

  @override
  Future<List<MatchCandidate>> findMatches(int passengerRequestId) => _execute(
    operation: 'matching.findMatches',
    call: () => client.matching.findMatches(passengerRequestId),
  );

  @override
  Future<MultiPassengerPlan?> planMultiPassengerRide(int rideId) => _execute(
    operation: 'matching.planMultiPassengerRide',
    call: () => client.matching.planMultiPassengerRide(rideId),
  );

  @override
  Future<RouteOptimizationResult> optimizeSharedRoute(
    int rideId,
    List<int> passengerRequestIds,
  ) => _execute(
    operation: 'matching.optimizeSharedRoute',
    call: () => client.matching.optimizeSharedRoute(rideId, passengerRequestIds),
  );

  @override
  Future<RideMatch> requestToJoin(int rideId, int passengerRequestId) =>
      _execute(
        operation: 'rideMatch.requestToJoin',
        call: () => client.rideMatch.requestToJoin(rideId, passengerRequestId),
      );

  @override
  Future<RideMatch> acceptRequest(int matchId) => _execute(
    operation: 'rideMatch.acceptRequest',
    call: () => client.rideMatch.acceptRequest(matchId),
  );

  @override
  Future<RideMatch> rejectRequest(int matchId) => _execute(
    operation: 'rideMatch.rejectRequest',
    call: () => client.rideMatch.rejectRequest(matchId),
  );

  @override
  Future<RideMatch> cancelJoinRequest(int matchId) => _execute(
    operation: 'rideMatch.cancelJoinRequest',
    call: () => client.rideMatch.cancelJoinRequest(matchId),
  );

  @override
  Future<List<User>> getConfirmedPassengers(int rideId) => _execute(
    operation: 'rideMatch.getConfirmedPassengers',
    call: () => client.rideMatch.getConfirmedPassengers(rideId),
  );

  Future<T> _execute<T>({
    required String operation,
    required Future<T> Function() call,
  }) async {
    try {
      return await call().timeout(config.requestTimeout);
    } on SafarException catch (error, stackTrace) {
      SafarLogger.warning(
        'API error in $operation [${error.code}]: ${error.message}',
      );
      Error.throwWithStackTrace(
        SafarApiException(error.message, code: error.code, cause: error),
        stackTrace,
      );
    } on TimeoutException catch (error, stackTrace) {
      SafarLogger.warning('Request timed out for $operation', error);
      Error.throwWithStackTrace(
        SafarApiException(
          'Backend request timed out after ${config.requestTimeout.inSeconds}s. '
          'Verify Serverpod is running at ${config.serverUrl}.',
          cause: error,
        ),
        stackTrace,
      );
    } on ServerpodClientHttpException catch (error, stackTrace) {
      SafarLogger.error(
        'Serverpod HTTP error in $operation (status=${error.statusCode})',
        error: error,
        stackTrace: stackTrace,
      );
      Error.throwWithStackTrace(
        SafarApiException(
          'Server returned status ${error.statusCode}: ${error.message}',
          cause: error,
        ),
        stackTrace,
      );
    } on ServerpodClientException catch (error, stackTrace) {
      SafarLogger.error(
        'Serverpod client error in $operation',
        error: error,
        stackTrace: stackTrace,
      );
      Error.throwWithStackTrace(
        SafarApiException(
          'Unable to reach SAFAR backend at ${config.serverUrl}: ${error.message}',
          cause: error,
        ),
        stackTrace,
      );
    } catch (error, stackTrace) {
      SafarLogger.error(
        'Unexpected error in $operation',
        error: error,
        stackTrace: stackTrace,
      );
      Error.throwWithStackTrace(
        SafarApiException(
          'Unable to reach SAFAR backend at ${config.serverUrl}. '
          'Ensure the Serverpod server is running locally.',
          cause: error,
        ),
        stackTrace,
      );
    }
  }
}

/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:safar_client/src/protocol/auth_session_result.dart'
    as _iy92msmf;
import 'package:safar_client/src/protocol/compatibility_breakdown.dart'
    as _ie667in1;
import 'package:safar_client/src/protocol/driver_ride_summary.dart'
    as _iw27ndeh;
import 'package:safar_client/src/protocol/greetings/greeting.dart' as _i0y7cwju;
import 'package:safar_client/src/protocol/health/backend_health.dart'
    as _ijf6d1o1;
import 'package:safar_client/src/protocol/match_candidate.dart' as _i9lxaef0;
import 'package:safar_client/src/protocol/multi_passenger_plan.dart'
    as _ihi6bzsl;
import 'package:safar_client/src/protocol/passenger_journey_view.dart'
    as _i3nzrmem;
import 'package:safar_client/src/protocol/passenger_request.dart' as _ixyrglic;
import 'package:safar_client/src/protocol/passenger_request_status.dart'
    as _iiujpy41;
import 'package:safar_client/src/protocol/ride.dart' as _i29rcgm3;
import 'package:safar_client/src/protocol/ride_details_result.dart'
    as _i90y9iwd;
import 'package:safar_client/src/protocol/ride_match.dart' as _ie33ibpy;
import 'package:safar_client/src/protocol/route_optimization_result.dart'
    as _i25fr451;
import 'package:safar_client/src/protocol/user.dart' as _iqb92k3v;
import 'package:safar_client/src/protocol/vehicle.dart' as _ir5bss2g;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Seeds clearly labelled Hyderabad DEMO MODE data into PostgreSQL so judges
/// can test multi-passenger matching, Car & Bike rides, and Driver/Passenger
/// workflows immediately without manual setup.
/// {@category Endpoint}
class EndpointDemo extends _isc.EndpointRef {
  EndpointDemo(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'demo';

  /// Idempotently seeds Hyderabad Car & Bike rides into PostgreSQL and returns
  /// the number of active demo rides currently available.
  _ida.Future<int> seedHyderabadRides() => caller.callServerEndpoint<int>(
    'demo',
    'seedHyderabadRides',
    {},
  );

  /// Idempotently seeds the Hyderabad DEMO MODE dataset and returns an
  /// authenticated [AuthSessionResult] for the demo student (`aarav.reddy@jntuh.ac.in`).
  _ida.Future<_iy92msmf.AuthSessionResult> enterHyderabadDemoMode() =>
      caller.callServerEndpoint<_iy92msmf.AuthSessionResult>(
        'demo',
        'enterHyderabadDemoMode',
        {},
      );
}

/// Exposes SAFAR's route compatibility and multi-passenger optimization engine.
/// {@category Endpoint}
class EndpointMatching extends _isc.EndpointRef {
  EndpointMatching(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'matching';

  /// Finds and ranks compatible active rides for a passenger's [passengerRequestId].
  _ida.Future<List<_i9lxaef0.MatchCandidate>> findMatches(
    int passengerRequestId,
  ) => caller.callServerEndpoint<List<_i9lxaef0.MatchCandidate>>(
    'matching',
    'findMatches',
    {'passengerRequestId': passengerRequestId},
  );

  /// Calculates detailed compatibility between [rideId] and [passengerRequestId].
  _ida.Future<_ie667in1.CompatibilityBreakdown> calculateCompatibility(
    int rideId,
    int passengerRequestId,
  ) => caller.callServerEndpoint<_ie667in1.CompatibilityBreakdown>(
    'matching',
    'calculateCompatibility',
    {
      'rideId': rideId,
      'passengerRequestId': passengerRequestId,
    },
  );

  /// Optimizes stop order, distance, duration, and split cost for [rideId]
  /// combined with up to 3 [passengerRequestIds].
  _ida.Future<_i25fr451.RouteOptimizationResult> optimizeSharedRoute(
    int rideId,
    List<int> passengerRequestIds,
  ) => caller.callServerEndpoint<_i25fr451.RouteOptimizationResult>(
    'matching',
    'optimizeSharedRoute',
    {
      'rideId': rideId,
      'passengerRequestIds': passengerRequestIds,
    },
  );

  /// Finds the optimal multi-passenger bundle (up to 3 compatible student
  /// requests) for a driver's [rideId], computing stop sequence, distances,
  /// explanations, and per-passenger petrol splits.
  _ida.Future<_ihi6bzsl.MultiPassengerPlan?> planMultiPassengerRide(
    int rideId,
  ) => caller.callServerEndpoint<_ihi6bzsl.MultiPassengerPlan?>(
    'matching',
    'planMultiPassengerRide',
    {'rideId': rideId},
  );
}

/// Manages passenger carpool requests and safe cancellation.
/// {@category Endpoint}
class EndpointPassenger extends _isc.EndpointRef {
  EndpointPassenger(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'passenger';

  /// Creates a new passenger ride request for the authenticated student.
  _ida.Future<_ixyrglic.PassengerRequest> createPassengerRequest(
    String pickupLocation,
    String destination,
    DateTime departureTime,
    int flexibleMinutes,
    int passengerCount, {
    double? pickupLat,
    double? pickupLng,
    double? destinationLat,
    double? destinationLng,
  }) => caller.callServerEndpoint<_ixyrglic.PassengerRequest>(
    'passenger',
    'createPassengerRequest',
    {
      'pickupLocation': pickupLocation,
      'destination': destination,
      'departureTime': departureTime,
      'flexibleMinutes': flexibleMinutes,
      'passengerCount': passengerCount,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
    },
  );

  /// Lists passenger requests owned by the authenticated student.
  _ida.Future<List<_ixyrglic.PassengerRequest>> getPassengerRequests({
    _iiujpy41.PassengerRequestStatus? status,
  }) => caller.callServerEndpoint<List<_ixyrglic.PassengerRequest>>(
    'passenger',
    'getPassengerRequests',
    {'status': status},
  );

  /// Safely cancels a passenger request, releasing any reserved seats on an
  /// accepted ride and rebuilding its stops.
  _ida.Future<_ixyrglic.PassengerRequest> cancelPassengerRequest(
    int requestId,
  ) => caller.callServerEndpoint<_ixyrglic.PassengerRequest>(
    'passenger',
    'cancelPassengerRequest',
    {'requestId': requestId},
  );

  /// Returns passenger-scoped journeys owned by the caller, containing only
  /// their own request, latest match status, assigned driver/vehicle, and
  /// stops relevant to them.
  _ida.Future<List<_i3nzrmem.PassengerJourneyView>> getMyPassengerJourneys() =>
      caller.callServerEndpoint<List<_i3nzrmem.PassengerJourneyView>>(
        'passenger',
        'getMyPassengerJourneys',
        {},
      );
}

/// Manages driver ride offers, availability queries, updates, and safe cancellation.
/// {@category Endpoint}
class EndpointRide extends _isc.EndpointRef {
  EndpointRide(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ride';

  /// Creates a new ride offer using a vehicle owned by the caller.
  _ida.Future<_i29rcgm3.Ride> createRide(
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
  }) => caller.callServerEndpoint<_i29rcgm3.Ride>(
    'ride',
    'createRide',
    {
      'vehicleId': vehicleId,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'departureTime': departureTime,
      'flexibleMinutes': flexibleMinutes,
      'availableSeats': availableSeats,
      'maximumDetourKm': maximumDetourKm,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
    },
  );

  /// Lists active rides with open seats, optionally filtered by route keywords.
  _ida.Future<List<_i29rcgm3.Ride>> getAvailableRides({
    String? pickupFilter,
    String? destinationFilter,
    required int minSeats,
  }) => caller.callServerEndpoint<List<_i29rcgm3.Ride>>(
    'ride',
    'getAvailableRides',
    {
      'pickupFilter': pickupFilter,
      'destinationFilter': destinationFilter,
      'minSeats': minSeats,
    },
  );

  /// Returns complete ride details including driver, vehicle, ordered stops,
  /// and confirmed passengers.
  _ida.Future<_i90y9iwd.RideDetailsResult> getRideDetails(int rideId) =>
      caller.callServerEndpoint<_i90y9iwd.RideDetailsResult>(
        'ride',
        'getRideDetails',
        {'rideId': rideId},
      );

  /// Updates an active ride owned by the caller.
  _ida.Future<_i29rcgm3.Ride> updateRide(
    int rideId, {
    String? pickupLocation,
    String? destination,
    DateTime? departureTime,
    int? flexibleMinutes,
    int? availableSeats,
    double? maximumDetourKm,
  }) => caller.callServerEndpoint<_i29rcgm3.Ride>(
    'ride',
    'updateRide',
    {
      'rideId': rideId,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'departureTime': departureTime,
      'flexibleMinutes': flexibleMinutes,
      'availableSeats': availableSeats,
      'maximumDetourKm': maximumDetourKm,
    },
  );

  /// Safely cancels a ride owned by the caller, cancelling pending/accepted
  /// matches and restoring linked passenger requests to searching.
  _ida.Future<_i29rcgm3.Ride> cancelRide(int rideId) =>
      caller.callServerEndpoint<_i29rcgm3.Ride>(
        'ride',
        'cancelRide',
        {'rideId': rideId},
      );

  /// Marks an owned active or full ride as completed.
  _ida.Future<_i29rcgm3.Ride> completeRide(int rideId) =>
      caller.callServerEndpoint<_i29rcgm3.Ride>(
        'ride',
        'completeRide',
        {'rideId': rideId},
      );

  /// Lists active rides enriched with driver & vehicle metadata for Explore.
  /// Leaves [confirmedPassengers] empty so unrelated users only see public offer info.
  _ida.Future<List<_i90y9iwd.RideDetailsResult>> getAvailableRideCards({
    String? pickupFilter,
    String? destinationFilter,
    required int minSeats,
  }) => caller.callServerEndpoint<List<_i90y9iwd.RideDetailsResult>>(
    'ride',
    'getAvailableRideCards',
    {
      'pickupFilter': pickupFilter,
      'destinationFilter': destinationFilter,
      'minSeats': minSeats,
    },
  );

  /// Lists all rides offered by the authenticated driver together with incoming
  /// passenger requests, confirmed passengers, stops, and multi-passenger plan.
  _ida.Future<List<_iw27ndeh.DriverRideSummary>> getMyDriverRides() =>
      caller.callServerEndpoint<List<_iw27ndeh.DriverRideSummary>>(
        'ride',
        'getMyDriverRides',
        {},
      );
}

/// Manages passenger join requests, driver accept/reject decisions with atomic
/// capacity validation, and confirmed passenger lookups.
/// {@category Endpoint}
class EndpointRideMatch extends _isc.EndpointRef {
  EndpointRideMatch(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'rideMatch';

  /// Creates a pending [RideMatch] requesting to join [rideId] for [passengerRequestId].
  _ida.Future<_ie33ibpy.RideMatch> requestToJoin(
    int rideId,
    int passengerRequestId,
  ) => caller.callServerEndpoint<_ie33ibpy.RideMatch>(
    'rideMatch',
    'requestToJoin',
    {
      'rideId': rideId,
      'passengerRequestId': passengerRequestId,
    },
  );

  /// Driver accepts a pending [RideMatch]. Atomically validates and decrements
  /// [Ride.availableSeats] under row-level locking so capacity can never be exceeded.
  _ida.Future<_ie33ibpy.RideMatch> acceptRequest(int matchId) =>
      caller.callServerEndpoint<_ie33ibpy.RideMatch>(
        'rideMatch',
        'acceptRequest',
        {'matchId': matchId},
      );

  /// Driver rejects a pending [RideMatch].
  _ida.Future<_ie33ibpy.RideMatch> rejectRequest(int matchId) =>
      caller.callServerEndpoint<_ie33ibpy.RideMatch>(
        'rideMatch',
        'rejectRequest',
        {'matchId': matchId},
      );

  /// Returns details for a [RideMatch] if caller is the driver or a matched passenger.
  _ida.Future<_ie33ibpy.RideMatch> getMatchDetails(int matchId) =>
      caller.callServerEndpoint<_ie33ibpy.RideMatch>(
        'rideMatch',
        'getMatchDetails',
        {'matchId': matchId},
      );

  /// Returns all confirmed passengers for [rideId] (accessible to the driver
  /// and confirmed passengers of the ride).
  _ida.Future<List<_iqb92k3v.User>> getConfirmedPassengers(int rideId) =>
      caller.callServerEndpoint<List<_iqb92k3v.User>>(
        'rideMatch',
        'getConfirmedPassengers',
        {'rideId': rideId},
      );

  /// Allows the requesting passenger to cancel their own pending or accepted
  /// join request, restoring ride seats if previously accepted.
  _ida.Future<_ie33ibpy.RideMatch> cancelJoinRequest(int matchId) =>
      caller.callServerEndpoint<_ie33ibpy.RideMatch>(
        'rideMatch',
        'cancelJoinRequest',
        {'matchId': matchId},
      );
}

/// Manages student registration, authentication, and profile retrieval/updates.
/// {@category Endpoint}
class EndpointUser extends _isc.EndpointRef {
  EndpointUser(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'user';

  /// Registers a new student user, stores salted password credentials, and
  /// returns an authenticated session token.
  _ida.Future<_iy92msmf.AuthSessionResult> registerUser(
    String name,
    String email,
    String college,
    String password, {
    String? profileImage,
  }) => caller.callServerEndpoint<_iy92msmf.AuthSessionResult>(
    'user',
    'registerUser',
    {
      'name': name,
      'email': email,
      'college': college,
      'password': password,
      'profileImage': profileImage,
    },
  );

  /// Authenticates an existing student user and issues a fresh session token.
  _ida.Future<_iy92msmf.AuthSessionResult> loginUser(
    String email,
    String password,
  ) => caller.callServerEndpoint<_iy92msmf.AuthSessionResult>(
    'user',
    'loginUser',
    {
      'email': email,
      'password': password,
    },
  );

  /// Returns the authenticated user's profile, or a public student profile by [userId].
  _ida.Future<_iqb92k3v.User> getUserProfile({int? userId}) =>
      caller.callServerEndpoint<_iqb92k3v.User>(
        'user',
        'getUserProfile',
        {'userId': userId},
      );

  /// Updates the authenticated user's own profile.
  _ida.Future<_iqb92k3v.User> updateUserProfile({
    String? name,
    String? college,
    String? profileImage,
  }) => caller.callServerEndpoint<_iqb92k3v.User>(
    'user',
    'updateUserProfile',
    {
      'name': name,
      'college': college,
      'profileImage': profileImage,
    },
  );

  /// Revokes the caller's active session token.
  _ida.Future<bool> logoutUser() => caller.callServerEndpoint<bool>(
    'user',
    'logoutUser',
    {},
  );
}

/// Manages student driver vehicles with strict ownership checks.
/// {@category Endpoint}
class EndpointVehicle extends _isc.EndpointRef {
  EndpointVehicle(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'vehicle';

  /// Adds a vehicle owned by the authenticated student.
  _ida.Future<_ir5bss2g.Vehicle> addVehicle(
    String vehicleType,
    String vehicleModel,
    String registrationNumber,
    int totalSeats,
  ) => caller.callServerEndpoint<_ir5bss2g.Vehicle>(
    'vehicle',
    'addVehicle',
    {
      'vehicleType': vehicleType,
      'vehicleModel': vehicleModel,
      'registrationNumber': registrationNumber,
      'totalSeats': totalSeats,
    },
  );

  /// Lists all vehicles owned by the authenticated user.
  _ida.Future<List<_ir5bss2g.Vehicle>> getUserVehicles() =>
      caller.callServerEndpoint<List<_ir5bss2g.Vehicle>>(
        'vehicle',
        'getUserVehicles',
        {},
      );

  /// Updates an existing vehicle owned by the authenticated user.
  _ida.Future<_ir5bss2g.Vehicle> updateVehicle(
    int vehicleId, {
    String? vehicleType,
    String? vehicleModel,
    String? registrationNumber,
    int? totalSeats,
  }) => caller.callServerEndpoint<_ir5bss2g.Vehicle>(
    'vehicle',
    'updateVehicle',
    {
      'vehicleId': vehicleId,
      'vehicleType': vehicleType,
      'vehicleModel': vehicleModel,
      'registrationNumber': registrationNumber,
      'totalSeats': totalSeats,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i0y7cwju.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i0y7cwju.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Exposes health and database readiness diagnostics to Serverpod clients.
/// {@category Endpoint}
class EndpointHealth extends _isc.EndpointRef {
  EndpointHealth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'health';

  /// Returns the current backend and PostgreSQL health status.
  _ida.Future<_ijf6d1o1.BackendHealth> check() =>
      caller.callServerEndpoint<_ijf6d1o1.BackendHealth>(
        'health',
        'check',
        {},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointDemo demo = EndpointDemo(this);

  late final EndpointMatching matching = EndpointMatching(this);

  late final EndpointPassenger passenger = EndpointPassenger(this);

  late final EndpointRide ride = EndpointRide(this);

  late final EndpointRideMatch rideMatch = EndpointRideMatch(this);

  late final EndpointUser user = EndpointUser(this);

  late final EndpointVehicle vehicle = EndpointVehicle(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointHealth health = EndpointHealth(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'demo': demo,
    'matching': matching,
    'passenger': passenger,
    'ride': ride,
    'rideMatch': rideMatch,
    'user': user,
    'vehicle': vehicle,
    'greeting': greeting,
    'health': health,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}

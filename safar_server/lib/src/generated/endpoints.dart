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
import 'package:safar_server/src/generated/passenger_request_status.dart'
    as _ieuwtcbt;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/demo_endpoint.dart' as _irow5ity;
import '../endpoints/matching_endpoint.dart' as _ixatf4tg;
import '../endpoints/passenger_endpoint.dart' as _i5up2y0u;
import '../endpoints/ride_endpoint.dart' as _irslfrr6;
import '../endpoints/ride_match_endpoint.dart' as _i3wnq68h;
import '../endpoints/user_endpoint.dart' as _iymy5306;
import '../endpoints/vehicle_endpoint.dart' as _igb2xt3o;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../health/health_endpoint.dart' as _id9paj9q;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'demo': _irow5ity.DemoEndpoint()
        ..initialize(
          server,
          'demo',
          null,
        ),
      'matching': _ixatf4tg.MatchingEndpoint()
        ..initialize(
          server,
          'matching',
          null,
        ),
      'passenger': _i5up2y0u.PassengerEndpoint()
        ..initialize(
          server,
          'passenger',
          null,
        ),
      'ride': _irslfrr6.RideEndpoint()
        ..initialize(
          server,
          'ride',
          null,
        ),
      'rideMatch': _i3wnq68h.RideMatchEndpoint()
        ..initialize(
          server,
          'rideMatch',
          null,
        ),
      'user': _iymy5306.UserEndpoint()
        ..initialize(
          server,
          'user',
          null,
        ),
      'vehicle': _igb2xt3o.VehicleEndpoint()
        ..initialize(
          server,
          'vehicle',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'health': _id9paj9q.HealthEndpoint()
        ..initialize(
          server,
          'health',
          null,
        ),
    };
    connectors['demo'] = _is.EndpointConnector(
      name: 'demo',
      endpoint: endpoints['demo']!,
      methodConnectors: {
        'seedHyderabadRides': _is.MethodConnector(
          name: 'seedHyderabadRides',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['demo'] as _irow5ity.DemoEndpoint)
                  .seedHyderabadRides(session),
        ),
        'enterHyderabadDemoMode': _is.MethodConnector(
          name: 'enterHyderabadDemoMode',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['demo'] as _irow5ity.DemoEndpoint)
                  .enterHyderabadDemoMode(session),
        ),
      },
    );
    connectors['matching'] = _is.EndpointConnector(
      name: 'matching',
      endpoint: endpoints['matching']!,
      methodConnectors: {
        'findMatches': _is.MethodConnector(
          name: 'findMatches',
          params: {
            'passengerRequestId': _is.ParameterDescription(
              name: 'passengerRequestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['matching'] as _ixatf4tg.MatchingEndpoint)
                  .findMatches(
                    session,
                    params['passengerRequestId'],
                  ),
        ),
        'calculateCompatibility': _is.MethodConnector(
          name: 'calculateCompatibility',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'passengerRequestId': _is.ParameterDescription(
              name: 'passengerRequestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['matching'] as _ixatf4tg.MatchingEndpoint)
                  .calculateCompatibility(
                    session,
                    params['rideId'],
                    params['passengerRequestId'],
                  ),
        ),
        'optimizeSharedRoute': _is.MethodConnector(
          name: 'optimizeSharedRoute',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'passengerRequestIds': _is.ParameterDescription(
              name: 'passengerRequestIds',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['matching'] as _ixatf4tg.MatchingEndpoint)
                  .optimizeSharedRoute(
                    session,
                    params['rideId'],
                    params['passengerRequestIds'],
                  ),
        ),
        'planMultiPassengerRide': _is.MethodConnector(
          name: 'planMultiPassengerRide',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['matching'] as _ixatf4tg.MatchingEndpoint)
                  .planMultiPassengerRide(
                    session,
                    params['rideId'],
                  ),
        ),
      },
    );
    connectors['passenger'] = _is.EndpointConnector(
      name: 'passenger',
      endpoint: endpoints['passenger']!,
      methodConnectors: {
        'createPassengerRequest': _is.MethodConnector(
          name: 'createPassengerRequest',
          params: {
            'pickupLocation': _is.ParameterDescription(
              name: 'pickupLocation',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'destination': _is.ParameterDescription(
              name: 'destination',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'departureTime': _is.ParameterDescription(
              name: 'departureTime',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'flexibleMinutes': _is.ParameterDescription(
              name: 'flexibleMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'passengerCount': _is.ParameterDescription(
              name: 'passengerCount',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pickupLat': _is.ParameterDescription(
              name: 'pickupLat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'pickupLng': _is.ParameterDescription(
              name: 'pickupLng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'destinationLat': _is.ParameterDescription(
              name: 'destinationLat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'destinationLng': _is.ParameterDescription(
              name: 'destinationLng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['passenger'] as _i5up2y0u.PassengerEndpoint)
                  .createPassengerRequest(
                    session,
                    params['pickupLocation'],
                    params['destination'],
                    params['departureTime'],
                    params['flexibleMinutes'],
                    params['passengerCount'],
                    pickupLat: params['pickupLat'],
                    pickupLng: params['pickupLng'],
                    destinationLat: params['destinationLat'],
                    destinationLng: params['destinationLng'],
                  ),
        ),
        'getPassengerRequests': _is.MethodConnector(
          name: 'getPassengerRequests',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_ieuwtcbt.PassengerRequestStatus?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['passenger'] as _i5up2y0u.PassengerEndpoint)
                  .getPassengerRequests(
                    session,
                    status: params['status'],
                  ),
        ),
        'cancelPassengerRequest': _is.MethodConnector(
          name: 'cancelPassengerRequest',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['passenger'] as _i5up2y0u.PassengerEndpoint)
                  .cancelPassengerRequest(
                    session,
                    params['requestId'],
                  ),
        ),
        'getMyPassengerJourneys': _is.MethodConnector(
          name: 'getMyPassengerJourneys',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['passenger'] as _i5up2y0u.PassengerEndpoint)
                  .getMyPassengerJourneys(session),
        ),
      },
    );
    connectors['ride'] = _is.EndpointConnector(
      name: 'ride',
      endpoint: endpoints['ride']!,
      methodConnectors: {
        'createRide': _is.MethodConnector(
          name: 'createRide',
          params: {
            'vehicleId': _is.ParameterDescription(
              name: 'vehicleId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pickupLocation': _is.ParameterDescription(
              name: 'pickupLocation',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'destination': _is.ParameterDescription(
              name: 'destination',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'departureTime': _is.ParameterDescription(
              name: 'departureTime',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'flexibleMinutes': _is.ParameterDescription(
              name: 'flexibleMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'availableSeats': _is.ParameterDescription(
              name: 'availableSeats',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'maximumDetourKm': _is.ParameterDescription(
              name: 'maximumDetourKm',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'pickupLat': _is.ParameterDescription(
              name: 'pickupLat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'pickupLng': _is.ParameterDescription(
              name: 'pickupLng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'destinationLat': _is.ParameterDescription(
              name: 'destinationLat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'destinationLng': _is.ParameterDescription(
              name: 'destinationLng',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).createRide(
                    session,
                    params['vehicleId'],
                    params['pickupLocation'],
                    params['destination'],
                    params['departureTime'],
                    params['flexibleMinutes'],
                    params['availableSeats'],
                    params['maximumDetourKm'],
                    pickupLat: params['pickupLat'],
                    pickupLng: params['pickupLng'],
                    destinationLat: params['destinationLat'],
                    destinationLng: params['destinationLng'],
                  ),
        ),
        'getAvailableRides': _is.MethodConnector(
          name: 'getAvailableRides',
          params: {
            'pickupFilter': _is.ParameterDescription(
              name: 'pickupFilter',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'destinationFilter': _is.ParameterDescription(
              name: 'destinationFilter',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'minSeats': _is.ParameterDescription(
              name: 'minSeats',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .getAvailableRides(
                    session,
                    pickupFilter: params['pickupFilter'],
                    destinationFilter: params['destinationFilter'],
                    minSeats: params['minSeats'],
                  ),
        ),
        'getRideDetails': _is.MethodConnector(
          name: 'getRideDetails',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).getRideDetails(
                    session,
                    params['rideId'],
                  ),
        ),
        'updateRide': _is.MethodConnector(
          name: 'updateRide',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pickupLocation': _is.ParameterDescription(
              name: 'pickupLocation',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'destination': _is.ParameterDescription(
              name: 'destination',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'departureTime': _is.ParameterDescription(
              name: 'departureTime',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'flexibleMinutes': _is.ParameterDescription(
              name: 'flexibleMinutes',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'availableSeats': _is.ParameterDescription(
              name: 'availableSeats',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'maximumDetourKm': _is.ParameterDescription(
              name: 'maximumDetourKm',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).updateRide(
                    session,
                    params['rideId'],
                    pickupLocation: params['pickupLocation'],
                    destination: params['destination'],
                    departureTime: params['departureTime'],
                    flexibleMinutes: params['flexibleMinutes'],
                    availableSeats: params['availableSeats'],
                    maximumDetourKm: params['maximumDetourKm'],
                  ),
        ),
        'cancelRide': _is.MethodConnector(
          name: 'cancelRide',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).cancelRide(
                    session,
                    params['rideId'],
                  ),
        ),
        'completeRide': _is.MethodConnector(
          name: 'completeRide',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).completeRide(
                    session,
                    params['rideId'],
                  ),
        ),
        'getAvailableRideCards': _is.MethodConnector(
          name: 'getAvailableRideCards',
          params: {
            'pickupFilter': _is.ParameterDescription(
              name: 'pickupFilter',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'destinationFilter': _is.ParameterDescription(
              name: 'destinationFilter',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'minSeats': _is.ParameterDescription(
              name: 'minSeats',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .getAvailableRideCards(
                    session,
                    pickupFilter: params['pickupFilter'],
                    destinationFilter: params['destinationFilter'],
                    minSeats: params['minSeats'],
                  ),
        ),
        'getMyDriverRides': _is.MethodConnector(
          name: 'getMyDriverRides',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .getMyDriverRides(session),
        ),
      },
    );
    connectors['rideMatch'] = _is.EndpointConnector(
      name: 'rideMatch',
      endpoint: endpoints['rideMatch']!,
      methodConnectors: {
        'requestToJoin': _is.MethodConnector(
          name: 'requestToJoin',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'passengerRequestId': _is.ParameterDescription(
              name: 'passengerRequestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rideMatch'] as _i3wnq68h.RideMatchEndpoint)
                  .requestToJoin(
                    session,
                    params['rideId'],
                    params['passengerRequestId'],
                  ),
        ),
        'acceptRequest': _is.MethodConnector(
          name: 'acceptRequest',
          params: {
            'matchId': _is.ParameterDescription(
              name: 'matchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rideMatch'] as _i3wnq68h.RideMatchEndpoint)
                  .acceptRequest(
                    session,
                    params['matchId'],
                  ),
        ),
        'rejectRequest': _is.MethodConnector(
          name: 'rejectRequest',
          params: {
            'matchId': _is.ParameterDescription(
              name: 'matchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rideMatch'] as _i3wnq68h.RideMatchEndpoint)
                  .rejectRequest(
                    session,
                    params['matchId'],
                  ),
        ),
        'getMatchDetails': _is.MethodConnector(
          name: 'getMatchDetails',
          params: {
            'matchId': _is.ParameterDescription(
              name: 'matchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rideMatch'] as _i3wnq68h.RideMatchEndpoint)
                  .getMatchDetails(
                    session,
                    params['matchId'],
                  ),
        ),
        'getConfirmedPassengers': _is.MethodConnector(
          name: 'getConfirmedPassengers',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rideMatch'] as _i3wnq68h.RideMatchEndpoint)
                  .getConfirmedPassengers(
                    session,
                    params['rideId'],
                  ),
        ),
        'cancelJoinRequest': _is.MethodConnector(
          name: 'cancelJoinRequest',
          params: {
            'matchId': _is.ParameterDescription(
              name: 'matchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rideMatch'] as _i3wnq68h.RideMatchEndpoint)
                  .cancelJoinRequest(
                    session,
                    params['matchId'],
                  ),
        ),
      },
    );
    connectors['user'] = _is.EndpointConnector(
      name: 'user',
      endpoint: endpoints['user']!,
      methodConnectors: {
        'registerUser': _is.MethodConnector(
          name: 'registerUser',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'college': _is.ParameterDescription(
              name: 'college',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'profileImage': _is.ParameterDescription(
              name: 'profileImage',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['user'] as _iymy5306.UserEndpoint).registerUser(
                    session,
                    params['name'],
                    params['email'],
                    params['college'],
                    params['password'],
                    profileImage: params['profileImage'],
                  ),
        ),
        'loginUser': _is.MethodConnector(
          name: 'loginUser',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['user'] as _iymy5306.UserEndpoint).loginUser(
                    session,
                    params['email'],
                    params['password'],
                  ),
        ),
        'getUserProfile': _is.MethodConnector(
          name: 'getUserProfile',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['user'] as _iymy5306.UserEndpoint).getUserProfile(
                    session,
                    userId: params['userId'],
                  ),
        ),
        'updateUserProfile': _is.MethodConnector(
          name: 'updateUserProfile',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'college': _is.ParameterDescription(
              name: 'college',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'profileImage': _is.ParameterDescription(
              name: 'profileImage',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['user'] as _iymy5306.UserEndpoint)
                  .updateUserProfile(
                    session,
                    name: params['name'],
                    college: params['college'],
                    profileImage: params['profileImage'],
                  ),
        ),
        'logoutUser': _is.MethodConnector(
          name: 'logoutUser',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['user'] as _iymy5306.UserEndpoint)
                  .logoutUser(session),
        ),
      },
    );
    connectors['vehicle'] = _is.EndpointConnector(
      name: 'vehicle',
      endpoint: endpoints['vehicle']!,
      methodConnectors: {
        'addVehicle': _is.MethodConnector(
          name: 'addVehicle',
          params: {
            'vehicleType': _is.ParameterDescription(
              name: 'vehicleType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'vehicleModel': _is.ParameterDescription(
              name: 'vehicleModel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'registrationNumber': _is.ParameterDescription(
              name: 'registrationNumber',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'totalSeats': _is.ParameterDescription(
              name: 'totalSeats',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vehicle'] as _igb2xt3o.VehicleEndpoint)
                  .addVehicle(
                    session,
                    params['vehicleType'],
                    params['vehicleModel'],
                    params['registrationNumber'],
                    params['totalSeats'],
                  ),
        ),
        'getUserVehicles': _is.MethodConnector(
          name: 'getUserVehicles',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vehicle'] as _igb2xt3o.VehicleEndpoint)
                  .getUserVehicles(session),
        ),
        'updateVehicle': _is.MethodConnector(
          name: 'updateVehicle',
          params: {
            'vehicleId': _is.ParameterDescription(
              name: 'vehicleId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'vehicleType': _is.ParameterDescription(
              name: 'vehicleType',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'vehicleModel': _is.ParameterDescription(
              name: 'vehicleModel',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'registrationNumber': _is.ParameterDescription(
              name: 'registrationNumber',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'totalSeats': _is.ParameterDescription(
              name: 'totalSeats',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vehicle'] as _igb2xt3o.VehicleEndpoint)
                  .updateVehicle(
                    session,
                    params['vehicleId'],
                    vehicleType: params['vehicleType'],
                    vehicleModel: params['vehicleModel'],
                    registrationNumber: params['registrationNumber'],
                    totalSeats: params['totalSeats'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['health'] = _is.EndpointConnector(
      name: 'health',
      endpoint: endpoints['health']!,
      methodConnectors: {
        'check': _is.MethodConnector(
          name: 'check',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['health'] as _id9paj9q.HealthEndpoint)
                  .check(session),
        ),
      },
    );
  }
}

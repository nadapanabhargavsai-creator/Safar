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
import 'package:safar_client/src/protocol/protocol.dart' as _inckh3k2;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'passenger_request.dart' as _iydfy83x;
import 'ride.dart' as _igk99k6l;
import 'ride_match.dart' as _ije9ax5x;
import 'ride_stop.dart' as _iuewqipb;
import 'user.dart' as _iv73i78m;
import 'vehicle.dart' as _imszitsy;

/// Passenger-scoped journey view containing only the passenger's own request, match, and ride details.
abstract class PassengerJourneyView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PassengerJourneyView._({
    required this.passengerRequest,
    this.match,
    this.ride,
    this.driver,
    this.vehicle,
    required this.stops,
  });

  factory PassengerJourneyView({
    required _iydfy83x.PassengerRequest passengerRequest,
    _ije9ax5x.RideMatch? match,
    _igk99k6l.Ride? ride,
    _iv73i78m.User? driver,
    _imszitsy.Vehicle? vehicle,
    required List<_iuewqipb.RideStop> stops,
  }) = _PassengerJourneyViewImpl;

  factory PassengerJourneyView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PassengerJourneyView(
      passengerRequest: _inckh3k2.Protocol()
          .deserialize<_iydfy83x.PassengerRequest>(
            jsonSerialization['passengerRequest'],
          ),
      match: jsonSerialization['match'] == null
          ? null
          : _inckh3k2.Protocol().deserialize<_ije9ax5x.RideMatch>(
              jsonSerialization['match'],
            ),
      ride: jsonSerialization['ride'] == null
          ? null
          : _inckh3k2.Protocol().deserialize<_igk99k6l.Ride>(
              jsonSerialization['ride'],
            ),
      driver: jsonSerialization['driver'] == null
          ? null
          : _inckh3k2.Protocol().deserialize<_iv73i78m.User>(
              jsonSerialization['driver'],
            ),
      vehicle: jsonSerialization['vehicle'] == null
          ? null
          : _inckh3k2.Protocol().deserialize<_imszitsy.Vehicle>(
              jsonSerialization['vehicle'],
            ),
      stops: _inckh3k2.Protocol().deserialize<List<_iuewqipb.RideStop>>(
        jsonSerialization['stops'],
      ),
    );
  }

  _iydfy83x.PassengerRequest passengerRequest;

  _ije9ax5x.RideMatch? match;

  _igk99k6l.Ride? ride;

  _iv73i78m.User? driver;

  _imszitsy.Vehicle? vehicle;

  List<_iuewqipb.RideStop> stops;

  /// Returns a shallow copy of this [PassengerJourneyView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PassengerJourneyView copyWith({
    _iydfy83x.PassengerRequest? passengerRequest,
    _ije9ax5x.RideMatch? match = const _UndefinedPassengerJourneyView$match(),
    _igk99k6l.Ride? ride = const _UndefinedPassengerJourneyView$ride(),
    _iv73i78m.User? driver = const _UndefinedPassengerJourneyView$driver(),
    _imszitsy.Vehicle? vehicle = const _UndefinedPassengerJourneyView$vehicle(),
    List<_iuewqipb.RideStop>? stops,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PassengerJourneyView',
      'passengerRequest': passengerRequest.toJson(),
      if (match != null) 'match': match?.toJson(),
      if (ride != null) 'ride': ride?.toJson(),
      if (driver != null) 'driver': driver?.toJson(),
      if (vehicle != null) 'vehicle': vehicle?.toJson(),
      'stops': stops.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PassengerJourneyView',
      'passengerRequest': passengerRequest.toJsonForProtocol(),
      if (match != null) 'match': match?.toJsonForProtocol(),
      if (ride != null) 'ride': ride?.toJsonForProtocol(),
      if (driver != null) 'driver': driver?.toJsonForProtocol(),
      if (vehicle != null) 'vehicle': vehicle?.toJsonForProtocol(),
      'stops': stops.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedPassengerJourneyView$match extends _isc.UndefinedSentinel
    implements _ije9ax5x.RideMatch {
  const _UndefinedPassengerJourneyView$match();
}

class _UndefinedPassengerJourneyView$ride extends _isc.UndefinedSentinel
    implements _igk99k6l.Ride {
  const _UndefinedPassengerJourneyView$ride();
}

class _UndefinedPassengerJourneyView$driver extends _isc.UndefinedSentinel
    implements _iv73i78m.User {
  const _UndefinedPassengerJourneyView$driver();
}

class _UndefinedPassengerJourneyView$vehicle extends _isc.UndefinedSentinel
    implements _imszitsy.Vehicle {
  const _UndefinedPassengerJourneyView$vehicle();
}

class _PassengerJourneyViewImpl extends PassengerJourneyView {
  _PassengerJourneyViewImpl({
    required _iydfy83x.PassengerRequest passengerRequest,
    _ije9ax5x.RideMatch? match,
    _igk99k6l.Ride? ride,
    _iv73i78m.User? driver,
    _imszitsy.Vehicle? vehicle,
    required List<_iuewqipb.RideStop> stops,
  }) : super._(
         passengerRequest: passengerRequest,
         match: match,
         ride: ride,
         driver: driver,
         vehicle: vehicle,
         stops: stops,
       );

  /// Returns a shallow copy of this [PassengerJourneyView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PassengerJourneyView copyWith({
    _iydfy83x.PassengerRequest? passengerRequest,
    _ije9ax5x.RideMatch? match = const _UndefinedPassengerJourneyView$match(),
    _igk99k6l.Ride? ride = const _UndefinedPassengerJourneyView$ride(),
    _iv73i78m.User? driver = const _UndefinedPassengerJourneyView$driver(),
    _imszitsy.Vehicle? vehicle = const _UndefinedPassengerJourneyView$vehicle(),
    List<_iuewqipb.RideStop>? stops,
  }) {
    return PassengerJourneyView(
      passengerRequest: passengerRequest ?? this.passengerRequest.copyWith(),
      match: match is _isc.UndefinedSentinel ? this.match?.copyWith() : match,
      ride: ride is _isc.UndefinedSentinel ? this.ride?.copyWith() : ride,
      driver: driver is _isc.UndefinedSentinel
          ? this.driver?.copyWith()
          : driver,
      vehicle: vehicle is _isc.UndefinedSentinel
          ? this.vehicle?.copyWith()
          : vehicle,
      stops: stops ?? this.stops.map((e0) => e0.copyWith()).toList(),
    );
  }
}

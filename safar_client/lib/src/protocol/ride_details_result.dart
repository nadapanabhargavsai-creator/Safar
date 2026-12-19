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
import 'ride.dart' as _igk99k6l;
import 'ride_stop.dart' as _iuewqipb;
import 'user.dart' as _iv73i78m;
import 'vehicle.dart' as _imszitsy;

/// Detailed ride view including driver, vehicle, ordered stops, and confirmed passengers.
abstract class RideDetailsResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideDetailsResult._({
    required this.ride,
    required this.driver,
    required this.vehicle,
    required this.stops,
    required this.confirmedPassengers,
  });

  factory RideDetailsResult({
    required _igk99k6l.Ride ride,
    required _iv73i78m.User driver,
    required _imszitsy.Vehicle vehicle,
    required List<_iuewqipb.RideStop> stops,
    required List<_iv73i78m.User> confirmedPassengers,
  }) = _RideDetailsResultImpl;

  factory RideDetailsResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideDetailsResult(
      ride: _inckh3k2.Protocol().deserialize<_igk99k6l.Ride>(
        jsonSerialization['ride'],
      ),
      driver: _inckh3k2.Protocol().deserialize<_iv73i78m.User>(
        jsonSerialization['driver'],
      ),
      vehicle: _inckh3k2.Protocol().deserialize<_imszitsy.Vehicle>(
        jsonSerialization['vehicle'],
      ),
      stops: _inckh3k2.Protocol().deserialize<List<_iuewqipb.RideStop>>(
        jsonSerialization['stops'],
      ),
      confirmedPassengers: _inckh3k2.Protocol()
          .deserialize<List<_iv73i78m.User>>(
            jsonSerialization['confirmedPassengers'],
          ),
    );
  }

  _igk99k6l.Ride ride;

  _iv73i78m.User driver;

  _imszitsy.Vehicle vehicle;

  List<_iuewqipb.RideStop> stops;

  List<_iv73i78m.User> confirmedPassengers;

  /// Returns a shallow copy of this [RideDetailsResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideDetailsResult copyWith({
    _igk99k6l.Ride? ride,
    _iv73i78m.User? driver,
    _imszitsy.Vehicle? vehicle,
    List<_iuewqipb.RideStop>? stops,
    List<_iv73i78m.User>? confirmedPassengers,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideDetailsResult',
      'ride': ride.toJson(),
      'driver': driver.toJson(),
      'vehicle': vehicle.toJson(),
      'stops': stops.toJson(valueToJson: (v) => v.toJson()),
      'confirmedPassengers': confirmedPassengers.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideDetailsResult',
      'ride': ride.toJsonForProtocol(),
      'driver': driver.toJsonForProtocol(),
      'vehicle': vehicle.toJsonForProtocol(),
      'stops': stops.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'confirmedPassengers': confirmedPassengers.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RideDetailsResultImpl extends RideDetailsResult {
  _RideDetailsResultImpl({
    required _igk99k6l.Ride ride,
    required _iv73i78m.User driver,
    required _imszitsy.Vehicle vehicle,
    required List<_iuewqipb.RideStop> stops,
    required List<_iv73i78m.User> confirmedPassengers,
  }) : super._(
         ride: ride,
         driver: driver,
         vehicle: vehicle,
         stops: stops,
         confirmedPassengers: confirmedPassengers,
       );

  /// Returns a shallow copy of this [RideDetailsResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideDetailsResult copyWith({
    _igk99k6l.Ride? ride,
    _iv73i78m.User? driver,
    _imszitsy.Vehicle? vehicle,
    List<_iuewqipb.RideStop>? stops,
    List<_iv73i78m.User>? confirmedPassengers,
  }) {
    return RideDetailsResult(
      ride: ride ?? this.ride.copyWith(),
      driver: driver ?? this.driver.copyWith(),
      vehicle: vehicle ?? this.vehicle.copyWith(),
      stops: stops ?? this.stops.map((e0) => e0.copyWith()).toList(),
      confirmedPassengers:
          confirmedPassengers ??
          this.confirmedPassengers.map((e0) => e0.copyWith()).toList(),
    );
  }
}

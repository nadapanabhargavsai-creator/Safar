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
import 'compatibility_breakdown.dart' as _i8p0gino;
import 'ride.dart' as _igk99k6l;
import 'route_optimization_result.dart' as _imku3n99;
import 'user.dart' as _iv73i78m;
import 'vehicle.dart' as _imszitsy;

/// Ranked compatible ride candidate returned by MatchingEndpoint.
abstract class MatchCandidate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MatchCandidate._({
    required this.ride,
    required this.driver,
    required this.vehicle,
    required this.compatibility,
    required this.optimizedRoute,
  });

  factory MatchCandidate({
    required _igk99k6l.Ride ride,
    required _iv73i78m.User driver,
    required _imszitsy.Vehicle vehicle,
    required _i8p0gino.CompatibilityBreakdown compatibility,
    required _imku3n99.RouteOptimizationResult optimizedRoute,
  }) = _MatchCandidateImpl;

  factory MatchCandidate.fromJson(Map<String, dynamic> jsonSerialization) {
    return MatchCandidate(
      ride: _inckh3k2.Protocol().deserialize<_igk99k6l.Ride>(
        jsonSerialization['ride'],
      ),
      driver: _inckh3k2.Protocol().deserialize<_iv73i78m.User>(
        jsonSerialization['driver'],
      ),
      vehicle: _inckh3k2.Protocol().deserialize<_imszitsy.Vehicle>(
        jsonSerialization['vehicle'],
      ),
      compatibility: _inckh3k2.Protocol()
          .deserialize<_i8p0gino.CompatibilityBreakdown>(
            jsonSerialization['compatibility'],
          ),
      optimizedRoute: _inckh3k2.Protocol()
          .deserialize<_imku3n99.RouteOptimizationResult>(
            jsonSerialization['optimizedRoute'],
          ),
    );
  }

  _igk99k6l.Ride ride;

  _iv73i78m.User driver;

  _imszitsy.Vehicle vehicle;

  _i8p0gino.CompatibilityBreakdown compatibility;

  _imku3n99.RouteOptimizationResult optimizedRoute;

  /// Returns a shallow copy of this [MatchCandidate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MatchCandidate copyWith({
    _igk99k6l.Ride? ride,
    _iv73i78m.User? driver,
    _imszitsy.Vehicle? vehicle,
    _i8p0gino.CompatibilityBreakdown? compatibility,
    _imku3n99.RouteOptimizationResult? optimizedRoute,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MatchCandidate',
      'ride': ride.toJson(),
      'driver': driver.toJson(),
      'vehicle': vehicle.toJson(),
      'compatibility': compatibility.toJson(),
      'optimizedRoute': optimizedRoute.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MatchCandidate',
      'ride': ride.toJsonForProtocol(),
      'driver': driver.toJsonForProtocol(),
      'vehicle': vehicle.toJsonForProtocol(),
      'compatibility': compatibility.toJsonForProtocol(),
      'optimizedRoute': optimizedRoute.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MatchCandidateImpl extends MatchCandidate {
  _MatchCandidateImpl({
    required _igk99k6l.Ride ride,
    required _iv73i78m.User driver,
    required _imszitsy.Vehicle vehicle,
    required _i8p0gino.CompatibilityBreakdown compatibility,
    required _imku3n99.RouteOptimizationResult optimizedRoute,
  }) : super._(
         ride: ride,
         driver: driver,
         vehicle: vehicle,
         compatibility: compatibility,
         optimizedRoute: optimizedRoute,
       );

  /// Returns a shallow copy of this [MatchCandidate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MatchCandidate copyWith({
    _igk99k6l.Ride? ride,
    _iv73i78m.User? driver,
    _imszitsy.Vehicle? vehicle,
    _i8p0gino.CompatibilityBreakdown? compatibility,
    _imku3n99.RouteOptimizationResult? optimizedRoute,
  }) {
    return MatchCandidate(
      ride: ride ?? this.ride.copyWith(),
      driver: driver ?? this.driver.copyWith(),
      vehicle: vehicle ?? this.vehicle.copyWith(),
      compatibility: compatibility ?? this.compatibility.copyWith(),
      optimizedRoute: optimizedRoute ?? this.optimizedRoute.copyWith(),
    );
  }
}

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
import 'ride_match_status.dart' as _ir8plw6e;

/// Match and join request linking a ride with passenger(s) and optimized route metrics.
abstract class RideMatch
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideMatch._({
    this.id,
    required this.rideId,
    this.passengerRequestId,
    required this.passengerIds,
    required this.optimizedStops,
    required this.estimatedDistance,
    required this.estimatedDuration,
    required this.estimatedCost,
    required this.compatibilityScore,
    required this.status,
    required this.createdAt,
  });

  factory RideMatch({
    int? id,
    required int rideId,
    int? passengerRequestId,
    required List<int> passengerIds,
    required List<String> optimizedStops,
    required double estimatedDistance,
    required int estimatedDuration,
    required double estimatedCost,
    required double compatibilityScore,
    required _ir8plw6e.RideMatchStatus status,
    required DateTime createdAt,
  }) = _RideMatchImpl;

  factory RideMatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideMatch(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      passengerRequestId: jsonSerialization['passengerRequestId'] as int?,
      passengerIds: _inckh3k2.Protocol().deserialize<List<int>>(
        jsonSerialization['passengerIds'],
      ),
      optimizedStops: _inckh3k2.Protocol().deserialize<List<String>>(
        jsonSerialization['optimizedStops'],
      ),
      estimatedDistance: (jsonSerialization['estimatedDistance'] as num)
          .toDouble(),
      estimatedDuration: jsonSerialization['estimatedDuration'] as int,
      estimatedCost: (jsonSerialization['estimatedCost'] as num).toDouble(),
      compatibilityScore: (jsonSerialization['compatibilityScore'] as num)
          .toDouble(),
      status: _ir8plw6e.RideMatchStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rideId;

  int? passengerRequestId;

  List<int> passengerIds;

  List<String> optimizedStops;

  double estimatedDistance;

  int estimatedDuration;

  double estimatedCost;

  double compatibilityScore;

  _ir8plw6e.RideMatchStatus status;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideMatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideMatch copyWith({
    int? id,
    int? rideId,
    int? passengerRequestId,
    List<int>? passengerIds,
    List<String>? optimizedStops,
    double? estimatedDistance,
    int? estimatedDuration,
    double? estimatedCost,
    double? compatibilityScore,
    _ir8plw6e.RideMatchStatus? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideMatch',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (passengerRequestId != null) 'passengerRequestId': passengerRequestId,
      'passengerIds': passengerIds.toJson(),
      'optimizedStops': optimizedStops.toJson(),
      'estimatedDistance': estimatedDistance,
      'estimatedDuration': estimatedDuration,
      'estimatedCost': estimatedCost,
      'compatibilityScore': compatibilityScore,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideMatch',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (passengerRequestId != null) 'passengerRequestId': passengerRequestId,
      'passengerIds': passengerIds.toJson(),
      'optimizedStops': optimizedStops.toJson(),
      'estimatedDistance': estimatedDistance,
      'estimatedDuration': estimatedDuration,
      'estimatedCost': estimatedCost,
      'compatibilityScore': compatibilityScore,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideMatchImpl extends RideMatch {
  _RideMatchImpl({
    int? id,
    required int rideId,
    int? passengerRequestId,
    required List<int> passengerIds,
    required List<String> optimizedStops,
    required double estimatedDistance,
    required int estimatedDuration,
    required double estimatedCost,
    required double compatibilityScore,
    required _ir8plw6e.RideMatchStatus status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         rideId: rideId,
         passengerRequestId: passengerRequestId,
         passengerIds: passengerIds,
         optimizedStops: optimizedStops,
         estimatedDistance: estimatedDistance,
         estimatedDuration: estimatedDuration,
         estimatedCost: estimatedCost,
         compatibilityScore: compatibilityScore,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideMatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideMatch copyWith({
    Object? id = _Undefined,
    int? rideId,
    Object? passengerRequestId = _Undefined,
    List<int>? passengerIds,
    List<String>? optimizedStops,
    double? estimatedDistance,
    int? estimatedDuration,
    double? estimatedCost,
    double? compatibilityScore,
    _ir8plw6e.RideMatchStatus? status,
    DateTime? createdAt,
  }) {
    return RideMatch(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      passengerRequestId: passengerRequestId is int?
          ? passengerRequestId
          : this.passengerRequestId,
      passengerIds: passengerIds ?? this.passengerIds.map((e0) => e0).toList(),
      optimizedStops:
          optimizedStops ?? this.optimizedStops.map((e0) => e0).toList(),
      estimatedDistance: estimatedDistance ?? this.estimatedDistance,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      compatibilityScore: compatibilityScore ?? this.compatibilityScore,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

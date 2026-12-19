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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'stop_type.dart' as _imm3t8y2;

/// Ordered pickup/dropoff stop along a shared ride.
abstract class RideStop
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideStop._({
    this.id,
    required this.rideId,
    this.passengerId,
    required this.location,
    required this.stopType,
    required this.stopSequence,
  });

  factory RideStop({
    int? id,
    required int rideId,
    int? passengerId,
    required String location,
    required _imm3t8y2.StopType stopType,
    required int stopSequence,
  }) = _RideStopImpl;

  factory RideStop.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideStop(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      passengerId: jsonSerialization['passengerId'] as int?,
      location: jsonSerialization['location'] as String,
      stopType: _imm3t8y2.StopType.fromJson(
        (jsonSerialization['stopType'] as String),
      ),
      stopSequence: jsonSerialization['stopSequence'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rideId;

  int? passengerId;

  String location;

  _imm3t8y2.StopType stopType;

  int stopSequence;

  /// Returns a shallow copy of this [RideStop]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideStop copyWith({
    int? id,
    int? rideId,
    int? passengerId,
    String? location,
    _imm3t8y2.StopType? stopType,
    int? stopSequence,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideStop',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (passengerId != null) 'passengerId': passengerId,
      'location': location,
      'stopType': stopType.toJson(),
      'stopSequence': stopSequence,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideStop',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (passengerId != null) 'passengerId': passengerId,
      'location': location,
      'stopType': stopType.toJson(),
      'stopSequence': stopSequence,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideStopImpl extends RideStop {
  _RideStopImpl({
    int? id,
    required int rideId,
    int? passengerId,
    required String location,
    required _imm3t8y2.StopType stopType,
    required int stopSequence,
  }) : super._(
         id: id,
         rideId: rideId,
         passengerId: passengerId,
         location: location,
         stopType: stopType,
         stopSequence: stopSequence,
       );

  /// Returns a shallow copy of this [RideStop]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideStop copyWith({
    Object? id = _Undefined,
    int? rideId,
    Object? passengerId = _Undefined,
    String? location,
    _imm3t8y2.StopType? stopType,
    int? stopSequence,
  }) {
    return RideStop(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      passengerId: passengerId is int? ? passengerId : this.passengerId,
      location: location ?? this.location,
      stopType: stopType ?? this.stopType,
      stopSequence: stopSequence ?? this.stopSequence,
    );
  }
}

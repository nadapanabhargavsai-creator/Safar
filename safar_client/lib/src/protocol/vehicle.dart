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

/// Vehicle owned by a student driver.
abstract class Vehicle
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Vehicle._({
    this.id,
    required this.ownerId,
    required this.vehicleType,
    required this.vehicleModel,
    required this.registrationNumber,
    required this.totalSeats,
    required this.createdAt,
  });

  factory Vehicle({
    int? id,
    required int ownerId,
    required String vehicleType,
    required String vehicleModel,
    required String registrationNumber,
    required int totalSeats,
    required DateTime createdAt,
  }) = _VehicleImpl;

  factory Vehicle.fromJson(Map<String, dynamic> jsonSerialization) {
    return Vehicle(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as int,
      vehicleType: jsonSerialization['vehicleType'] as String,
      vehicleModel: jsonSerialization['vehicleModel'] as String,
      registrationNumber: jsonSerialization['registrationNumber'] as String,
      totalSeats: jsonSerialization['totalSeats'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int ownerId;

  String vehicleType;

  String vehicleModel;

  String registrationNumber;

  int totalSeats;

  DateTime createdAt;

  /// Returns a shallow copy of this [Vehicle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Vehicle copyWith({
    int? id,
    int? ownerId,
    String? vehicleType,
    String? vehicleModel,
    String? registrationNumber,
    int? totalSeats,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Vehicle',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'vehicleType': vehicleType,
      'vehicleModel': vehicleModel,
      'registrationNumber': registrationNumber,
      'totalSeats': totalSeats,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Vehicle',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'vehicleType': vehicleType,
      'vehicleModel': vehicleModel,
      'registrationNumber': registrationNumber,
      'totalSeats': totalSeats,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VehicleImpl extends Vehicle {
  _VehicleImpl({
    int? id,
    required int ownerId,
    required String vehicleType,
    required String vehicleModel,
    required String registrationNumber,
    required int totalSeats,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         vehicleType: vehicleType,
         vehicleModel: vehicleModel,
         registrationNumber: registrationNumber,
         totalSeats: totalSeats,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Vehicle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Vehicle copyWith({
    Object? id = _Undefined,
    int? ownerId,
    String? vehicleType,
    String? vehicleModel,
    String? registrationNumber,
    int? totalSeats,
    DateTime? createdAt,
  }) {
    return Vehicle(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      vehicleType: vehicleType ?? this.vehicleType,
      vehicleModel: vehicleModel ?? this.vehicleModel,
      registrationNumber: registrationNumber ?? this.registrationNumber,
      totalSeats: totalSeats ?? this.totalSeats,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

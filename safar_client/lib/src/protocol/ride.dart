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
import 'ride_status.dart' as _i68drtv8;

/// Driver ride offer stored in PostgreSQL.
abstract class Ride
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Ride._({
    this.id,
    required this.driverId,
    required this.vehicleId,
    required this.pickupLocation,
    required this.destination,
    this.pickupLat,
    this.pickupLng,
    this.destinationLat,
    this.destinationLng,
    required this.departureTime,
    required this.flexibleMinutes,
    required this.availableSeats,
    required this.maximumDetourKm,
    required this.status,
    required this.createdAt,
  });

  factory Ride({
    int? id,
    required int driverId,
    required int vehicleId,
    required String pickupLocation,
    required String destination,
    double? pickupLat,
    double? pickupLng,
    double? destinationLat,
    double? destinationLng,
    required DateTime departureTime,
    required int flexibleMinutes,
    required int availableSeats,
    required double maximumDetourKm,
    required _i68drtv8.RideStatus status,
    required DateTime createdAt,
  }) = _RideImpl;

  factory Ride.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ride(
      id: jsonSerialization['id'] as int?,
      driverId: jsonSerialization['driverId'] as int,
      vehicleId: jsonSerialization['vehicleId'] as int,
      pickupLocation: jsonSerialization['pickupLocation'] as String,
      destination: jsonSerialization['destination'] as String,
      pickupLat: (jsonSerialization['pickupLat'] as num?)?.toDouble(),
      pickupLng: (jsonSerialization['pickupLng'] as num?)?.toDouble(),
      destinationLat: (jsonSerialization['destinationLat'] as num?)?.toDouble(),
      destinationLng: (jsonSerialization['destinationLng'] as num?)?.toDouble(),
      departureTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureTime'],
      ),
      flexibleMinutes: jsonSerialization['flexibleMinutes'] as int,
      availableSeats: jsonSerialization['availableSeats'] as int,
      maximumDetourKm: (jsonSerialization['maximumDetourKm'] as num).toDouble(),
      status: _i68drtv8.RideStatus.fromJson(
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

  int driverId;

  int vehicleId;

  String pickupLocation;

  String destination;

  double? pickupLat;

  double? pickupLng;

  double? destinationLat;

  double? destinationLng;

  DateTime departureTime;

  int flexibleMinutes;

  int availableSeats;

  double maximumDetourKm;

  _i68drtv8.RideStatus status;

  DateTime createdAt;

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Ride copyWith({
    int? id,
    int? driverId,
    int? vehicleId,
    String? pickupLocation,
    String? destination,
    double? pickupLat,
    double? pickupLng,
    double? destinationLat,
    double? destinationLng,
    DateTime? departureTime,
    int? flexibleMinutes,
    int? availableSeats,
    double? maximumDetourKm,
    _i68drtv8.RideStatus? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ride',
      if (id != null) 'id': id,
      'driverId': driverId,
      'vehicleId': vehicleId,
      'pickupLocation': pickupLocation,
      'destination': destination,
      if (pickupLat != null) 'pickupLat': pickupLat,
      if (pickupLng != null) 'pickupLng': pickupLng,
      if (destinationLat != null) 'destinationLat': destinationLat,
      if (destinationLng != null) 'destinationLng': destinationLng,
      'departureTime': departureTime.toJson(),
      'flexibleMinutes': flexibleMinutes,
      'availableSeats': availableSeats,
      'maximumDetourKm': maximumDetourKm,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Ride',
      if (id != null) 'id': id,
      'driverId': driverId,
      'vehicleId': vehicleId,
      'pickupLocation': pickupLocation,
      'destination': destination,
      if (pickupLat != null) 'pickupLat': pickupLat,
      if (pickupLng != null) 'pickupLng': pickupLng,
      if (destinationLat != null) 'destinationLat': destinationLat,
      if (destinationLng != null) 'destinationLng': destinationLng,
      'departureTime': departureTime.toJson(),
      'flexibleMinutes': flexibleMinutes,
      'availableSeats': availableSeats,
      'maximumDetourKm': maximumDetourKm,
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

class _RideImpl extends Ride {
  _RideImpl({
    int? id,
    required int driverId,
    required int vehicleId,
    required String pickupLocation,
    required String destination,
    double? pickupLat,
    double? pickupLng,
    double? destinationLat,
    double? destinationLng,
    required DateTime departureTime,
    required int flexibleMinutes,
    required int availableSeats,
    required double maximumDetourKm,
    required _i68drtv8.RideStatus status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         driverId: driverId,
         vehicleId: vehicleId,
         pickupLocation: pickupLocation,
         destination: destination,
         pickupLat: pickupLat,
         pickupLng: pickupLng,
         destinationLat: destinationLat,
         destinationLng: destinationLng,
         departureTime: departureTime,
         flexibleMinutes: flexibleMinutes,
         availableSeats: availableSeats,
         maximumDetourKm: maximumDetourKm,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Ride copyWith({
    Object? id = _Undefined,
    int? driverId,
    int? vehicleId,
    String? pickupLocation,
    String? destination,
    Object? pickupLat = _Undefined,
    Object? pickupLng = _Undefined,
    Object? destinationLat = _Undefined,
    Object? destinationLng = _Undefined,
    DateTime? departureTime,
    int? flexibleMinutes,
    int? availableSeats,
    double? maximumDetourKm,
    _i68drtv8.RideStatus? status,
    DateTime? createdAt,
  }) {
    return Ride(
      id: id is int? ? id : this.id,
      driverId: driverId ?? this.driverId,
      vehicleId: vehicleId ?? this.vehicleId,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      destination: destination ?? this.destination,
      pickupLat: pickupLat is double? ? pickupLat : this.pickupLat,
      pickupLng: pickupLng is double? ? pickupLng : this.pickupLng,
      destinationLat: destinationLat is double?
          ? destinationLat
          : this.destinationLat,
      destinationLng: destinationLng is double?
          ? destinationLng
          : this.destinationLng,
      departureTime: departureTime ?? this.departureTime,
      flexibleMinutes: flexibleMinutes ?? this.flexibleMinutes,
      availableSeats: availableSeats ?? this.availableSeats,
      maximumDetourKm: maximumDetourKm ?? this.maximumDetourKm,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

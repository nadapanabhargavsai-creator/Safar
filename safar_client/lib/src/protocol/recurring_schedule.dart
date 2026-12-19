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

/// Optional stretch feature: recurring campus commute schedule.
abstract class RecurringSchedule
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecurringSchedule._({
    this.id,
    required this.userId,
    this.vehicleId,
    required this.role,
    required this.pickupLocation,
    required this.destination,
    required this.daysOfWeek,
    required this.departureMinutesFromMidnight,
    required this.flexibleMinutes,
    required this.seatsOrPassengers,
    required this.isActive,
    required this.createdAt,
  });

  factory RecurringSchedule({
    int? id,
    required int userId,
    int? vehicleId,
    required String role,
    required String pickupLocation,
    required String destination,
    required List<int> daysOfWeek,
    required int departureMinutesFromMidnight,
    required int flexibleMinutes,
    required int seatsOrPassengers,
    required bool isActive,
    required DateTime createdAt,
  }) = _RecurringScheduleImpl;

  factory RecurringSchedule.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecurringSchedule(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      vehicleId: jsonSerialization['vehicleId'] as int?,
      role: jsonSerialization['role'] as String,
      pickupLocation: jsonSerialization['pickupLocation'] as String,
      destination: jsonSerialization['destination'] as String,
      daysOfWeek: _inckh3k2.Protocol().deserialize<List<int>>(
        jsonSerialization['daysOfWeek'],
      ),
      departureMinutesFromMidnight:
          jsonSerialization['departureMinutesFromMidnight'] as int,
      flexibleMinutes: jsonSerialization['flexibleMinutes'] as int,
      seatsOrPassengers: jsonSerialization['seatsOrPassengers'] as int,
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  int? vehicleId;

  String role;

  String pickupLocation;

  String destination;

  List<int> daysOfWeek;

  int departureMinutesFromMidnight;

  int flexibleMinutes;

  int seatsOrPassengers;

  bool isActive;

  DateTime createdAt;

  /// Returns a shallow copy of this [RecurringSchedule]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecurringSchedule copyWith({
    int? id,
    int? userId,
    int? vehicleId,
    String? role,
    String? pickupLocation,
    String? destination,
    List<int>? daysOfWeek,
    int? departureMinutesFromMidnight,
    int? flexibleMinutes,
    int? seatsOrPassengers,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecurringSchedule',
      if (id != null) 'id': id,
      'userId': userId,
      if (vehicleId != null) 'vehicleId': vehicleId,
      'role': role,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'daysOfWeek': daysOfWeek.toJson(),
      'departureMinutesFromMidnight': departureMinutesFromMidnight,
      'flexibleMinutes': flexibleMinutes,
      'seatsOrPassengers': seatsOrPassengers,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecurringSchedule',
      if (id != null) 'id': id,
      'userId': userId,
      if (vehicleId != null) 'vehicleId': vehicleId,
      'role': role,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'daysOfWeek': daysOfWeek.toJson(),
      'departureMinutesFromMidnight': departureMinutesFromMidnight,
      'flexibleMinutes': flexibleMinutes,
      'seatsOrPassengers': seatsOrPassengers,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecurringScheduleImpl extends RecurringSchedule {
  _RecurringScheduleImpl({
    int? id,
    required int userId,
    int? vehicleId,
    required String role,
    required String pickupLocation,
    required String destination,
    required List<int> daysOfWeek,
    required int departureMinutesFromMidnight,
    required int flexibleMinutes,
    required int seatsOrPassengers,
    required bool isActive,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         vehicleId: vehicleId,
         role: role,
         pickupLocation: pickupLocation,
         destination: destination,
         daysOfWeek: daysOfWeek,
         departureMinutesFromMidnight: departureMinutesFromMidnight,
         flexibleMinutes: flexibleMinutes,
         seatsOrPassengers: seatsOrPassengers,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RecurringSchedule]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecurringSchedule copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? vehicleId = _Undefined,
    String? role,
    String? pickupLocation,
    String? destination,
    List<int>? daysOfWeek,
    int? departureMinutesFromMidnight,
    int? flexibleMinutes,
    int? seatsOrPassengers,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return RecurringSchedule(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      vehicleId: vehicleId is int? ? vehicleId : this.vehicleId,
      role: role ?? this.role,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      destination: destination ?? this.destination,
      daysOfWeek: daysOfWeek ?? this.daysOfWeek.map((e0) => e0).toList(),
      departureMinutesFromMidnight:
          departureMinutesFromMidnight ?? this.departureMinutesFromMidnight,
      flexibleMinutes: flexibleMinutes ?? this.flexibleMinutes,
      seatsOrPassengers: seatsOrPassengers ?? this.seatsOrPassengers,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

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

/// Fair petrol cost contribution for a single passenger in a shared ride.
abstract class PassengerCostBreakdown
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PassengerCostBreakdown._({
    required this.passengerId,
    required this.passengerName,
    required this.pickupLocation,
    required this.destination,
    required this.sharedDistanceKm,
    required this.estimatedPetrolContribution,
  });

  factory PassengerCostBreakdown({
    required int passengerId,
    required String passengerName,
    required String pickupLocation,
    required String destination,
    required double sharedDistanceKm,
    required double estimatedPetrolContribution,
  }) = _PassengerCostBreakdownImpl;

  factory PassengerCostBreakdown.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PassengerCostBreakdown(
      passengerId: jsonSerialization['passengerId'] as int,
      passengerName: jsonSerialization['passengerName'] as String,
      pickupLocation: jsonSerialization['pickupLocation'] as String,
      destination: jsonSerialization['destination'] as String,
      sharedDistanceKm: (jsonSerialization['sharedDistanceKm'] as num)
          .toDouble(),
      estimatedPetrolContribution:
          (jsonSerialization['estimatedPetrolContribution'] as num).toDouble(),
    );
  }

  int passengerId;

  String passengerName;

  String pickupLocation;

  String destination;

  double sharedDistanceKm;

  double estimatedPetrolContribution;

  /// Returns a shallow copy of this [PassengerCostBreakdown]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PassengerCostBreakdown copyWith({
    int? passengerId,
    String? passengerName,
    String? pickupLocation,
    String? destination,
    double? sharedDistanceKm,
    double? estimatedPetrolContribution,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PassengerCostBreakdown',
      'passengerId': passengerId,
      'passengerName': passengerName,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'sharedDistanceKm': sharedDistanceKm,
      'estimatedPetrolContribution': estimatedPetrolContribution,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PassengerCostBreakdown',
      'passengerId': passengerId,
      'passengerName': passengerName,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'sharedDistanceKm': sharedDistanceKm,
      'estimatedPetrolContribution': estimatedPetrolContribution,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PassengerCostBreakdownImpl extends PassengerCostBreakdown {
  _PassengerCostBreakdownImpl({
    required int passengerId,
    required String passengerName,
    required String pickupLocation,
    required String destination,
    required double sharedDistanceKm,
    required double estimatedPetrolContribution,
  }) : super._(
         passengerId: passengerId,
         passengerName: passengerName,
         pickupLocation: pickupLocation,
         destination: destination,
         sharedDistanceKm: sharedDistanceKm,
         estimatedPetrolContribution: estimatedPetrolContribution,
       );

  /// Returns a shallow copy of this [PassengerCostBreakdown]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PassengerCostBreakdown copyWith({
    int? passengerId,
    String? passengerName,
    String? pickupLocation,
    String? destination,
    double? sharedDistanceKm,
    double? estimatedPetrolContribution,
  }) {
    return PassengerCostBreakdown(
      passengerId: passengerId ?? this.passengerId,
      passengerName: passengerName ?? this.passengerName,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      destination: destination ?? this.destination,
      sharedDistanceKm: sharedDistanceKm ?? this.sharedDistanceKm,
      estimatedPetrolContribution:
          estimatedPetrolContribution ?? this.estimatedPetrolContribution,
    );
  }
}

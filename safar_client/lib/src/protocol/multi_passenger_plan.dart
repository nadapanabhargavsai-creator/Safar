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
import 'passenger_cost_breakdown.dart' as _ig6mmkl5;
import 'passenger_request.dart' as _iydfy83x;
import 'ride.dart' as _igk99k6l;
import 'ride_stop.dart' as _iuewqipb;
import 'user.dart' as _iv73i78m;
import 'vehicle.dart' as _imszitsy;

/// Complete multi-passenger ride optimization bundle and match explanation.
abstract class MultiPassengerPlan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MultiPassengerPlan._({
    required this.ride,
    required this.driver,
    required this.vehicle,
    required this.passengers,
    required this.requests,
    required this.optimizedStops,
    required this.stops,
    required this.originalRouteDistanceKm,
    required this.optimizedRouteDistanceKm,
    required this.additionalDistanceKm,
    required this.estimatedDurationMin,
    required this.estimatedArrivalTime,
    required this.compatibilityScore,
    required this.explanation,
    required this.reasons,
    required this.costShares,
    required this.routingProvider,
    required this.isSimulatedRouting,
  });

  factory MultiPassengerPlan({
    required _igk99k6l.Ride ride,
    required _iv73i78m.User driver,
    required _imszitsy.Vehicle vehicle,
    required List<_iv73i78m.User> passengers,
    required List<_iydfy83x.PassengerRequest> requests,
    required List<String> optimizedStops,
    required List<_iuewqipb.RideStop> stops,
    required double originalRouteDistanceKm,
    required double optimizedRouteDistanceKm,
    required double additionalDistanceKm,
    required int estimatedDurationMin,
    required DateTime estimatedArrivalTime,
    required double compatibilityScore,
    required String explanation,
    required List<String> reasons,
    required List<_ig6mmkl5.PassengerCostBreakdown> costShares,
    required String routingProvider,
    required bool isSimulatedRouting,
  }) = _MultiPassengerPlanImpl;

  factory MultiPassengerPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return MultiPassengerPlan(
      ride: _inckh3k2.Protocol().deserialize<_igk99k6l.Ride>(
        jsonSerialization['ride'],
      ),
      driver: _inckh3k2.Protocol().deserialize<_iv73i78m.User>(
        jsonSerialization['driver'],
      ),
      vehicle: _inckh3k2.Protocol().deserialize<_imszitsy.Vehicle>(
        jsonSerialization['vehicle'],
      ),
      passengers: _inckh3k2.Protocol().deserialize<List<_iv73i78m.User>>(
        jsonSerialization['passengers'],
      ),
      requests: _inckh3k2.Protocol()
          .deserialize<List<_iydfy83x.PassengerRequest>>(
            jsonSerialization['requests'],
          ),
      optimizedStops: _inckh3k2.Protocol().deserialize<List<String>>(
        jsonSerialization['optimizedStops'],
      ),
      stops: _inckh3k2.Protocol().deserialize<List<_iuewqipb.RideStop>>(
        jsonSerialization['stops'],
      ),
      originalRouteDistanceKm:
          (jsonSerialization['originalRouteDistanceKm'] as num).toDouble(),
      optimizedRouteDistanceKm:
          (jsonSerialization['optimizedRouteDistanceKm'] as num).toDouble(),
      additionalDistanceKm: (jsonSerialization['additionalDistanceKm'] as num)
          .toDouble(),
      estimatedDurationMin: jsonSerialization['estimatedDurationMin'] as int,
      estimatedArrivalTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['estimatedArrivalTime'],
      ),
      compatibilityScore: (jsonSerialization['compatibilityScore'] as num)
          .toDouble(),
      explanation: jsonSerialization['explanation'] as String,
      reasons: _inckh3k2.Protocol().deserialize<List<String>>(
        jsonSerialization['reasons'],
      ),
      costShares: _inckh3k2.Protocol()
          .deserialize<List<_ig6mmkl5.PassengerCostBreakdown>>(
            jsonSerialization['costShares'],
          ),
      routingProvider: jsonSerialization['routingProvider'] as String,
      isSimulatedRouting: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulatedRouting'],
      ),
    );
  }

  _igk99k6l.Ride ride;

  _iv73i78m.User driver;

  _imszitsy.Vehicle vehicle;

  List<_iv73i78m.User> passengers;

  List<_iydfy83x.PassengerRequest> requests;

  List<String> optimizedStops;

  List<_iuewqipb.RideStop> stops;

  double originalRouteDistanceKm;

  double optimizedRouteDistanceKm;

  double additionalDistanceKm;

  int estimatedDurationMin;

  DateTime estimatedArrivalTime;

  double compatibilityScore;

  String explanation;

  List<String> reasons;

  List<_ig6mmkl5.PassengerCostBreakdown> costShares;

  String routingProvider;

  bool isSimulatedRouting;

  /// Returns a shallow copy of this [MultiPassengerPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MultiPassengerPlan copyWith({
    _igk99k6l.Ride? ride,
    _iv73i78m.User? driver,
    _imszitsy.Vehicle? vehicle,
    List<_iv73i78m.User>? passengers,
    List<_iydfy83x.PassengerRequest>? requests,
    List<String>? optimizedStops,
    List<_iuewqipb.RideStop>? stops,
    double? originalRouteDistanceKm,
    double? optimizedRouteDistanceKm,
    double? additionalDistanceKm,
    int? estimatedDurationMin,
    DateTime? estimatedArrivalTime,
    double? compatibilityScore,
    String? explanation,
    List<String>? reasons,
    List<_ig6mmkl5.PassengerCostBreakdown>? costShares,
    String? routingProvider,
    bool? isSimulatedRouting,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MultiPassengerPlan',
      'ride': ride.toJson(),
      'driver': driver.toJson(),
      'vehicle': vehicle.toJson(),
      'passengers': passengers.toJson(valueToJson: (v) => v.toJson()),
      'requests': requests.toJson(valueToJson: (v) => v.toJson()),
      'optimizedStops': optimizedStops.toJson(),
      'stops': stops.toJson(valueToJson: (v) => v.toJson()),
      'originalRouteDistanceKm': originalRouteDistanceKm,
      'optimizedRouteDistanceKm': optimizedRouteDistanceKm,
      'additionalDistanceKm': additionalDistanceKm,
      'estimatedDurationMin': estimatedDurationMin,
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'compatibilityScore': compatibilityScore,
      'explanation': explanation,
      'reasons': reasons.toJson(),
      'costShares': costShares.toJson(valueToJson: (v) => v.toJson()),
      'routingProvider': routingProvider,
      'isSimulatedRouting': isSimulatedRouting,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MultiPassengerPlan',
      'ride': ride.toJsonForProtocol(),
      'driver': driver.toJsonForProtocol(),
      'vehicle': vehicle.toJsonForProtocol(),
      'passengers': passengers.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'requests': requests.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'optimizedStops': optimizedStops.toJson(),
      'stops': stops.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'originalRouteDistanceKm': originalRouteDistanceKm,
      'optimizedRouteDistanceKm': optimizedRouteDistanceKm,
      'additionalDistanceKm': additionalDistanceKm,
      'estimatedDurationMin': estimatedDurationMin,
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'compatibilityScore': compatibilityScore,
      'explanation': explanation,
      'reasons': reasons.toJson(),
      'costShares': costShares.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'routingProvider': routingProvider,
      'isSimulatedRouting': isSimulatedRouting,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MultiPassengerPlanImpl extends MultiPassengerPlan {
  _MultiPassengerPlanImpl({
    required _igk99k6l.Ride ride,
    required _iv73i78m.User driver,
    required _imszitsy.Vehicle vehicle,
    required List<_iv73i78m.User> passengers,
    required List<_iydfy83x.PassengerRequest> requests,
    required List<String> optimizedStops,
    required List<_iuewqipb.RideStop> stops,
    required double originalRouteDistanceKm,
    required double optimizedRouteDistanceKm,
    required double additionalDistanceKm,
    required int estimatedDurationMin,
    required DateTime estimatedArrivalTime,
    required double compatibilityScore,
    required String explanation,
    required List<String> reasons,
    required List<_ig6mmkl5.PassengerCostBreakdown> costShares,
    required String routingProvider,
    required bool isSimulatedRouting,
  }) : super._(
         ride: ride,
         driver: driver,
         vehicle: vehicle,
         passengers: passengers,
         requests: requests,
         optimizedStops: optimizedStops,
         stops: stops,
         originalRouteDistanceKm: originalRouteDistanceKm,
         optimizedRouteDistanceKm: optimizedRouteDistanceKm,
         additionalDistanceKm: additionalDistanceKm,
         estimatedDurationMin: estimatedDurationMin,
         estimatedArrivalTime: estimatedArrivalTime,
         compatibilityScore: compatibilityScore,
         explanation: explanation,
         reasons: reasons,
         costShares: costShares,
         routingProvider: routingProvider,
         isSimulatedRouting: isSimulatedRouting,
       );

  /// Returns a shallow copy of this [MultiPassengerPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MultiPassengerPlan copyWith({
    _igk99k6l.Ride? ride,
    _iv73i78m.User? driver,
    _imszitsy.Vehicle? vehicle,
    List<_iv73i78m.User>? passengers,
    List<_iydfy83x.PassengerRequest>? requests,
    List<String>? optimizedStops,
    List<_iuewqipb.RideStop>? stops,
    double? originalRouteDistanceKm,
    double? optimizedRouteDistanceKm,
    double? additionalDistanceKm,
    int? estimatedDurationMin,
    DateTime? estimatedArrivalTime,
    double? compatibilityScore,
    String? explanation,
    List<String>? reasons,
    List<_ig6mmkl5.PassengerCostBreakdown>? costShares,
    String? routingProvider,
    bool? isSimulatedRouting,
  }) {
    return MultiPassengerPlan(
      ride: ride ?? this.ride.copyWith(),
      driver: driver ?? this.driver.copyWith(),
      vehicle: vehicle ?? this.vehicle.copyWith(),
      passengers:
          passengers ?? this.passengers.map((e0) => e0.copyWith()).toList(),
      requests: requests ?? this.requests.map((e0) => e0.copyWith()).toList(),
      optimizedStops:
          optimizedStops ?? this.optimizedStops.map((e0) => e0).toList(),
      stops: stops ?? this.stops.map((e0) => e0.copyWith()).toList(),
      originalRouteDistanceKm:
          originalRouteDistanceKm ?? this.originalRouteDistanceKm,
      optimizedRouteDistanceKm:
          optimizedRouteDistanceKm ?? this.optimizedRouteDistanceKm,
      additionalDistanceKm: additionalDistanceKm ?? this.additionalDistanceKm,
      estimatedDurationMin: estimatedDurationMin ?? this.estimatedDurationMin,
      estimatedArrivalTime: estimatedArrivalTime ?? this.estimatedArrivalTime,
      compatibilityScore: compatibilityScore ?? this.compatibilityScore,
      explanation: explanation ?? this.explanation,
      reasons: reasons ?? this.reasons.map((e0) => e0).toList(),
      costShares:
          costShares ?? this.costShares.map((e0) => e0.copyWith()).toList(),
      routingProvider: routingProvider ?? this.routingProvider,
      isSimulatedRouting: isSimulatedRouting ?? this.isSimulatedRouting,
    );
  }
}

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
import 'ride_stop.dart' as _iuewqipb;

/// Optimized shared route sequence and cost/time estimates.
abstract class RouteOptimizationResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RouteOptimizationResult._({
    required this.optimizedStops,
    required this.stops,
    required this.originalDistance,
    required this.estimatedDistance,
    required this.estimatedDuration,
    required this.estimatedArrivalTime,
    required this.estimatedCost,
    required this.detourKm,
    required this.routingProvider,
    required this.isSimulatedRouting,
  });

  factory RouteOptimizationResult({
    required List<String> optimizedStops,
    required List<_iuewqipb.RideStop> stops,
    required double originalDistance,
    required double estimatedDistance,
    required int estimatedDuration,
    required DateTime estimatedArrivalTime,
    required double estimatedCost,
    required double detourKm,
    required String routingProvider,
    required bool isSimulatedRouting,
  }) = _RouteOptimizationResultImpl;

  factory RouteOptimizationResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RouteOptimizationResult(
      optimizedStops: _inckh3k2.Protocol().deserialize<List<String>>(
        jsonSerialization['optimizedStops'],
      ),
      stops: _inckh3k2.Protocol().deserialize<List<_iuewqipb.RideStop>>(
        jsonSerialization['stops'],
      ),
      originalDistance: (jsonSerialization['originalDistance'] as num)
          .toDouble(),
      estimatedDistance: (jsonSerialization['estimatedDistance'] as num)
          .toDouble(),
      estimatedDuration: jsonSerialization['estimatedDuration'] as int,
      estimatedArrivalTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['estimatedArrivalTime'],
      ),
      estimatedCost: (jsonSerialization['estimatedCost'] as num).toDouble(),
      detourKm: (jsonSerialization['detourKm'] as num).toDouble(),
      routingProvider: jsonSerialization['routingProvider'] as String,
      isSimulatedRouting: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulatedRouting'],
      ),
    );
  }

  List<String> optimizedStops;

  List<_iuewqipb.RideStop> stops;

  double originalDistance;

  double estimatedDistance;

  int estimatedDuration;

  DateTime estimatedArrivalTime;

  double estimatedCost;

  double detourKm;

  String routingProvider;

  bool isSimulatedRouting;

  /// Returns a shallow copy of this [RouteOptimizationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RouteOptimizationResult copyWith({
    List<String>? optimizedStops,
    List<_iuewqipb.RideStop>? stops,
    double? originalDistance,
    double? estimatedDistance,
    int? estimatedDuration,
    DateTime? estimatedArrivalTime,
    double? estimatedCost,
    double? detourKm,
    String? routingProvider,
    bool? isSimulatedRouting,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RouteOptimizationResult',
      'optimizedStops': optimizedStops.toJson(),
      'stops': stops.toJson(valueToJson: (v) => v.toJson()),
      'originalDistance': originalDistance,
      'estimatedDistance': estimatedDistance,
      'estimatedDuration': estimatedDuration,
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'estimatedCost': estimatedCost,
      'detourKm': detourKm,
      'routingProvider': routingProvider,
      'isSimulatedRouting': isSimulatedRouting,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RouteOptimizationResult',
      'optimizedStops': optimizedStops.toJson(),
      'stops': stops.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'originalDistance': originalDistance,
      'estimatedDistance': estimatedDistance,
      'estimatedDuration': estimatedDuration,
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'estimatedCost': estimatedCost,
      'detourKm': detourKm,
      'routingProvider': routingProvider,
      'isSimulatedRouting': isSimulatedRouting,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RouteOptimizationResultImpl extends RouteOptimizationResult {
  _RouteOptimizationResultImpl({
    required List<String> optimizedStops,
    required List<_iuewqipb.RideStop> stops,
    required double originalDistance,
    required double estimatedDistance,
    required int estimatedDuration,
    required DateTime estimatedArrivalTime,
    required double estimatedCost,
    required double detourKm,
    required String routingProvider,
    required bool isSimulatedRouting,
  }) : super._(
         optimizedStops: optimizedStops,
         stops: stops,
         originalDistance: originalDistance,
         estimatedDistance: estimatedDistance,
         estimatedDuration: estimatedDuration,
         estimatedArrivalTime: estimatedArrivalTime,
         estimatedCost: estimatedCost,
         detourKm: detourKm,
         routingProvider: routingProvider,
         isSimulatedRouting: isSimulatedRouting,
       );

  /// Returns a shallow copy of this [RouteOptimizationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RouteOptimizationResult copyWith({
    List<String>? optimizedStops,
    List<_iuewqipb.RideStop>? stops,
    double? originalDistance,
    double? estimatedDistance,
    int? estimatedDuration,
    DateTime? estimatedArrivalTime,
    double? estimatedCost,
    double? detourKm,
    String? routingProvider,
    bool? isSimulatedRouting,
  }) {
    return RouteOptimizationResult(
      optimizedStops:
          optimizedStops ?? this.optimizedStops.map((e0) => e0).toList(),
      stops: stops ?? this.stops.map((e0) => e0.copyWith()).toList(),
      originalDistance: originalDistance ?? this.originalDistance,
      estimatedDistance: estimatedDistance ?? this.estimatedDistance,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      estimatedArrivalTime: estimatedArrivalTime ?? this.estimatedArrivalTime,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      detourKm: detourKm ?? this.detourKm,
      routingProvider: routingProvider ?? this.routingProvider,
      isSimulatedRouting: isSimulatedRouting ?? this.isSimulatedRouting,
    );
  }
}

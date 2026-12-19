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

/// Compatibility analysis between a driver ride and one or more passenger requests.
abstract class CompatibilityBreakdown
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CompatibilityBreakdown._({
    required this.compatibilityScore,
    required this.directionAlignment,
    required this.routeOverlapRatio,
    required this.preferenceScore,
    required this.detourKm,
    required this.timeDeltaMinutes,
    required this.originalDistanceKm,
    required this.estimatedDistanceKm,
    required this.estimatedDurationMin,
    required this.estimatedArrivalTime,
    required this.estimatedCost,
    required this.suitable,
    required this.routingProvider,
    required this.explanation,
    required this.reasons,
  });

  factory CompatibilityBreakdown({
    required double compatibilityScore,
    required double directionAlignment,
    required double routeOverlapRatio,
    required double preferenceScore,
    required double detourKm,
    required int timeDeltaMinutes,
    required double originalDistanceKm,
    required double estimatedDistanceKm,
    required int estimatedDurationMin,
    required DateTime estimatedArrivalTime,
    required double estimatedCost,
    required bool suitable,
    required String routingProvider,
    required String explanation,
    required List<String> reasons,
  }) = _CompatibilityBreakdownImpl;

  factory CompatibilityBreakdown.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CompatibilityBreakdown(
      compatibilityScore: (jsonSerialization['compatibilityScore'] as num)
          .toDouble(),
      directionAlignment: (jsonSerialization['directionAlignment'] as num)
          .toDouble(),
      routeOverlapRatio: (jsonSerialization['routeOverlapRatio'] as num)
          .toDouble(),
      preferenceScore: (jsonSerialization['preferenceScore'] as num).toDouble(),
      detourKm: (jsonSerialization['detourKm'] as num).toDouble(),
      timeDeltaMinutes: jsonSerialization['timeDeltaMinutes'] as int,
      originalDistanceKm: (jsonSerialization['originalDistanceKm'] as num)
          .toDouble(),
      estimatedDistanceKm: (jsonSerialization['estimatedDistanceKm'] as num)
          .toDouble(),
      estimatedDurationMin: jsonSerialization['estimatedDurationMin'] as int,
      estimatedArrivalTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['estimatedArrivalTime'],
      ),
      estimatedCost: (jsonSerialization['estimatedCost'] as num).toDouble(),
      suitable: _isc.BoolJsonExtension.fromJson(jsonSerialization['suitable']),
      routingProvider: jsonSerialization['routingProvider'] as String,
      explanation: jsonSerialization['explanation'] as String,
      reasons: _inckh3k2.Protocol().deserialize<List<String>>(
        jsonSerialization['reasons'],
      ),
    );
  }

  double compatibilityScore;

  double directionAlignment;

  double routeOverlapRatio;

  double preferenceScore;

  double detourKm;

  int timeDeltaMinutes;

  double originalDistanceKm;

  double estimatedDistanceKm;

  int estimatedDurationMin;

  DateTime estimatedArrivalTime;

  double estimatedCost;

  bool suitable;

  String routingProvider;

  String explanation;

  List<String> reasons;

  /// Returns a shallow copy of this [CompatibilityBreakdown]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CompatibilityBreakdown copyWith({
    double? compatibilityScore,
    double? directionAlignment,
    double? routeOverlapRatio,
    double? preferenceScore,
    double? detourKm,
    int? timeDeltaMinutes,
    double? originalDistanceKm,
    double? estimatedDistanceKm,
    int? estimatedDurationMin,
    DateTime? estimatedArrivalTime,
    double? estimatedCost,
    bool? suitable,
    String? routingProvider,
    String? explanation,
    List<String>? reasons,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CompatibilityBreakdown',
      'compatibilityScore': compatibilityScore,
      'directionAlignment': directionAlignment,
      'routeOverlapRatio': routeOverlapRatio,
      'preferenceScore': preferenceScore,
      'detourKm': detourKm,
      'timeDeltaMinutes': timeDeltaMinutes,
      'originalDistanceKm': originalDistanceKm,
      'estimatedDistanceKm': estimatedDistanceKm,
      'estimatedDurationMin': estimatedDurationMin,
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'estimatedCost': estimatedCost,
      'suitable': suitable,
      'routingProvider': routingProvider,
      'explanation': explanation,
      'reasons': reasons.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CompatibilityBreakdown',
      'compatibilityScore': compatibilityScore,
      'directionAlignment': directionAlignment,
      'routeOverlapRatio': routeOverlapRatio,
      'preferenceScore': preferenceScore,
      'detourKm': detourKm,
      'timeDeltaMinutes': timeDeltaMinutes,
      'originalDistanceKm': originalDistanceKm,
      'estimatedDistanceKm': estimatedDistanceKm,
      'estimatedDurationMin': estimatedDurationMin,
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'estimatedCost': estimatedCost,
      'suitable': suitable,
      'routingProvider': routingProvider,
      'explanation': explanation,
      'reasons': reasons.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CompatibilityBreakdownImpl extends CompatibilityBreakdown {
  _CompatibilityBreakdownImpl({
    required double compatibilityScore,
    required double directionAlignment,
    required double routeOverlapRatio,
    required double preferenceScore,
    required double detourKm,
    required int timeDeltaMinutes,
    required double originalDistanceKm,
    required double estimatedDistanceKm,
    required int estimatedDurationMin,
    required DateTime estimatedArrivalTime,
    required double estimatedCost,
    required bool suitable,
    required String routingProvider,
    required String explanation,
    required List<String> reasons,
  }) : super._(
         compatibilityScore: compatibilityScore,
         directionAlignment: directionAlignment,
         routeOverlapRatio: routeOverlapRatio,
         preferenceScore: preferenceScore,
         detourKm: detourKm,
         timeDeltaMinutes: timeDeltaMinutes,
         originalDistanceKm: originalDistanceKm,
         estimatedDistanceKm: estimatedDistanceKm,
         estimatedDurationMin: estimatedDurationMin,
         estimatedArrivalTime: estimatedArrivalTime,
         estimatedCost: estimatedCost,
         suitable: suitable,
         routingProvider: routingProvider,
         explanation: explanation,
         reasons: reasons,
       );

  /// Returns a shallow copy of this [CompatibilityBreakdown]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CompatibilityBreakdown copyWith({
    double? compatibilityScore,
    double? directionAlignment,
    double? routeOverlapRatio,
    double? preferenceScore,
    double? detourKm,
    int? timeDeltaMinutes,
    double? originalDistanceKm,
    double? estimatedDistanceKm,
    int? estimatedDurationMin,
    DateTime? estimatedArrivalTime,
    double? estimatedCost,
    bool? suitable,
    String? routingProvider,
    String? explanation,
    List<String>? reasons,
  }) {
    return CompatibilityBreakdown(
      compatibilityScore: compatibilityScore ?? this.compatibilityScore,
      directionAlignment: directionAlignment ?? this.directionAlignment,
      routeOverlapRatio: routeOverlapRatio ?? this.routeOverlapRatio,
      preferenceScore: preferenceScore ?? this.preferenceScore,
      detourKm: detourKm ?? this.detourKm,
      timeDeltaMinutes: timeDeltaMinutes ?? this.timeDeltaMinutes,
      originalDistanceKm: originalDistanceKm ?? this.originalDistanceKm,
      estimatedDistanceKm: estimatedDistanceKm ?? this.estimatedDistanceKm,
      estimatedDurationMin: estimatedDurationMin ?? this.estimatedDurationMin,
      estimatedArrivalTime: estimatedArrivalTime ?? this.estimatedArrivalTime,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      suitable: suitable ?? this.suitable,
      routingProvider: routingProvider ?? this.routingProvider,
      explanation: explanation ?? this.explanation,
      reasons: reasons ?? this.reasons.map((e0) => e0).toList(),
    );
  }
}

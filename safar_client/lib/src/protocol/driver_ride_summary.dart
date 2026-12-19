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
import 'driver_join_request_view.dart' as _ihp8fs26;
import 'multi_passenger_plan.dart' as _it51em12;
import 'ride.dart' as _igk99k6l;
import 'ride_stop.dart' as _iuewqipb;
import 'user.dart' as _iv73i78m;
import 'vehicle.dart' as _imszitsy;

/// Complete driver-owned ride overview including requests, stops, and optimization plan.
abstract class DriverRideSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DriverRideSummary._({
    required this.ride,
    required this.vehicle,
    required this.stops,
    required this.incomingRequests,
    required this.confirmedPassengers,
    this.multiPassengerPlan,
  });

  factory DriverRideSummary({
    required _igk99k6l.Ride ride,
    required _imszitsy.Vehicle vehicle,
    required List<_iuewqipb.RideStop> stops,
    required List<_ihp8fs26.DriverJoinRequestView> incomingRequests,
    required List<_iv73i78m.User> confirmedPassengers,
    _it51em12.MultiPassengerPlan? multiPassengerPlan,
  }) = _DriverRideSummaryImpl;

  factory DriverRideSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DriverRideSummary(
      ride: _inckh3k2.Protocol().deserialize<_igk99k6l.Ride>(
        jsonSerialization['ride'],
      ),
      vehicle: _inckh3k2.Protocol().deserialize<_imszitsy.Vehicle>(
        jsonSerialization['vehicle'],
      ),
      stops: _inckh3k2.Protocol().deserialize<List<_iuewqipb.RideStop>>(
        jsonSerialization['stops'],
      ),
      incomingRequests: _inckh3k2.Protocol()
          .deserialize<List<_ihp8fs26.DriverJoinRequestView>>(
            jsonSerialization['incomingRequests'],
          ),
      confirmedPassengers: _inckh3k2.Protocol()
          .deserialize<List<_iv73i78m.User>>(
            jsonSerialization['confirmedPassengers'],
          ),
      multiPassengerPlan: jsonSerialization['multiPassengerPlan'] == null
          ? null
          : _inckh3k2.Protocol().deserialize<_it51em12.MultiPassengerPlan>(
              jsonSerialization['multiPassengerPlan'],
            ),
    );
  }

  _igk99k6l.Ride ride;

  _imszitsy.Vehicle vehicle;

  List<_iuewqipb.RideStop> stops;

  List<_ihp8fs26.DriverJoinRequestView> incomingRequests;

  List<_iv73i78m.User> confirmedPassengers;

  _it51em12.MultiPassengerPlan? multiPassengerPlan;

  /// Returns a shallow copy of this [DriverRideSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DriverRideSummary copyWith({
    _igk99k6l.Ride? ride,
    _imszitsy.Vehicle? vehicle,
    List<_iuewqipb.RideStop>? stops,
    List<_ihp8fs26.DriverJoinRequestView>? incomingRequests,
    List<_iv73i78m.User>? confirmedPassengers,
    _it51em12.MultiPassengerPlan? multiPassengerPlan =
        const _UndefinedDriverRideSummary$multiPassengerPlan(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DriverRideSummary',
      'ride': ride.toJson(),
      'vehicle': vehicle.toJson(),
      'stops': stops.toJson(valueToJson: (v) => v.toJson()),
      'incomingRequests': incomingRequests.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'confirmedPassengers': confirmedPassengers.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      if (multiPassengerPlan != null)
        'multiPassengerPlan': multiPassengerPlan?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DriverRideSummary',
      'ride': ride.toJsonForProtocol(),
      'vehicle': vehicle.toJsonForProtocol(),
      'stops': stops.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'incomingRequests': incomingRequests.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'confirmedPassengers': confirmedPassengers.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      if (multiPassengerPlan != null)
        'multiPassengerPlan': multiPassengerPlan?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedDriverRideSummary$multiPassengerPlan
    extends _isc.UndefinedSentinel
    implements _it51em12.MultiPassengerPlan {
  const _UndefinedDriverRideSummary$multiPassengerPlan();
}

class _DriverRideSummaryImpl extends DriverRideSummary {
  _DriverRideSummaryImpl({
    required _igk99k6l.Ride ride,
    required _imszitsy.Vehicle vehicle,
    required List<_iuewqipb.RideStop> stops,
    required List<_ihp8fs26.DriverJoinRequestView> incomingRequests,
    required List<_iv73i78m.User> confirmedPassengers,
    _it51em12.MultiPassengerPlan? multiPassengerPlan,
  }) : super._(
         ride: ride,
         vehicle: vehicle,
         stops: stops,
         incomingRequests: incomingRequests,
         confirmedPassengers: confirmedPassengers,
         multiPassengerPlan: multiPassengerPlan,
       );

  /// Returns a shallow copy of this [DriverRideSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DriverRideSummary copyWith({
    _igk99k6l.Ride? ride,
    _imszitsy.Vehicle? vehicle,
    List<_iuewqipb.RideStop>? stops,
    List<_ihp8fs26.DriverJoinRequestView>? incomingRequests,
    List<_iv73i78m.User>? confirmedPassengers,
    _it51em12.MultiPassengerPlan? multiPassengerPlan =
        const _UndefinedDriverRideSummary$multiPassengerPlan(),
  }) {
    return DriverRideSummary(
      ride: ride ?? this.ride.copyWith(),
      vehicle: vehicle ?? this.vehicle.copyWith(),
      stops: stops ?? this.stops.map((e0) => e0.copyWith()).toList(),
      incomingRequests:
          incomingRequests ??
          this.incomingRequests.map((e0) => e0.copyWith()).toList(),
      confirmedPassengers:
          confirmedPassengers ??
          this.confirmedPassengers.map((e0) => e0.copyWith()).toList(),
      multiPassengerPlan: multiPassengerPlan is _isc.UndefinedSentinel
          ? this.multiPassengerPlan?.copyWith()
          : multiPassengerPlan,
    );
  }
}

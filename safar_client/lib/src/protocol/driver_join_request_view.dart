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
import 'passenger_request.dart' as _iydfy83x;
import 'ride_match.dart' as _ije9ax5x;
import 'user.dart' as _iv73i78m;

/// Incoming passenger join request enriched with passenger details for the driver.
abstract class DriverJoinRequestView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DriverJoinRequestView._({
    required this.match,
    required this.passenger,
    this.passengerRequest,
  });

  factory DriverJoinRequestView({
    required _ije9ax5x.RideMatch match,
    required _iv73i78m.User passenger,
    _iydfy83x.PassengerRequest? passengerRequest,
  }) = _DriverJoinRequestViewImpl;

  factory DriverJoinRequestView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DriverJoinRequestView(
      match: _inckh3k2.Protocol().deserialize<_ije9ax5x.RideMatch>(
        jsonSerialization['match'],
      ),
      passenger: _inckh3k2.Protocol().deserialize<_iv73i78m.User>(
        jsonSerialization['passenger'],
      ),
      passengerRequest: jsonSerialization['passengerRequest'] == null
          ? null
          : _inckh3k2.Protocol().deserialize<_iydfy83x.PassengerRequest>(
              jsonSerialization['passengerRequest'],
            ),
    );
  }

  _ije9ax5x.RideMatch match;

  _iv73i78m.User passenger;

  _iydfy83x.PassengerRequest? passengerRequest;

  /// Returns a shallow copy of this [DriverJoinRequestView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DriverJoinRequestView copyWith({
    _ije9ax5x.RideMatch? match,
    _iv73i78m.User? passenger,
    _iydfy83x.PassengerRequest? passengerRequest =
        const _UndefinedDriverJoinRequestView$passengerRequest(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DriverJoinRequestView',
      'match': match.toJson(),
      'passenger': passenger.toJson(),
      if (passengerRequest != null)
        'passengerRequest': passengerRequest?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DriverJoinRequestView',
      'match': match.toJsonForProtocol(),
      'passenger': passenger.toJsonForProtocol(),
      if (passengerRequest != null)
        'passengerRequest': passengerRequest?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedDriverJoinRequestView$passengerRequest
    extends _isc.UndefinedSentinel
    implements _iydfy83x.PassengerRequest {
  const _UndefinedDriverJoinRequestView$passengerRequest();
}

class _DriverJoinRequestViewImpl extends DriverJoinRequestView {
  _DriverJoinRequestViewImpl({
    required _ije9ax5x.RideMatch match,
    required _iv73i78m.User passenger,
    _iydfy83x.PassengerRequest? passengerRequest,
  }) : super._(
         match: match,
         passenger: passenger,
         passengerRequest: passengerRequest,
       );

  /// Returns a shallow copy of this [DriverJoinRequestView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DriverJoinRequestView copyWith({
    _ije9ax5x.RideMatch? match,
    _iv73i78m.User? passenger,
    _iydfy83x.PassengerRequest? passengerRequest =
        const _UndefinedDriverJoinRequestView$passengerRequest(),
  }) {
    return DriverJoinRequestView(
      match: match ?? this.match.copyWith(),
      passenger: passenger ?? this.passenger.copyWith(),
      passengerRequest: passengerRequest is _isc.UndefinedSentinel
          ? this.passengerRequest?.copyWith()
          : passengerRequest,
    );
  }
}

/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:safar_client/src/protocol/driver_ride_summary.dart'
    as _iw27ndeh;
import 'package:safar_client/src/protocol/match_candidate.dart' as _i9lxaef0;
import 'package:safar_client/src/protocol/passenger_journey_view.dart'
    as _i3nzrmem;
import 'package:safar_client/src/protocol/passenger_request.dart' as _ixyrglic;
import 'package:safar_client/src/protocol/ride.dart' as _i29rcgm3;
import 'package:safar_client/src/protocol/ride_details_result.dart'
    as _i90y9iwd;
import 'package:safar_client/src/protocol/user.dart' as _iqb92k3v;
import 'package:safar_client/src/protocol/vehicle.dart' as _ir5bss2g;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'auth_session_result.dart' as _ijms0mtk;
import 'compatibility_breakdown.dart' as _i8p0gino;
import 'driver_join_request_view.dart' as _ihp8fs26;
import 'driver_ride_summary.dart' as _iu8qwki3;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'health/backend_health.dart' as _ikpil6ki;
import 'match_candidate.dart' as _iofbhpgx;
import 'multi_passenger_plan.dart' as _it51em12;
import 'passenger_cost_breakdown.dart' as _ig6mmkl5;
import 'passenger_journey_view.dart' as _il2ni4dt;
import 'passenger_request.dart' as _iydfy83x;
import 'passenger_request_status.dart' as _icmj3r7t;
import 'recurring_schedule.dart' as _it1t7ij7;
import 'ride.dart' as _igk99k6l;
import 'ride_details_result.dart' as _idre8ssp;
import 'ride_match.dart' as _ije9ax5x;
import 'ride_match_status.dart' as _ir8plw6e;
import 'ride_status.dart' as _i68drtv8;
import 'ride_stop.dart' as _iuewqipb;
import 'route_optimization_result.dart' as _imku3n99;
import 'safar_exception.dart' as _i4xgzn8r;
import 'stop_type.dart' as _imm3t8y2;
import 'user.dart' as _iv73i78m;
import 'vehicle.dart' as _imszitsy;
import 'verification_status.dart' as _i6gc4kpj;
export 'auth_session_result.dart';
export 'compatibility_breakdown.dart';
export 'driver_join_request_view.dart';
export 'driver_ride_summary.dart';
export 'greetings/greeting.dart';
export 'health/backend_health.dart';
export 'match_candidate.dart';
export 'multi_passenger_plan.dart';
export 'passenger_cost_breakdown.dart';
export 'passenger_journey_view.dart';
export 'passenger_request.dart';
export 'passenger_request_status.dart';
export 'recurring_schedule.dart';
export 'ride.dart';
export 'ride_details_result.dart';
export 'ride_match.dart';
export 'ride_match_status.dart';
export 'ride_status.dart';
export 'ride_stop.dart';
export 'route_optimization_result.dart';
export 'safar_exception.dart';
export 'stop_type.dart';
export 'user.dart';
export 'vehicle.dart';
export 'verification_status.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ijms0mtk.AuthSessionResult>,
          _isc.getType<_i8p0gino.CompatibilityBreakdown>,
          _isc.getType<_ihp8fs26.DriverJoinRequestView>,
          _isc.getType<_iu8qwki3.DriverRideSummary>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ikpil6ki.BackendHealth>,
          _isc.getType<_iofbhpgx.MatchCandidate>,
          _isc.getType<_it51em12.MultiPassengerPlan>,
          _isc.getType<_ig6mmkl5.PassengerCostBreakdown>,
          _isc.getType<_il2ni4dt.PassengerJourneyView>,
          _isc.getType<_iydfy83x.PassengerRequest>,
          _isc.getType<_icmj3r7t.PassengerRequestStatus>,
          _isc.getType<_it1t7ij7.RecurringSchedule>,
          _isc.getType<_igk99k6l.Ride>,
          _isc.getType<_idre8ssp.RideDetailsResult>,
          _isc.getType<_ije9ax5x.RideMatch>,
          _isc.getType<_ir8plw6e.RideMatchStatus>,
          _isc.getType<_i68drtv8.RideStatus>,
          _isc.getType<_iuewqipb.RideStop>,
          _isc.getType<_imku3n99.RouteOptimizationResult>,
          _isc.getType<_i4xgzn8r.SafarException>,
          _isc.getType<_imm3t8y2.StopType>,
          _isc.getType<_iv73i78m.User>,
          _isc.getType<_imszitsy.Vehicle>,
          _isc.getType<_i6gc4kpj.VerificationStatus>,
          _isc.getType<_ijms0mtk.AuthSessionResult?>,
          _isc.getType<_i8p0gino.CompatibilityBreakdown?>,
          _isc.getType<_ihp8fs26.DriverJoinRequestView?>,
          _isc.getType<_iu8qwki3.DriverRideSummary?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ikpil6ki.BackendHealth?>,
          _isc.getType<_iofbhpgx.MatchCandidate?>,
          _isc.getType<_it51em12.MultiPassengerPlan?>,
          _isc.getType<_ig6mmkl5.PassengerCostBreakdown?>,
          _isc.getType<_il2ni4dt.PassengerJourneyView?>,
          _isc.getType<_iydfy83x.PassengerRequest?>,
          _isc.getType<_icmj3r7t.PassengerRequestStatus?>,
          _isc.getType<_it1t7ij7.RecurringSchedule?>,
          _isc.getType<_igk99k6l.Ride?>,
          _isc.getType<_idre8ssp.RideDetailsResult?>,
          _isc.getType<_ije9ax5x.RideMatch?>,
          _isc.getType<_ir8plw6e.RideMatchStatus?>,
          _isc.getType<_i68drtv8.RideStatus?>,
          _isc.getType<_iuewqipb.RideStop?>,
          _isc.getType<_imku3n99.RouteOptimizationResult?>,
          _isc.getType<_i4xgzn8r.SafarException?>,
          _isc.getType<_imm3t8y2.StopType?>,
          _isc.getType<_iv73i78m.User?>,
          _isc.getType<_imszitsy.Vehicle?>,
          _isc.getType<_i6gc4kpj.VerificationStatus?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_iuewqipb.RideStop>>,
          _isc.getType<List<_ihp8fs26.DriverJoinRequestView>>,
          _isc.getType<List<_iv73i78m.User>>,
          _isc.getType<List<_iydfy83x.PassengerRequest>>,
          _isc.getType<List<_ig6mmkl5.PassengerCostBreakdown>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_i9lxaef0.MatchCandidate>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_ixyrglic.PassengerRequest>>,
          _isc.getType<List<_i3nzrmem.PassengerJourneyView>>,
          _isc.getType<List<_i29rcgm3.Ride>>,
          _isc.getType<List<_i90y9iwd.RideDetailsResult>>,
          _isc.getType<List<_iw27ndeh.DriverRideSummary>>,
          _isc.getType<List<_iqb92k3v.User>>,
          _isc.getType<List<_ir5bss2g.Vehicle>>,
        ],
        modules: const [],
        classNames: const [
          'AuthSessionResult',
          'CompatibilityBreakdown',
          'DriverJoinRequestView',
          'DriverRideSummary',
          'Greeting',
          'BackendHealth',
          'MatchCandidate',
          'MultiPassengerPlan',
          'PassengerCostBreakdown',
          'PassengerJourneyView',
          'PassengerRequest',
          'PassengerRequestStatus',
          'RecurringSchedule',
          'Ride',
          'RideDetailsResult',
          'RideMatch',
          'RideMatchStatus',
          'RideStatus',
          'RideStop',
          'RouteOptimizationResult',
          'SafarException',
          'StopType',
          'User',
          'Vehicle',
          'VerificationStatus',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ijms0mtk.AuthSessionResult) {
      return _ijms0mtk.AuthSessionResult.fromJson(data) as T;
    }
    if (t == _i8p0gino.CompatibilityBreakdown) {
      return _i8p0gino.CompatibilityBreakdown.fromJson(data) as T;
    }
    if (t == _ihp8fs26.DriverJoinRequestView) {
      return _ihp8fs26.DriverJoinRequestView.fromJson(data) as T;
    }
    if (t == _iu8qwki3.DriverRideSummary) {
      return _iu8qwki3.DriverRideSummary.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ikpil6ki.BackendHealth) {
      return _ikpil6ki.BackendHealth.fromJson(data) as T;
    }
    if (t == _iofbhpgx.MatchCandidate) {
      return _iofbhpgx.MatchCandidate.fromJson(data) as T;
    }
    if (t == _it51em12.MultiPassengerPlan) {
      return _it51em12.MultiPassengerPlan.fromJson(data) as T;
    }
    if (t == _ig6mmkl5.PassengerCostBreakdown) {
      return _ig6mmkl5.PassengerCostBreakdown.fromJson(data) as T;
    }
    if (t == _il2ni4dt.PassengerJourneyView) {
      return _il2ni4dt.PassengerJourneyView.fromJson(data) as T;
    }
    if (t == _iydfy83x.PassengerRequest) {
      return _iydfy83x.PassengerRequest.fromJson(data) as T;
    }
    if (t == _icmj3r7t.PassengerRequestStatus) {
      return _icmj3r7t.PassengerRequestStatus.fromJson(data) as T;
    }
    if (t == _it1t7ij7.RecurringSchedule) {
      return _it1t7ij7.RecurringSchedule.fromJson(data) as T;
    }
    if (t == _igk99k6l.Ride) {
      return _igk99k6l.Ride.fromJson(data) as T;
    }
    if (t == _idre8ssp.RideDetailsResult) {
      return _idre8ssp.RideDetailsResult.fromJson(data) as T;
    }
    if (t == _ije9ax5x.RideMatch) {
      return _ije9ax5x.RideMatch.fromJson(data) as T;
    }
    if (t == _ir8plw6e.RideMatchStatus) {
      return _ir8plw6e.RideMatchStatus.fromJson(data) as T;
    }
    if (t == _i68drtv8.RideStatus) {
      return _i68drtv8.RideStatus.fromJson(data) as T;
    }
    if (t == _iuewqipb.RideStop) {
      return _iuewqipb.RideStop.fromJson(data) as T;
    }
    if (t == _imku3n99.RouteOptimizationResult) {
      return _imku3n99.RouteOptimizationResult.fromJson(data) as T;
    }
    if (t == _i4xgzn8r.SafarException) {
      return _i4xgzn8r.SafarException.fromJson(data) as T;
    }
    if (t == _imm3t8y2.StopType) {
      return _imm3t8y2.StopType.fromJson(data) as T;
    }
    if (t == _iv73i78m.User) {
      return _iv73i78m.User.fromJson(data) as T;
    }
    if (t == _imszitsy.Vehicle) {
      return _imszitsy.Vehicle.fromJson(data) as T;
    }
    if (t == _i6gc4kpj.VerificationStatus) {
      return _i6gc4kpj.VerificationStatus.fromJson(data) as T;
    }
    if (t == _isc.getType<_ijms0mtk.AuthSessionResult?>()) {
      return (data != null ? _ijms0mtk.AuthSessionResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8p0gino.CompatibilityBreakdown?>()) {
      return (data != null
              ? _i8p0gino.CompatibilityBreakdown.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ihp8fs26.DriverJoinRequestView?>()) {
      return (data != null
              ? _ihp8fs26.DriverJoinRequestView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iu8qwki3.DriverRideSummary?>()) {
      return (data != null ? _iu8qwki3.DriverRideSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikpil6ki.BackendHealth?>()) {
      return (data != null ? _ikpil6ki.BackendHealth.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iofbhpgx.MatchCandidate?>()) {
      return (data != null ? _iofbhpgx.MatchCandidate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_it51em12.MultiPassengerPlan?>()) {
      return (data != null ? _it51em12.MultiPassengerPlan.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ig6mmkl5.PassengerCostBreakdown?>()) {
      return (data != null
              ? _ig6mmkl5.PassengerCostBreakdown.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_il2ni4dt.PassengerJourneyView?>()) {
      return (data != null
              ? _il2ni4dt.PassengerJourneyView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iydfy83x.PassengerRequest?>()) {
      return (data != null ? _iydfy83x.PassengerRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icmj3r7t.PassengerRequestStatus?>()) {
      return (data != null
              ? _icmj3r7t.PassengerRequestStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_it1t7ij7.RecurringSchedule?>()) {
      return (data != null ? _it1t7ij7.RecurringSchedule.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igk99k6l.Ride?>()) {
      return (data != null ? _igk99k6l.Ride.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idre8ssp.RideDetailsResult?>()) {
      return (data != null ? _idre8ssp.RideDetailsResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ije9ax5x.RideMatch?>()) {
      return (data != null ? _ije9ax5x.RideMatch.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir8plw6e.RideMatchStatus?>()) {
      return (data != null ? _ir8plw6e.RideMatchStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i68drtv8.RideStatus?>()) {
      return (data != null ? _i68drtv8.RideStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuewqipb.RideStop?>()) {
      return (data != null ? _iuewqipb.RideStop.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imku3n99.RouteOptimizationResult?>()) {
      return (data != null
              ? _imku3n99.RouteOptimizationResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4xgzn8r.SafarException?>()) {
      return (data != null ? _i4xgzn8r.SafarException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imm3t8y2.StopType?>()) {
      return (data != null ? _imm3t8y2.StopType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iv73i78m.User?>()) {
      return (data != null ? _iv73i78m.User.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imszitsy.Vehicle?>()) {
      return (data != null ? _imszitsy.Vehicle.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i6gc4kpj.VerificationStatus?>()) {
      return (data != null ? _i6gc4kpj.VerificationStatus.fromJson(data) : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_iuewqipb.RideStop>) {
      return (data as List)
              .map((e) => deserialize<_iuewqipb.RideStop>(e))
              .toList()
          as T;
    }
    if (t == List<_ihp8fs26.DriverJoinRequestView>) {
      return (data as List)
              .map((e) => deserialize<_ihp8fs26.DriverJoinRequestView>(e))
              .toList()
          as T;
    }
    if (t == List<_iv73i78m.User>) {
      return (data as List).map((e) => deserialize<_iv73i78m.User>(e)).toList()
          as T;
    }
    if (t == List<_iydfy83x.PassengerRequest>) {
      return (data as List)
              .map((e) => deserialize<_iydfy83x.PassengerRequest>(e))
              .toList()
          as T;
    }
    if (t == List<_ig6mmkl5.PassengerCostBreakdown>) {
      return (data as List)
              .map((e) => deserialize<_ig6mmkl5.PassengerCostBreakdown>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i9lxaef0.MatchCandidate>) {
      return (data as List)
              .map((e) => deserialize<_i9lxaef0.MatchCandidate>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_ixyrglic.PassengerRequest>) {
      return (data as List)
              .map((e) => deserialize<_ixyrglic.PassengerRequest>(e))
              .toList()
          as T;
    }
    if (t == List<_i3nzrmem.PassengerJourneyView>) {
      return (data as List)
              .map((e) => deserialize<_i3nzrmem.PassengerJourneyView>(e))
              .toList()
          as T;
    }
    if (t == List<_i29rcgm3.Ride>) {
      return (data as List).map((e) => deserialize<_i29rcgm3.Ride>(e)).toList()
          as T;
    }
    if (t == List<_i90y9iwd.RideDetailsResult>) {
      return (data as List)
              .map((e) => deserialize<_i90y9iwd.RideDetailsResult>(e))
              .toList()
          as T;
    }
    if (t == List<_iw27ndeh.DriverRideSummary>) {
      return (data as List)
              .map((e) => deserialize<_iw27ndeh.DriverRideSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_iqb92k3v.User>) {
      return (data as List).map((e) => deserialize<_iqb92k3v.User>(e)).toList()
          as T;
    }
    if (t == List<_ir5bss2g.Vehicle>) {
      return (data as List)
              .map((e) => deserialize<_ir5bss2g.Vehicle>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ijms0mtk.AuthSessionResult => 'AuthSessionResult',
      _i8p0gino.CompatibilityBreakdown => 'CompatibilityBreakdown',
      _ihp8fs26.DriverJoinRequestView => 'DriverJoinRequestView',
      _iu8qwki3.DriverRideSummary => 'DriverRideSummary',
      _izw8z7ou.Greeting => 'Greeting',
      _ikpil6ki.BackendHealth => 'BackendHealth',
      _iofbhpgx.MatchCandidate => 'MatchCandidate',
      _it51em12.MultiPassengerPlan => 'MultiPassengerPlan',
      _ig6mmkl5.PassengerCostBreakdown => 'PassengerCostBreakdown',
      _il2ni4dt.PassengerJourneyView => 'PassengerJourneyView',
      _iydfy83x.PassengerRequest => 'PassengerRequest',
      _icmj3r7t.PassengerRequestStatus => 'PassengerRequestStatus',
      _it1t7ij7.RecurringSchedule => 'RecurringSchedule',
      _igk99k6l.Ride => 'Ride',
      _idre8ssp.RideDetailsResult => 'RideDetailsResult',
      _ije9ax5x.RideMatch => 'RideMatch',
      _ir8plw6e.RideMatchStatus => 'RideMatchStatus',
      _i68drtv8.RideStatus => 'RideStatus',
      _iuewqipb.RideStop => 'RideStop',
      _imku3n99.RouteOptimizationResult => 'RouteOptimizationResult',
      _i4xgzn8r.SafarException => 'SafarException',
      _imm3t8y2.StopType => 'StopType',
      _iv73i78m.User => 'User',
      _imszitsy.Vehicle => 'Vehicle',
      _i6gc4kpj.VerificationStatus => 'VerificationStatus',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('safar.', '');
    }

    switch (data) {
      case _ijms0mtk.AuthSessionResult():
        return 'AuthSessionResult';
      case _i8p0gino.CompatibilityBreakdown():
        return 'CompatibilityBreakdown';
      case _ihp8fs26.DriverJoinRequestView():
        return 'DriverJoinRequestView';
      case _iu8qwki3.DriverRideSummary():
        return 'DriverRideSummary';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ikpil6ki.BackendHealth():
        return 'BackendHealth';
      case _iofbhpgx.MatchCandidate():
        return 'MatchCandidate';
      case _it51em12.MultiPassengerPlan():
        return 'MultiPassengerPlan';
      case _ig6mmkl5.PassengerCostBreakdown():
        return 'PassengerCostBreakdown';
      case _il2ni4dt.PassengerJourneyView():
        return 'PassengerJourneyView';
      case _iydfy83x.PassengerRequest():
        return 'PassengerRequest';
      case _icmj3r7t.PassengerRequestStatus():
        return 'PassengerRequestStatus';
      case _it1t7ij7.RecurringSchedule():
        return 'RecurringSchedule';
      case _igk99k6l.Ride():
        return 'Ride';
      case _idre8ssp.RideDetailsResult():
        return 'RideDetailsResult';
      case _ije9ax5x.RideMatch():
        return 'RideMatch';
      case _ir8plw6e.RideMatchStatus():
        return 'RideMatchStatus';
      case _i68drtv8.RideStatus():
        return 'RideStatus';
      case _iuewqipb.RideStop():
        return 'RideStop';
      case _imku3n99.RouteOptimizationResult():
        return 'RouteOptimizationResult';
      case _i4xgzn8r.SafarException():
        return 'SafarException';
      case _imm3t8y2.StopType():
        return 'StopType';
      case _iv73i78m.User():
        return 'User';
      case _imszitsy.Vehicle():
        return 'Vehicle';
      case _i6gc4kpj.VerificationStatus():
        return 'VerificationStatus';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AuthSessionResult') {
      return deserialize<_ijms0mtk.AuthSessionResult>(data['data']);
    }
    if (dataClassName == 'CompatibilityBreakdown') {
      return deserialize<_i8p0gino.CompatibilityBreakdown>(data['data']);
    }
    if (dataClassName == 'DriverJoinRequestView') {
      return deserialize<_ihp8fs26.DriverJoinRequestView>(data['data']);
    }
    if (dataClassName == 'DriverRideSummary') {
      return deserialize<_iu8qwki3.DriverRideSummary>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'BackendHealth') {
      return deserialize<_ikpil6ki.BackendHealth>(data['data']);
    }
    if (dataClassName == 'MatchCandidate') {
      return deserialize<_iofbhpgx.MatchCandidate>(data['data']);
    }
    if (dataClassName == 'MultiPassengerPlan') {
      return deserialize<_it51em12.MultiPassengerPlan>(data['data']);
    }
    if (dataClassName == 'PassengerCostBreakdown') {
      return deserialize<_ig6mmkl5.PassengerCostBreakdown>(data['data']);
    }
    if (dataClassName == 'PassengerJourneyView') {
      return deserialize<_il2ni4dt.PassengerJourneyView>(data['data']);
    }
    if (dataClassName == 'PassengerRequest') {
      return deserialize<_iydfy83x.PassengerRequest>(data['data']);
    }
    if (dataClassName == 'PassengerRequestStatus') {
      return deserialize<_icmj3r7t.PassengerRequestStatus>(data['data']);
    }
    if (dataClassName == 'RecurringSchedule') {
      return deserialize<_it1t7ij7.RecurringSchedule>(data['data']);
    }
    if (dataClassName == 'Ride') {
      return deserialize<_igk99k6l.Ride>(data['data']);
    }
    if (dataClassName == 'RideDetailsResult') {
      return deserialize<_idre8ssp.RideDetailsResult>(data['data']);
    }
    if (dataClassName == 'RideMatch') {
      return deserialize<_ije9ax5x.RideMatch>(data['data']);
    }
    if (dataClassName == 'RideMatchStatus') {
      return deserialize<_ir8plw6e.RideMatchStatus>(data['data']);
    }
    if (dataClassName == 'RideStatus') {
      return deserialize<_i68drtv8.RideStatus>(data['data']);
    }
    if (dataClassName == 'RideStop') {
      return deserialize<_iuewqipb.RideStop>(data['data']);
    }
    if (dataClassName == 'RouteOptimizationResult') {
      return deserialize<_imku3n99.RouteOptimizationResult>(data['data']);
    }
    if (dataClassName == 'SafarException') {
      return deserialize<_i4xgzn8r.SafarException>(data['data']);
    }
    if (dataClassName == 'StopType') {
      return deserialize<_imm3t8y2.StopType>(data['data']);
    }
    if (dataClassName == 'User') {
      return deserialize<_iv73i78m.User>(data['data']);
    }
    if (dataClassName == 'Vehicle') {
      return deserialize<_imszitsy.Vehicle>(data['data']);
    }
    if (dataClassName == 'VerificationStatus') {
      return deserialize<_i6gc4kpj.VerificationStatus>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'safar';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

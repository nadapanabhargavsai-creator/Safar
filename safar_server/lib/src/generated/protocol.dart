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
import 'package:safar_server/src/generated/driver_ride_summary.dart'
    as _i2l8tqqs;
import 'package:safar_server/src/generated/match_candidate.dart' as _ig448nn8;
import 'package:safar_server/src/generated/passenger_journey_view.dart'
    as _ik4tedqu;
import 'package:safar_server/src/generated/passenger_request.dart' as _iaigurk6;
import 'package:safar_server/src/generated/ride.dart' as _ifvvc0oj;
import 'package:safar_server/src/generated/ride_details_result.dart'
    as _itlpcq6b;
import 'package:safar_server/src/generated/user.dart' as _iou5hyfp;
import 'package:safar_server/src/generated/vehicle.dart' as _iu9kbid2;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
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
import 'user_credential.dart' as _ixguncwz;
import 'user_session.dart' as _i83vr064;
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
export 'user_credential.dart';
export 'user_session.dart';
export 'vehicle.dart';
export 'verification_status.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ijms0mtk.AuthSessionResult>,
          _is.getType<_i8p0gino.CompatibilityBreakdown>,
          _is.getType<_ihp8fs26.DriverJoinRequestView>,
          _is.getType<_iu8qwki3.DriverRideSummary>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ikpil6ki.BackendHealth>,
          _is.getType<_iofbhpgx.MatchCandidate>,
          _is.getType<_it51em12.MultiPassengerPlan>,
          _is.getType<_ig6mmkl5.PassengerCostBreakdown>,
          _is.getType<_il2ni4dt.PassengerJourneyView>,
          _is.getType<_iydfy83x.PassengerRequest>,
          _is.getType<_icmj3r7t.PassengerRequestStatus>,
          _is.getType<_it1t7ij7.RecurringSchedule>,
          _is.getType<_igk99k6l.Ride>,
          _is.getType<_idre8ssp.RideDetailsResult>,
          _is.getType<_ije9ax5x.RideMatch>,
          _is.getType<_ir8plw6e.RideMatchStatus>,
          _is.getType<_i68drtv8.RideStatus>,
          _is.getType<_iuewqipb.RideStop>,
          _is.getType<_imku3n99.RouteOptimizationResult>,
          _is.getType<_i4xgzn8r.SafarException>,
          _is.getType<_imm3t8y2.StopType>,
          _is.getType<_iv73i78m.User>,
          _is.getType<_ixguncwz.UserCredential>,
          _is.getType<_i83vr064.UserSession>,
          _is.getType<_imszitsy.Vehicle>,
          _is.getType<_i6gc4kpj.VerificationStatus>,
          _is.getType<_ijms0mtk.AuthSessionResult?>,
          _is.getType<_i8p0gino.CompatibilityBreakdown?>,
          _is.getType<_ihp8fs26.DriverJoinRequestView?>,
          _is.getType<_iu8qwki3.DriverRideSummary?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ikpil6ki.BackendHealth?>,
          _is.getType<_iofbhpgx.MatchCandidate?>,
          _is.getType<_it51em12.MultiPassengerPlan?>,
          _is.getType<_ig6mmkl5.PassengerCostBreakdown?>,
          _is.getType<_il2ni4dt.PassengerJourneyView?>,
          _is.getType<_iydfy83x.PassengerRequest?>,
          _is.getType<_icmj3r7t.PassengerRequestStatus?>,
          _is.getType<_it1t7ij7.RecurringSchedule?>,
          _is.getType<_igk99k6l.Ride?>,
          _is.getType<_idre8ssp.RideDetailsResult?>,
          _is.getType<_ije9ax5x.RideMatch?>,
          _is.getType<_ir8plw6e.RideMatchStatus?>,
          _is.getType<_i68drtv8.RideStatus?>,
          _is.getType<_iuewqipb.RideStop?>,
          _is.getType<_imku3n99.RouteOptimizationResult?>,
          _is.getType<_i4xgzn8r.SafarException?>,
          _is.getType<_imm3t8y2.StopType?>,
          _is.getType<_iv73i78m.User?>,
          _is.getType<_ixguncwz.UserCredential?>,
          _is.getType<_i83vr064.UserSession?>,
          _is.getType<_imszitsy.Vehicle?>,
          _is.getType<_i6gc4kpj.VerificationStatus?>,
          _is.getType<List<String>>,
          _is.getType<List<_iuewqipb.RideStop>>,
          _is.getType<List<_ihp8fs26.DriverJoinRequestView>>,
          _is.getType<List<_iv73i78m.User>>,
          _is.getType<List<_iydfy83x.PassengerRequest>>,
          _is.getType<List<_ig6mmkl5.PassengerCostBreakdown>>,
          _is.getType<List<int>>,
          _is.getType<List<_ig448nn8.MatchCandidate>>,
          _is.getType<List<int>>,
          _is.getType<List<_iaigurk6.PassengerRequest>>,
          _is.getType<List<_ik4tedqu.PassengerJourneyView>>,
          _is.getType<List<_ifvvc0oj.Ride>>,
          _is.getType<List<_itlpcq6b.RideDetailsResult>>,
          _is.getType<List<_i2l8tqqs.DriverRideSummary>>,
          _is.getType<List<_iou5hyfp.User>>,
          _is.getType<List<_iu9kbid2.Vehicle>>,
        ],
        modules: const [_isp.Protocol.new],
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
          'UserCredential',
          'UserSession',
          'Vehicle',
          'VerificationStatus',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'passenger_request',
      dartName: 'PassengerRequest',
      schema: 'public',
      module: 'safar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'passengerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLocation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'destination',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'departureTime',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'flexibleMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'passengerCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:PassengerRequestStatus',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'passenger_request_fk_0',
          columns: ['passengerId'],
          referenceTable: 'safar_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'passenger_req_passenger_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'passengerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'passenger_req_status_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departureTime',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'recurring_schedule',
      dartName: 'RecurringSchedule',
      schema: 'public',
      module: 'safar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLocation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'destination',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'daysOfWeek',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<int>',
        ),
        _isp.ColumnDefinition(
          name: 'departureMinutesFromMidnight',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'flexibleMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'seatsOrPassengers',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'recurring_schedule_fk_0',
          columns: ['userId'],
          referenceTable: 'safar_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recurring_schedule_fk_1',
          columns: ['vehicleId'],
          referenceTable: 'vehicle',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'recurring_schedule_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride',
      dartName: 'Ride',
      schema: 'public',
      module: 'safar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'driverId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLocation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'destination',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'departureTime',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'flexibleMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'availableSeats',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'maximumDetourKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RideStatus',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_fk_0',
          columns: ['driverId'],
          referenceTable: 'safar_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_fk_1',
          columns: ['vehicleId'],
          referenceTable: 'vehicle',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_driver_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'driverId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_status_departure_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departureTime',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_match',
      dartName: 'RideMatch',
      schema: 'public',
      module: 'safar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'passengerRequestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'passengerIds',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<int>',
        ),
        _isp.ColumnDefinition(
          name: 'optimizedStops',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedDistance',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedDuration',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedCost',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'compatibilityScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RideMatchStatus',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_match_fk_0',
          columns: ['rideId'],
          referenceTable: 'ride',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_match_fk_1',
          columns: ['passengerRequestId'],
          referenceTable: 'passenger_request',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_match_ride_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_match_request_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'passengerRequestId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_stop',
      dartName: 'RideStop',
      schema: 'public',
      module: 'safar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'passengerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'location',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'stopType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:StopType',
        ),
        _isp.ColumnDefinition(
          name: 'stopSequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_stop_fk_0',
          columns: ['rideId'],
          referenceTable: 'ride',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_stop_fk_1',
          columns: ['passengerId'],
          referenceTable: 'safar_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_stop_ride_seq_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'stopSequence',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'safar_user',
      dartName: 'User',
      schema: 'public',
      module: 'safar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'college',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'profileImage',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'verificationStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:VerificationStatus',
        ),
        _isp.ColumnDefinition(
          name: 'rating',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'safar_user_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'safar_user_college_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'college',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_credential',
      dartName: 'UserCredential',
      schema: 'public',
      module: 'safar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'passwordHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'salt',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_credential_fk_0',
          columns: ['userId'],
          referenceTable: 'safar_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_credential_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_session',
      dartName: 'UserSession',
      schema: 'public',
      module: 'safar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'tokenHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_session_fk_0',
          columns: ['userId'],
          referenceTable: 'safar_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_session_token_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tokenHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_session_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'vehicle',
      dartName: 'Vehicle',
      schema: 'public',
      module: 'safar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleModel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'registrationNumber',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'totalSeats',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'vehicle_fk_0',
          columns: ['ownerId'],
          referenceTable: 'safar_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'vehicle_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'vehicle_reg_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'registrationNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _ixguncwz.UserCredential) {
      return _ixguncwz.UserCredential.fromJson(data) as T;
    }
    if (t == _i83vr064.UserSession) {
      return _i83vr064.UserSession.fromJson(data) as T;
    }
    if (t == _imszitsy.Vehicle) {
      return _imszitsy.Vehicle.fromJson(data) as T;
    }
    if (t == _i6gc4kpj.VerificationStatus) {
      return _i6gc4kpj.VerificationStatus.fromJson(data) as T;
    }
    if (t == _is.getType<_ijms0mtk.AuthSessionResult?>()) {
      return (data != null ? _ijms0mtk.AuthSessionResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i8p0gino.CompatibilityBreakdown?>()) {
      return (data != null
              ? _i8p0gino.CompatibilityBreakdown.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihp8fs26.DriverJoinRequestView?>()) {
      return (data != null
              ? _ihp8fs26.DriverJoinRequestView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iu8qwki3.DriverRideSummary?>()) {
      return (data != null ? _iu8qwki3.DriverRideSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikpil6ki.BackendHealth?>()) {
      return (data != null ? _ikpil6ki.BackendHealth.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iofbhpgx.MatchCandidate?>()) {
      return (data != null ? _iofbhpgx.MatchCandidate.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_it51em12.MultiPassengerPlan?>()) {
      return (data != null ? _it51em12.MultiPassengerPlan.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ig6mmkl5.PassengerCostBreakdown?>()) {
      return (data != null
              ? _ig6mmkl5.PassengerCostBreakdown.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_il2ni4dt.PassengerJourneyView?>()) {
      return (data != null
              ? _il2ni4dt.PassengerJourneyView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iydfy83x.PassengerRequest?>()) {
      return (data != null ? _iydfy83x.PassengerRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icmj3r7t.PassengerRequestStatus?>()) {
      return (data != null
              ? _icmj3r7t.PassengerRequestStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_it1t7ij7.RecurringSchedule?>()) {
      return (data != null ? _it1t7ij7.RecurringSchedule.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igk99k6l.Ride?>()) {
      return (data != null ? _igk99k6l.Ride.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idre8ssp.RideDetailsResult?>()) {
      return (data != null ? _idre8ssp.RideDetailsResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ije9ax5x.RideMatch?>()) {
      return (data != null ? _ije9ax5x.RideMatch.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir8plw6e.RideMatchStatus?>()) {
      return (data != null ? _ir8plw6e.RideMatchStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i68drtv8.RideStatus?>()) {
      return (data != null ? _i68drtv8.RideStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuewqipb.RideStop?>()) {
      return (data != null ? _iuewqipb.RideStop.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imku3n99.RouteOptimizationResult?>()) {
      return (data != null
              ? _imku3n99.RouteOptimizationResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i4xgzn8r.SafarException?>()) {
      return (data != null ? _i4xgzn8r.SafarException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imm3t8y2.StopType?>()) {
      return (data != null ? _imm3t8y2.StopType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iv73i78m.User?>()) {
      return (data != null ? _iv73i78m.User.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixguncwz.UserCredential?>()) {
      return (data != null ? _ixguncwz.UserCredential.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i83vr064.UserSession?>()) {
      return (data != null ? _i83vr064.UserSession.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imszitsy.Vehicle?>()) {
      return (data != null ? _imszitsy.Vehicle.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6gc4kpj.VerificationStatus?>()) {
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
    if (t == List<_ig448nn8.MatchCandidate>) {
      return (data as List)
              .map((e) => deserialize<_ig448nn8.MatchCandidate>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_iaigurk6.PassengerRequest>) {
      return (data as List)
              .map((e) => deserialize<_iaigurk6.PassengerRequest>(e))
              .toList()
          as T;
    }
    if (t == List<_ik4tedqu.PassengerJourneyView>) {
      return (data as List)
              .map((e) => deserialize<_ik4tedqu.PassengerJourneyView>(e))
              .toList()
          as T;
    }
    if (t == List<_ifvvc0oj.Ride>) {
      return (data as List).map((e) => deserialize<_ifvvc0oj.Ride>(e)).toList()
          as T;
    }
    if (t == List<_itlpcq6b.RideDetailsResult>) {
      return (data as List)
              .map((e) => deserialize<_itlpcq6b.RideDetailsResult>(e))
              .toList()
          as T;
    }
    if (t == List<_i2l8tqqs.DriverRideSummary>) {
      return (data as List)
              .map((e) => deserialize<_i2l8tqqs.DriverRideSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_iou5hyfp.User>) {
      return (data as List).map((e) => deserialize<_iou5hyfp.User>(e)).toList()
          as T;
    }
    if (t == List<_iu9kbid2.Vehicle>) {
      return (data as List)
              .map((e) => deserialize<_iu9kbid2.Vehicle>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
      _ixguncwz.UserCredential => 'UserCredential',
      _i83vr064.UserSession => 'UserSession',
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
      case _ixguncwz.UserCredential():
        return 'UserCredential';
      case _i83vr064.UserSession():
        return 'UserSession';
      case _imszitsy.Vehicle():
        return 'Vehicle';
      case _i6gc4kpj.VerificationStatus():
        return 'VerificationStatus';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName == 'UserCredential') {
      return deserialize<_ixguncwz.UserCredential>(data['data']);
    }
    if (dataClassName == 'UserSession') {
      return deserialize<_i83vr064.UserSession>(data['data']);
    }
    if (dataClassName == 'Vehicle') {
      return deserialize<_imszitsy.Vehicle>(data['data']);
    }
    if (dataClassName == 'VerificationStatus') {
      return deserialize<_i6gc4kpj.VerificationStatus>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iydfy83x.PassengerRequest:
        return _iydfy83x.PassengerRequest.t;
      case _it1t7ij7.RecurringSchedule:
        return _it1t7ij7.RecurringSchedule.t;
      case _igk99k6l.Ride:
        return _igk99k6l.Ride.t;
      case _ije9ax5x.RideMatch:
        return _ije9ax5x.RideMatch.t;
      case _iuewqipb.RideStop:
        return _iuewqipb.RideStop.t;
      case _iv73i78m.User:
        return _iv73i78m.User.t;
      case _ixguncwz.UserCredential:
        return _ixguncwz.UserCredential.t;
      case _i83vr064.UserSession:
        return _i83vr064.UserSession.t;
      case _imszitsy.Vehicle:
        return _imszitsy.Vehicle.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

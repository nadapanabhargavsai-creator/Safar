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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import 'ride_status.dart' as _i68drtv8;

/// Driver ride offer stored in PostgreSQL.
abstract class Ride implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      departureTime: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureTime'],
      ),
      flexibleMinutes: jsonSerialization['flexibleMinutes'] as int,
      availableSeats: jsonSerialization['availableSeats'] as int,
      maximumDetourKm: (jsonSerialization['maximumDetourKm'] as num).toDouble(),
      status: _i68drtv8.RideStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RideTable();

  static const db = RideRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static RideInclude include() {
    return RideInclude._();
  }

  static RideIncludeList includeList({
    _is.WhereExpressionBuilder<RideTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    RideInclude? include,
  }) {
    return RideIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class RideUpdateTable extends _is.UpdateTable<RideTable> {
  RideUpdateTable(super.table);

  _is.ColumnValue<int, int> driverId(int value) => _is.ColumnValue(
    table.driverId,
    value,
  );

  _is.ColumnValue<int, int> vehicleId(int value) => _is.ColumnValue(
    table.vehicleId,
    value,
  );

  _is.ColumnValue<String, String> pickupLocation(String value) =>
      _is.ColumnValue(
        table.pickupLocation,
        value,
      );

  _is.ColumnValue<String, String> destination(String value) => _is.ColumnValue(
    table.destination,
    value,
  );

  _is.ColumnValue<double, double> pickupLat(double? value) => _is.ColumnValue(
    table.pickupLat,
    value,
  );

  _is.ColumnValue<double, double> pickupLng(double? value) => _is.ColumnValue(
    table.pickupLng,
    value,
  );

  _is.ColumnValue<double, double> destinationLat(double? value) =>
      _is.ColumnValue(
        table.destinationLat,
        value,
      );

  _is.ColumnValue<double, double> destinationLng(double? value) =>
      _is.ColumnValue(
        table.destinationLng,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> departureTime(DateTime value) =>
      _is.ColumnValue(
        table.departureTime,
        value,
      );

  _is.ColumnValue<int, int> flexibleMinutes(int value) => _is.ColumnValue(
    table.flexibleMinutes,
    value,
  );

  _is.ColumnValue<int, int> availableSeats(int value) => _is.ColumnValue(
    table.availableSeats,
    value,
  );

  _is.ColumnValue<double, double> maximumDetourKm(double value) =>
      _is.ColumnValue(
        table.maximumDetourKm,
        value,
      );

  _is.ColumnValue<_i68drtv8.RideStatus, _i68drtv8.RideStatus> status(
    _i68drtv8.RideStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideTable extends _is.Table<int?> {
  RideTable({super.tableRelation}) : super(tableName: 'ride') {
    updateTable = RideUpdateTable(this);
    driverId = _is.ColumnInt(
      'driverId',
      this,
    );
    vehicleId = _is.ColumnInt(
      'vehicleId',
      this,
    );
    pickupLocation = _is.ColumnString(
      'pickupLocation',
      this,
    );
    destination = _is.ColumnString(
      'destination',
      this,
    );
    pickupLat = _is.ColumnDouble(
      'pickupLat',
      this,
    );
    pickupLng = _is.ColumnDouble(
      'pickupLng',
      this,
    );
    destinationLat = _is.ColumnDouble(
      'destinationLat',
      this,
    );
    destinationLng = _is.ColumnDouble(
      'destinationLng',
      this,
    );
    departureTime = _is.ColumnDateTime(
      'departureTime',
      this,
    );
    flexibleMinutes = _is.ColumnInt(
      'flexibleMinutes',
      this,
    );
    availableSeats = _is.ColumnInt(
      'availableSeats',
      this,
    );
    maximumDetourKm = _is.ColumnDouble(
      'maximumDetourKm',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RideUpdateTable updateTable;

  late final _is.ColumnInt driverId;

  late final _is.ColumnInt vehicleId;

  late final _is.ColumnString pickupLocation;

  late final _is.ColumnString destination;

  late final _is.ColumnDouble pickupLat;

  late final _is.ColumnDouble pickupLng;

  late final _is.ColumnDouble destinationLat;

  late final _is.ColumnDouble destinationLng;

  late final _is.ColumnDateTime departureTime;

  late final _is.ColumnInt flexibleMinutes;

  late final _is.ColumnInt availableSeats;

  late final _is.ColumnDouble maximumDetourKm;

  late final _is.ColumnEnum<_i68drtv8.RideStatus> status;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    driverId,
    vehicleId,
    pickupLocation,
    destination,
    pickupLat,
    pickupLng,
    destinationLat,
    destinationLng,
    departureTime,
    flexibleMinutes,
    availableSeats,
    maximumDetourKm,
    status,
    createdAt,
  ];
}

class RideInclude extends _is.IncludeObject {
  RideInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Ride.t;
}

class RideIncludeList extends _is.IncludeList {
  RideIncludeList._({
    _is.WhereExpressionBuilder<RideTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Ride.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Ride.t;
}

class RideRepository {
  const RideRepository._();

  /// Returns a list of [Ride]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Ride>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Ride>(
      where: where?.call(Ride.t),
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Ride]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Ride.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Ride>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Ride>(
      where: where?.call(Ride.t),
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Ride] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Ride?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideTable>? where,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Ride>(
      where: where?.call(Ride.t),
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Ride] by its [id] or null if no such row exists.
  Future<Ride?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Ride>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Ride]s in the list and returns the inserted rows.
  ///
  /// The returned [Ride]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ride>> insert(
    _is.DatabaseSession session,
    List<Ride> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Ride>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Ride] and returns the inserted row.
  ///
  /// The returned [Ride] will have its `id` field set.
  Future<Ride> insertRow(
    _is.DatabaseSession session,
    Ride row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Ride>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Ride]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Ride]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ride>> upsert(
    _is.DatabaseSession session,
    List<Ride> rows, {
    required _is.ColumnSelections<RideTable> conflictColumns,
    _is.ColumnSelections<RideTable>? updateColumns,
    _is.WhereExpressionBuilder<RideTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Ride>(
      rows,
      conflictColumns: conflictColumns(Ride.t),
      updateColumns: updateColumns?.call(Ride.t),
      updateWhere: updateWhere?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Ride] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Ride] will have its `id` field set.
  Future<Ride?> upsertRow(
    _is.DatabaseSession session,
    Ride row, {
    required _is.ColumnSelections<RideTable> conflictColumns,
    _is.ColumnSelections<RideTable>? updateColumns,
    _is.WhereExpressionBuilder<RideTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Ride>(
      row,
      conflictColumns: conflictColumns(Ride.t),
      updateColumns: updateColumns?.call(Ride.t),
      updateWhere: updateWhere?.call(Ride.t),
      transaction: transaction,
    );
  }

  /// Updates all [Ride]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ride>> update(
    _is.DatabaseSession session,
    List<Ride> rows, {
    _is.ColumnSelections<RideTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Ride>(
      rows,
      columns: columns?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Ride]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Ride> updateRow(
    _is.DatabaseSession session,
    Ride row, {
    _is.ColumnSelections<RideTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Ride>(
      row,
      columns: columns?.call(Ride.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Ride] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Ride?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Ride>(
      id,
      columnValues: columnValues(Ride.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Ride]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ride>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Ride>(
      columnValues: columnValues(Ride.t.updateTable),
      where: where(Ride.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Ride]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ride>> delete(
    _is.DatabaseSession session,
    List<Ride> rows, {
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Ride>(
      rows,
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Ride].
  Future<Ride> deleteRow(
    _is.DatabaseSession session,
    Ride row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Ride>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ride>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideTable> where,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Ride>(
      where: where(Ride.t),
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Ride>(
      where: where?.call(Ride.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Ride] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Ride>(
      where: where(Ride.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

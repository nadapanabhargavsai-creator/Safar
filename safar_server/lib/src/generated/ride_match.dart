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
import 'package:safar_server/src/generated/protocol.dart' as _icgxxugj;
import 'package:serverpod/serverpod.dart' as _is;
import 'ride_match_status.dart' as _ir8plw6e;

/// Match and join request linking a ride with passenger(s) and optimized route metrics.
abstract class RideMatch
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideMatch._({
    this.id,
    required this.rideId,
    this.passengerRequestId,
    required this.passengerIds,
    required this.optimizedStops,
    required this.estimatedDistance,
    required this.estimatedDuration,
    required this.estimatedCost,
    required this.compatibilityScore,
    required this.status,
    required this.createdAt,
  });

  factory RideMatch({
    int? id,
    required int rideId,
    int? passengerRequestId,
    required List<int> passengerIds,
    required List<String> optimizedStops,
    required double estimatedDistance,
    required int estimatedDuration,
    required double estimatedCost,
    required double compatibilityScore,
    required _ir8plw6e.RideMatchStatus status,
    required DateTime createdAt,
  }) = _RideMatchImpl;

  factory RideMatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideMatch(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      passengerRequestId: jsonSerialization['passengerRequestId'] as int?,
      passengerIds: _icgxxugj.Protocol().deserialize<List<int>>(
        jsonSerialization['passengerIds'],
      ),
      optimizedStops: _icgxxugj.Protocol().deserialize<List<String>>(
        jsonSerialization['optimizedStops'],
      ),
      estimatedDistance: (jsonSerialization['estimatedDistance'] as num)
          .toDouble(),
      estimatedDuration: jsonSerialization['estimatedDuration'] as int,
      estimatedCost: (jsonSerialization['estimatedCost'] as num).toDouble(),
      compatibilityScore: (jsonSerialization['compatibilityScore'] as num)
          .toDouble(),
      status: _ir8plw6e.RideMatchStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RideMatchTable();

  static const db = RideMatchRepository._();

  @override
  int? id;

  int rideId;

  int? passengerRequestId;

  List<int> passengerIds;

  List<String> optimizedStops;

  double estimatedDistance;

  int estimatedDuration;

  double estimatedCost;

  double compatibilityScore;

  _ir8plw6e.RideMatchStatus status;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideMatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideMatch copyWith({
    int? id,
    int? rideId,
    int? passengerRequestId,
    List<int>? passengerIds,
    List<String>? optimizedStops,
    double? estimatedDistance,
    int? estimatedDuration,
    double? estimatedCost,
    double? compatibilityScore,
    _ir8plw6e.RideMatchStatus? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideMatch',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (passengerRequestId != null) 'passengerRequestId': passengerRequestId,
      'passengerIds': passengerIds.toJson(),
      'optimizedStops': optimizedStops.toJson(),
      'estimatedDistance': estimatedDistance,
      'estimatedDuration': estimatedDuration,
      'estimatedCost': estimatedCost,
      'compatibilityScore': compatibilityScore,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideMatch',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (passengerRequestId != null) 'passengerRequestId': passengerRequestId,
      'passengerIds': passengerIds.toJson(),
      'optimizedStops': optimizedStops.toJson(),
      'estimatedDistance': estimatedDistance,
      'estimatedDuration': estimatedDuration,
      'estimatedCost': estimatedCost,
      'compatibilityScore': compatibilityScore,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static RideMatchInclude include() {
    return RideMatchInclude._();
  }

  static RideMatchIncludeList includeList({
    _is.WhereExpressionBuilder<RideMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    RideMatchInclude? include,
  }) {
    return RideMatchIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideMatchImpl extends RideMatch {
  _RideMatchImpl({
    int? id,
    required int rideId,
    int? passengerRequestId,
    required List<int> passengerIds,
    required List<String> optimizedStops,
    required double estimatedDistance,
    required int estimatedDuration,
    required double estimatedCost,
    required double compatibilityScore,
    required _ir8plw6e.RideMatchStatus status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         rideId: rideId,
         passengerRequestId: passengerRequestId,
         passengerIds: passengerIds,
         optimizedStops: optimizedStops,
         estimatedDistance: estimatedDistance,
         estimatedDuration: estimatedDuration,
         estimatedCost: estimatedCost,
         compatibilityScore: compatibilityScore,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideMatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideMatch copyWith({
    Object? id = _Undefined,
    int? rideId,
    Object? passengerRequestId = _Undefined,
    List<int>? passengerIds,
    List<String>? optimizedStops,
    double? estimatedDistance,
    int? estimatedDuration,
    double? estimatedCost,
    double? compatibilityScore,
    _ir8plw6e.RideMatchStatus? status,
    DateTime? createdAt,
  }) {
    return RideMatch(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      passengerRequestId: passengerRequestId is int?
          ? passengerRequestId
          : this.passengerRequestId,
      passengerIds: passengerIds ?? this.passengerIds.map((e0) => e0).toList(),
      optimizedStops:
          optimizedStops ?? this.optimizedStops.map((e0) => e0).toList(),
      estimatedDistance: estimatedDistance ?? this.estimatedDistance,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      compatibilityScore: compatibilityScore ?? this.compatibilityScore,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideMatchUpdateTable extends _is.UpdateTable<RideMatchTable> {
  RideMatchUpdateTable(super.table);

  _is.ColumnValue<int, int> rideId(int value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<int, int> passengerRequestId(int? value) => _is.ColumnValue(
    table.passengerRequestId,
    value,
  );

  _is.ColumnValue<List<int>, List<int>> passengerIds(List<int> value) =>
      _is.ColumnValue(
        table.passengerIds,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> optimizedStops(
    List<String> value,
  ) => _is.ColumnValue(
    table.optimizedStops,
    value,
  );

  _is.ColumnValue<double, double> estimatedDistance(double value) =>
      _is.ColumnValue(
        table.estimatedDistance,
        value,
      );

  _is.ColumnValue<int, int> estimatedDuration(int value) => _is.ColumnValue(
    table.estimatedDuration,
    value,
  );

  _is.ColumnValue<double, double> estimatedCost(double value) =>
      _is.ColumnValue(
        table.estimatedCost,
        value,
      );

  _is.ColumnValue<double, double> compatibilityScore(double value) =>
      _is.ColumnValue(
        table.compatibilityScore,
        value,
      );

  _is.ColumnValue<_ir8plw6e.RideMatchStatus, _ir8plw6e.RideMatchStatus> status(
    _ir8plw6e.RideMatchStatus value,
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

class RideMatchTable extends _is.Table<int?> {
  RideMatchTable({super.tableRelation}) : super(tableName: 'ride_match') {
    updateTable = RideMatchUpdateTable(this);
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    passengerRequestId = _is.ColumnInt(
      'passengerRequestId',
      this,
    );
    passengerIds = _is.ColumnSerializable<List<int>>(
      'passengerIds',
      this,
    );
    optimizedStops = _is.ColumnSerializable<List<String>>(
      'optimizedStops',
      this,
    );
    estimatedDistance = _is.ColumnDouble(
      'estimatedDistance',
      this,
    );
    estimatedDuration = _is.ColumnInt(
      'estimatedDuration',
      this,
    );
    estimatedCost = _is.ColumnDouble(
      'estimatedCost',
      this,
    );
    compatibilityScore = _is.ColumnDouble(
      'compatibilityScore',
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

  late final RideMatchUpdateTable updateTable;

  late final _is.ColumnInt rideId;

  late final _is.ColumnInt passengerRequestId;

  late final _is.ColumnSerializable<List<int>> passengerIds;

  late final _is.ColumnSerializable<List<String>> optimizedStops;

  late final _is.ColumnDouble estimatedDistance;

  late final _is.ColumnInt estimatedDuration;

  late final _is.ColumnDouble estimatedCost;

  late final _is.ColumnDouble compatibilityScore;

  late final _is.ColumnEnum<_ir8plw6e.RideMatchStatus> status;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    rideId,
    passengerRequestId,
    passengerIds,
    optimizedStops,
    estimatedDistance,
    estimatedDuration,
    estimatedCost,
    compatibilityScore,
    status,
    createdAt,
  ];
}

class RideMatchInclude extends _is.IncludeObject {
  RideMatchInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideMatch.t;
}

class RideMatchIncludeList extends _is.IncludeList {
  RideMatchIncludeList._({
    _is.WhereExpressionBuilder<RideMatchTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideMatch.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideMatch.t;
}

class RideMatchRepository {
  const RideMatchRepository._();

  /// Returns a list of [RideMatch]s matching the given query parameters.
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
  Future<List<RideMatch>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideMatch>(
      where: where?.call(RideMatch.t),
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideMatch]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideMatch.t`.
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
  _ida.Stream<List<RideMatch>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideMatch>(
      where: where?.call(RideMatch.t),
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideMatch] matching the given query parameters.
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
  Future<RideMatch?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideMatchTable>? where,
    int? offset,
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideMatch>(
      where: where?.call(RideMatch.t),
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideMatch] by its [id] or null if no such row exists.
  Future<RideMatch?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideMatch>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideMatch]s in the list and returns the inserted rows.
  ///
  /// The returned [RideMatch]s will have their `id` fields set.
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
  Future<List<RideMatch>> insert(
    _is.DatabaseSession session,
    List<RideMatch> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideMatch>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideMatch] and returns the inserted row.
  ///
  /// The returned [RideMatch] will have its `id` field set.
  Future<RideMatch> insertRow(
    _is.DatabaseSession session,
    RideMatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideMatch>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideMatch]s in the list and returns the resulting rows.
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
  /// The returned [RideMatch]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideMatch>> upsert(
    _is.DatabaseSession session,
    List<RideMatch> rows, {
    required _is.ColumnSelections<RideMatchTable> conflictColumns,
    _is.ColumnSelections<RideMatchTable>? updateColumns,
    _is.WhereExpressionBuilder<RideMatchTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideMatch>(
      rows,
      conflictColumns: conflictColumns(RideMatch.t),
      updateColumns: updateColumns?.call(RideMatch.t),
      updateWhere: updateWhere?.call(RideMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideMatch] and returns the resulting row.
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
  /// The returned [RideMatch] will have its `id` field set.
  Future<RideMatch?> upsertRow(
    _is.DatabaseSession session,
    RideMatch row, {
    required _is.ColumnSelections<RideMatchTable> conflictColumns,
    _is.ColumnSelections<RideMatchTable>? updateColumns,
    _is.WhereExpressionBuilder<RideMatchTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideMatch>(
      row,
      conflictColumns: conflictColumns(RideMatch.t),
      updateColumns: updateColumns?.call(RideMatch.t),
      updateWhere: updateWhere?.call(RideMatch.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideMatch]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideMatch>> update(
    _is.DatabaseSession session,
    List<RideMatch> rows, {
    _is.ColumnSelections<RideMatchTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideMatch>(
      rows,
      columns: columns?.call(RideMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideMatch]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideMatch> updateRow(
    _is.DatabaseSession session,
    RideMatch row, {
    _is.ColumnSelections<RideMatchTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideMatch>(
      row,
      columns: columns?.call(RideMatch.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideMatch] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideMatch?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideMatchUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideMatch>(
      id,
      columnValues: columnValues(RideMatch.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideMatch]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideMatch>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideMatchUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideMatchTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideMatch>(
      columnValues: columnValues(RideMatch.t.updateTable),
      where: where(RideMatch.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideMatch]s in the list and returns the deleted rows.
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
  Future<List<RideMatch>> delete(
    _is.DatabaseSession session,
    List<RideMatch> rows, {
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideMatch>(
      rows,
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideMatch].
  Future<RideMatch> deleteRow(
    _is.DatabaseSession session,
    RideMatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideMatch>(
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
  Future<List<RideMatch>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideMatchTable> where,
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideMatch>(
      where: where(RideMatch.t),
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideMatchTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideMatch>(
      where: where?.call(RideMatch.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideMatch] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideMatchTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideMatch>(
      where: where(RideMatch.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

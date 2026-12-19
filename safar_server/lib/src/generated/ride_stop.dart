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
import 'stop_type.dart' as _imm3t8y2;

/// Ordered pickup/dropoff stop along a shared ride.
abstract class RideStop
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideStop._({
    this.id,
    required this.rideId,
    this.passengerId,
    required this.location,
    required this.stopType,
    required this.stopSequence,
  });

  factory RideStop({
    int? id,
    required int rideId,
    int? passengerId,
    required String location,
    required _imm3t8y2.StopType stopType,
    required int stopSequence,
  }) = _RideStopImpl;

  factory RideStop.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideStop(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      passengerId: jsonSerialization['passengerId'] as int?,
      location: jsonSerialization['location'] as String,
      stopType: _imm3t8y2.StopType.fromJson(
        (jsonSerialization['stopType'] as String),
      ),
      stopSequence: jsonSerialization['stopSequence'] as int,
    );
  }

  static final t = RideStopTable();

  static const db = RideStopRepository._();

  @override
  int? id;

  int rideId;

  int? passengerId;

  String location;

  _imm3t8y2.StopType stopType;

  int stopSequence;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideStop]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideStop copyWith({
    int? id,
    int? rideId,
    int? passengerId,
    String? location,
    _imm3t8y2.StopType? stopType,
    int? stopSequence,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideStop',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (passengerId != null) 'passengerId': passengerId,
      'location': location,
      'stopType': stopType.toJson(),
      'stopSequence': stopSequence,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideStop',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (passengerId != null) 'passengerId': passengerId,
      'location': location,
      'stopType': stopType.toJson(),
      'stopSequence': stopSequence,
    };
  }

  static RideStopInclude include() {
    return RideStopInclude._();
  }

  static RideStopIncludeList includeList({
    _is.WhereExpressionBuilder<RideStopTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideStopTable>? orderBy,
    _is.OrderByListBuilder<RideStopTable>? orderByList,
    RideStopInclude? include,
  }) {
    return RideStopIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideStop.t),
      orderByList: orderByList?.call(RideStop.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideStopImpl extends RideStop {
  _RideStopImpl({
    int? id,
    required int rideId,
    int? passengerId,
    required String location,
    required _imm3t8y2.StopType stopType,
    required int stopSequence,
  }) : super._(
         id: id,
         rideId: rideId,
         passengerId: passengerId,
         location: location,
         stopType: stopType,
         stopSequence: stopSequence,
       );

  /// Returns a shallow copy of this [RideStop]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideStop copyWith({
    Object? id = _Undefined,
    int? rideId,
    Object? passengerId = _Undefined,
    String? location,
    _imm3t8y2.StopType? stopType,
    int? stopSequence,
  }) {
    return RideStop(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      passengerId: passengerId is int? ? passengerId : this.passengerId,
      location: location ?? this.location,
      stopType: stopType ?? this.stopType,
      stopSequence: stopSequence ?? this.stopSequence,
    );
  }
}

class RideStopUpdateTable extends _is.UpdateTable<RideStopTable> {
  RideStopUpdateTable(super.table);

  _is.ColumnValue<int, int> rideId(int value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<int, int> passengerId(int? value) => _is.ColumnValue(
    table.passengerId,
    value,
  );

  _is.ColumnValue<String, String> location(String value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<_imm3t8y2.StopType, _imm3t8y2.StopType> stopType(
    _imm3t8y2.StopType value,
  ) => _is.ColumnValue(
    table.stopType,
    value,
  );

  _is.ColumnValue<int, int> stopSequence(int value) => _is.ColumnValue(
    table.stopSequence,
    value,
  );
}

class RideStopTable extends _is.Table<int?> {
  RideStopTable({super.tableRelation}) : super(tableName: 'ride_stop') {
    updateTable = RideStopUpdateTable(this);
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    passengerId = _is.ColumnInt(
      'passengerId',
      this,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    stopType = _is.ColumnEnum(
      'stopType',
      this,
      _is.EnumSerialization.byName,
    );
    stopSequence = _is.ColumnInt(
      'stopSequence',
      this,
    );
  }

  late final RideStopUpdateTable updateTable;

  late final _is.ColumnInt rideId;

  late final _is.ColumnInt passengerId;

  late final _is.ColumnString location;

  late final _is.ColumnEnum<_imm3t8y2.StopType> stopType;

  late final _is.ColumnInt stopSequence;

  @override
  List<_is.Column> get columns => [
    id,
    rideId,
    passengerId,
    location,
    stopType,
    stopSequence,
  ];
}

class RideStopInclude extends _is.IncludeObject {
  RideStopInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideStop.t;
}

class RideStopIncludeList extends _is.IncludeList {
  RideStopIncludeList._({
    _is.WhereExpressionBuilder<RideStopTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideStop.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideStop.t;
}

class RideStopRepository {
  const RideStopRepository._();

  /// Returns a list of [RideStop]s matching the given query parameters.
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
  Future<List<RideStop>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideStopTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideStopTable>? orderBy,
    _is.OrderByListBuilder<RideStopTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideStop>(
      where: where?.call(RideStop.t),
      orderBy: orderBy?.call(RideStop.t),
      orderByList: orderByList?.call(RideStop.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideStop]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideStop.t`.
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
  _ida.Stream<List<RideStop>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideStopTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideStopTable>? orderBy,
    _is.OrderByListBuilder<RideStopTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideStop>(
      where: where?.call(RideStop.t),
      orderBy: orderBy?.call(RideStop.t),
      orderByList: orderByList?.call(RideStop.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideStop] matching the given query parameters.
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
  Future<RideStop?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideStopTable>? where,
    int? offset,
    _is.OrderByBuilder<RideStopTable>? orderBy,
    _is.OrderByListBuilder<RideStopTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideStop>(
      where: where?.call(RideStop.t),
      orderBy: orderBy?.call(RideStop.t),
      orderByList: orderByList?.call(RideStop.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideStop] by its [id] or null if no such row exists.
  Future<RideStop?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideStop>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideStop]s in the list and returns the inserted rows.
  ///
  /// The returned [RideStop]s will have their `id` fields set.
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
  Future<List<RideStop>> insert(
    _is.DatabaseSession session,
    List<RideStop> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideStop>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideStop] and returns the inserted row.
  ///
  /// The returned [RideStop] will have its `id` field set.
  Future<RideStop> insertRow(
    _is.DatabaseSession session,
    RideStop row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideStop>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideStop]s in the list and returns the resulting rows.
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
  /// The returned [RideStop]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideStop>> upsert(
    _is.DatabaseSession session,
    List<RideStop> rows, {
    required _is.ColumnSelections<RideStopTable> conflictColumns,
    _is.ColumnSelections<RideStopTable>? updateColumns,
    _is.WhereExpressionBuilder<RideStopTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideStop>(
      rows,
      conflictColumns: conflictColumns(RideStop.t),
      updateColumns: updateColumns?.call(RideStop.t),
      updateWhere: updateWhere?.call(RideStop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideStop] and returns the resulting row.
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
  /// The returned [RideStop] will have its `id` field set.
  Future<RideStop?> upsertRow(
    _is.DatabaseSession session,
    RideStop row, {
    required _is.ColumnSelections<RideStopTable> conflictColumns,
    _is.ColumnSelections<RideStopTable>? updateColumns,
    _is.WhereExpressionBuilder<RideStopTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideStop>(
      row,
      conflictColumns: conflictColumns(RideStop.t),
      updateColumns: updateColumns?.call(RideStop.t),
      updateWhere: updateWhere?.call(RideStop.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideStop]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideStop>> update(
    _is.DatabaseSession session,
    List<RideStop> rows, {
    _is.ColumnSelections<RideStopTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideStop>(
      rows,
      columns: columns?.call(RideStop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideStop]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideStop> updateRow(
    _is.DatabaseSession session,
    RideStop row, {
    _is.ColumnSelections<RideStopTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideStop>(
      row,
      columns: columns?.call(RideStop.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideStop] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideStop?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideStopUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideStop>(
      id,
      columnValues: columnValues(RideStop.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideStop]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideStop>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideStopUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideStopTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideStopTable>? orderBy,
    _is.OrderByListBuilder<RideStopTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideStop>(
      columnValues: columnValues(RideStop.t.updateTable),
      where: where(RideStop.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideStop.t),
      orderByList: orderByList?.call(RideStop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideStop]s in the list and returns the deleted rows.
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
  Future<List<RideStop>> delete(
    _is.DatabaseSession session,
    List<RideStop> rows, {
    _is.OrderByBuilder<RideStopTable>? orderBy,
    _is.OrderByListBuilder<RideStopTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideStop>(
      rows,
      orderBy: orderBy?.call(RideStop.t),
      orderByList: orderByList?.call(RideStop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideStop].
  Future<RideStop> deleteRow(
    _is.DatabaseSession session,
    RideStop row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideStop>(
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
  Future<List<RideStop>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideStopTable> where,
    _is.OrderByBuilder<RideStopTable>? orderBy,
    _is.OrderByListBuilder<RideStopTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideStop>(
      where: where(RideStop.t),
      orderBy: orderBy?.call(RideStop.t),
      orderByList: orderByList?.call(RideStop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideStopTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideStop>(
      where: where?.call(RideStop.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideStop] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideStopTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideStop>(
      where: where(RideStop.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

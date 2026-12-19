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

/// Optional stretch feature: recurring campus commute schedule.
abstract class RecurringSchedule
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RecurringSchedule._({
    this.id,
    required this.userId,
    this.vehicleId,
    required this.role,
    required this.pickupLocation,
    required this.destination,
    required this.daysOfWeek,
    required this.departureMinutesFromMidnight,
    required this.flexibleMinutes,
    required this.seatsOrPassengers,
    required this.isActive,
    required this.createdAt,
  });

  factory RecurringSchedule({
    int? id,
    required int userId,
    int? vehicleId,
    required String role,
    required String pickupLocation,
    required String destination,
    required List<int> daysOfWeek,
    required int departureMinutesFromMidnight,
    required int flexibleMinutes,
    required int seatsOrPassengers,
    required bool isActive,
    required DateTime createdAt,
  }) = _RecurringScheduleImpl;

  factory RecurringSchedule.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecurringSchedule(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      vehicleId: jsonSerialization['vehicleId'] as int?,
      role: jsonSerialization['role'] as String,
      pickupLocation: jsonSerialization['pickupLocation'] as String,
      destination: jsonSerialization['destination'] as String,
      daysOfWeek: _icgxxugj.Protocol().deserialize<List<int>>(
        jsonSerialization['daysOfWeek'],
      ),
      departureMinutesFromMidnight:
          jsonSerialization['departureMinutesFromMidnight'] as int,
      flexibleMinutes: jsonSerialization['flexibleMinutes'] as int,
      seatsOrPassengers: jsonSerialization['seatsOrPassengers'] as int,
      isActive: _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RecurringScheduleTable();

  static const db = RecurringScheduleRepository._();

  @override
  int? id;

  int userId;

  int? vehicleId;

  String role;

  String pickupLocation;

  String destination;

  List<int> daysOfWeek;

  int departureMinutesFromMidnight;

  int flexibleMinutes;

  int seatsOrPassengers;

  bool isActive;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RecurringSchedule]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RecurringSchedule copyWith({
    int? id,
    int? userId,
    int? vehicleId,
    String? role,
    String? pickupLocation,
    String? destination,
    List<int>? daysOfWeek,
    int? departureMinutesFromMidnight,
    int? flexibleMinutes,
    int? seatsOrPassengers,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecurringSchedule',
      if (id != null) 'id': id,
      'userId': userId,
      if (vehicleId != null) 'vehicleId': vehicleId,
      'role': role,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'daysOfWeek': daysOfWeek.toJson(),
      'departureMinutesFromMidnight': departureMinutesFromMidnight,
      'flexibleMinutes': flexibleMinutes,
      'seatsOrPassengers': seatsOrPassengers,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecurringSchedule',
      if (id != null) 'id': id,
      'userId': userId,
      if (vehicleId != null) 'vehicleId': vehicleId,
      'role': role,
      'pickupLocation': pickupLocation,
      'destination': destination,
      'daysOfWeek': daysOfWeek.toJson(),
      'departureMinutesFromMidnight': departureMinutesFromMidnight,
      'flexibleMinutes': flexibleMinutes,
      'seatsOrPassengers': seatsOrPassengers,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  static RecurringScheduleInclude include() {
    return RecurringScheduleInclude._();
  }

  static RecurringScheduleIncludeList includeList({
    _is.WhereExpressionBuilder<RecurringScheduleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecurringScheduleTable>? orderBy,
    _is.OrderByListBuilder<RecurringScheduleTable>? orderByList,
    RecurringScheduleInclude? include,
  }) {
    return RecurringScheduleIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecurringSchedule.t),
      orderByList: orderByList?.call(RecurringSchedule.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecurringScheduleImpl extends RecurringSchedule {
  _RecurringScheduleImpl({
    int? id,
    required int userId,
    int? vehicleId,
    required String role,
    required String pickupLocation,
    required String destination,
    required List<int> daysOfWeek,
    required int departureMinutesFromMidnight,
    required int flexibleMinutes,
    required int seatsOrPassengers,
    required bool isActive,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         vehicleId: vehicleId,
         role: role,
         pickupLocation: pickupLocation,
         destination: destination,
         daysOfWeek: daysOfWeek,
         departureMinutesFromMidnight: departureMinutesFromMidnight,
         flexibleMinutes: flexibleMinutes,
         seatsOrPassengers: seatsOrPassengers,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RecurringSchedule]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RecurringSchedule copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? vehicleId = _Undefined,
    String? role,
    String? pickupLocation,
    String? destination,
    List<int>? daysOfWeek,
    int? departureMinutesFromMidnight,
    int? flexibleMinutes,
    int? seatsOrPassengers,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return RecurringSchedule(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      vehicleId: vehicleId is int? ? vehicleId : this.vehicleId,
      role: role ?? this.role,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      destination: destination ?? this.destination,
      daysOfWeek: daysOfWeek ?? this.daysOfWeek.map((e0) => e0).toList(),
      departureMinutesFromMidnight:
          departureMinutesFromMidnight ?? this.departureMinutesFromMidnight,
      flexibleMinutes: flexibleMinutes ?? this.flexibleMinutes,
      seatsOrPassengers: seatsOrPassengers ?? this.seatsOrPassengers,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RecurringScheduleUpdateTable
    extends _is.UpdateTable<RecurringScheduleTable> {
  RecurringScheduleUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> vehicleId(int? value) => _is.ColumnValue(
    table.vehicleId,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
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

  _is.ColumnValue<List<int>, List<int>> daysOfWeek(List<int> value) =>
      _is.ColumnValue(
        table.daysOfWeek,
        value,
      );

  _is.ColumnValue<int, int> departureMinutesFromMidnight(int value) =>
      _is.ColumnValue(
        table.departureMinutesFromMidnight,
        value,
      );

  _is.ColumnValue<int, int> flexibleMinutes(int value) => _is.ColumnValue(
    table.flexibleMinutes,
    value,
  );

  _is.ColumnValue<int, int> seatsOrPassengers(int value) => _is.ColumnValue(
    table.seatsOrPassengers,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RecurringScheduleTable extends _is.Table<int?> {
  RecurringScheduleTable({super.tableRelation})
    : super(tableName: 'recurring_schedule') {
    updateTable = RecurringScheduleUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    vehicleId = _is.ColumnInt(
      'vehicleId',
      this,
    );
    role = _is.ColumnString(
      'role',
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
    daysOfWeek = _is.ColumnSerializable<List<int>>(
      'daysOfWeek',
      this,
    );
    departureMinutesFromMidnight = _is.ColumnInt(
      'departureMinutesFromMidnight',
      this,
    );
    flexibleMinutes = _is.ColumnInt(
      'flexibleMinutes',
      this,
    );
    seatsOrPassengers = _is.ColumnInt(
      'seatsOrPassengers',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RecurringScheduleUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnInt vehicleId;

  late final _is.ColumnString role;

  late final _is.ColumnString pickupLocation;

  late final _is.ColumnString destination;

  late final _is.ColumnSerializable<List<int>> daysOfWeek;

  late final _is.ColumnInt departureMinutesFromMidnight;

  late final _is.ColumnInt flexibleMinutes;

  late final _is.ColumnInt seatsOrPassengers;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    vehicleId,
    role,
    pickupLocation,
    destination,
    daysOfWeek,
    departureMinutesFromMidnight,
    flexibleMinutes,
    seatsOrPassengers,
    isActive,
    createdAt,
  ];
}

class RecurringScheduleInclude extends _is.IncludeObject {
  RecurringScheduleInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RecurringSchedule.t;
}

class RecurringScheduleIncludeList extends _is.IncludeList {
  RecurringScheduleIncludeList._({
    _is.WhereExpressionBuilder<RecurringScheduleTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RecurringSchedule.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RecurringSchedule.t;
}

class RecurringScheduleRepository {
  const RecurringScheduleRepository._();

  /// Returns a list of [RecurringSchedule]s matching the given query parameters.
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
  Future<List<RecurringSchedule>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecurringScheduleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecurringScheduleTable>? orderBy,
    _is.OrderByListBuilder<RecurringScheduleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RecurringSchedule>(
      where: where?.call(RecurringSchedule.t),
      orderBy: orderBy?.call(RecurringSchedule.t),
      orderByList: orderByList?.call(RecurringSchedule.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RecurringSchedule]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RecurringSchedule.t`.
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
  _ida.Stream<List<RecurringSchedule>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecurringScheduleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecurringScheduleTable>? orderBy,
    _is.OrderByListBuilder<RecurringScheduleTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RecurringSchedule>(
      where: where?.call(RecurringSchedule.t),
      orderBy: orderBy?.call(RecurringSchedule.t),
      orderByList: orderByList?.call(RecurringSchedule.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RecurringSchedule] matching the given query parameters.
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
  Future<RecurringSchedule?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecurringScheduleTable>? where,
    int? offset,
    _is.OrderByBuilder<RecurringScheduleTable>? orderBy,
    _is.OrderByListBuilder<RecurringScheduleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RecurringSchedule>(
      where: where?.call(RecurringSchedule.t),
      orderBy: orderBy?.call(RecurringSchedule.t),
      orderByList: orderByList?.call(RecurringSchedule.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RecurringSchedule] by its [id] or null if no such row exists.
  Future<RecurringSchedule?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RecurringSchedule>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RecurringSchedule]s in the list and returns the inserted rows.
  ///
  /// The returned [RecurringSchedule]s will have their `id` fields set.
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
  Future<List<RecurringSchedule>> insert(
    _is.DatabaseSession session,
    List<RecurringSchedule> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RecurringSchedule>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RecurringSchedule] and returns the inserted row.
  ///
  /// The returned [RecurringSchedule] will have its `id` field set.
  Future<RecurringSchedule> insertRow(
    _is.DatabaseSession session,
    RecurringSchedule row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RecurringSchedule>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RecurringSchedule]s in the list and returns the resulting rows.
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
  /// The returned [RecurringSchedule]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecurringSchedule>> upsert(
    _is.DatabaseSession session,
    List<RecurringSchedule> rows, {
    required _is.ColumnSelections<RecurringScheduleTable> conflictColumns,
    _is.ColumnSelections<RecurringScheduleTable>? updateColumns,
    _is.WhereExpressionBuilder<RecurringScheduleTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RecurringSchedule>(
      rows,
      conflictColumns: conflictColumns(RecurringSchedule.t),
      updateColumns: updateColumns?.call(RecurringSchedule.t),
      updateWhere: updateWhere?.call(RecurringSchedule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RecurringSchedule] and returns the resulting row.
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
  /// The returned [RecurringSchedule] will have its `id` field set.
  Future<RecurringSchedule?> upsertRow(
    _is.DatabaseSession session,
    RecurringSchedule row, {
    required _is.ColumnSelections<RecurringScheduleTable> conflictColumns,
    _is.ColumnSelections<RecurringScheduleTable>? updateColumns,
    _is.WhereExpressionBuilder<RecurringScheduleTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RecurringSchedule>(
      row,
      conflictColumns: conflictColumns(RecurringSchedule.t),
      updateColumns: updateColumns?.call(RecurringSchedule.t),
      updateWhere: updateWhere?.call(RecurringSchedule.t),
      transaction: transaction,
    );
  }

  /// Updates all [RecurringSchedule]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecurringSchedule>> update(
    _is.DatabaseSession session,
    List<RecurringSchedule> rows, {
    _is.ColumnSelections<RecurringScheduleTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RecurringSchedule>(
      rows,
      columns: columns?.call(RecurringSchedule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RecurringSchedule]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RecurringSchedule> updateRow(
    _is.DatabaseSession session,
    RecurringSchedule row, {
    _is.ColumnSelections<RecurringScheduleTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RecurringSchedule>(
      row,
      columns: columns?.call(RecurringSchedule.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RecurringSchedule] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RecurringSchedule?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RecurringScheduleUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RecurringSchedule>(
      id,
      columnValues: columnValues(RecurringSchedule.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RecurringSchedule]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecurringSchedule>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RecurringScheduleUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RecurringScheduleTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecurringScheduleTable>? orderBy,
    _is.OrderByListBuilder<RecurringScheduleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RecurringSchedule>(
      columnValues: columnValues(RecurringSchedule.t.updateTable),
      where: where(RecurringSchedule.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecurringSchedule.t),
      orderByList: orderByList?.call(RecurringSchedule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RecurringSchedule]s in the list and returns the deleted rows.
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
  Future<List<RecurringSchedule>> delete(
    _is.DatabaseSession session,
    List<RecurringSchedule> rows, {
    _is.OrderByBuilder<RecurringScheduleTable>? orderBy,
    _is.OrderByListBuilder<RecurringScheduleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RecurringSchedule>(
      rows,
      orderBy: orderBy?.call(RecurringSchedule.t),
      orderByList: orderByList?.call(RecurringSchedule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RecurringSchedule].
  Future<RecurringSchedule> deleteRow(
    _is.DatabaseSession session,
    RecurringSchedule row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RecurringSchedule>(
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
  Future<List<RecurringSchedule>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecurringScheduleTable> where,
    _is.OrderByBuilder<RecurringScheduleTable>? orderBy,
    _is.OrderByListBuilder<RecurringScheduleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RecurringSchedule>(
      where: where(RecurringSchedule.t),
      orderBy: orderBy?.call(RecurringSchedule.t),
      orderByList: orderByList?.call(RecurringSchedule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecurringScheduleTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RecurringSchedule>(
      where: where?.call(RecurringSchedule.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RecurringSchedule] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecurringScheduleTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RecurringSchedule>(
      where: where(RecurringSchedule.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

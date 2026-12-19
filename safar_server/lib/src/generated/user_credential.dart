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

/// Server-only salted password hash for student authentication.
abstract class UserCredential
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserCredential._({
    this.id,
    required this.userId,
    required this.passwordHash,
    required this.salt,
    required this.updatedAt,
  });

  factory UserCredential({
    int? id,
    required int userId,
    required String passwordHash,
    required String salt,
    required DateTime updatedAt,
  }) = _UserCredentialImpl;

  factory UserCredential.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserCredential(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      passwordHash: jsonSerialization['passwordHash'] as String,
      salt: jsonSerialization['salt'] as String,
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = UserCredentialTable();

  static const db = UserCredentialRepository._();

  @override
  int? id;

  int userId;

  String passwordHash;

  String salt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserCredential]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserCredential copyWith({
    int? id,
    int? userId,
    String? passwordHash,
    String? salt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserCredential',
      if (id != null) 'id': id,
      'userId': userId,
      'passwordHash': passwordHash,
      'salt': salt,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static UserCredentialInclude include() {
    return UserCredentialInclude._();
  }

  static UserCredentialIncludeList includeList({
    _is.WhereExpressionBuilder<UserCredentialTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserCredentialTable>? orderBy,
    _is.OrderByListBuilder<UserCredentialTable>? orderByList,
    UserCredentialInclude? include,
  }) {
    return UserCredentialIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserCredential.t),
      orderByList: orderByList?.call(UserCredential.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserCredentialImpl extends UserCredential {
  _UserCredentialImpl({
    int? id,
    required int userId,
    required String passwordHash,
    required String salt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         passwordHash: passwordHash,
         salt: salt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserCredential]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserCredential copyWith({
    Object? id = _Undefined,
    int? userId,
    String? passwordHash,
    String? salt,
    DateTime? updatedAt,
  }) {
    return UserCredential(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      passwordHash: passwordHash ?? this.passwordHash,
      salt: salt ?? this.salt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class UserCredentialUpdateTable extends _is.UpdateTable<UserCredentialTable> {
  UserCredentialUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> passwordHash(String value) => _is.ColumnValue(
    table.passwordHash,
    value,
  );

  _is.ColumnValue<String, String> salt(String value) => _is.ColumnValue(
    table.salt,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class UserCredentialTable extends _is.Table<int?> {
  UserCredentialTable({super.tableRelation})
    : super(tableName: 'user_credential') {
    updateTable = UserCredentialUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    passwordHash = _is.ColumnString(
      'passwordHash',
      this,
    );
    salt = _is.ColumnString(
      'salt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final UserCredentialUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnString passwordHash;

  late final _is.ColumnString salt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    passwordHash,
    salt,
    updatedAt,
  ];
}

class UserCredentialInclude extends _is.IncludeObject {
  UserCredentialInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserCredential.t;
}

class UserCredentialIncludeList extends _is.IncludeList {
  UserCredentialIncludeList._({
    _is.WhereExpressionBuilder<UserCredentialTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserCredential.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserCredential.t;
}

class UserCredentialRepository {
  const UserCredentialRepository._();

  /// Returns a list of [UserCredential]s matching the given query parameters.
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
  Future<List<UserCredential>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserCredentialTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserCredentialTable>? orderBy,
    _is.OrderByListBuilder<UserCredentialTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserCredential>(
      where: where?.call(UserCredential.t),
      orderBy: orderBy?.call(UserCredential.t),
      orderByList: orderByList?.call(UserCredential.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserCredential]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UserCredential.t`.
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
  _ida.Stream<List<UserCredential>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserCredentialTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserCredentialTable>? orderBy,
    _is.OrderByListBuilder<UserCredentialTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserCredential>(
      where: where?.call(UserCredential.t),
      orderBy: orderBy?.call(UserCredential.t),
      orderByList: orderByList?.call(UserCredential.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserCredential] matching the given query parameters.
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
  Future<UserCredential?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserCredentialTable>? where,
    int? offset,
    _is.OrderByBuilder<UserCredentialTable>? orderBy,
    _is.OrderByListBuilder<UserCredentialTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserCredential>(
      where: where?.call(UserCredential.t),
      orderBy: orderBy?.call(UserCredential.t),
      orderByList: orderByList?.call(UserCredential.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserCredential] by its [id] or null if no such row exists.
  Future<UserCredential?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserCredential>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserCredential]s in the list and returns the inserted rows.
  ///
  /// The returned [UserCredential]s will have their `id` fields set.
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
  Future<List<UserCredential>> insert(
    _is.DatabaseSession session,
    List<UserCredential> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserCredential>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserCredential] and returns the inserted row.
  ///
  /// The returned [UserCredential] will have its `id` field set.
  Future<UserCredential> insertRow(
    _is.DatabaseSession session,
    UserCredential row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserCredential>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserCredential]s in the list and returns the resulting rows.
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
  /// The returned [UserCredential]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserCredential>> upsert(
    _is.DatabaseSession session,
    List<UserCredential> rows, {
    required _is.ColumnSelections<UserCredentialTable> conflictColumns,
    _is.ColumnSelections<UserCredentialTable>? updateColumns,
    _is.WhereExpressionBuilder<UserCredentialTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserCredential>(
      rows,
      conflictColumns: conflictColumns(UserCredential.t),
      updateColumns: updateColumns?.call(UserCredential.t),
      updateWhere: updateWhere?.call(UserCredential.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserCredential] and returns the resulting row.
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
  /// The returned [UserCredential] will have its `id` field set.
  Future<UserCredential?> upsertRow(
    _is.DatabaseSession session,
    UserCredential row, {
    required _is.ColumnSelections<UserCredentialTable> conflictColumns,
    _is.ColumnSelections<UserCredentialTable>? updateColumns,
    _is.WhereExpressionBuilder<UserCredentialTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserCredential>(
      row,
      conflictColumns: conflictColumns(UserCredential.t),
      updateColumns: updateColumns?.call(UserCredential.t),
      updateWhere: updateWhere?.call(UserCredential.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserCredential]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserCredential>> update(
    _is.DatabaseSession session,
    List<UserCredential> rows, {
    _is.ColumnSelections<UserCredentialTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserCredential>(
      rows,
      columns: columns?.call(UserCredential.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserCredential]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserCredential> updateRow(
    _is.DatabaseSession session,
    UserCredential row, {
    _is.ColumnSelections<UserCredentialTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserCredential>(
      row,
      columns: columns?.call(UserCredential.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserCredential] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserCredential?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserCredentialUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserCredential>(
      id,
      columnValues: columnValues(UserCredential.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserCredential]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserCredential>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserCredentialUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserCredentialTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserCredentialTable>? orderBy,
    _is.OrderByListBuilder<UserCredentialTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserCredential>(
      columnValues: columnValues(UserCredential.t.updateTable),
      where: where(UserCredential.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserCredential.t),
      orderByList: orderByList?.call(UserCredential.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserCredential]s in the list and returns the deleted rows.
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
  Future<List<UserCredential>> delete(
    _is.DatabaseSession session,
    List<UserCredential> rows, {
    _is.OrderByBuilder<UserCredentialTable>? orderBy,
    _is.OrderByListBuilder<UserCredentialTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserCredential>(
      rows,
      orderBy: orderBy?.call(UserCredential.t),
      orderByList: orderByList?.call(UserCredential.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserCredential].
  Future<UserCredential> deleteRow(
    _is.DatabaseSession session,
    UserCredential row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserCredential>(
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
  Future<List<UserCredential>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserCredentialTable> where,
    _is.OrderByBuilder<UserCredentialTable>? orderBy,
    _is.OrderByListBuilder<UserCredentialTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserCredential>(
      where: where(UserCredential.t),
      orderBy: orderBy?.call(UserCredential.t),
      orderByList: orderByList?.call(UserCredential.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserCredentialTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserCredential>(
      where: where?.call(UserCredential.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserCredential] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserCredentialTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserCredential>(
      where: where(UserCredential.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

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

abstract class CommuteBackupGroupMember
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CommuteBackupGroupMember._({
    this.id,
    required this.groupId,
    required this.userId,
    String? memberRole,
    bool? hasBackupVehicle,
    int? backupSeatCapacity,
    DateTime? joinedAt,
  }) : memberRole = memberRole ?? 'member',
       hasBackupVehicle = hasBackupVehicle ?? false,
       backupSeatCapacity = backupSeatCapacity ?? 0,
       joinedAt = joinedAt ?? DateTime.now();

  factory CommuteBackupGroupMember({
    int? id,
    required int groupId,
    required int userId,
    String? memberRole,
    bool? hasBackupVehicle,
    int? backupSeatCapacity,
    DateTime? joinedAt,
  }) = _CommuteBackupGroupMemberImpl;

  factory CommuteBackupGroupMember.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CommuteBackupGroupMember(
      id: jsonSerialization['id'] as int?,
      groupId: jsonSerialization['groupId'] as int,
      userId: jsonSerialization['userId'] as int,
      memberRole: jsonSerialization['memberRole'] as String?,
      hasBackupVehicle: jsonSerialization['hasBackupVehicle'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['hasBackupVehicle'],
            ),
      backupSeatCapacity: jsonSerialization['backupSeatCapacity'] as int?,
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
    );
  }

  static final t = CommuteBackupGroupMemberTable();

  static const db = CommuteBackupGroupMemberRepository._();

  @override
  int? id;

  int groupId;

  int userId;

  String memberRole;

  bool hasBackupVehicle;

  int backupSeatCapacity;

  DateTime joinedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CommuteBackupGroupMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CommuteBackupGroupMember copyWith({
    int? id,
    int? groupId,
    int? userId,
    String? memberRole,
    bool? hasBackupVehicle,
    int? backupSeatCapacity,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommuteBackupGroupMember',
      if (id != null) 'id': id,
      'groupId': groupId,
      'userId': userId,
      'memberRole': memberRole,
      'hasBackupVehicle': hasBackupVehicle,
      'backupSeatCapacity': backupSeatCapacity,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommuteBackupGroupMember',
      if (id != null) 'id': id,
      'groupId': groupId,
      'userId': userId,
      'memberRole': memberRole,
      'hasBackupVehicle': hasBackupVehicle,
      'backupSeatCapacity': backupSeatCapacity,
      'joinedAt': joinedAt.toJson(),
    };
  }

  static CommuteBackupGroupMemberInclude include() {
    return CommuteBackupGroupMemberInclude._();
  }

  static CommuteBackupGroupMemberIncludeList includeList({
    _is.WhereExpressionBuilder<CommuteBackupGroupMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuteBackupGroupMemberTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupMemberTable>? orderByList,
    CommuteBackupGroupMemberInclude? include,
  }) {
    return CommuteBackupGroupMemberIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommuteBackupGroupMember.t),
      orderByList: orderByList?.call(CommuteBackupGroupMember.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommuteBackupGroupMemberImpl extends CommuteBackupGroupMember {
  _CommuteBackupGroupMemberImpl({
    int? id,
    required int groupId,
    required int userId,
    String? memberRole,
    bool? hasBackupVehicle,
    int? backupSeatCapacity,
    DateTime? joinedAt,
  }) : super._(
         id: id,
         groupId: groupId,
         userId: userId,
         memberRole: memberRole,
         hasBackupVehicle: hasBackupVehicle,
         backupSeatCapacity: backupSeatCapacity,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [CommuteBackupGroupMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CommuteBackupGroupMember copyWith({
    Object? id = _Undefined,
    int? groupId,
    int? userId,
    String? memberRole,
    bool? hasBackupVehicle,
    int? backupSeatCapacity,
    DateTime? joinedAt,
  }) {
    return CommuteBackupGroupMember(
      id: id is int? ? id : this.id,
      groupId: groupId ?? this.groupId,
      userId: userId ?? this.userId,
      memberRole: memberRole ?? this.memberRole,
      hasBackupVehicle: hasBackupVehicle ?? this.hasBackupVehicle,
      backupSeatCapacity: backupSeatCapacity ?? this.backupSeatCapacity,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}

class CommuteBackupGroupMemberUpdateTable
    extends _is.UpdateTable<CommuteBackupGroupMemberTable> {
  CommuteBackupGroupMemberUpdateTable(super.table);

  _is.ColumnValue<int, int> groupId(int value) => _is.ColumnValue(
    table.groupId,
    value,
  );

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> memberRole(String value) => _is.ColumnValue(
    table.memberRole,
    value,
  );

  _is.ColumnValue<bool, bool> hasBackupVehicle(bool value) => _is.ColumnValue(
    table.hasBackupVehicle,
    value,
  );

  _is.ColumnValue<int, int> backupSeatCapacity(int value) => _is.ColumnValue(
    table.backupSeatCapacity,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _is.ColumnValue(
        table.joinedAt,
        value,
      );
}

class CommuteBackupGroupMemberTable extends _is.Table<int?> {
  CommuteBackupGroupMemberTable({super.tableRelation})
    : super(tableName: 'commute_backup_group_member') {
    updateTable = CommuteBackupGroupMemberUpdateTable(this);
    groupId = _is.ColumnInt(
      'groupId',
      this,
    );
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    memberRole = _is.ColumnString(
      'memberRole',
      this,
      hasDefault: true,
    );
    hasBackupVehicle = _is.ColumnBool(
      'hasBackupVehicle',
      this,
      hasDefault: true,
    );
    backupSeatCapacity = _is.ColumnInt(
      'backupSeatCapacity',
      this,
      hasDefault: true,
    );
    joinedAt = _is.ColumnDateTime(
      'joinedAt',
      this,
      hasDefault: true,
    );
  }

  late final CommuteBackupGroupMemberUpdateTable updateTable;

  late final _is.ColumnInt groupId;

  late final _is.ColumnInt userId;

  late final _is.ColumnString memberRole;

  late final _is.ColumnBool hasBackupVehicle;

  late final _is.ColumnInt backupSeatCapacity;

  late final _is.ColumnDateTime joinedAt;

  @override
  List<_is.Column> get columns => [
    id,
    groupId,
    userId,
    memberRole,
    hasBackupVehicle,
    backupSeatCapacity,
    joinedAt,
  ];
}

class CommuteBackupGroupMemberInclude extends _is.IncludeObject {
  CommuteBackupGroupMemberInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CommuteBackupGroupMember.t;
}

class CommuteBackupGroupMemberIncludeList extends _is.IncludeList {
  CommuteBackupGroupMemberIncludeList._({
    _is.WhereExpressionBuilder<CommuteBackupGroupMemberTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CommuteBackupGroupMember.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CommuteBackupGroupMember.t;
}

class CommuteBackupGroupMemberRepository {
  const CommuteBackupGroupMemberRepository._();

  /// Returns a list of [CommuteBackupGroupMember]s matching the given query parameters.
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
  Future<List<CommuteBackupGroupMember>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuteBackupGroupMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuteBackupGroupMemberTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupMemberTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CommuteBackupGroupMember>(
      where: where?.call(CommuteBackupGroupMember.t),
      orderBy: orderBy?.call(CommuteBackupGroupMember.t),
      orderByList: orderByList?.call(CommuteBackupGroupMember.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CommuteBackupGroupMember]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CommuteBackupGroupMember.t`.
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
  _ida.Stream<List<CommuteBackupGroupMember>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuteBackupGroupMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuteBackupGroupMemberTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupMemberTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CommuteBackupGroupMember>(
      where: where?.call(CommuteBackupGroupMember.t),
      orderBy: orderBy?.call(CommuteBackupGroupMember.t),
      orderByList: orderByList?.call(CommuteBackupGroupMember.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CommuteBackupGroupMember] matching the given query parameters.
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
  Future<CommuteBackupGroupMember?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuteBackupGroupMemberTable>? where,
    int? offset,
    _is.OrderByBuilder<CommuteBackupGroupMemberTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupMemberTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CommuteBackupGroupMember>(
      where: where?.call(CommuteBackupGroupMember.t),
      orderBy: orderBy?.call(CommuteBackupGroupMember.t),
      orderByList: orderByList?.call(CommuteBackupGroupMember.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CommuteBackupGroupMember] by its [id] or null if no such row exists.
  Future<CommuteBackupGroupMember?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CommuteBackupGroupMember>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CommuteBackupGroupMember]s in the list and returns the inserted rows.
  ///
  /// The returned [CommuteBackupGroupMember]s will have their `id` fields set.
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
  Future<List<CommuteBackupGroupMember>> insert(
    _is.DatabaseSession session,
    List<CommuteBackupGroupMember> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CommuteBackupGroupMember>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CommuteBackupGroupMember] and returns the inserted row.
  ///
  /// The returned [CommuteBackupGroupMember] will have its `id` field set.
  Future<CommuteBackupGroupMember> insertRow(
    _is.DatabaseSession session,
    CommuteBackupGroupMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CommuteBackupGroupMember>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CommuteBackupGroupMember]s in the list and returns the resulting rows.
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
  /// The returned [CommuteBackupGroupMember]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommuteBackupGroupMember>> upsert(
    _is.DatabaseSession session,
    List<CommuteBackupGroupMember> rows, {
    required _is.ColumnSelections<CommuteBackupGroupMemberTable>
    conflictColumns,
    _is.ColumnSelections<CommuteBackupGroupMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<CommuteBackupGroupMemberTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CommuteBackupGroupMember>(
      rows,
      conflictColumns: conflictColumns(CommuteBackupGroupMember.t),
      updateColumns: updateColumns?.call(CommuteBackupGroupMember.t),
      updateWhere: updateWhere?.call(CommuteBackupGroupMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CommuteBackupGroupMember] and returns the resulting row.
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
  /// The returned [CommuteBackupGroupMember] will have its `id` field set.
  Future<CommuteBackupGroupMember?> upsertRow(
    _is.DatabaseSession session,
    CommuteBackupGroupMember row, {
    required _is.ColumnSelections<CommuteBackupGroupMemberTable>
    conflictColumns,
    _is.ColumnSelections<CommuteBackupGroupMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<CommuteBackupGroupMemberTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CommuteBackupGroupMember>(
      row,
      conflictColumns: conflictColumns(CommuteBackupGroupMember.t),
      updateColumns: updateColumns?.call(CommuteBackupGroupMember.t),
      updateWhere: updateWhere?.call(CommuteBackupGroupMember.t),
      transaction: transaction,
    );
  }

  /// Updates all [CommuteBackupGroupMember]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommuteBackupGroupMember>> update(
    _is.DatabaseSession session,
    List<CommuteBackupGroupMember> rows, {
    _is.ColumnSelections<CommuteBackupGroupMemberTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CommuteBackupGroupMember>(
      rows,
      columns: columns?.call(CommuteBackupGroupMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CommuteBackupGroupMember]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CommuteBackupGroupMember> updateRow(
    _is.DatabaseSession session,
    CommuteBackupGroupMember row, {
    _is.ColumnSelections<CommuteBackupGroupMemberTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CommuteBackupGroupMember>(
      row,
      columns: columns?.call(CommuteBackupGroupMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CommuteBackupGroupMember] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CommuteBackupGroupMember?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CommuteBackupGroupMemberUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CommuteBackupGroupMember>(
      id,
      columnValues: columnValues(CommuteBackupGroupMember.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CommuteBackupGroupMember]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommuteBackupGroupMember>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CommuteBackupGroupMemberUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CommuteBackupGroupMemberTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuteBackupGroupMemberTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CommuteBackupGroupMember>(
      columnValues: columnValues(CommuteBackupGroupMember.t.updateTable),
      where: where(CommuteBackupGroupMember.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommuteBackupGroupMember.t),
      orderByList: orderByList?.call(CommuteBackupGroupMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CommuteBackupGroupMember]s in the list and returns the deleted rows.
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
  Future<List<CommuteBackupGroupMember>> delete(
    _is.DatabaseSession session,
    List<CommuteBackupGroupMember> rows, {
    _is.OrderByBuilder<CommuteBackupGroupMemberTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CommuteBackupGroupMember>(
      rows,
      orderBy: orderBy?.call(CommuteBackupGroupMember.t),
      orderByList: orderByList?.call(CommuteBackupGroupMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CommuteBackupGroupMember].
  Future<CommuteBackupGroupMember> deleteRow(
    _is.DatabaseSession session,
    CommuteBackupGroupMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CommuteBackupGroupMember>(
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
  Future<List<CommuteBackupGroupMember>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommuteBackupGroupMemberTable> where,
    _is.OrderByBuilder<CommuteBackupGroupMemberTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CommuteBackupGroupMember>(
      where: where(CommuteBackupGroupMember.t),
      orderBy: orderBy?.call(CommuteBackupGroupMember.t),
      orderByList: orderByList?.call(CommuteBackupGroupMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuteBackupGroupMemberTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CommuteBackupGroupMember>(
      where: where?.call(CommuteBackupGroupMember.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CommuteBackupGroupMember] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommuteBackupGroupMemberTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CommuteBackupGroupMember>(
      where: where(CommuteBackupGroupMember.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

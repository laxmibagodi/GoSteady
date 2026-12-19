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

abstract class DisputeAuditEvent
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DisputeAuditEvent._({
    this.id,
    required this.disputeId,
    required this.actorUserId,
    required this.action,
    required this.detail,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory DisputeAuditEvent({
    int? id,
    required int disputeId,
    required int actorUserId,
    required String action,
    required String detail,
    DateTime? createdAt,
  }) = _DisputeAuditEventImpl;

  factory DisputeAuditEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return DisputeAuditEvent(
      id: jsonSerialization['id'] as int?,
      disputeId: jsonSerialization['disputeId'] as int,
      actorUserId: jsonSerialization['actorUserId'] as int,
      action: jsonSerialization['action'] as String,
      detail: jsonSerialization['detail'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = DisputeAuditEventTable();

  static const db = DisputeAuditEventRepository._();

  @override
  int? id;

  int disputeId;

  int actorUserId;

  String action;

  String detail;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DisputeAuditEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DisputeAuditEvent copyWith({
    int? id,
    int? disputeId,
    int? actorUserId,
    String? action,
    String? detail,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DisputeAuditEvent',
      if (id != null) 'id': id,
      'disputeId': disputeId,
      'actorUserId': actorUserId,
      'action': action,
      'detail': detail,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DisputeAuditEvent',
      if (id != null) 'id': id,
      'disputeId': disputeId,
      'actorUserId': actorUserId,
      'action': action,
      'detail': detail,
      'createdAt': createdAt.toJson(),
    };
  }

  static DisputeAuditEventInclude include() {
    return DisputeAuditEventInclude._();
  }

  static DisputeAuditEventIncludeList includeList({
    _is.WhereExpressionBuilder<DisputeAuditEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DisputeAuditEventTable>? orderBy,
    _is.OrderByListBuilder<DisputeAuditEventTable>? orderByList,
    DisputeAuditEventInclude? include,
  }) {
    return DisputeAuditEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DisputeAuditEvent.t),
      orderByList: orderByList?.call(DisputeAuditEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DisputeAuditEventImpl extends DisputeAuditEvent {
  _DisputeAuditEventImpl({
    int? id,
    required int disputeId,
    required int actorUserId,
    required String action,
    required String detail,
    DateTime? createdAt,
  }) : super._(
         id: id,
         disputeId: disputeId,
         actorUserId: actorUserId,
         action: action,
         detail: detail,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DisputeAuditEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DisputeAuditEvent copyWith({
    Object? id = _Undefined,
    int? disputeId,
    int? actorUserId,
    String? action,
    String? detail,
    DateTime? createdAt,
  }) {
    return DisputeAuditEvent(
      id: id is int? ? id : this.id,
      disputeId: disputeId ?? this.disputeId,
      actorUserId: actorUserId ?? this.actorUserId,
      action: action ?? this.action,
      detail: detail ?? this.detail,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class DisputeAuditEventUpdateTable
    extends _is.UpdateTable<DisputeAuditEventTable> {
  DisputeAuditEventUpdateTable(super.table);

  _is.ColumnValue<int, int> disputeId(int value) => _is.ColumnValue(
    table.disputeId,
    value,
  );

  _is.ColumnValue<int, int> actorUserId(int value) => _is.ColumnValue(
    table.actorUserId,
    value,
  );

  _is.ColumnValue<String, String> action(String value) => _is.ColumnValue(
    table.action,
    value,
  );

  _is.ColumnValue<String, String> detail(String value) => _is.ColumnValue(
    table.detail,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class DisputeAuditEventTable extends _is.Table<int?> {
  DisputeAuditEventTable({super.tableRelation})
    : super(tableName: 'dispute_audit_event') {
    updateTable = DisputeAuditEventUpdateTable(this);
    disputeId = _is.ColumnInt(
      'disputeId',
      this,
    );
    actorUserId = _is.ColumnInt(
      'actorUserId',
      this,
    );
    action = _is.ColumnString(
      'action',
      this,
    );
    detail = _is.ColumnString(
      'detail',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final DisputeAuditEventUpdateTable updateTable;

  late final _is.ColumnInt disputeId;

  late final _is.ColumnInt actorUserId;

  late final _is.ColumnString action;

  late final _is.ColumnString detail;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    disputeId,
    actorUserId,
    action,
    detail,
    createdAt,
  ];
}

class DisputeAuditEventInclude extends _is.IncludeObject {
  DisputeAuditEventInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DisputeAuditEvent.t;
}

class DisputeAuditEventIncludeList extends _is.IncludeList {
  DisputeAuditEventIncludeList._({
    _is.WhereExpressionBuilder<DisputeAuditEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DisputeAuditEvent.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DisputeAuditEvent.t;
}

class DisputeAuditEventRepository {
  const DisputeAuditEventRepository._();

  /// Returns a list of [DisputeAuditEvent]s matching the given query parameters.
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
  Future<List<DisputeAuditEvent>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DisputeAuditEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DisputeAuditEventTable>? orderBy,
    _is.OrderByListBuilder<DisputeAuditEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DisputeAuditEvent>(
      where: where?.call(DisputeAuditEvent.t),
      orderBy: orderBy?.call(DisputeAuditEvent.t),
      orderByList: orderByList?.call(DisputeAuditEvent.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DisputeAuditEvent]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DisputeAuditEvent.t`.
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
  _ida.Stream<List<DisputeAuditEvent>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DisputeAuditEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DisputeAuditEventTable>? orderBy,
    _is.OrderByListBuilder<DisputeAuditEventTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DisputeAuditEvent>(
      where: where?.call(DisputeAuditEvent.t),
      orderBy: orderBy?.call(DisputeAuditEvent.t),
      orderByList: orderByList?.call(DisputeAuditEvent.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DisputeAuditEvent] matching the given query parameters.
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
  Future<DisputeAuditEvent?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DisputeAuditEventTable>? where,
    int? offset,
    _is.OrderByBuilder<DisputeAuditEventTable>? orderBy,
    _is.OrderByListBuilder<DisputeAuditEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DisputeAuditEvent>(
      where: where?.call(DisputeAuditEvent.t),
      orderBy: orderBy?.call(DisputeAuditEvent.t),
      orderByList: orderByList?.call(DisputeAuditEvent.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DisputeAuditEvent] by its [id] or null if no such row exists.
  Future<DisputeAuditEvent?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DisputeAuditEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DisputeAuditEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [DisputeAuditEvent]s will have their `id` fields set.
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
  Future<List<DisputeAuditEvent>> insert(
    _is.DatabaseSession session,
    List<DisputeAuditEvent> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DisputeAuditEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DisputeAuditEvent] and returns the inserted row.
  ///
  /// The returned [DisputeAuditEvent] will have its `id` field set.
  Future<DisputeAuditEvent> insertRow(
    _is.DatabaseSession session,
    DisputeAuditEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DisputeAuditEvent>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DisputeAuditEvent]s in the list and returns the resulting rows.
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
  /// The returned [DisputeAuditEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DisputeAuditEvent>> upsert(
    _is.DatabaseSession session,
    List<DisputeAuditEvent> rows, {
    required _is.ColumnSelections<DisputeAuditEventTable> conflictColumns,
    _is.ColumnSelections<DisputeAuditEventTable>? updateColumns,
    _is.WhereExpressionBuilder<DisputeAuditEventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DisputeAuditEvent>(
      rows,
      conflictColumns: conflictColumns(DisputeAuditEvent.t),
      updateColumns: updateColumns?.call(DisputeAuditEvent.t),
      updateWhere: updateWhere?.call(DisputeAuditEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DisputeAuditEvent] and returns the resulting row.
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
  /// The returned [DisputeAuditEvent] will have its `id` field set.
  Future<DisputeAuditEvent?> upsertRow(
    _is.DatabaseSession session,
    DisputeAuditEvent row, {
    required _is.ColumnSelections<DisputeAuditEventTable> conflictColumns,
    _is.ColumnSelections<DisputeAuditEventTable>? updateColumns,
    _is.WhereExpressionBuilder<DisputeAuditEventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DisputeAuditEvent>(
      row,
      conflictColumns: conflictColumns(DisputeAuditEvent.t),
      updateColumns: updateColumns?.call(DisputeAuditEvent.t),
      updateWhere: updateWhere?.call(DisputeAuditEvent.t),
      transaction: transaction,
    );
  }

  /// Updates all [DisputeAuditEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DisputeAuditEvent>> update(
    _is.DatabaseSession session,
    List<DisputeAuditEvent> rows, {
    _is.ColumnSelections<DisputeAuditEventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DisputeAuditEvent>(
      rows,
      columns: columns?.call(DisputeAuditEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DisputeAuditEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DisputeAuditEvent> updateRow(
    _is.DatabaseSession session,
    DisputeAuditEvent row, {
    _is.ColumnSelections<DisputeAuditEventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DisputeAuditEvent>(
      row,
      columns: columns?.call(DisputeAuditEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DisputeAuditEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DisputeAuditEvent?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DisputeAuditEventUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DisputeAuditEvent>(
      id,
      columnValues: columnValues(DisputeAuditEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DisputeAuditEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DisputeAuditEvent>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DisputeAuditEventUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<DisputeAuditEventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DisputeAuditEventTable>? orderBy,
    _is.OrderByListBuilder<DisputeAuditEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DisputeAuditEvent>(
      columnValues: columnValues(DisputeAuditEvent.t.updateTable),
      where: where(DisputeAuditEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DisputeAuditEvent.t),
      orderByList: orderByList?.call(DisputeAuditEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DisputeAuditEvent]s in the list and returns the deleted rows.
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
  Future<List<DisputeAuditEvent>> delete(
    _is.DatabaseSession session,
    List<DisputeAuditEvent> rows, {
    _is.OrderByBuilder<DisputeAuditEventTable>? orderBy,
    _is.OrderByListBuilder<DisputeAuditEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DisputeAuditEvent>(
      rows,
      orderBy: orderBy?.call(DisputeAuditEvent.t),
      orderByList: orderByList?.call(DisputeAuditEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DisputeAuditEvent].
  Future<DisputeAuditEvent> deleteRow(
    _is.DatabaseSession session,
    DisputeAuditEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DisputeAuditEvent>(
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
  Future<List<DisputeAuditEvent>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DisputeAuditEventTable> where,
    _is.OrderByBuilder<DisputeAuditEventTable>? orderBy,
    _is.OrderByListBuilder<DisputeAuditEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DisputeAuditEvent>(
      where: where(DisputeAuditEvent.t),
      orderBy: orderBy?.call(DisputeAuditEvent.t),
      orderByList: orderByList?.call(DisputeAuditEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DisputeAuditEventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DisputeAuditEvent>(
      where: where?.call(DisputeAuditEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DisputeAuditEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DisputeAuditEventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DisputeAuditEvent>(
      where: where(DisputeAuditEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

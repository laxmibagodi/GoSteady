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

abstract class RideEvent
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideEvent._({
    this.id,
    required this.rideId,
    this.actorUserId,
    required this.eventType,
    required this.summary,
    this.metadataJson,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory RideEvent({
    int? id,
    required int rideId,
    int? actorUserId,
    required String eventType,
    required String summary,
    String? metadataJson,
    DateTime? createdAt,
  }) = _RideEventImpl;

  factory RideEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideEvent(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      actorUserId: jsonSerialization['actorUserId'] as int?,
      eventType: jsonSerialization['eventType'] as String,
      summary: jsonSerialization['summary'] as String,
      metadataJson: jsonSerialization['metadataJson'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RideEventTable();

  static const db = RideEventRepository._();

  @override
  int? id;

  int rideId;

  int? actorUserId;

  String eventType;

  String summary;

  String? metadataJson;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideEvent copyWith({
    int? id,
    int? rideId,
    int? actorUserId,
    String? eventType,
    String? summary,
    String? metadataJson,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideEvent',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (actorUserId != null) 'actorUserId': actorUserId,
      'eventType': eventType,
      'summary': summary,
      if (metadataJson != null) 'metadataJson': metadataJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideEvent',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (actorUserId != null) 'actorUserId': actorUserId,
      'eventType': eventType,
      'summary': summary,
      if (metadataJson != null) 'metadataJson': metadataJson,
      'createdAt': createdAt.toJson(),
    };
  }

  static RideEventInclude include() {
    return RideEventInclude._();
  }

  static RideEventIncludeList includeList({
    _is.WhereExpressionBuilder<RideEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideEventTable>? orderBy,
    _is.OrderByListBuilder<RideEventTable>? orderByList,
    RideEventInclude? include,
  }) {
    return RideEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideEvent.t),
      orderByList: orderByList?.call(RideEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideEventImpl extends RideEvent {
  _RideEventImpl({
    int? id,
    required int rideId,
    int? actorUserId,
    required String eventType,
    required String summary,
    String? metadataJson,
    DateTime? createdAt,
  }) : super._(
         id: id,
         rideId: rideId,
         actorUserId: actorUserId,
         eventType: eventType,
         summary: summary,
         metadataJson: metadataJson,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideEvent copyWith({
    Object? id = _Undefined,
    int? rideId,
    Object? actorUserId = _Undefined,
    String? eventType,
    String? summary,
    Object? metadataJson = _Undefined,
    DateTime? createdAt,
  }) {
    return RideEvent(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      actorUserId: actorUserId is int? ? actorUserId : this.actorUserId,
      eventType: eventType ?? this.eventType,
      summary: summary ?? this.summary,
      metadataJson: metadataJson is String? ? metadataJson : this.metadataJson,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideEventUpdateTable extends _is.UpdateTable<RideEventTable> {
  RideEventUpdateTable(super.table);

  _is.ColumnValue<int, int> rideId(int value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<int, int> actorUserId(int? value) => _is.ColumnValue(
    table.actorUserId,
    value,
  );

  _is.ColumnValue<String, String> eventType(String value) => _is.ColumnValue(
    table.eventType,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<String, String> metadataJson(String? value) =>
      _is.ColumnValue(
        table.metadataJson,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideEventTable extends _is.Table<int?> {
  RideEventTable({super.tableRelation}) : super(tableName: 'ride_event') {
    updateTable = RideEventUpdateTable(this);
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    actorUserId = _is.ColumnInt(
      'actorUserId',
      this,
    );
    eventType = _is.ColumnString(
      'eventType',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    metadataJson = _is.ColumnString(
      'metadataJson',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final RideEventUpdateTable updateTable;

  late final _is.ColumnInt rideId;

  late final _is.ColumnInt actorUserId;

  late final _is.ColumnString eventType;

  late final _is.ColumnString summary;

  late final _is.ColumnString metadataJson;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    rideId,
    actorUserId,
    eventType,
    summary,
    metadataJson,
    createdAt,
  ];
}

class RideEventInclude extends _is.IncludeObject {
  RideEventInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideEvent.t;
}

class RideEventIncludeList extends _is.IncludeList {
  RideEventIncludeList._({
    _is.WhereExpressionBuilder<RideEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideEvent.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideEvent.t;
}

class RideEventRepository {
  const RideEventRepository._();

  /// Returns a list of [RideEvent]s matching the given query parameters.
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
  Future<List<RideEvent>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideEventTable>? orderBy,
    _is.OrderByListBuilder<RideEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideEvent>(
      where: where?.call(RideEvent.t),
      orderBy: orderBy?.call(RideEvent.t),
      orderByList: orderByList?.call(RideEvent.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideEvent]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideEvent.t`.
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
  _ida.Stream<List<RideEvent>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideEventTable>? orderBy,
    _is.OrderByListBuilder<RideEventTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideEvent>(
      where: where?.call(RideEvent.t),
      orderBy: orderBy?.call(RideEvent.t),
      orderByList: orderByList?.call(RideEvent.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideEvent] matching the given query parameters.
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
  Future<RideEvent?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideEventTable>? where,
    int? offset,
    _is.OrderByBuilder<RideEventTable>? orderBy,
    _is.OrderByListBuilder<RideEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideEvent>(
      where: where?.call(RideEvent.t),
      orderBy: orderBy?.call(RideEvent.t),
      orderByList: orderByList?.call(RideEvent.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideEvent] by its [id] or null if no such row exists.
  Future<RideEvent?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [RideEvent]s will have their `id` fields set.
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
  Future<List<RideEvent>> insert(
    _is.DatabaseSession session,
    List<RideEvent> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideEvent] and returns the inserted row.
  ///
  /// The returned [RideEvent] will have its `id` field set.
  Future<RideEvent> insertRow(
    _is.DatabaseSession session,
    RideEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideEvent>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideEvent]s in the list and returns the resulting rows.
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
  /// The returned [RideEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideEvent>> upsert(
    _is.DatabaseSession session,
    List<RideEvent> rows, {
    required _is.ColumnSelections<RideEventTable> conflictColumns,
    _is.ColumnSelections<RideEventTable>? updateColumns,
    _is.WhereExpressionBuilder<RideEventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideEvent>(
      rows,
      conflictColumns: conflictColumns(RideEvent.t),
      updateColumns: updateColumns?.call(RideEvent.t),
      updateWhere: updateWhere?.call(RideEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideEvent] and returns the resulting row.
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
  /// The returned [RideEvent] will have its `id` field set.
  Future<RideEvent?> upsertRow(
    _is.DatabaseSession session,
    RideEvent row, {
    required _is.ColumnSelections<RideEventTable> conflictColumns,
    _is.ColumnSelections<RideEventTable>? updateColumns,
    _is.WhereExpressionBuilder<RideEventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideEvent>(
      row,
      conflictColumns: conflictColumns(RideEvent.t),
      updateColumns: updateColumns?.call(RideEvent.t),
      updateWhere: updateWhere?.call(RideEvent.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideEvent>> update(
    _is.DatabaseSession session,
    List<RideEvent> rows, {
    _is.ColumnSelections<RideEventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideEvent>(
      rows,
      columns: columns?.call(RideEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideEvent> updateRow(
    _is.DatabaseSession session,
    RideEvent row, {
    _is.ColumnSelections<RideEventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideEvent>(
      row,
      columns: columns?.call(RideEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideEvent?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideEventUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideEvent>(
      id,
      columnValues: columnValues(RideEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideEvent>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideEventUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideEventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideEventTable>? orderBy,
    _is.OrderByListBuilder<RideEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideEvent>(
      columnValues: columnValues(RideEvent.t.updateTable),
      where: where(RideEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideEvent.t),
      orderByList: orderByList?.call(RideEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideEvent]s in the list and returns the deleted rows.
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
  Future<List<RideEvent>> delete(
    _is.DatabaseSession session,
    List<RideEvent> rows, {
    _is.OrderByBuilder<RideEventTable>? orderBy,
    _is.OrderByListBuilder<RideEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideEvent>(
      rows,
      orderBy: orderBy?.call(RideEvent.t),
      orderByList: orderByList?.call(RideEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideEvent].
  Future<RideEvent> deleteRow(
    _is.DatabaseSession session,
    RideEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideEvent>(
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
  Future<List<RideEvent>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideEventTable> where,
    _is.OrderByBuilder<RideEventTable>? orderBy,
    _is.OrderByListBuilder<RideEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideEvent>(
      where: where(RideEvent.t),
      orderBy: orderBy?.call(RideEvent.t),
      orderByList: orderByList?.call(RideEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideEventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideEvent>(
      where: where?.call(RideEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideEventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideEvent>(
      where: where(RideEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

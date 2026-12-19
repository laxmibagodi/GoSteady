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

abstract class ReliabilityEvent
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ReliabilityEvent._({
    this.id,
    required this.userId,
    this.rideId,
    required this.eventType,
    required this.impactWeight,
    bool? verified,
    bool? excludedAsEmergency,
    required this.note,
    DateTime? occurredAt,
  }) : verified = verified ?? true,
       excludedAsEmergency = excludedAsEmergency ?? false,
       occurredAt = occurredAt ?? DateTime.now();

  factory ReliabilityEvent({
    int? id,
    required int userId,
    int? rideId,
    required String eventType,
    required double impactWeight,
    bool? verified,
    bool? excludedAsEmergency,
    required String note,
    DateTime? occurredAt,
  }) = _ReliabilityEventImpl;

  factory ReliabilityEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReliabilityEvent(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      rideId: jsonSerialization['rideId'] as int?,
      eventType: jsonSerialization['eventType'] as String,
      impactWeight: (jsonSerialization['impactWeight'] as num).toDouble(),
      verified: jsonSerialization['verified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['verified']),
      excludedAsEmergency: jsonSerialization['excludedAsEmergency'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['excludedAsEmergency'],
            ),
      note: jsonSerialization['note'] as String,
      occurredAt: jsonSerialization['occurredAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['occurredAt']),
    );
  }

  static final t = ReliabilityEventTable();

  static const db = ReliabilityEventRepository._();

  @override
  int? id;

  int userId;

  int? rideId;

  String eventType;

  double impactWeight;

  bool verified;

  bool excludedAsEmergency;

  String note;

  DateTime occurredAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ReliabilityEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ReliabilityEvent copyWith({
    int? id,
    int? userId,
    int? rideId,
    String? eventType,
    double? impactWeight,
    bool? verified,
    bool? excludedAsEmergency,
    String? note,
    DateTime? occurredAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReliabilityEvent',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      'eventType': eventType,
      'impactWeight': impactWeight,
      'verified': verified,
      'excludedAsEmergency': excludedAsEmergency,
      'note': note,
      'occurredAt': occurredAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReliabilityEvent',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      'eventType': eventType,
      'impactWeight': impactWeight,
      'verified': verified,
      'excludedAsEmergency': excludedAsEmergency,
      'note': note,
      'occurredAt': occurredAt.toJson(),
    };
  }

  static ReliabilityEventInclude include() {
    return ReliabilityEventInclude._();
  }

  static ReliabilityEventIncludeList includeList({
    _is.WhereExpressionBuilder<ReliabilityEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReliabilityEventTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventTable>? orderByList,
    ReliabilityEventInclude? include,
  }) {
    return ReliabilityEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReliabilityEvent.t),
      orderByList: orderByList?.call(ReliabilityEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReliabilityEventImpl extends ReliabilityEvent {
  _ReliabilityEventImpl({
    int? id,
    required int userId,
    int? rideId,
    required String eventType,
    required double impactWeight,
    bool? verified,
    bool? excludedAsEmergency,
    required String note,
    DateTime? occurredAt,
  }) : super._(
         id: id,
         userId: userId,
         rideId: rideId,
         eventType: eventType,
         impactWeight: impactWeight,
         verified: verified,
         excludedAsEmergency: excludedAsEmergency,
         note: note,
         occurredAt: occurredAt,
       );

  /// Returns a shallow copy of this [ReliabilityEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ReliabilityEvent copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? rideId = _Undefined,
    String? eventType,
    double? impactWeight,
    bool? verified,
    bool? excludedAsEmergency,
    String? note,
    DateTime? occurredAt,
  }) {
    return ReliabilityEvent(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      rideId: rideId is int? ? rideId : this.rideId,
      eventType: eventType ?? this.eventType,
      impactWeight: impactWeight ?? this.impactWeight,
      verified: verified ?? this.verified,
      excludedAsEmergency: excludedAsEmergency ?? this.excludedAsEmergency,
      note: note ?? this.note,
      occurredAt: occurredAt ?? this.occurredAt,
    );
  }
}

class ReliabilityEventUpdateTable
    extends _is.UpdateTable<ReliabilityEventTable> {
  ReliabilityEventUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> rideId(int? value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<String, String> eventType(String value) => _is.ColumnValue(
    table.eventType,
    value,
  );

  _is.ColumnValue<double, double> impactWeight(double value) => _is.ColumnValue(
    table.impactWeight,
    value,
  );

  _is.ColumnValue<bool, bool> verified(bool value) => _is.ColumnValue(
    table.verified,
    value,
  );

  _is.ColumnValue<bool, bool> excludedAsEmergency(bool value) =>
      _is.ColumnValue(
        table.excludedAsEmergency,
        value,
      );

  _is.ColumnValue<String, String> note(String value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> occurredAt(DateTime value) =>
      _is.ColumnValue(
        table.occurredAt,
        value,
      );
}

class ReliabilityEventTable extends _is.Table<int?> {
  ReliabilityEventTable({super.tableRelation})
    : super(tableName: 'reliability_event') {
    updateTable = ReliabilityEventUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    eventType = _is.ColumnString(
      'eventType',
      this,
    );
    impactWeight = _is.ColumnDouble(
      'impactWeight',
      this,
    );
    verified = _is.ColumnBool(
      'verified',
      this,
      hasDefault: true,
    );
    excludedAsEmergency = _is.ColumnBool(
      'excludedAsEmergency',
      this,
      hasDefault: true,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    occurredAt = _is.ColumnDateTime(
      'occurredAt',
      this,
      hasDefault: true,
    );
  }

  late final ReliabilityEventUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnInt rideId;

  late final _is.ColumnString eventType;

  late final _is.ColumnDouble impactWeight;

  late final _is.ColumnBool verified;

  late final _is.ColumnBool excludedAsEmergency;

  late final _is.ColumnString note;

  late final _is.ColumnDateTime occurredAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    rideId,
    eventType,
    impactWeight,
    verified,
    excludedAsEmergency,
    note,
    occurredAt,
  ];
}

class ReliabilityEventInclude extends _is.IncludeObject {
  ReliabilityEventInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ReliabilityEvent.t;
}

class ReliabilityEventIncludeList extends _is.IncludeList {
  ReliabilityEventIncludeList._({
    _is.WhereExpressionBuilder<ReliabilityEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ReliabilityEvent.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ReliabilityEvent.t;
}

class ReliabilityEventRepository {
  const ReliabilityEventRepository._();

  /// Returns a list of [ReliabilityEvent]s matching the given query parameters.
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
  Future<List<ReliabilityEvent>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReliabilityEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReliabilityEventTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ReliabilityEvent>(
      where: where?.call(ReliabilityEvent.t),
      orderBy: orderBy?.call(ReliabilityEvent.t),
      orderByList: orderByList?.call(ReliabilityEvent.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ReliabilityEvent]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ReliabilityEvent.t`.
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
  _ida.Stream<List<ReliabilityEvent>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReliabilityEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReliabilityEventTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ReliabilityEvent>(
      where: where?.call(ReliabilityEvent.t),
      orderBy: orderBy?.call(ReliabilityEvent.t),
      orderByList: orderByList?.call(ReliabilityEvent.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ReliabilityEvent] matching the given query parameters.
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
  Future<ReliabilityEvent?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReliabilityEventTable>? where,
    int? offset,
    _is.OrderByBuilder<ReliabilityEventTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ReliabilityEvent>(
      where: where?.call(ReliabilityEvent.t),
      orderBy: orderBy?.call(ReliabilityEvent.t),
      orderByList: orderByList?.call(ReliabilityEvent.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ReliabilityEvent] by its [id] or null if no such row exists.
  Future<ReliabilityEvent?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ReliabilityEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ReliabilityEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [ReliabilityEvent]s will have their `id` fields set.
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
  Future<List<ReliabilityEvent>> insert(
    _is.DatabaseSession session,
    List<ReliabilityEvent> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ReliabilityEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ReliabilityEvent] and returns the inserted row.
  ///
  /// The returned [ReliabilityEvent] will have its `id` field set.
  Future<ReliabilityEvent> insertRow(
    _is.DatabaseSession session,
    ReliabilityEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ReliabilityEvent>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ReliabilityEvent]s in the list and returns the resulting rows.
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
  /// The returned [ReliabilityEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReliabilityEvent>> upsert(
    _is.DatabaseSession session,
    List<ReliabilityEvent> rows, {
    required _is.ColumnSelections<ReliabilityEventTable> conflictColumns,
    _is.ColumnSelections<ReliabilityEventTable>? updateColumns,
    _is.WhereExpressionBuilder<ReliabilityEventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ReliabilityEvent>(
      rows,
      conflictColumns: conflictColumns(ReliabilityEvent.t),
      updateColumns: updateColumns?.call(ReliabilityEvent.t),
      updateWhere: updateWhere?.call(ReliabilityEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ReliabilityEvent] and returns the resulting row.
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
  /// The returned [ReliabilityEvent] will have its `id` field set.
  Future<ReliabilityEvent?> upsertRow(
    _is.DatabaseSession session,
    ReliabilityEvent row, {
    required _is.ColumnSelections<ReliabilityEventTable> conflictColumns,
    _is.ColumnSelections<ReliabilityEventTable>? updateColumns,
    _is.WhereExpressionBuilder<ReliabilityEventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ReliabilityEvent>(
      row,
      conflictColumns: conflictColumns(ReliabilityEvent.t),
      updateColumns: updateColumns?.call(ReliabilityEvent.t),
      updateWhere: updateWhere?.call(ReliabilityEvent.t),
      transaction: transaction,
    );
  }

  /// Updates all [ReliabilityEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReliabilityEvent>> update(
    _is.DatabaseSession session,
    List<ReliabilityEvent> rows, {
    _is.ColumnSelections<ReliabilityEventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ReliabilityEvent>(
      rows,
      columns: columns?.call(ReliabilityEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ReliabilityEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ReliabilityEvent> updateRow(
    _is.DatabaseSession session,
    ReliabilityEvent row, {
    _is.ColumnSelections<ReliabilityEventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ReliabilityEvent>(
      row,
      columns: columns?.call(ReliabilityEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ReliabilityEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ReliabilityEvent?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ReliabilityEventUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ReliabilityEvent>(
      id,
      columnValues: columnValues(ReliabilityEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ReliabilityEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReliabilityEvent>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ReliabilityEventUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ReliabilityEventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReliabilityEventTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ReliabilityEvent>(
      columnValues: columnValues(ReliabilityEvent.t.updateTable),
      where: where(ReliabilityEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReliabilityEvent.t),
      orderByList: orderByList?.call(ReliabilityEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ReliabilityEvent]s in the list and returns the deleted rows.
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
  Future<List<ReliabilityEvent>> delete(
    _is.DatabaseSession session,
    List<ReliabilityEvent> rows, {
    _is.OrderByBuilder<ReliabilityEventTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ReliabilityEvent>(
      rows,
      orderBy: orderBy?.call(ReliabilityEvent.t),
      orderByList: orderByList?.call(ReliabilityEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ReliabilityEvent].
  Future<ReliabilityEvent> deleteRow(
    _is.DatabaseSession session,
    ReliabilityEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ReliabilityEvent>(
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
  Future<List<ReliabilityEvent>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReliabilityEventTable> where,
    _is.OrderByBuilder<ReliabilityEventTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ReliabilityEvent>(
      where: where(ReliabilityEvent.t),
      orderBy: orderBy?.call(ReliabilityEvent.t),
      orderByList: orderByList?.call(ReliabilityEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReliabilityEventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ReliabilityEvent>(
      where: where?.call(ReliabilityEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ReliabilityEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReliabilityEventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ReliabilityEvent>(
      where: where(ReliabilityEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

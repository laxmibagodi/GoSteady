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
import '../enums/recovery_status.dart' as _ig3oek5u;

abstract class RecoveryRequest
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RecoveryRequest._({
    this.id,
    required this.disruptionId,
    required this.originalRideId,
    _ig3oek5u.RecoveryStatus? status,
    required this.affectedPassengers,
    int? recoveredPassengers,
    bool? rescueFallbackUsed,
    this.fallbackGroupId,
    DateTime? startedAt,
    this.completedAt,
    this.avgRecoverySeconds,
    required this.summaryMessage,
  }) : status = status ?? _ig3oek5u.RecoveryStatus.pending,
       recoveredPassengers = recoveredPassengers ?? 0,
       rescueFallbackUsed = rescueFallbackUsed ?? false,
       startedAt = startedAt ?? DateTime.now();

  factory RecoveryRequest({
    int? id,
    required int disruptionId,
    required int originalRideId,
    _ig3oek5u.RecoveryStatus? status,
    required int affectedPassengers,
    int? recoveredPassengers,
    bool? rescueFallbackUsed,
    int? fallbackGroupId,
    DateTime? startedAt,
    DateTime? completedAt,
    double? avgRecoverySeconds,
    required String summaryMessage,
  }) = _RecoveryRequestImpl;

  factory RecoveryRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecoveryRequest(
      id: jsonSerialization['id'] as int?,
      disruptionId: jsonSerialization['disruptionId'] as int,
      originalRideId: jsonSerialization['originalRideId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _ig3oek5u.RecoveryStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      affectedPassengers: jsonSerialization['affectedPassengers'] as int,
      recoveredPassengers: jsonSerialization['recoveredPassengers'] as int?,
      rescueFallbackUsed: jsonSerialization['rescueFallbackUsed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['rescueFallbackUsed'],
            ),
      fallbackGroupId: jsonSerialization['fallbackGroupId'] as int?,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      avgRecoverySeconds: (jsonSerialization['avgRecoverySeconds'] as num?)
          ?.toDouble(),
      summaryMessage: jsonSerialization['summaryMessage'] as String,
    );
  }

  static final t = RecoveryRequestTable();

  static const db = RecoveryRequestRepository._();

  @override
  int? id;

  int disruptionId;

  int originalRideId;

  _ig3oek5u.RecoveryStatus status;

  int affectedPassengers;

  int recoveredPassengers;

  bool rescueFallbackUsed;

  int? fallbackGroupId;

  DateTime startedAt;

  DateTime? completedAt;

  double? avgRecoverySeconds;

  String summaryMessage;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RecoveryRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RecoveryRequest copyWith({
    int? id,
    int? disruptionId,
    int? originalRideId,
    _ig3oek5u.RecoveryStatus? status,
    int? affectedPassengers,
    int? recoveredPassengers,
    bool? rescueFallbackUsed,
    int? fallbackGroupId,
    DateTime? startedAt,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    double? avgRecoverySeconds,
    String? summaryMessage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecoveryRequest',
      if (id != null) 'id': id,
      'disruptionId': disruptionId,
      'originalRideId': originalRideId,
      'status': status.toJson(),
      'affectedPassengers': affectedPassengers,
      'recoveredPassengers': recoveredPassengers,
      'rescueFallbackUsed': rescueFallbackUsed,
      if (fallbackGroupId != null) 'fallbackGroupId': fallbackGroupId,
      'startedAt': startedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      if (avgRecoverySeconds != null) 'avgRecoverySeconds': avgRecoverySeconds,
      'summaryMessage': summaryMessage,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecoveryRequest',
      if (id != null) 'id': id,
      'disruptionId': disruptionId,
      'originalRideId': originalRideId,
      'status': status.toJson(),
      'affectedPassengers': affectedPassengers,
      'recoveredPassengers': recoveredPassengers,
      'rescueFallbackUsed': rescueFallbackUsed,
      if (fallbackGroupId != null) 'fallbackGroupId': fallbackGroupId,
      'startedAt': startedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      if (avgRecoverySeconds != null) 'avgRecoverySeconds': avgRecoverySeconds,
      'summaryMessage': summaryMessage,
    };
  }

  static RecoveryRequestInclude include() {
    return RecoveryRequestInclude._();
  }

  static RecoveryRequestIncludeList includeList({
    _is.WhereExpressionBuilder<RecoveryRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryRequestTable>? orderBy,
    _is.OrderByListBuilder<RecoveryRequestTable>? orderByList,
    RecoveryRequestInclude? include,
  }) {
    return RecoveryRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecoveryRequest.t),
      orderByList: orderByList?.call(RecoveryRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecoveryRequestImpl extends RecoveryRequest {
  _RecoveryRequestImpl({
    int? id,
    required int disruptionId,
    required int originalRideId,
    _ig3oek5u.RecoveryStatus? status,
    required int affectedPassengers,
    int? recoveredPassengers,
    bool? rescueFallbackUsed,
    int? fallbackGroupId,
    DateTime? startedAt,
    DateTime? completedAt,
    double? avgRecoverySeconds,
    required String summaryMessage,
  }) : super._(
         id: id,
         disruptionId: disruptionId,
         originalRideId: originalRideId,
         status: status,
         affectedPassengers: affectedPassengers,
         recoveredPassengers: recoveredPassengers,
         rescueFallbackUsed: rescueFallbackUsed,
         fallbackGroupId: fallbackGroupId,
         startedAt: startedAt,
         completedAt: completedAt,
         avgRecoverySeconds: avgRecoverySeconds,
         summaryMessage: summaryMessage,
       );

  /// Returns a shallow copy of this [RecoveryRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RecoveryRequest copyWith({
    Object? id = _Undefined,
    int? disruptionId,
    int? originalRideId,
    _ig3oek5u.RecoveryStatus? status,
    int? affectedPassengers,
    int? recoveredPassengers,
    bool? rescueFallbackUsed,
    Object? fallbackGroupId = _Undefined,
    DateTime? startedAt,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    Object? avgRecoverySeconds = _Undefined,
    String? summaryMessage,
  }) {
    return RecoveryRequest(
      id: id is int? ? id : this.id,
      disruptionId: disruptionId ?? this.disruptionId,
      originalRideId: originalRideId ?? this.originalRideId,
      status: status ?? this.status,
      affectedPassengers: affectedPassengers ?? this.affectedPassengers,
      recoveredPassengers: recoveredPassengers ?? this.recoveredPassengers,
      rescueFallbackUsed: rescueFallbackUsed ?? this.rescueFallbackUsed,
      fallbackGroupId: fallbackGroupId is int?
          ? fallbackGroupId
          : this.fallbackGroupId,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      avgRecoverySeconds: avgRecoverySeconds is double?
          ? avgRecoverySeconds
          : this.avgRecoverySeconds,
      summaryMessage: summaryMessage ?? this.summaryMessage,
    );
  }
}

class RecoveryRequestUpdateTable extends _is.UpdateTable<RecoveryRequestTable> {
  RecoveryRequestUpdateTable(super.table);

  _is.ColumnValue<int, int> disruptionId(int value) => _is.ColumnValue(
    table.disruptionId,
    value,
  );

  _is.ColumnValue<int, int> originalRideId(int value) => _is.ColumnValue(
    table.originalRideId,
    value,
  );

  _is.ColumnValue<_ig3oek5u.RecoveryStatus, _ig3oek5u.RecoveryStatus> status(
    _ig3oek5u.RecoveryStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> affectedPassengers(int value) => _is.ColumnValue(
    table.affectedPassengers,
    value,
  );

  _is.ColumnValue<int, int> recoveredPassengers(int value) => _is.ColumnValue(
    table.recoveredPassengers,
    value,
  );

  _is.ColumnValue<bool, bool> rescueFallbackUsed(bool value) => _is.ColumnValue(
    table.rescueFallbackUsed,
    value,
  );

  _is.ColumnValue<int, int> fallbackGroupId(int? value) => _is.ColumnValue(
    table.fallbackGroupId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );

  _is.ColumnValue<double, double> avgRecoverySeconds(double? value) =>
      _is.ColumnValue(
        table.avgRecoverySeconds,
        value,
      );

  _is.ColumnValue<String, String> summaryMessage(String value) =>
      _is.ColumnValue(
        table.summaryMessage,
        value,
      );
}

class RecoveryRequestTable extends _is.Table<int?> {
  RecoveryRequestTable({super.tableRelation})
    : super(tableName: 'recovery_request') {
    updateTable = RecoveryRequestUpdateTable(this);
    disruptionId = _is.ColumnInt(
      'disruptionId',
      this,
    );
    originalRideId = _is.ColumnInt(
      'originalRideId',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    affectedPassengers = _is.ColumnInt(
      'affectedPassengers',
      this,
    );
    recoveredPassengers = _is.ColumnInt(
      'recoveredPassengers',
      this,
      hasDefault: true,
    );
    rescueFallbackUsed = _is.ColumnBool(
      'rescueFallbackUsed',
      this,
      hasDefault: true,
    );
    fallbackGroupId = _is.ColumnInt(
      'fallbackGroupId',
      this,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
      hasDefault: true,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
    avgRecoverySeconds = _is.ColumnDouble(
      'avgRecoverySeconds',
      this,
    );
    summaryMessage = _is.ColumnString(
      'summaryMessage',
      this,
    );
  }

  late final RecoveryRequestUpdateTable updateTable;

  late final _is.ColumnInt disruptionId;

  late final _is.ColumnInt originalRideId;

  late final _is.ColumnEnum<_ig3oek5u.RecoveryStatus> status;

  late final _is.ColumnInt affectedPassengers;

  late final _is.ColumnInt recoveredPassengers;

  late final _is.ColumnBool rescueFallbackUsed;

  late final _is.ColumnInt fallbackGroupId;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime completedAt;

  late final _is.ColumnDouble avgRecoverySeconds;

  late final _is.ColumnString summaryMessage;

  @override
  List<_is.Column> get columns => [
    id,
    disruptionId,
    originalRideId,
    status,
    affectedPassengers,
    recoveredPassengers,
    rescueFallbackUsed,
    fallbackGroupId,
    startedAt,
    completedAt,
    avgRecoverySeconds,
    summaryMessage,
  ];
}

class RecoveryRequestInclude extends _is.IncludeObject {
  RecoveryRequestInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RecoveryRequest.t;
}

class RecoveryRequestIncludeList extends _is.IncludeList {
  RecoveryRequestIncludeList._({
    _is.WhereExpressionBuilder<RecoveryRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RecoveryRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RecoveryRequest.t;
}

class RecoveryRequestRepository {
  const RecoveryRequestRepository._();

  /// Returns a list of [RecoveryRequest]s matching the given query parameters.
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
  Future<List<RecoveryRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryRequestTable>? orderBy,
    _is.OrderByListBuilder<RecoveryRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RecoveryRequest>(
      where: where?.call(RecoveryRequest.t),
      orderBy: orderBy?.call(RecoveryRequest.t),
      orderByList: orderByList?.call(RecoveryRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RecoveryRequest]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RecoveryRequest.t`.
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
  _ida.Stream<List<RecoveryRequest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryRequestTable>? orderBy,
    _is.OrderByListBuilder<RecoveryRequestTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RecoveryRequest>(
      where: where?.call(RecoveryRequest.t),
      orderBy: orderBy?.call(RecoveryRequest.t),
      orderByList: orderByList?.call(RecoveryRequest.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RecoveryRequest] matching the given query parameters.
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
  Future<RecoveryRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<RecoveryRequestTable>? orderBy,
    _is.OrderByListBuilder<RecoveryRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RecoveryRequest>(
      where: where?.call(RecoveryRequest.t),
      orderBy: orderBy?.call(RecoveryRequest.t),
      orderByList: orderByList?.call(RecoveryRequest.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RecoveryRequest] by its [id] or null if no such row exists.
  Future<RecoveryRequest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RecoveryRequest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RecoveryRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [RecoveryRequest]s will have their `id` fields set.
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
  Future<List<RecoveryRequest>> insert(
    _is.DatabaseSession session,
    List<RecoveryRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RecoveryRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RecoveryRequest] and returns the inserted row.
  ///
  /// The returned [RecoveryRequest] will have its `id` field set.
  Future<RecoveryRequest> insertRow(
    _is.DatabaseSession session,
    RecoveryRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RecoveryRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RecoveryRequest]s in the list and returns the resulting rows.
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
  /// The returned [RecoveryRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryRequest>> upsert(
    _is.DatabaseSession session,
    List<RecoveryRequest> rows, {
    required _is.ColumnSelections<RecoveryRequestTable> conflictColumns,
    _is.ColumnSelections<RecoveryRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RecoveryRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RecoveryRequest>(
      rows,
      conflictColumns: conflictColumns(RecoveryRequest.t),
      updateColumns: updateColumns?.call(RecoveryRequest.t),
      updateWhere: updateWhere?.call(RecoveryRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RecoveryRequest] and returns the resulting row.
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
  /// The returned [RecoveryRequest] will have its `id` field set.
  Future<RecoveryRequest?> upsertRow(
    _is.DatabaseSession session,
    RecoveryRequest row, {
    required _is.ColumnSelections<RecoveryRequestTable> conflictColumns,
    _is.ColumnSelections<RecoveryRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RecoveryRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RecoveryRequest>(
      row,
      conflictColumns: conflictColumns(RecoveryRequest.t),
      updateColumns: updateColumns?.call(RecoveryRequest.t),
      updateWhere: updateWhere?.call(RecoveryRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [RecoveryRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryRequest>> update(
    _is.DatabaseSession session,
    List<RecoveryRequest> rows, {
    _is.ColumnSelections<RecoveryRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RecoveryRequest>(
      rows,
      columns: columns?.call(RecoveryRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RecoveryRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RecoveryRequest> updateRow(
    _is.DatabaseSession session,
    RecoveryRequest row, {
    _is.ColumnSelections<RecoveryRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RecoveryRequest>(
      row,
      columns: columns?.call(RecoveryRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RecoveryRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RecoveryRequest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RecoveryRequestUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RecoveryRequest>(
      id,
      columnValues: columnValues(RecoveryRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RecoveryRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RecoveryRequestUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RecoveryRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryRequestTable>? orderBy,
    _is.OrderByListBuilder<RecoveryRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RecoveryRequest>(
      columnValues: columnValues(RecoveryRequest.t.updateTable),
      where: where(RecoveryRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecoveryRequest.t),
      orderByList: orderByList?.call(RecoveryRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RecoveryRequest]s in the list and returns the deleted rows.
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
  Future<List<RecoveryRequest>> delete(
    _is.DatabaseSession session,
    List<RecoveryRequest> rows, {
    _is.OrderByBuilder<RecoveryRequestTable>? orderBy,
    _is.OrderByListBuilder<RecoveryRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RecoveryRequest>(
      rows,
      orderBy: orderBy?.call(RecoveryRequest.t),
      orderByList: orderByList?.call(RecoveryRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RecoveryRequest].
  Future<RecoveryRequest> deleteRow(
    _is.DatabaseSession session,
    RecoveryRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RecoveryRequest>(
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
  Future<List<RecoveryRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecoveryRequestTable> where,
    _is.OrderByBuilder<RecoveryRequestTable>? orderBy,
    _is.OrderByListBuilder<RecoveryRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RecoveryRequest>(
      where: where(RecoveryRequest.t),
      orderBy: orderBy?.call(RecoveryRequest.t),
      orderByList: orderByList?.call(RecoveryRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RecoveryRequest>(
      where: where?.call(RecoveryRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RecoveryRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecoveryRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RecoveryRequest>(
      where: where(RecoveryRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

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

abstract class TrustScoreHistory
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TrustScoreHistory._({
    this.id,
    required this.userId,
    this.rideId,
    this.disputeId,
    required this.previousScore,
    required this.newScore,
    required this.delta,
    required this.eventType,
    required this.reason,
    bool? isVerifiedSource,
    DateTime? createdAt,
  }) : isVerifiedSource = isVerifiedSource ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory TrustScoreHistory({
    int? id,
    required int userId,
    int? rideId,
    int? disputeId,
    required double previousScore,
    required double newScore,
    required double delta,
    required String eventType,
    required String reason,
    bool? isVerifiedSource,
    DateTime? createdAt,
  }) = _TrustScoreHistoryImpl;

  factory TrustScoreHistory.fromJson(Map<String, dynamic> jsonSerialization) {
    return TrustScoreHistory(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      rideId: jsonSerialization['rideId'] as int?,
      disputeId: jsonSerialization['disputeId'] as int?,
      previousScore: (jsonSerialization['previousScore'] as num).toDouble(),
      newScore: (jsonSerialization['newScore'] as num).toDouble(),
      delta: (jsonSerialization['delta'] as num).toDouble(),
      eventType: jsonSerialization['eventType'] as String,
      reason: jsonSerialization['reason'] as String,
      isVerifiedSource: jsonSerialization['isVerifiedSource'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isVerifiedSource'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = TrustScoreHistoryTable();

  static const db = TrustScoreHistoryRepository._();

  @override
  int? id;

  int userId;

  int? rideId;

  int? disputeId;

  double previousScore;

  double newScore;

  double delta;

  String eventType;

  String reason;

  bool isVerifiedSource;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TrustScoreHistory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TrustScoreHistory copyWith({
    int? id,
    int? userId,
    int? rideId,
    int? disputeId,
    double? previousScore,
    double? newScore,
    double? delta,
    String? eventType,
    String? reason,
    bool? isVerifiedSource,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TrustScoreHistory',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      if (disputeId != null) 'disputeId': disputeId,
      'previousScore': previousScore,
      'newScore': newScore,
      'delta': delta,
      'eventType': eventType,
      'reason': reason,
      'isVerifiedSource': isVerifiedSource,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TrustScoreHistory',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      if (disputeId != null) 'disputeId': disputeId,
      'previousScore': previousScore,
      'newScore': newScore,
      'delta': delta,
      'eventType': eventType,
      'reason': reason,
      'isVerifiedSource': isVerifiedSource,
      'createdAt': createdAt.toJson(),
    };
  }

  static TrustScoreHistoryInclude include() {
    return TrustScoreHistoryInclude._();
  }

  static TrustScoreHistoryIncludeList includeList({
    _is.WhereExpressionBuilder<TrustScoreHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TrustScoreHistoryTable>? orderBy,
    _is.OrderByListBuilder<TrustScoreHistoryTable>? orderByList,
    TrustScoreHistoryInclude? include,
  }) {
    return TrustScoreHistoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TrustScoreHistory.t),
      orderByList: orderByList?.call(TrustScoreHistory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TrustScoreHistoryImpl extends TrustScoreHistory {
  _TrustScoreHistoryImpl({
    int? id,
    required int userId,
    int? rideId,
    int? disputeId,
    required double previousScore,
    required double newScore,
    required double delta,
    required String eventType,
    required String reason,
    bool? isVerifiedSource,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         rideId: rideId,
         disputeId: disputeId,
         previousScore: previousScore,
         newScore: newScore,
         delta: delta,
         eventType: eventType,
         reason: reason,
         isVerifiedSource: isVerifiedSource,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TrustScoreHistory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TrustScoreHistory copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? rideId = _Undefined,
    Object? disputeId = _Undefined,
    double? previousScore,
    double? newScore,
    double? delta,
    String? eventType,
    String? reason,
    bool? isVerifiedSource,
    DateTime? createdAt,
  }) {
    return TrustScoreHistory(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      rideId: rideId is int? ? rideId : this.rideId,
      disputeId: disputeId is int? ? disputeId : this.disputeId,
      previousScore: previousScore ?? this.previousScore,
      newScore: newScore ?? this.newScore,
      delta: delta ?? this.delta,
      eventType: eventType ?? this.eventType,
      reason: reason ?? this.reason,
      isVerifiedSource: isVerifiedSource ?? this.isVerifiedSource,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class TrustScoreHistoryUpdateTable
    extends _is.UpdateTable<TrustScoreHistoryTable> {
  TrustScoreHistoryUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> rideId(int? value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<int, int> disputeId(int? value) => _is.ColumnValue(
    table.disputeId,
    value,
  );

  _is.ColumnValue<double, double> previousScore(double value) =>
      _is.ColumnValue(
        table.previousScore,
        value,
      );

  _is.ColumnValue<double, double> newScore(double value) => _is.ColumnValue(
    table.newScore,
    value,
  );

  _is.ColumnValue<double, double> delta(double value) => _is.ColumnValue(
    table.delta,
    value,
  );

  _is.ColumnValue<String, String> eventType(String value) => _is.ColumnValue(
    table.eventType,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<bool, bool> isVerifiedSource(bool value) => _is.ColumnValue(
    table.isVerifiedSource,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class TrustScoreHistoryTable extends _is.Table<int?> {
  TrustScoreHistoryTable({super.tableRelation})
    : super(tableName: 'trust_score_history') {
    updateTable = TrustScoreHistoryUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    disputeId = _is.ColumnInt(
      'disputeId',
      this,
    );
    previousScore = _is.ColumnDouble(
      'previousScore',
      this,
    );
    newScore = _is.ColumnDouble(
      'newScore',
      this,
    );
    delta = _is.ColumnDouble(
      'delta',
      this,
    );
    eventType = _is.ColumnString(
      'eventType',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    isVerifiedSource = _is.ColumnBool(
      'isVerifiedSource',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final TrustScoreHistoryUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnInt rideId;

  late final _is.ColumnInt disputeId;

  late final _is.ColumnDouble previousScore;

  late final _is.ColumnDouble newScore;

  late final _is.ColumnDouble delta;

  late final _is.ColumnString eventType;

  late final _is.ColumnString reason;

  late final _is.ColumnBool isVerifiedSource;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    rideId,
    disputeId,
    previousScore,
    newScore,
    delta,
    eventType,
    reason,
    isVerifiedSource,
    createdAt,
  ];
}

class TrustScoreHistoryInclude extends _is.IncludeObject {
  TrustScoreHistoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TrustScoreHistory.t;
}

class TrustScoreHistoryIncludeList extends _is.IncludeList {
  TrustScoreHistoryIncludeList._({
    _is.WhereExpressionBuilder<TrustScoreHistoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TrustScoreHistory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TrustScoreHistory.t;
}

class TrustScoreHistoryRepository {
  const TrustScoreHistoryRepository._();

  /// Returns a list of [TrustScoreHistory]s matching the given query parameters.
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
  Future<List<TrustScoreHistory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TrustScoreHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TrustScoreHistoryTable>? orderBy,
    _is.OrderByListBuilder<TrustScoreHistoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TrustScoreHistory>(
      where: where?.call(TrustScoreHistory.t),
      orderBy: orderBy?.call(TrustScoreHistory.t),
      orderByList: orderByList?.call(TrustScoreHistory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TrustScoreHistory]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TrustScoreHistory.t`.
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
  _ida.Stream<List<TrustScoreHistory>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TrustScoreHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TrustScoreHistoryTable>? orderBy,
    _is.OrderByListBuilder<TrustScoreHistoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TrustScoreHistory>(
      where: where?.call(TrustScoreHistory.t),
      orderBy: orderBy?.call(TrustScoreHistory.t),
      orderByList: orderByList?.call(TrustScoreHistory.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TrustScoreHistory] matching the given query parameters.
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
  Future<TrustScoreHistory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TrustScoreHistoryTable>? where,
    int? offset,
    _is.OrderByBuilder<TrustScoreHistoryTable>? orderBy,
    _is.OrderByListBuilder<TrustScoreHistoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TrustScoreHistory>(
      where: where?.call(TrustScoreHistory.t),
      orderBy: orderBy?.call(TrustScoreHistory.t),
      orderByList: orderByList?.call(TrustScoreHistory.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TrustScoreHistory] by its [id] or null if no such row exists.
  Future<TrustScoreHistory?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TrustScoreHistory>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TrustScoreHistory]s in the list and returns the inserted rows.
  ///
  /// The returned [TrustScoreHistory]s will have their `id` fields set.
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
  Future<List<TrustScoreHistory>> insert(
    _is.DatabaseSession session,
    List<TrustScoreHistory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TrustScoreHistory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TrustScoreHistory] and returns the inserted row.
  ///
  /// The returned [TrustScoreHistory] will have its `id` field set.
  Future<TrustScoreHistory> insertRow(
    _is.DatabaseSession session,
    TrustScoreHistory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TrustScoreHistory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TrustScoreHistory]s in the list and returns the resulting rows.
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
  /// The returned [TrustScoreHistory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TrustScoreHistory>> upsert(
    _is.DatabaseSession session,
    List<TrustScoreHistory> rows, {
    required _is.ColumnSelections<TrustScoreHistoryTable> conflictColumns,
    _is.ColumnSelections<TrustScoreHistoryTable>? updateColumns,
    _is.WhereExpressionBuilder<TrustScoreHistoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TrustScoreHistory>(
      rows,
      conflictColumns: conflictColumns(TrustScoreHistory.t),
      updateColumns: updateColumns?.call(TrustScoreHistory.t),
      updateWhere: updateWhere?.call(TrustScoreHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TrustScoreHistory] and returns the resulting row.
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
  /// The returned [TrustScoreHistory] will have its `id` field set.
  Future<TrustScoreHistory?> upsertRow(
    _is.DatabaseSession session,
    TrustScoreHistory row, {
    required _is.ColumnSelections<TrustScoreHistoryTable> conflictColumns,
    _is.ColumnSelections<TrustScoreHistoryTable>? updateColumns,
    _is.WhereExpressionBuilder<TrustScoreHistoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TrustScoreHistory>(
      row,
      conflictColumns: conflictColumns(TrustScoreHistory.t),
      updateColumns: updateColumns?.call(TrustScoreHistory.t),
      updateWhere: updateWhere?.call(TrustScoreHistory.t),
      transaction: transaction,
    );
  }

  /// Updates all [TrustScoreHistory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TrustScoreHistory>> update(
    _is.DatabaseSession session,
    List<TrustScoreHistory> rows, {
    _is.ColumnSelections<TrustScoreHistoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TrustScoreHistory>(
      rows,
      columns: columns?.call(TrustScoreHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TrustScoreHistory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TrustScoreHistory> updateRow(
    _is.DatabaseSession session,
    TrustScoreHistory row, {
    _is.ColumnSelections<TrustScoreHistoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TrustScoreHistory>(
      row,
      columns: columns?.call(TrustScoreHistory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TrustScoreHistory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TrustScoreHistory?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TrustScoreHistoryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TrustScoreHistory>(
      id,
      columnValues: columnValues(TrustScoreHistory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TrustScoreHistory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TrustScoreHistory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TrustScoreHistoryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<TrustScoreHistoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TrustScoreHistoryTable>? orderBy,
    _is.OrderByListBuilder<TrustScoreHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TrustScoreHistory>(
      columnValues: columnValues(TrustScoreHistory.t.updateTable),
      where: where(TrustScoreHistory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TrustScoreHistory.t),
      orderByList: orderByList?.call(TrustScoreHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TrustScoreHistory]s in the list and returns the deleted rows.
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
  Future<List<TrustScoreHistory>> delete(
    _is.DatabaseSession session,
    List<TrustScoreHistory> rows, {
    _is.OrderByBuilder<TrustScoreHistoryTable>? orderBy,
    _is.OrderByListBuilder<TrustScoreHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TrustScoreHistory>(
      rows,
      orderBy: orderBy?.call(TrustScoreHistory.t),
      orderByList: orderByList?.call(TrustScoreHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TrustScoreHistory].
  Future<TrustScoreHistory> deleteRow(
    _is.DatabaseSession session,
    TrustScoreHistory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TrustScoreHistory>(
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
  Future<List<TrustScoreHistory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TrustScoreHistoryTable> where,
    _is.OrderByBuilder<TrustScoreHistoryTable>? orderBy,
    _is.OrderByListBuilder<TrustScoreHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TrustScoreHistory>(
      where: where(TrustScoreHistory.t),
      orderBy: orderBy?.call(TrustScoreHistory.t),
      orderByList: orderByList?.call(TrustScoreHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TrustScoreHistoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TrustScoreHistory>(
      where: where?.call(TrustScoreHistory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TrustScoreHistory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TrustScoreHistoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TrustScoreHistory>(
      where: where(TrustScoreHistory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

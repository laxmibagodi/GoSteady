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

abstract class RideOutcome
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideOutcome._({
    this.id,
    required this.rideId,
    required this.driverId,
    required this.actualOutcome,
    this.actualCheckIn,
    this.actualCompletion,
    this.cancellationStatus,
    DateTime? verifiedAt,
  }) : verifiedAt = verifiedAt ?? DateTime.now();

  factory RideOutcome({
    int? id,
    required int rideId,
    required int driverId,
    required String actualOutcome,
    DateTime? actualCheckIn,
    DateTime? actualCompletion,
    String? cancellationStatus,
    DateTime? verifiedAt,
  }) = _RideOutcomeImpl;

  factory RideOutcome.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideOutcome(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      driverId: jsonSerialization['driverId'] as int,
      actualOutcome: jsonSerialization['actualOutcome'] as String,
      actualCheckIn: jsonSerialization['actualCheckIn'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['actualCheckIn'],
            ),
      actualCompletion: jsonSerialization['actualCompletion'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['actualCompletion'],
            ),
      cancellationStatus: jsonSerialization['cancellationStatus'] as String?,
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['verifiedAt']),
    );
  }

  static final t = RideOutcomeTable();

  static const db = RideOutcomeRepository._();

  @override
  int? id;

  int rideId;

  int driverId;

  String actualOutcome;

  DateTime? actualCheckIn;

  DateTime? actualCompletion;

  String? cancellationStatus;

  DateTime verifiedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideOutcome]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideOutcome copyWith({
    int? id,
    int? rideId,
    int? driverId,
    String? actualOutcome,
    DateTime? actualCheckIn = const _is.$UndefinedDateTime(),
    DateTime? actualCompletion = const _is.$UndefinedDateTime(),
    String? cancellationStatus,
    DateTime? verifiedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideOutcome',
      if (id != null) 'id': id,
      'rideId': rideId,
      'driverId': driverId,
      'actualOutcome': actualOutcome,
      if (actualCheckIn != null) 'actualCheckIn': actualCheckIn?.toJson(),
      if (actualCompletion != null)
        'actualCompletion': actualCompletion?.toJson(),
      if (cancellationStatus != null) 'cancellationStatus': cancellationStatus,
      'verifiedAt': verifiedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideOutcome',
      if (id != null) 'id': id,
      'rideId': rideId,
      'driverId': driverId,
      'actualOutcome': actualOutcome,
      if (actualCheckIn != null) 'actualCheckIn': actualCheckIn?.toJson(),
      if (actualCompletion != null)
        'actualCompletion': actualCompletion?.toJson(),
      if (cancellationStatus != null) 'cancellationStatus': cancellationStatus,
      'verifiedAt': verifiedAt.toJson(),
    };
  }

  static RideOutcomeInclude include() {
    return RideOutcomeInclude._();
  }

  static RideOutcomeIncludeList includeList({
    _is.WhereExpressionBuilder<RideOutcomeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideOutcomeTable>? orderBy,
    _is.OrderByListBuilder<RideOutcomeTable>? orderByList,
    RideOutcomeInclude? include,
  }) {
    return RideOutcomeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideOutcome.t),
      orderByList: orderByList?.call(RideOutcome.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideOutcomeImpl extends RideOutcome {
  _RideOutcomeImpl({
    int? id,
    required int rideId,
    required int driverId,
    required String actualOutcome,
    DateTime? actualCheckIn,
    DateTime? actualCompletion,
    String? cancellationStatus,
    DateTime? verifiedAt,
  }) : super._(
         id: id,
         rideId: rideId,
         driverId: driverId,
         actualOutcome: actualOutcome,
         actualCheckIn: actualCheckIn,
         actualCompletion: actualCompletion,
         cancellationStatus: cancellationStatus,
         verifiedAt: verifiedAt,
       );

  /// Returns a shallow copy of this [RideOutcome]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideOutcome copyWith({
    Object? id = _Undefined,
    int? rideId,
    int? driverId,
    String? actualOutcome,
    DateTime? actualCheckIn = const _is.$UndefinedDateTime(),
    DateTime? actualCompletion = const _is.$UndefinedDateTime(),
    Object? cancellationStatus = _Undefined,
    DateTime? verifiedAt,
  }) {
    return RideOutcome(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      driverId: driverId ?? this.driverId,
      actualOutcome: actualOutcome ?? this.actualOutcome,
      actualCheckIn: actualCheckIn is _is.UndefinedSentinel
          ? this.actualCheckIn
          : actualCheckIn,
      actualCompletion: actualCompletion is _is.UndefinedSentinel
          ? this.actualCompletion
          : actualCompletion,
      cancellationStatus: cancellationStatus is String?
          ? cancellationStatus
          : this.cancellationStatus,
      verifiedAt: verifiedAt ?? this.verifiedAt,
    );
  }
}

class RideOutcomeUpdateTable extends _is.UpdateTable<RideOutcomeTable> {
  RideOutcomeUpdateTable(super.table);

  _is.ColumnValue<int, int> rideId(int value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<int, int> driverId(int value) => _is.ColumnValue(
    table.driverId,
    value,
  );

  _is.ColumnValue<String, String> actualOutcome(String value) =>
      _is.ColumnValue(
        table.actualOutcome,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> actualCheckIn(DateTime? value) =>
      _is.ColumnValue(
        table.actualCheckIn,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> actualCompletion(DateTime? value) =>
      _is.ColumnValue(
        table.actualCompletion,
        value,
      );

  _is.ColumnValue<String, String> cancellationStatus(String? value) =>
      _is.ColumnValue(
        table.cancellationStatus,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> verifiedAt(DateTime value) =>
      _is.ColumnValue(
        table.verifiedAt,
        value,
      );
}

class RideOutcomeTable extends _is.Table<int?> {
  RideOutcomeTable({super.tableRelation}) : super(tableName: 'ride_outcome') {
    updateTable = RideOutcomeUpdateTable(this);
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    driverId = _is.ColumnInt(
      'driverId',
      this,
    );
    actualOutcome = _is.ColumnString(
      'actualOutcome',
      this,
    );
    actualCheckIn = _is.ColumnDateTime(
      'actualCheckIn',
      this,
    );
    actualCompletion = _is.ColumnDateTime(
      'actualCompletion',
      this,
    );
    cancellationStatus = _is.ColumnString(
      'cancellationStatus',
      this,
    );
    verifiedAt = _is.ColumnDateTime(
      'verifiedAt',
      this,
      hasDefault: true,
    );
  }

  late final RideOutcomeUpdateTable updateTable;

  late final _is.ColumnInt rideId;

  late final _is.ColumnInt driverId;

  late final _is.ColumnString actualOutcome;

  late final _is.ColumnDateTime actualCheckIn;

  late final _is.ColumnDateTime actualCompletion;

  late final _is.ColumnString cancellationStatus;

  late final _is.ColumnDateTime verifiedAt;

  @override
  List<_is.Column> get columns => [
    id,
    rideId,
    driverId,
    actualOutcome,
    actualCheckIn,
    actualCompletion,
    cancellationStatus,
    verifiedAt,
  ];
}

class RideOutcomeInclude extends _is.IncludeObject {
  RideOutcomeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideOutcome.t;
}

class RideOutcomeIncludeList extends _is.IncludeList {
  RideOutcomeIncludeList._({
    _is.WhereExpressionBuilder<RideOutcomeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideOutcome.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideOutcome.t;
}

class RideOutcomeRepository {
  const RideOutcomeRepository._();

  /// Returns a list of [RideOutcome]s matching the given query parameters.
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
  Future<List<RideOutcome>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideOutcomeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideOutcomeTable>? orderBy,
    _is.OrderByListBuilder<RideOutcomeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideOutcome>(
      where: where?.call(RideOutcome.t),
      orderBy: orderBy?.call(RideOutcome.t),
      orderByList: orderByList?.call(RideOutcome.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideOutcome]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideOutcome.t`.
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
  _ida.Stream<List<RideOutcome>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideOutcomeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideOutcomeTable>? orderBy,
    _is.OrderByListBuilder<RideOutcomeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideOutcome>(
      where: where?.call(RideOutcome.t),
      orderBy: orderBy?.call(RideOutcome.t),
      orderByList: orderByList?.call(RideOutcome.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideOutcome] matching the given query parameters.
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
  Future<RideOutcome?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideOutcomeTable>? where,
    int? offset,
    _is.OrderByBuilder<RideOutcomeTable>? orderBy,
    _is.OrderByListBuilder<RideOutcomeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideOutcome>(
      where: where?.call(RideOutcome.t),
      orderBy: orderBy?.call(RideOutcome.t),
      orderByList: orderByList?.call(RideOutcome.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideOutcome] by its [id] or null if no such row exists.
  Future<RideOutcome?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideOutcome>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideOutcome]s in the list and returns the inserted rows.
  ///
  /// The returned [RideOutcome]s will have their `id` fields set.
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
  Future<List<RideOutcome>> insert(
    _is.DatabaseSession session,
    List<RideOutcome> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideOutcome>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideOutcome] and returns the inserted row.
  ///
  /// The returned [RideOutcome] will have its `id` field set.
  Future<RideOutcome> insertRow(
    _is.DatabaseSession session,
    RideOutcome row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideOutcome>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideOutcome]s in the list and returns the resulting rows.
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
  /// The returned [RideOutcome]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideOutcome>> upsert(
    _is.DatabaseSession session,
    List<RideOutcome> rows, {
    required _is.ColumnSelections<RideOutcomeTable> conflictColumns,
    _is.ColumnSelections<RideOutcomeTable>? updateColumns,
    _is.WhereExpressionBuilder<RideOutcomeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideOutcome>(
      rows,
      conflictColumns: conflictColumns(RideOutcome.t),
      updateColumns: updateColumns?.call(RideOutcome.t),
      updateWhere: updateWhere?.call(RideOutcome.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideOutcome] and returns the resulting row.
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
  /// The returned [RideOutcome] will have its `id` field set.
  Future<RideOutcome?> upsertRow(
    _is.DatabaseSession session,
    RideOutcome row, {
    required _is.ColumnSelections<RideOutcomeTable> conflictColumns,
    _is.ColumnSelections<RideOutcomeTable>? updateColumns,
    _is.WhereExpressionBuilder<RideOutcomeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideOutcome>(
      row,
      conflictColumns: conflictColumns(RideOutcome.t),
      updateColumns: updateColumns?.call(RideOutcome.t),
      updateWhere: updateWhere?.call(RideOutcome.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideOutcome]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideOutcome>> update(
    _is.DatabaseSession session,
    List<RideOutcome> rows, {
    _is.ColumnSelections<RideOutcomeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideOutcome>(
      rows,
      columns: columns?.call(RideOutcome.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideOutcome]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideOutcome> updateRow(
    _is.DatabaseSession session,
    RideOutcome row, {
    _is.ColumnSelections<RideOutcomeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideOutcome>(
      row,
      columns: columns?.call(RideOutcome.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideOutcome] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideOutcome?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideOutcomeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideOutcome>(
      id,
      columnValues: columnValues(RideOutcome.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideOutcome]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideOutcome>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideOutcomeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideOutcomeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideOutcomeTable>? orderBy,
    _is.OrderByListBuilder<RideOutcomeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideOutcome>(
      columnValues: columnValues(RideOutcome.t.updateTable),
      where: where(RideOutcome.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideOutcome.t),
      orderByList: orderByList?.call(RideOutcome.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideOutcome]s in the list and returns the deleted rows.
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
  Future<List<RideOutcome>> delete(
    _is.DatabaseSession session,
    List<RideOutcome> rows, {
    _is.OrderByBuilder<RideOutcomeTable>? orderBy,
    _is.OrderByListBuilder<RideOutcomeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideOutcome>(
      rows,
      orderBy: orderBy?.call(RideOutcome.t),
      orderByList: orderByList?.call(RideOutcome.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideOutcome].
  Future<RideOutcome> deleteRow(
    _is.DatabaseSession session,
    RideOutcome row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideOutcome>(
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
  Future<List<RideOutcome>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideOutcomeTable> where,
    _is.OrderByBuilder<RideOutcomeTable>? orderBy,
    _is.OrderByListBuilder<RideOutcomeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideOutcome>(
      where: where(RideOutcome.t),
      orderBy: orderBy?.call(RideOutcome.t),
      orderByList: orderByList?.call(RideOutcome.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideOutcomeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideOutcome>(
      where: where?.call(RideOutcome.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideOutcome] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideOutcomeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideOutcome>(
      where: where(RideOutcome.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

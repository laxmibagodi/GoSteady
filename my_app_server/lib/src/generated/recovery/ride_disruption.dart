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
import '../enums/disruption_type.dart' as _i8h7lul7;

abstract class RideDisruption
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideDisruption._({
    this.id,
    required this.rideId,
    required this.reportedByUserId,
    required this.disruptionType,
    required this.reason,
    bool? isEmergency,
    int? affectedPassengerCount,
    int? leadTimeMinutes,
    DateTime? createdAt,
  }) : isEmergency = isEmergency ?? false,
       affectedPassengerCount = affectedPassengerCount ?? 0,
       leadTimeMinutes = leadTimeMinutes ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory RideDisruption({
    int? id,
    required int rideId,
    required int reportedByUserId,
    required _i8h7lul7.DisruptionType disruptionType,
    required String reason,
    bool? isEmergency,
    int? affectedPassengerCount,
    int? leadTimeMinutes,
    DateTime? createdAt,
  }) = _RideDisruptionImpl;

  factory RideDisruption.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideDisruption(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      reportedByUserId: jsonSerialization['reportedByUserId'] as int,
      disruptionType: _i8h7lul7.DisruptionType.fromJson(
        (jsonSerialization['disruptionType'] as String),
      ),
      reason: jsonSerialization['reason'] as String,
      isEmergency: jsonSerialization['isEmergency'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isEmergency']),
      affectedPassengerCount:
          jsonSerialization['affectedPassengerCount'] as int?,
      leadTimeMinutes: jsonSerialization['leadTimeMinutes'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RideDisruptionTable();

  static const db = RideDisruptionRepository._();

  @override
  int? id;

  int rideId;

  int reportedByUserId;

  _i8h7lul7.DisruptionType disruptionType;

  String reason;

  bool isEmergency;

  int affectedPassengerCount;

  int leadTimeMinutes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideDisruption]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideDisruption copyWith({
    int? id,
    int? rideId,
    int? reportedByUserId,
    _i8h7lul7.DisruptionType? disruptionType,
    String? reason,
    bool? isEmergency,
    int? affectedPassengerCount,
    int? leadTimeMinutes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideDisruption',
      if (id != null) 'id': id,
      'rideId': rideId,
      'reportedByUserId': reportedByUserId,
      'disruptionType': disruptionType.toJson(),
      'reason': reason,
      'isEmergency': isEmergency,
      'affectedPassengerCount': affectedPassengerCount,
      'leadTimeMinutes': leadTimeMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideDisruption',
      if (id != null) 'id': id,
      'rideId': rideId,
      'reportedByUserId': reportedByUserId,
      'disruptionType': disruptionType.toJson(),
      'reason': reason,
      'isEmergency': isEmergency,
      'affectedPassengerCount': affectedPassengerCount,
      'leadTimeMinutes': leadTimeMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  static RideDisruptionInclude include() {
    return RideDisruptionInclude._();
  }

  static RideDisruptionIncludeList includeList({
    _is.WhereExpressionBuilder<RideDisruptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDisruptionTable>? orderBy,
    _is.OrderByListBuilder<RideDisruptionTable>? orderByList,
    RideDisruptionInclude? include,
  }) {
    return RideDisruptionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideDisruption.t),
      orderByList: orderByList?.call(RideDisruption.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideDisruptionImpl extends RideDisruption {
  _RideDisruptionImpl({
    int? id,
    required int rideId,
    required int reportedByUserId,
    required _i8h7lul7.DisruptionType disruptionType,
    required String reason,
    bool? isEmergency,
    int? affectedPassengerCount,
    int? leadTimeMinutes,
    DateTime? createdAt,
  }) : super._(
         id: id,
         rideId: rideId,
         reportedByUserId: reportedByUserId,
         disruptionType: disruptionType,
         reason: reason,
         isEmergency: isEmergency,
         affectedPassengerCount: affectedPassengerCount,
         leadTimeMinutes: leadTimeMinutes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideDisruption]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideDisruption copyWith({
    Object? id = _Undefined,
    int? rideId,
    int? reportedByUserId,
    _i8h7lul7.DisruptionType? disruptionType,
    String? reason,
    bool? isEmergency,
    int? affectedPassengerCount,
    int? leadTimeMinutes,
    DateTime? createdAt,
  }) {
    return RideDisruption(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      reportedByUserId: reportedByUserId ?? this.reportedByUserId,
      disruptionType: disruptionType ?? this.disruptionType,
      reason: reason ?? this.reason,
      isEmergency: isEmergency ?? this.isEmergency,
      affectedPassengerCount:
          affectedPassengerCount ?? this.affectedPassengerCount,
      leadTimeMinutes: leadTimeMinutes ?? this.leadTimeMinutes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideDisruptionUpdateTable extends _is.UpdateTable<RideDisruptionTable> {
  RideDisruptionUpdateTable(super.table);

  _is.ColumnValue<int, int> rideId(int value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<int, int> reportedByUserId(int value) => _is.ColumnValue(
    table.reportedByUserId,
    value,
  );

  _is.ColumnValue<_i8h7lul7.DisruptionType, _i8h7lul7.DisruptionType>
  disruptionType(_i8h7lul7.DisruptionType value) => _is.ColumnValue(
    table.disruptionType,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<bool, bool> isEmergency(bool value) => _is.ColumnValue(
    table.isEmergency,
    value,
  );

  _is.ColumnValue<int, int> affectedPassengerCount(int value) =>
      _is.ColumnValue(
        table.affectedPassengerCount,
        value,
      );

  _is.ColumnValue<int, int> leadTimeMinutes(int value) => _is.ColumnValue(
    table.leadTimeMinutes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideDisruptionTable extends _is.Table<int?> {
  RideDisruptionTable({super.tableRelation})
    : super(tableName: 'ride_disruption') {
    updateTable = RideDisruptionUpdateTable(this);
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    reportedByUserId = _is.ColumnInt(
      'reportedByUserId',
      this,
    );
    disruptionType = _is.ColumnEnum(
      'disruptionType',
      this,
      _is.EnumSerialization.byName,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    isEmergency = _is.ColumnBool(
      'isEmergency',
      this,
      hasDefault: true,
    );
    affectedPassengerCount = _is.ColumnInt(
      'affectedPassengerCount',
      this,
      hasDefault: true,
    );
    leadTimeMinutes = _is.ColumnInt(
      'leadTimeMinutes',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final RideDisruptionUpdateTable updateTable;

  late final _is.ColumnInt rideId;

  late final _is.ColumnInt reportedByUserId;

  late final _is.ColumnEnum<_i8h7lul7.DisruptionType> disruptionType;

  late final _is.ColumnString reason;

  late final _is.ColumnBool isEmergency;

  late final _is.ColumnInt affectedPassengerCount;

  late final _is.ColumnInt leadTimeMinutes;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    rideId,
    reportedByUserId,
    disruptionType,
    reason,
    isEmergency,
    affectedPassengerCount,
    leadTimeMinutes,
    createdAt,
  ];
}

class RideDisruptionInclude extends _is.IncludeObject {
  RideDisruptionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideDisruption.t;
}

class RideDisruptionIncludeList extends _is.IncludeList {
  RideDisruptionIncludeList._({
    _is.WhereExpressionBuilder<RideDisruptionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideDisruption.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideDisruption.t;
}

class RideDisruptionRepository {
  const RideDisruptionRepository._();

  /// Returns a list of [RideDisruption]s matching the given query parameters.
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
  Future<List<RideDisruption>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDisruptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDisruptionTable>? orderBy,
    _is.OrderByListBuilder<RideDisruptionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideDisruption>(
      where: where?.call(RideDisruption.t),
      orderBy: orderBy?.call(RideDisruption.t),
      orderByList: orderByList?.call(RideDisruption.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideDisruption]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideDisruption.t`.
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
  _ida.Stream<List<RideDisruption>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDisruptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDisruptionTable>? orderBy,
    _is.OrderByListBuilder<RideDisruptionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideDisruption>(
      where: where?.call(RideDisruption.t),
      orderBy: orderBy?.call(RideDisruption.t),
      orderByList: orderByList?.call(RideDisruption.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideDisruption] matching the given query parameters.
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
  Future<RideDisruption?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDisruptionTable>? where,
    int? offset,
    _is.OrderByBuilder<RideDisruptionTable>? orderBy,
    _is.OrderByListBuilder<RideDisruptionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideDisruption>(
      where: where?.call(RideDisruption.t),
      orderBy: orderBy?.call(RideDisruption.t),
      orderByList: orderByList?.call(RideDisruption.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideDisruption] by its [id] or null if no such row exists.
  Future<RideDisruption?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideDisruption>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideDisruption]s in the list and returns the inserted rows.
  ///
  /// The returned [RideDisruption]s will have their `id` fields set.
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
  Future<List<RideDisruption>> insert(
    _is.DatabaseSession session,
    List<RideDisruption> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideDisruption>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideDisruption] and returns the inserted row.
  ///
  /// The returned [RideDisruption] will have its `id` field set.
  Future<RideDisruption> insertRow(
    _is.DatabaseSession session,
    RideDisruption row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideDisruption>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideDisruption]s in the list and returns the resulting rows.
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
  /// The returned [RideDisruption]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideDisruption>> upsert(
    _is.DatabaseSession session,
    List<RideDisruption> rows, {
    required _is.ColumnSelections<RideDisruptionTable> conflictColumns,
    _is.ColumnSelections<RideDisruptionTable>? updateColumns,
    _is.WhereExpressionBuilder<RideDisruptionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideDisruption>(
      rows,
      conflictColumns: conflictColumns(RideDisruption.t),
      updateColumns: updateColumns?.call(RideDisruption.t),
      updateWhere: updateWhere?.call(RideDisruption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideDisruption] and returns the resulting row.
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
  /// The returned [RideDisruption] will have its `id` field set.
  Future<RideDisruption?> upsertRow(
    _is.DatabaseSession session,
    RideDisruption row, {
    required _is.ColumnSelections<RideDisruptionTable> conflictColumns,
    _is.ColumnSelections<RideDisruptionTable>? updateColumns,
    _is.WhereExpressionBuilder<RideDisruptionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideDisruption>(
      row,
      conflictColumns: conflictColumns(RideDisruption.t),
      updateColumns: updateColumns?.call(RideDisruption.t),
      updateWhere: updateWhere?.call(RideDisruption.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideDisruption]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideDisruption>> update(
    _is.DatabaseSession session,
    List<RideDisruption> rows, {
    _is.ColumnSelections<RideDisruptionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideDisruption>(
      rows,
      columns: columns?.call(RideDisruption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideDisruption]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideDisruption> updateRow(
    _is.DatabaseSession session,
    RideDisruption row, {
    _is.ColumnSelections<RideDisruptionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideDisruption>(
      row,
      columns: columns?.call(RideDisruption.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideDisruption] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideDisruption?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideDisruptionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideDisruption>(
      id,
      columnValues: columnValues(RideDisruption.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideDisruption]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideDisruption>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideDisruptionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideDisruptionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDisruptionTable>? orderBy,
    _is.OrderByListBuilder<RideDisruptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideDisruption>(
      columnValues: columnValues(RideDisruption.t.updateTable),
      where: where(RideDisruption.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideDisruption.t),
      orderByList: orderByList?.call(RideDisruption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideDisruption]s in the list and returns the deleted rows.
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
  Future<List<RideDisruption>> delete(
    _is.DatabaseSession session,
    List<RideDisruption> rows, {
    _is.OrderByBuilder<RideDisruptionTable>? orderBy,
    _is.OrderByListBuilder<RideDisruptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideDisruption>(
      rows,
      orderBy: orderBy?.call(RideDisruption.t),
      orderByList: orderByList?.call(RideDisruption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideDisruption].
  Future<RideDisruption> deleteRow(
    _is.DatabaseSession session,
    RideDisruption row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideDisruption>(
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
  Future<List<RideDisruption>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideDisruptionTable> where,
    _is.OrderByBuilder<RideDisruptionTable>? orderBy,
    _is.OrderByListBuilder<RideDisruptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideDisruption>(
      where: where(RideDisruption.t),
      orderBy: orderBy?.call(RideDisruption.t),
      orderByList: orderByList?.call(RideDisruption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDisruptionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideDisruption>(
      where: where?.call(RideDisruption.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideDisruption] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideDisruptionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideDisruption>(
      where: where(RideDisruption.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

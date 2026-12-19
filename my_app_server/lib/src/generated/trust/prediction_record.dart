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
import '../enums/risk_level.dart' as _i26m2afg;

abstract class PredictionRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PredictionRecord._({
    this.id,
    required this.userId,
    this.rideId,
    required this.predictorName,
    required this.riskLevel,
    required this.riskScore,
    required this.evidenceLevel,
    required this.indicatorsJson,
    required this.explanation,
    required this.recommendedAction,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory PredictionRecord({
    int? id,
    required int userId,
    int? rideId,
    required String predictorName,
    required _i26m2afg.RiskLevel riskLevel,
    required double riskScore,
    required String evidenceLevel,
    required String indicatorsJson,
    required String explanation,
    required String recommendedAction,
    DateTime? createdAt,
  }) = _PredictionRecordImpl;

  factory PredictionRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return PredictionRecord(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      rideId: jsonSerialization['rideId'] as int?,
      predictorName: jsonSerialization['predictorName'] as String,
      riskLevel: _i26m2afg.RiskLevel.fromJson(
        (jsonSerialization['riskLevel'] as String),
      ),
      riskScore: (jsonSerialization['riskScore'] as num).toDouble(),
      evidenceLevel: jsonSerialization['evidenceLevel'] as String,
      indicatorsJson: jsonSerialization['indicatorsJson'] as String,
      explanation: jsonSerialization['explanation'] as String,
      recommendedAction: jsonSerialization['recommendedAction'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = PredictionRecordTable();

  static const db = PredictionRecordRepository._();

  @override
  int? id;

  int userId;

  int? rideId;

  String predictorName;

  _i26m2afg.RiskLevel riskLevel;

  double riskScore;

  String evidenceLevel;

  String indicatorsJson;

  String explanation;

  String recommendedAction;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PredictionRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PredictionRecord copyWith({
    int? id,
    int? userId,
    int? rideId,
    String? predictorName,
    _i26m2afg.RiskLevel? riskLevel,
    double? riskScore,
    String? evidenceLevel,
    String? indicatorsJson,
    String? explanation,
    String? recommendedAction,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PredictionRecord',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      'predictorName': predictorName,
      'riskLevel': riskLevel.toJson(),
      'riskScore': riskScore,
      'evidenceLevel': evidenceLevel,
      'indicatorsJson': indicatorsJson,
      'explanation': explanation,
      'recommendedAction': recommendedAction,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PredictionRecord',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      'predictorName': predictorName,
      'riskLevel': riskLevel.toJson(),
      'riskScore': riskScore,
      'evidenceLevel': evidenceLevel,
      'indicatorsJson': indicatorsJson,
      'explanation': explanation,
      'recommendedAction': recommendedAction,
      'createdAt': createdAt.toJson(),
    };
  }

  static PredictionRecordInclude include() {
    return PredictionRecordInclude._();
  }

  static PredictionRecordIncludeList includeList({
    _is.WhereExpressionBuilder<PredictionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PredictionRecordTable>? orderBy,
    _is.OrderByListBuilder<PredictionRecordTable>? orderByList,
    PredictionRecordInclude? include,
  }) {
    return PredictionRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PredictionRecord.t),
      orderByList: orderByList?.call(PredictionRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PredictionRecordImpl extends PredictionRecord {
  _PredictionRecordImpl({
    int? id,
    required int userId,
    int? rideId,
    required String predictorName,
    required _i26m2afg.RiskLevel riskLevel,
    required double riskScore,
    required String evidenceLevel,
    required String indicatorsJson,
    required String explanation,
    required String recommendedAction,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         rideId: rideId,
         predictorName: predictorName,
         riskLevel: riskLevel,
         riskScore: riskScore,
         evidenceLevel: evidenceLevel,
         indicatorsJson: indicatorsJson,
         explanation: explanation,
         recommendedAction: recommendedAction,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PredictionRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PredictionRecord copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? rideId = _Undefined,
    String? predictorName,
    _i26m2afg.RiskLevel? riskLevel,
    double? riskScore,
    String? evidenceLevel,
    String? indicatorsJson,
    String? explanation,
    String? recommendedAction,
    DateTime? createdAt,
  }) {
    return PredictionRecord(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      rideId: rideId is int? ? rideId : this.rideId,
      predictorName: predictorName ?? this.predictorName,
      riskLevel: riskLevel ?? this.riskLevel,
      riskScore: riskScore ?? this.riskScore,
      evidenceLevel: evidenceLevel ?? this.evidenceLevel,
      indicatorsJson: indicatorsJson ?? this.indicatorsJson,
      explanation: explanation ?? this.explanation,
      recommendedAction: recommendedAction ?? this.recommendedAction,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class PredictionRecordUpdateTable
    extends _is.UpdateTable<PredictionRecordTable> {
  PredictionRecordUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> rideId(int? value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<String, String> predictorName(String value) =>
      _is.ColumnValue(
        table.predictorName,
        value,
      );

  _is.ColumnValue<_i26m2afg.RiskLevel, _i26m2afg.RiskLevel> riskLevel(
    _i26m2afg.RiskLevel value,
  ) => _is.ColumnValue(
    table.riskLevel,
    value,
  );

  _is.ColumnValue<double, double> riskScore(double value) => _is.ColumnValue(
    table.riskScore,
    value,
  );

  _is.ColumnValue<String, String> evidenceLevel(String value) =>
      _is.ColumnValue(
        table.evidenceLevel,
        value,
      );

  _is.ColumnValue<String, String> indicatorsJson(String value) =>
      _is.ColumnValue(
        table.indicatorsJson,
        value,
      );

  _is.ColumnValue<String, String> explanation(String value) => _is.ColumnValue(
    table.explanation,
    value,
  );

  _is.ColumnValue<String, String> recommendedAction(String value) =>
      _is.ColumnValue(
        table.recommendedAction,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class PredictionRecordTable extends _is.Table<int?> {
  PredictionRecordTable({super.tableRelation})
    : super(tableName: 'prediction_record') {
    updateTable = PredictionRecordUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    predictorName = _is.ColumnString(
      'predictorName',
      this,
    );
    riskLevel = _is.ColumnEnum(
      'riskLevel',
      this,
      _is.EnumSerialization.byName,
    );
    riskScore = _is.ColumnDouble(
      'riskScore',
      this,
    );
    evidenceLevel = _is.ColumnString(
      'evidenceLevel',
      this,
    );
    indicatorsJson = _is.ColumnString(
      'indicatorsJson',
      this,
    );
    explanation = _is.ColumnString(
      'explanation',
      this,
    );
    recommendedAction = _is.ColumnString(
      'recommendedAction',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final PredictionRecordUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnInt rideId;

  late final _is.ColumnString predictorName;

  late final _is.ColumnEnum<_i26m2afg.RiskLevel> riskLevel;

  late final _is.ColumnDouble riskScore;

  late final _is.ColumnString evidenceLevel;

  late final _is.ColumnString indicatorsJson;

  late final _is.ColumnString explanation;

  late final _is.ColumnString recommendedAction;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    rideId,
    predictorName,
    riskLevel,
    riskScore,
    evidenceLevel,
    indicatorsJson,
    explanation,
    recommendedAction,
    createdAt,
  ];
}

class PredictionRecordInclude extends _is.IncludeObject {
  PredictionRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PredictionRecord.t;
}

class PredictionRecordIncludeList extends _is.IncludeList {
  PredictionRecordIncludeList._({
    _is.WhereExpressionBuilder<PredictionRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PredictionRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PredictionRecord.t;
}

class PredictionRecordRepository {
  const PredictionRecordRepository._();

  /// Returns a list of [PredictionRecord]s matching the given query parameters.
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
  Future<List<PredictionRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PredictionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PredictionRecordTable>? orderBy,
    _is.OrderByListBuilder<PredictionRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PredictionRecord>(
      where: where?.call(PredictionRecord.t),
      orderBy: orderBy?.call(PredictionRecord.t),
      orderByList: orderByList?.call(PredictionRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PredictionRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PredictionRecord.t`.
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
  _ida.Stream<List<PredictionRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PredictionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PredictionRecordTable>? orderBy,
    _is.OrderByListBuilder<PredictionRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PredictionRecord>(
      where: where?.call(PredictionRecord.t),
      orderBy: orderBy?.call(PredictionRecord.t),
      orderByList: orderByList?.call(PredictionRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PredictionRecord] matching the given query parameters.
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
  Future<PredictionRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PredictionRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<PredictionRecordTable>? orderBy,
    _is.OrderByListBuilder<PredictionRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PredictionRecord>(
      where: where?.call(PredictionRecord.t),
      orderBy: orderBy?.call(PredictionRecord.t),
      orderByList: orderByList?.call(PredictionRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PredictionRecord] by its [id] or null if no such row exists.
  Future<PredictionRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PredictionRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PredictionRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [PredictionRecord]s will have their `id` fields set.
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
  Future<List<PredictionRecord>> insert(
    _is.DatabaseSession session,
    List<PredictionRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PredictionRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PredictionRecord] and returns the inserted row.
  ///
  /// The returned [PredictionRecord] will have its `id` field set.
  Future<PredictionRecord> insertRow(
    _is.DatabaseSession session,
    PredictionRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PredictionRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PredictionRecord]s in the list and returns the resulting rows.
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
  /// The returned [PredictionRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PredictionRecord>> upsert(
    _is.DatabaseSession session,
    List<PredictionRecord> rows, {
    required _is.ColumnSelections<PredictionRecordTable> conflictColumns,
    _is.ColumnSelections<PredictionRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<PredictionRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PredictionRecord>(
      rows,
      conflictColumns: conflictColumns(PredictionRecord.t),
      updateColumns: updateColumns?.call(PredictionRecord.t),
      updateWhere: updateWhere?.call(PredictionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PredictionRecord] and returns the resulting row.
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
  /// The returned [PredictionRecord] will have its `id` field set.
  Future<PredictionRecord?> upsertRow(
    _is.DatabaseSession session,
    PredictionRecord row, {
    required _is.ColumnSelections<PredictionRecordTable> conflictColumns,
    _is.ColumnSelections<PredictionRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<PredictionRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PredictionRecord>(
      row,
      conflictColumns: conflictColumns(PredictionRecord.t),
      updateColumns: updateColumns?.call(PredictionRecord.t),
      updateWhere: updateWhere?.call(PredictionRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [PredictionRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PredictionRecord>> update(
    _is.DatabaseSession session,
    List<PredictionRecord> rows, {
    _is.ColumnSelections<PredictionRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PredictionRecord>(
      rows,
      columns: columns?.call(PredictionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PredictionRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PredictionRecord> updateRow(
    _is.DatabaseSession session,
    PredictionRecord row, {
    _is.ColumnSelections<PredictionRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PredictionRecord>(
      row,
      columns: columns?.call(PredictionRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PredictionRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PredictionRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PredictionRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PredictionRecord>(
      id,
      columnValues: columnValues(PredictionRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PredictionRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PredictionRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PredictionRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<PredictionRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PredictionRecordTable>? orderBy,
    _is.OrderByListBuilder<PredictionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PredictionRecord>(
      columnValues: columnValues(PredictionRecord.t.updateTable),
      where: where(PredictionRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PredictionRecord.t),
      orderByList: orderByList?.call(PredictionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PredictionRecord]s in the list and returns the deleted rows.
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
  Future<List<PredictionRecord>> delete(
    _is.DatabaseSession session,
    List<PredictionRecord> rows, {
    _is.OrderByBuilder<PredictionRecordTable>? orderBy,
    _is.OrderByListBuilder<PredictionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PredictionRecord>(
      rows,
      orderBy: orderBy?.call(PredictionRecord.t),
      orderByList: orderByList?.call(PredictionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PredictionRecord].
  Future<PredictionRecord> deleteRow(
    _is.DatabaseSession session,
    PredictionRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PredictionRecord>(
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
  Future<List<PredictionRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PredictionRecordTable> where,
    _is.OrderByBuilder<PredictionRecordTable>? orderBy,
    _is.OrderByListBuilder<PredictionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PredictionRecord>(
      where: where(PredictionRecord.t),
      orderBy: orderBy?.call(PredictionRecord.t),
      orderByList: orderByList?.call(PredictionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PredictionRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PredictionRecord>(
      where: where?.call(PredictionRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PredictionRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PredictionRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PredictionRecord>(
      where: where(PredictionRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

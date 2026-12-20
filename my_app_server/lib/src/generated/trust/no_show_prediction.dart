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

abstract class NoShowPrediction
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NoShowPrediction._({
    this.id,
    required this.rideId,
    required this.driverId,
    required this.prediction,
    required this.riskProbability,
    required this.riskCategory,
    required this.modelVersion,
    required this.predictionSource,
    DateTime? predictionTimestamp,
    required this.featureSnapshotJson,
    required this.explanation,
    String? status,
  }) : predictionTimestamp = predictionTimestamp ?? DateTime.now(),
       status = status ?? 'active';

  factory NoShowPrediction({
    int? id,
    required int rideId,
    required int driverId,
    required int prediction,
    required double riskProbability,
    required String riskCategory,
    required String modelVersion,
    required String predictionSource,
    DateTime? predictionTimestamp,
    required String featureSnapshotJson,
    required String explanation,
    String? status,
  }) = _NoShowPredictionImpl;

  factory NoShowPrediction.fromJson(Map<String, dynamic> jsonSerialization) {
    return NoShowPrediction(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      driverId: jsonSerialization['driverId'] as int,
      prediction: jsonSerialization['prediction'] as int,
      riskProbability: (jsonSerialization['riskProbability'] as num).toDouble(),
      riskCategory: jsonSerialization['riskCategory'] as String,
      modelVersion: jsonSerialization['modelVersion'] as String,
      predictionSource: jsonSerialization['predictionSource'] as String,
      predictionTimestamp: jsonSerialization['predictionTimestamp'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['predictionTimestamp'],
            ),
      featureSnapshotJson: jsonSerialization['featureSnapshotJson'] as String,
      explanation: jsonSerialization['explanation'] as String,
      status: jsonSerialization['status'] as String?,
    );
  }

  static final t = NoShowPredictionTable();

  static const db = NoShowPredictionRepository._();

  @override
  int? id;

  int rideId;

  int driverId;

  int prediction;

  double riskProbability;

  String riskCategory;

  String modelVersion;

  String predictionSource;

  DateTime predictionTimestamp;

  String featureSnapshotJson;

  String explanation;

  String status;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NoShowPrediction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NoShowPrediction copyWith({
    int? id,
    int? rideId,
    int? driverId,
    int? prediction,
    double? riskProbability,
    String? riskCategory,
    String? modelVersion,
    String? predictionSource,
    DateTime? predictionTimestamp,
    String? featureSnapshotJson,
    String? explanation,
    String? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NoShowPrediction',
      if (id != null) 'id': id,
      'rideId': rideId,
      'driverId': driverId,
      'prediction': prediction,
      'riskProbability': riskProbability,
      'riskCategory': riskCategory,
      'modelVersion': modelVersion,
      'predictionSource': predictionSource,
      'predictionTimestamp': predictionTimestamp.toJson(),
      'featureSnapshotJson': featureSnapshotJson,
      'explanation': explanation,
      'status': status,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NoShowPrediction',
      if (id != null) 'id': id,
      'rideId': rideId,
      'driverId': driverId,
      'prediction': prediction,
      'riskProbability': riskProbability,
      'riskCategory': riskCategory,
      'modelVersion': modelVersion,
      'predictionSource': predictionSource,
      'predictionTimestamp': predictionTimestamp.toJson(),
      'featureSnapshotJson': featureSnapshotJson,
      'explanation': explanation,
      'status': status,
    };
  }

  static NoShowPredictionInclude include() {
    return NoShowPredictionInclude._();
  }

  static NoShowPredictionIncludeList includeList({
    _is.WhereExpressionBuilder<NoShowPredictionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoShowPredictionTable>? orderBy,
    _is.OrderByListBuilder<NoShowPredictionTable>? orderByList,
    NoShowPredictionInclude? include,
  }) {
    return NoShowPredictionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NoShowPrediction.t),
      orderByList: orderByList?.call(NoShowPrediction.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NoShowPredictionImpl extends NoShowPrediction {
  _NoShowPredictionImpl({
    int? id,
    required int rideId,
    required int driverId,
    required int prediction,
    required double riskProbability,
    required String riskCategory,
    required String modelVersion,
    required String predictionSource,
    DateTime? predictionTimestamp,
    required String featureSnapshotJson,
    required String explanation,
    String? status,
  }) : super._(
         id: id,
         rideId: rideId,
         driverId: driverId,
         prediction: prediction,
         riskProbability: riskProbability,
         riskCategory: riskCategory,
         modelVersion: modelVersion,
         predictionSource: predictionSource,
         predictionTimestamp: predictionTimestamp,
         featureSnapshotJson: featureSnapshotJson,
         explanation: explanation,
         status: status,
       );

  /// Returns a shallow copy of this [NoShowPrediction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NoShowPrediction copyWith({
    Object? id = _Undefined,
    int? rideId,
    int? driverId,
    int? prediction,
    double? riskProbability,
    String? riskCategory,
    String? modelVersion,
    String? predictionSource,
    DateTime? predictionTimestamp,
    String? featureSnapshotJson,
    String? explanation,
    String? status,
  }) {
    return NoShowPrediction(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      driverId: driverId ?? this.driverId,
      prediction: prediction ?? this.prediction,
      riskProbability: riskProbability ?? this.riskProbability,
      riskCategory: riskCategory ?? this.riskCategory,
      modelVersion: modelVersion ?? this.modelVersion,
      predictionSource: predictionSource ?? this.predictionSource,
      predictionTimestamp: predictionTimestamp ?? this.predictionTimestamp,
      featureSnapshotJson: featureSnapshotJson ?? this.featureSnapshotJson,
      explanation: explanation ?? this.explanation,
      status: status ?? this.status,
    );
  }
}

class NoShowPredictionUpdateTable
    extends _is.UpdateTable<NoShowPredictionTable> {
  NoShowPredictionUpdateTable(super.table);

  _is.ColumnValue<int, int> rideId(int value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<int, int> driverId(int value) => _is.ColumnValue(
    table.driverId,
    value,
  );

  _is.ColumnValue<int, int> prediction(int value) => _is.ColumnValue(
    table.prediction,
    value,
  );

  _is.ColumnValue<double, double> riskProbability(double value) =>
      _is.ColumnValue(
        table.riskProbability,
        value,
      );

  _is.ColumnValue<String, String> riskCategory(String value) => _is.ColumnValue(
    table.riskCategory,
    value,
  );

  _is.ColumnValue<String, String> modelVersion(String value) => _is.ColumnValue(
    table.modelVersion,
    value,
  );

  _is.ColumnValue<String, String> predictionSource(String value) =>
      _is.ColumnValue(
        table.predictionSource,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> predictionTimestamp(DateTime value) =>
      _is.ColumnValue(
        table.predictionTimestamp,
        value,
      );

  _is.ColumnValue<String, String> featureSnapshotJson(String value) =>
      _is.ColumnValue(
        table.featureSnapshotJson,
        value,
      );

  _is.ColumnValue<String, String> explanation(String value) => _is.ColumnValue(
    table.explanation,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );
}

class NoShowPredictionTable extends _is.Table<int?> {
  NoShowPredictionTable({super.tableRelation})
    : super(tableName: 'no_show_prediction') {
    updateTable = NoShowPredictionUpdateTable(this);
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    driverId = _is.ColumnInt(
      'driverId',
      this,
    );
    prediction = _is.ColumnInt(
      'prediction',
      this,
    );
    riskProbability = _is.ColumnDouble(
      'riskProbability',
      this,
    );
    riskCategory = _is.ColumnString(
      'riskCategory',
      this,
    );
    modelVersion = _is.ColumnString(
      'modelVersion',
      this,
    );
    predictionSource = _is.ColumnString(
      'predictionSource',
      this,
    );
    predictionTimestamp = _is.ColumnDateTime(
      'predictionTimestamp',
      this,
      hasDefault: true,
    );
    featureSnapshotJson = _is.ColumnString(
      'featureSnapshotJson',
      this,
    );
    explanation = _is.ColumnString(
      'explanation',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
  }

  late final NoShowPredictionUpdateTable updateTable;

  late final _is.ColumnInt rideId;

  late final _is.ColumnInt driverId;

  late final _is.ColumnInt prediction;

  late final _is.ColumnDouble riskProbability;

  late final _is.ColumnString riskCategory;

  late final _is.ColumnString modelVersion;

  late final _is.ColumnString predictionSource;

  late final _is.ColumnDateTime predictionTimestamp;

  late final _is.ColumnString featureSnapshotJson;

  late final _is.ColumnString explanation;

  late final _is.ColumnString status;

  @override
  List<_is.Column> get columns => [
    id,
    rideId,
    driverId,
    prediction,
    riskProbability,
    riskCategory,
    modelVersion,
    predictionSource,
    predictionTimestamp,
    featureSnapshotJson,
    explanation,
    status,
  ];
}

class NoShowPredictionInclude extends _is.IncludeObject {
  NoShowPredictionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NoShowPrediction.t;
}

class NoShowPredictionIncludeList extends _is.IncludeList {
  NoShowPredictionIncludeList._({
    _is.WhereExpressionBuilder<NoShowPredictionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NoShowPrediction.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NoShowPrediction.t;
}

class NoShowPredictionRepository {
  const NoShowPredictionRepository._();

  /// Returns a list of [NoShowPrediction]s matching the given query parameters.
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
  Future<List<NoShowPrediction>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoShowPredictionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoShowPredictionTable>? orderBy,
    _is.OrderByListBuilder<NoShowPredictionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NoShowPrediction>(
      where: where?.call(NoShowPrediction.t),
      orderBy: orderBy?.call(NoShowPrediction.t),
      orderByList: orderByList?.call(NoShowPrediction.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [NoShowPrediction]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `NoShowPrediction.t`.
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
  _ida.Stream<List<NoShowPrediction>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoShowPredictionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoShowPredictionTable>? orderBy,
    _is.OrderByListBuilder<NoShowPredictionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<NoShowPrediction>(
      where: where?.call(NoShowPrediction.t),
      orderBy: orderBy?.call(NoShowPrediction.t),
      orderByList: orderByList?.call(NoShowPrediction.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [NoShowPrediction] matching the given query parameters.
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
  Future<NoShowPrediction?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoShowPredictionTable>? where,
    int? offset,
    _is.OrderByBuilder<NoShowPredictionTable>? orderBy,
    _is.OrderByListBuilder<NoShowPredictionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NoShowPrediction>(
      where: where?.call(NoShowPrediction.t),
      orderBy: orderBy?.call(NoShowPrediction.t),
      orderByList: orderByList?.call(NoShowPrediction.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NoShowPrediction] by its [id] or null if no such row exists.
  Future<NoShowPrediction?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NoShowPrediction>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NoShowPrediction]s in the list and returns the inserted rows.
  ///
  /// The returned [NoShowPrediction]s will have their `id` fields set.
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
  Future<List<NoShowPrediction>> insert(
    _is.DatabaseSession session,
    List<NoShowPrediction> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NoShowPrediction>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NoShowPrediction] and returns the inserted row.
  ///
  /// The returned [NoShowPrediction] will have its `id` field set.
  Future<NoShowPrediction> insertRow(
    _is.DatabaseSession session,
    NoShowPrediction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NoShowPrediction>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NoShowPrediction]s in the list and returns the resulting rows.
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
  /// The returned [NoShowPrediction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NoShowPrediction>> upsert(
    _is.DatabaseSession session,
    List<NoShowPrediction> rows, {
    required _is.ColumnSelections<NoShowPredictionTable> conflictColumns,
    _is.ColumnSelections<NoShowPredictionTable>? updateColumns,
    _is.WhereExpressionBuilder<NoShowPredictionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NoShowPrediction>(
      rows,
      conflictColumns: conflictColumns(NoShowPrediction.t),
      updateColumns: updateColumns?.call(NoShowPrediction.t),
      updateWhere: updateWhere?.call(NoShowPrediction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NoShowPrediction] and returns the resulting row.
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
  /// The returned [NoShowPrediction] will have its `id` field set.
  Future<NoShowPrediction?> upsertRow(
    _is.DatabaseSession session,
    NoShowPrediction row, {
    required _is.ColumnSelections<NoShowPredictionTable> conflictColumns,
    _is.ColumnSelections<NoShowPredictionTable>? updateColumns,
    _is.WhereExpressionBuilder<NoShowPredictionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NoShowPrediction>(
      row,
      conflictColumns: conflictColumns(NoShowPrediction.t),
      updateColumns: updateColumns?.call(NoShowPrediction.t),
      updateWhere: updateWhere?.call(NoShowPrediction.t),
      transaction: transaction,
    );
  }

  /// Updates all [NoShowPrediction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NoShowPrediction>> update(
    _is.DatabaseSession session,
    List<NoShowPrediction> rows, {
    _is.ColumnSelections<NoShowPredictionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NoShowPrediction>(
      rows,
      columns: columns?.call(NoShowPrediction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NoShowPrediction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NoShowPrediction> updateRow(
    _is.DatabaseSession session,
    NoShowPrediction row, {
    _is.ColumnSelections<NoShowPredictionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NoShowPrediction>(
      row,
      columns: columns?.call(NoShowPrediction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NoShowPrediction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NoShowPrediction?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NoShowPredictionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NoShowPrediction>(
      id,
      columnValues: columnValues(NoShowPrediction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NoShowPrediction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NoShowPrediction>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NoShowPredictionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<NoShowPredictionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoShowPredictionTable>? orderBy,
    _is.OrderByListBuilder<NoShowPredictionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NoShowPrediction>(
      columnValues: columnValues(NoShowPrediction.t.updateTable),
      where: where(NoShowPrediction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NoShowPrediction.t),
      orderByList: orderByList?.call(NoShowPrediction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NoShowPrediction]s in the list and returns the deleted rows.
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
  Future<List<NoShowPrediction>> delete(
    _is.DatabaseSession session,
    List<NoShowPrediction> rows, {
    _is.OrderByBuilder<NoShowPredictionTable>? orderBy,
    _is.OrderByListBuilder<NoShowPredictionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NoShowPrediction>(
      rows,
      orderBy: orderBy?.call(NoShowPrediction.t),
      orderByList: orderByList?.call(NoShowPrediction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NoShowPrediction].
  Future<NoShowPrediction> deleteRow(
    _is.DatabaseSession session,
    NoShowPrediction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NoShowPrediction>(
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
  Future<List<NoShowPrediction>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NoShowPredictionTable> where,
    _is.OrderByBuilder<NoShowPredictionTable>? orderBy,
    _is.OrderByListBuilder<NoShowPredictionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NoShowPrediction>(
      where: where(NoShowPrediction.t),
      orderBy: orderBy?.call(NoShowPrediction.t),
      orderByList: orderByList?.call(NoShowPrediction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoShowPredictionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NoShowPrediction>(
      where: where?.call(NoShowPrediction.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NoShowPrediction] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NoShowPredictionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NoShowPrediction>(
      where: where(NoShowPrediction.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

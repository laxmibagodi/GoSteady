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

abstract class NoShowModelMetadata
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NoShowModelMetadata._({
    this.id,
    required this.modelVersion,
    required this.modelName,
    required this.trainedAt,
    required this.evaluationMetricsJson,
    bool? active,
    required this.artifactReference,
  }) : active = active ?? true;

  factory NoShowModelMetadata({
    int? id,
    required String modelVersion,
    required String modelName,
    required DateTime trainedAt,
    required String evaluationMetricsJson,
    bool? active,
    required String artifactReference,
  }) = _NoShowModelMetadataImpl;

  factory NoShowModelMetadata.fromJson(Map<String, dynamic> jsonSerialization) {
    return NoShowModelMetadata(
      id: jsonSerialization['id'] as int?,
      modelVersion: jsonSerialization['modelVersion'] as String,
      modelName: jsonSerialization['modelName'] as String,
      trainedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['trainedAt'],
      ),
      evaluationMetricsJson:
          jsonSerialization['evaluationMetricsJson'] as String,
      active: jsonSerialization['active'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['active']),
      artifactReference: jsonSerialization['artifactReference'] as String,
    );
  }

  static final t = NoShowModelMetadataTable();

  static const db = NoShowModelMetadataRepository._();

  @override
  int? id;

  String modelVersion;

  String modelName;

  DateTime trainedAt;

  String evaluationMetricsJson;

  bool active;

  String artifactReference;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NoShowModelMetadata]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NoShowModelMetadata copyWith({
    int? id,
    String? modelVersion,
    String? modelName,
    DateTime? trainedAt,
    String? evaluationMetricsJson,
    bool? active,
    String? artifactReference,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NoShowModelMetadata',
      if (id != null) 'id': id,
      'modelVersion': modelVersion,
      'modelName': modelName,
      'trainedAt': trainedAt.toJson(),
      'evaluationMetricsJson': evaluationMetricsJson,
      'active': active,
      'artifactReference': artifactReference,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NoShowModelMetadata',
      if (id != null) 'id': id,
      'modelVersion': modelVersion,
      'modelName': modelName,
      'trainedAt': trainedAt.toJson(),
      'evaluationMetricsJson': evaluationMetricsJson,
      'active': active,
      'artifactReference': artifactReference,
    };
  }

  static NoShowModelMetadataInclude include() {
    return NoShowModelMetadataInclude._();
  }

  static NoShowModelMetadataIncludeList includeList({
    _is.WhereExpressionBuilder<NoShowModelMetadataTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoShowModelMetadataTable>? orderBy,
    _is.OrderByListBuilder<NoShowModelMetadataTable>? orderByList,
    NoShowModelMetadataInclude? include,
  }) {
    return NoShowModelMetadataIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NoShowModelMetadata.t),
      orderByList: orderByList?.call(NoShowModelMetadata.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NoShowModelMetadataImpl extends NoShowModelMetadata {
  _NoShowModelMetadataImpl({
    int? id,
    required String modelVersion,
    required String modelName,
    required DateTime trainedAt,
    required String evaluationMetricsJson,
    bool? active,
    required String artifactReference,
  }) : super._(
         id: id,
         modelVersion: modelVersion,
         modelName: modelName,
         trainedAt: trainedAt,
         evaluationMetricsJson: evaluationMetricsJson,
         active: active,
         artifactReference: artifactReference,
       );

  /// Returns a shallow copy of this [NoShowModelMetadata]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NoShowModelMetadata copyWith({
    Object? id = _Undefined,
    String? modelVersion,
    String? modelName,
    DateTime? trainedAt,
    String? evaluationMetricsJson,
    bool? active,
    String? artifactReference,
  }) {
    return NoShowModelMetadata(
      id: id is int? ? id : this.id,
      modelVersion: modelVersion ?? this.modelVersion,
      modelName: modelName ?? this.modelName,
      trainedAt: trainedAt ?? this.trainedAt,
      evaluationMetricsJson:
          evaluationMetricsJson ?? this.evaluationMetricsJson,
      active: active ?? this.active,
      artifactReference: artifactReference ?? this.artifactReference,
    );
  }
}

class NoShowModelMetadataUpdateTable
    extends _is.UpdateTable<NoShowModelMetadataTable> {
  NoShowModelMetadataUpdateTable(super.table);

  _is.ColumnValue<String, String> modelVersion(String value) => _is.ColumnValue(
    table.modelVersion,
    value,
  );

  _is.ColumnValue<String, String> modelName(String value) => _is.ColumnValue(
    table.modelName,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> trainedAt(DateTime value) =>
      _is.ColumnValue(
        table.trainedAt,
        value,
      );

  _is.ColumnValue<String, String> evaluationMetricsJson(String value) =>
      _is.ColumnValue(
        table.evaluationMetricsJson,
        value,
      );

  _is.ColumnValue<bool, bool> active(bool value) => _is.ColumnValue(
    table.active,
    value,
  );

  _is.ColumnValue<String, String> artifactReference(String value) =>
      _is.ColumnValue(
        table.artifactReference,
        value,
      );
}

class NoShowModelMetadataTable extends _is.Table<int?> {
  NoShowModelMetadataTable({super.tableRelation})
    : super(tableName: 'no_show_model_metadata') {
    updateTable = NoShowModelMetadataUpdateTable(this);
    modelVersion = _is.ColumnString(
      'modelVersion',
      this,
    );
    modelName = _is.ColumnString(
      'modelName',
      this,
    );
    trainedAt = _is.ColumnDateTime(
      'trainedAt',
      this,
    );
    evaluationMetricsJson = _is.ColumnString(
      'evaluationMetricsJson',
      this,
    );
    active = _is.ColumnBool(
      'active',
      this,
      hasDefault: true,
    );
    artifactReference = _is.ColumnString(
      'artifactReference',
      this,
    );
  }

  late final NoShowModelMetadataUpdateTable updateTable;

  late final _is.ColumnString modelVersion;

  late final _is.ColumnString modelName;

  late final _is.ColumnDateTime trainedAt;

  late final _is.ColumnString evaluationMetricsJson;

  late final _is.ColumnBool active;

  late final _is.ColumnString artifactReference;

  @override
  List<_is.Column> get columns => [
    id,
    modelVersion,
    modelName,
    trainedAt,
    evaluationMetricsJson,
    active,
    artifactReference,
  ];
}

class NoShowModelMetadataInclude extends _is.IncludeObject {
  NoShowModelMetadataInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NoShowModelMetadata.t;
}

class NoShowModelMetadataIncludeList extends _is.IncludeList {
  NoShowModelMetadataIncludeList._({
    _is.WhereExpressionBuilder<NoShowModelMetadataTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NoShowModelMetadata.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NoShowModelMetadata.t;
}

class NoShowModelMetadataRepository {
  const NoShowModelMetadataRepository._();

  /// Returns a list of [NoShowModelMetadata]s matching the given query parameters.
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
  Future<List<NoShowModelMetadata>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoShowModelMetadataTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoShowModelMetadataTable>? orderBy,
    _is.OrderByListBuilder<NoShowModelMetadataTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NoShowModelMetadata>(
      where: where?.call(NoShowModelMetadata.t),
      orderBy: orderBy?.call(NoShowModelMetadata.t),
      orderByList: orderByList?.call(NoShowModelMetadata.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [NoShowModelMetadata]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `NoShowModelMetadata.t`.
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
  _ida.Stream<List<NoShowModelMetadata>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoShowModelMetadataTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoShowModelMetadataTable>? orderBy,
    _is.OrderByListBuilder<NoShowModelMetadataTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<NoShowModelMetadata>(
      where: where?.call(NoShowModelMetadata.t),
      orderBy: orderBy?.call(NoShowModelMetadata.t),
      orderByList: orderByList?.call(NoShowModelMetadata.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [NoShowModelMetadata] matching the given query parameters.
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
  Future<NoShowModelMetadata?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoShowModelMetadataTable>? where,
    int? offset,
    _is.OrderByBuilder<NoShowModelMetadataTable>? orderBy,
    _is.OrderByListBuilder<NoShowModelMetadataTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NoShowModelMetadata>(
      where: where?.call(NoShowModelMetadata.t),
      orderBy: orderBy?.call(NoShowModelMetadata.t),
      orderByList: orderByList?.call(NoShowModelMetadata.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NoShowModelMetadata] by its [id] or null if no such row exists.
  Future<NoShowModelMetadata?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NoShowModelMetadata>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NoShowModelMetadata]s in the list and returns the inserted rows.
  ///
  /// The returned [NoShowModelMetadata]s will have their `id` fields set.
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
  Future<List<NoShowModelMetadata>> insert(
    _is.DatabaseSession session,
    List<NoShowModelMetadata> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NoShowModelMetadata>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NoShowModelMetadata] and returns the inserted row.
  ///
  /// The returned [NoShowModelMetadata] will have its `id` field set.
  Future<NoShowModelMetadata> insertRow(
    _is.DatabaseSession session,
    NoShowModelMetadata row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NoShowModelMetadata>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NoShowModelMetadata]s in the list and returns the resulting rows.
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
  /// The returned [NoShowModelMetadata]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NoShowModelMetadata>> upsert(
    _is.DatabaseSession session,
    List<NoShowModelMetadata> rows, {
    required _is.ColumnSelections<NoShowModelMetadataTable> conflictColumns,
    _is.ColumnSelections<NoShowModelMetadataTable>? updateColumns,
    _is.WhereExpressionBuilder<NoShowModelMetadataTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NoShowModelMetadata>(
      rows,
      conflictColumns: conflictColumns(NoShowModelMetadata.t),
      updateColumns: updateColumns?.call(NoShowModelMetadata.t),
      updateWhere: updateWhere?.call(NoShowModelMetadata.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NoShowModelMetadata] and returns the resulting row.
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
  /// The returned [NoShowModelMetadata] will have its `id` field set.
  Future<NoShowModelMetadata?> upsertRow(
    _is.DatabaseSession session,
    NoShowModelMetadata row, {
    required _is.ColumnSelections<NoShowModelMetadataTable> conflictColumns,
    _is.ColumnSelections<NoShowModelMetadataTable>? updateColumns,
    _is.WhereExpressionBuilder<NoShowModelMetadataTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NoShowModelMetadata>(
      row,
      conflictColumns: conflictColumns(NoShowModelMetadata.t),
      updateColumns: updateColumns?.call(NoShowModelMetadata.t),
      updateWhere: updateWhere?.call(NoShowModelMetadata.t),
      transaction: transaction,
    );
  }

  /// Updates all [NoShowModelMetadata]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NoShowModelMetadata>> update(
    _is.DatabaseSession session,
    List<NoShowModelMetadata> rows, {
    _is.ColumnSelections<NoShowModelMetadataTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NoShowModelMetadata>(
      rows,
      columns: columns?.call(NoShowModelMetadata.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NoShowModelMetadata]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NoShowModelMetadata> updateRow(
    _is.DatabaseSession session,
    NoShowModelMetadata row, {
    _is.ColumnSelections<NoShowModelMetadataTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NoShowModelMetadata>(
      row,
      columns: columns?.call(NoShowModelMetadata.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NoShowModelMetadata] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NoShowModelMetadata?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NoShowModelMetadataUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NoShowModelMetadata>(
      id,
      columnValues: columnValues(NoShowModelMetadata.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NoShowModelMetadata]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NoShowModelMetadata>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NoShowModelMetadataUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<NoShowModelMetadataTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoShowModelMetadataTable>? orderBy,
    _is.OrderByListBuilder<NoShowModelMetadataTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NoShowModelMetadata>(
      columnValues: columnValues(NoShowModelMetadata.t.updateTable),
      where: where(NoShowModelMetadata.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NoShowModelMetadata.t),
      orderByList: orderByList?.call(NoShowModelMetadata.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NoShowModelMetadata]s in the list and returns the deleted rows.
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
  Future<List<NoShowModelMetadata>> delete(
    _is.DatabaseSession session,
    List<NoShowModelMetadata> rows, {
    _is.OrderByBuilder<NoShowModelMetadataTable>? orderBy,
    _is.OrderByListBuilder<NoShowModelMetadataTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NoShowModelMetadata>(
      rows,
      orderBy: orderBy?.call(NoShowModelMetadata.t),
      orderByList: orderByList?.call(NoShowModelMetadata.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NoShowModelMetadata].
  Future<NoShowModelMetadata> deleteRow(
    _is.DatabaseSession session,
    NoShowModelMetadata row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NoShowModelMetadata>(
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
  Future<List<NoShowModelMetadata>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NoShowModelMetadataTable> where,
    _is.OrderByBuilder<NoShowModelMetadataTable>? orderBy,
    _is.OrderByListBuilder<NoShowModelMetadataTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NoShowModelMetadata>(
      where: where(NoShowModelMetadata.t),
      orderBy: orderBy?.call(NoShowModelMetadata.t),
      orderByList: orderByList?.call(NoShowModelMetadata.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoShowModelMetadataTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NoShowModelMetadata>(
      where: where?.call(NoShowModelMetadata.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NoShowModelMetadata] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NoShowModelMetadataTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NoShowModelMetadata>(
      where: where(NoShowModelMetadata.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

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

abstract class SystemConfig
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SystemConfig._({
    this.id,
    int? cancellationGraceMinutes,
    double? maxDetourKm,
    int? recoveryWindowMinutes,
    String? routingProviderMode,
    bool? autoRescueFallback,
    DateTime? updatedAt,
  }) : cancellationGraceMinutes = cancellationGraceMinutes ?? 60,
       maxDetourKm = maxDetourKm ?? 5.0,
       recoveryWindowMinutes = recoveryWindowMinutes ?? 30,
       routingProviderMode = routingProviderMode ?? 'geoapify-osm',
       autoRescueFallback = autoRescueFallback ?? true,
       updatedAt = updatedAt ?? DateTime.now();

  factory SystemConfig({
    int? id,
    int? cancellationGraceMinutes,
    double? maxDetourKm,
    int? recoveryWindowMinutes,
    String? routingProviderMode,
    bool? autoRescueFallback,
    DateTime? updatedAt,
  }) = _SystemConfigImpl;

  factory SystemConfig.fromJson(Map<String, dynamic> jsonSerialization) {
    return SystemConfig(
      id: jsonSerialization['id'] as int?,
      cancellationGraceMinutes:
          jsonSerialization['cancellationGraceMinutes'] as int?,
      maxDetourKm: (jsonSerialization['maxDetourKm'] as num?)?.toDouble(),
      recoveryWindowMinutes: jsonSerialization['recoveryWindowMinutes'] as int?,
      routingProviderMode: jsonSerialization['routingProviderMode'] as String?,
      autoRescueFallback: jsonSerialization['autoRescueFallback'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['autoRescueFallback'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = SystemConfigTable();

  static const db = SystemConfigRepository._();

  @override
  int? id;

  int cancellationGraceMinutes;

  double maxDetourKm;

  int recoveryWindowMinutes;

  String routingProviderMode;

  bool autoRescueFallback;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SystemConfig]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SystemConfig copyWith({
    int? id,
    int? cancellationGraceMinutes,
    double? maxDetourKm,
    int? recoveryWindowMinutes,
    String? routingProviderMode,
    bool? autoRescueFallback,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SystemConfig',
      if (id != null) 'id': id,
      'cancellationGraceMinutes': cancellationGraceMinutes,
      'maxDetourKm': maxDetourKm,
      'recoveryWindowMinutes': recoveryWindowMinutes,
      'routingProviderMode': routingProviderMode,
      'autoRescueFallback': autoRescueFallback,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SystemConfig',
      if (id != null) 'id': id,
      'cancellationGraceMinutes': cancellationGraceMinutes,
      'maxDetourKm': maxDetourKm,
      'recoveryWindowMinutes': recoveryWindowMinutes,
      'routingProviderMode': routingProviderMode,
      'autoRescueFallback': autoRescueFallback,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static SystemConfigInclude include() {
    return SystemConfigInclude._();
  }

  static SystemConfigIncludeList includeList({
    _is.WhereExpressionBuilder<SystemConfigTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SystemConfigTable>? orderBy,
    _is.OrderByListBuilder<SystemConfigTable>? orderByList,
    SystemConfigInclude? include,
  }) {
    return SystemConfigIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SystemConfig.t),
      orderByList: orderByList?.call(SystemConfig.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SystemConfigImpl extends SystemConfig {
  _SystemConfigImpl({
    int? id,
    int? cancellationGraceMinutes,
    double? maxDetourKm,
    int? recoveryWindowMinutes,
    String? routingProviderMode,
    bool? autoRescueFallback,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         cancellationGraceMinutes: cancellationGraceMinutes,
         maxDetourKm: maxDetourKm,
         recoveryWindowMinutes: recoveryWindowMinutes,
         routingProviderMode: routingProviderMode,
         autoRescueFallback: autoRescueFallback,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [SystemConfig]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SystemConfig copyWith({
    Object? id = _Undefined,
    int? cancellationGraceMinutes,
    double? maxDetourKm,
    int? recoveryWindowMinutes,
    String? routingProviderMode,
    bool? autoRescueFallback,
    DateTime? updatedAt,
  }) {
    return SystemConfig(
      id: id is int? ? id : this.id,
      cancellationGraceMinutes:
          cancellationGraceMinutes ?? this.cancellationGraceMinutes,
      maxDetourKm: maxDetourKm ?? this.maxDetourKm,
      recoveryWindowMinutes:
          recoveryWindowMinutes ?? this.recoveryWindowMinutes,
      routingProviderMode: routingProviderMode ?? this.routingProviderMode,
      autoRescueFallback: autoRescueFallback ?? this.autoRescueFallback,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class SystemConfigUpdateTable extends _is.UpdateTable<SystemConfigTable> {
  SystemConfigUpdateTable(super.table);

  _is.ColumnValue<int, int> cancellationGraceMinutes(int value) =>
      _is.ColumnValue(
        table.cancellationGraceMinutes,
        value,
      );

  _is.ColumnValue<double, double> maxDetourKm(double value) => _is.ColumnValue(
    table.maxDetourKm,
    value,
  );

  _is.ColumnValue<int, int> recoveryWindowMinutes(int value) => _is.ColumnValue(
    table.recoveryWindowMinutes,
    value,
  );

  _is.ColumnValue<String, String> routingProviderMode(String value) =>
      _is.ColumnValue(
        table.routingProviderMode,
        value,
      );

  _is.ColumnValue<bool, bool> autoRescueFallback(bool value) => _is.ColumnValue(
    table.autoRescueFallback,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class SystemConfigTable extends _is.Table<int?> {
  SystemConfigTable({super.tableRelation}) : super(tableName: 'system_config') {
    updateTable = SystemConfigUpdateTable(this);
    cancellationGraceMinutes = _is.ColumnInt(
      'cancellationGraceMinutes',
      this,
      hasDefault: true,
    );
    maxDetourKm = _is.ColumnDouble(
      'maxDetourKm',
      this,
      hasDefault: true,
    );
    recoveryWindowMinutes = _is.ColumnInt(
      'recoveryWindowMinutes',
      this,
      hasDefault: true,
    );
    routingProviderMode = _is.ColumnString(
      'routingProviderMode',
      this,
      hasDefault: true,
    );
    autoRescueFallback = _is.ColumnBool(
      'autoRescueFallback',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final SystemConfigUpdateTable updateTable;

  late final _is.ColumnInt cancellationGraceMinutes;

  late final _is.ColumnDouble maxDetourKm;

  late final _is.ColumnInt recoveryWindowMinutes;

  late final _is.ColumnString routingProviderMode;

  late final _is.ColumnBool autoRescueFallback;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    cancellationGraceMinutes,
    maxDetourKm,
    recoveryWindowMinutes,
    routingProviderMode,
    autoRescueFallback,
    updatedAt,
  ];
}

class SystemConfigInclude extends _is.IncludeObject {
  SystemConfigInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SystemConfig.t;
}

class SystemConfigIncludeList extends _is.IncludeList {
  SystemConfigIncludeList._({
    _is.WhereExpressionBuilder<SystemConfigTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SystemConfig.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SystemConfig.t;
}

class SystemConfigRepository {
  const SystemConfigRepository._();

  /// Returns a list of [SystemConfig]s matching the given query parameters.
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
  Future<List<SystemConfig>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SystemConfigTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SystemConfigTable>? orderBy,
    _is.OrderByListBuilder<SystemConfigTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SystemConfig>(
      where: where?.call(SystemConfig.t),
      orderBy: orderBy?.call(SystemConfig.t),
      orderByList: orderByList?.call(SystemConfig.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SystemConfig]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SystemConfig.t`.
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
  _ida.Stream<List<SystemConfig>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SystemConfigTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SystemConfigTable>? orderBy,
    _is.OrderByListBuilder<SystemConfigTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SystemConfig>(
      where: where?.call(SystemConfig.t),
      orderBy: orderBy?.call(SystemConfig.t),
      orderByList: orderByList?.call(SystemConfig.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SystemConfig] matching the given query parameters.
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
  Future<SystemConfig?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SystemConfigTable>? where,
    int? offset,
    _is.OrderByBuilder<SystemConfigTable>? orderBy,
    _is.OrderByListBuilder<SystemConfigTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SystemConfig>(
      where: where?.call(SystemConfig.t),
      orderBy: orderBy?.call(SystemConfig.t),
      orderByList: orderByList?.call(SystemConfig.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SystemConfig] by its [id] or null if no such row exists.
  Future<SystemConfig?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SystemConfig>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SystemConfig]s in the list and returns the inserted rows.
  ///
  /// The returned [SystemConfig]s will have their `id` fields set.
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
  Future<List<SystemConfig>> insert(
    _is.DatabaseSession session,
    List<SystemConfig> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SystemConfig>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SystemConfig] and returns the inserted row.
  ///
  /// The returned [SystemConfig] will have its `id` field set.
  Future<SystemConfig> insertRow(
    _is.DatabaseSession session,
    SystemConfig row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SystemConfig>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SystemConfig]s in the list and returns the resulting rows.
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
  /// The returned [SystemConfig]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SystemConfig>> upsert(
    _is.DatabaseSession session,
    List<SystemConfig> rows, {
    required _is.ColumnSelections<SystemConfigTable> conflictColumns,
    _is.ColumnSelections<SystemConfigTable>? updateColumns,
    _is.WhereExpressionBuilder<SystemConfigTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SystemConfig>(
      rows,
      conflictColumns: conflictColumns(SystemConfig.t),
      updateColumns: updateColumns?.call(SystemConfig.t),
      updateWhere: updateWhere?.call(SystemConfig.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SystemConfig] and returns the resulting row.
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
  /// The returned [SystemConfig] will have its `id` field set.
  Future<SystemConfig?> upsertRow(
    _is.DatabaseSession session,
    SystemConfig row, {
    required _is.ColumnSelections<SystemConfigTable> conflictColumns,
    _is.ColumnSelections<SystemConfigTable>? updateColumns,
    _is.WhereExpressionBuilder<SystemConfigTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SystemConfig>(
      row,
      conflictColumns: conflictColumns(SystemConfig.t),
      updateColumns: updateColumns?.call(SystemConfig.t),
      updateWhere: updateWhere?.call(SystemConfig.t),
      transaction: transaction,
    );
  }

  /// Updates all [SystemConfig]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SystemConfig>> update(
    _is.DatabaseSession session,
    List<SystemConfig> rows, {
    _is.ColumnSelections<SystemConfigTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SystemConfig>(
      rows,
      columns: columns?.call(SystemConfig.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SystemConfig]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SystemConfig> updateRow(
    _is.DatabaseSession session,
    SystemConfig row, {
    _is.ColumnSelections<SystemConfigTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SystemConfig>(
      row,
      columns: columns?.call(SystemConfig.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SystemConfig] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SystemConfig?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SystemConfigUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SystemConfig>(
      id,
      columnValues: columnValues(SystemConfig.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SystemConfig]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SystemConfig>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SystemConfigUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SystemConfigTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SystemConfigTable>? orderBy,
    _is.OrderByListBuilder<SystemConfigTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SystemConfig>(
      columnValues: columnValues(SystemConfig.t.updateTable),
      where: where(SystemConfig.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SystemConfig.t),
      orderByList: orderByList?.call(SystemConfig.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SystemConfig]s in the list and returns the deleted rows.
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
  Future<List<SystemConfig>> delete(
    _is.DatabaseSession session,
    List<SystemConfig> rows, {
    _is.OrderByBuilder<SystemConfigTable>? orderBy,
    _is.OrderByListBuilder<SystemConfigTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SystemConfig>(
      rows,
      orderBy: orderBy?.call(SystemConfig.t),
      orderByList: orderByList?.call(SystemConfig.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SystemConfig].
  Future<SystemConfig> deleteRow(
    _is.DatabaseSession session,
    SystemConfig row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SystemConfig>(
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
  Future<List<SystemConfig>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SystemConfigTable> where,
    _is.OrderByBuilder<SystemConfigTable>? orderBy,
    _is.OrderByListBuilder<SystemConfigTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SystemConfig>(
      where: where(SystemConfig.t),
      orderBy: orderBy?.call(SystemConfig.t),
      orderByList: orderByList?.call(SystemConfig.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SystemConfigTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SystemConfig>(
      where: where?.call(SystemConfig.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SystemConfig] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SystemConfigTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SystemConfig>(
      where: where(SystemConfig.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

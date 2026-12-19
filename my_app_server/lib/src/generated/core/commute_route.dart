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

abstract class CommuteRoute
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CommuteRoute._({
    this.id,
    required this.name,
    required this.corridorCode,
    required this.originLabel,
    required this.originLat,
    required this.originLng,
    required this.destinationLabel,
    required this.destinationLat,
    required this.destinationLng,
    required this.distanceKm,
    required this.estimatedMinutes,
    this.waypointsJson,
    bool? isActive,
    DateTime? createdAt,
  }) : isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory CommuteRoute({
    int? id,
    required String name,
    required String corridorCode,
    required String originLabel,
    required double originLat,
    required double originLng,
    required String destinationLabel,
    required double destinationLat,
    required double destinationLng,
    required double distanceKm,
    required int estimatedMinutes,
    String? waypointsJson,
    bool? isActive,
    DateTime? createdAt,
  }) = _CommuteRouteImpl;

  factory CommuteRoute.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommuteRoute(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      corridorCode: jsonSerialization['corridorCode'] as String,
      originLabel: jsonSerialization['originLabel'] as String,
      originLat: (jsonSerialization['originLat'] as num).toDouble(),
      originLng: (jsonSerialization['originLng'] as num).toDouble(),
      destinationLabel: jsonSerialization['destinationLabel'] as String,
      destinationLat: (jsonSerialization['destinationLat'] as num).toDouble(),
      destinationLng: (jsonSerialization['destinationLng'] as num).toDouble(),
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      waypointsJson: jsonSerialization['waypointsJson'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CommuteRouteTable();

  static const db = CommuteRouteRepository._();

  @override
  int? id;

  String name;

  String corridorCode;

  String originLabel;

  double originLat;

  double originLng;

  String destinationLabel;

  double destinationLat;

  double destinationLng;

  double distanceKm;

  int estimatedMinutes;

  String? waypointsJson;

  bool isActive;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CommuteRoute]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CommuteRoute copyWith({
    int? id,
    String? name,
    String? corridorCode,
    String? originLabel,
    double? originLat,
    double? originLng,
    String? destinationLabel,
    double? destinationLat,
    double? destinationLng,
    double? distanceKm,
    int? estimatedMinutes,
    String? waypointsJson,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommuteRoute',
      if (id != null) 'id': id,
      'name': name,
      'corridorCode': corridorCode,
      'originLabel': originLabel,
      'originLat': originLat,
      'originLng': originLng,
      'destinationLabel': destinationLabel,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'distanceKm': distanceKm,
      'estimatedMinutes': estimatedMinutes,
      if (waypointsJson != null) 'waypointsJson': waypointsJson,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommuteRoute',
      if (id != null) 'id': id,
      'name': name,
      'corridorCode': corridorCode,
      'originLabel': originLabel,
      'originLat': originLat,
      'originLng': originLng,
      'destinationLabel': destinationLabel,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'distanceKm': distanceKm,
      'estimatedMinutes': estimatedMinutes,
      if (waypointsJson != null) 'waypointsJson': waypointsJson,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  static CommuteRouteInclude include() {
    return CommuteRouteInclude._();
  }

  static CommuteRouteIncludeList includeList({
    _is.WhereExpressionBuilder<CommuteRouteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuteRouteTable>? orderBy,
    _is.OrderByListBuilder<CommuteRouteTable>? orderByList,
    CommuteRouteInclude? include,
  }) {
    return CommuteRouteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommuteRoute.t),
      orderByList: orderByList?.call(CommuteRoute.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommuteRouteImpl extends CommuteRoute {
  _CommuteRouteImpl({
    int? id,
    required String name,
    required String corridorCode,
    required String originLabel,
    required double originLat,
    required double originLng,
    required String destinationLabel,
    required double destinationLat,
    required double destinationLng,
    required double distanceKm,
    required int estimatedMinutes,
    String? waypointsJson,
    bool? isActive,
    DateTime? createdAt,
  }) : super._(
         id: id,
         name: name,
         corridorCode: corridorCode,
         originLabel: originLabel,
         originLat: originLat,
         originLng: originLng,
         destinationLabel: destinationLabel,
         destinationLat: destinationLat,
         destinationLng: destinationLng,
         distanceKm: distanceKm,
         estimatedMinutes: estimatedMinutes,
         waypointsJson: waypointsJson,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CommuteRoute]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CommuteRoute copyWith({
    Object? id = _Undefined,
    String? name,
    String? corridorCode,
    String? originLabel,
    double? originLat,
    double? originLng,
    String? destinationLabel,
    double? destinationLat,
    double? destinationLng,
    double? distanceKm,
    int? estimatedMinutes,
    Object? waypointsJson = _Undefined,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return CommuteRoute(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      corridorCode: corridorCode ?? this.corridorCode,
      originLabel: originLabel ?? this.originLabel,
      originLat: originLat ?? this.originLat,
      originLng: originLng ?? this.originLng,
      destinationLabel: destinationLabel ?? this.destinationLabel,
      destinationLat: destinationLat ?? this.destinationLat,
      destinationLng: destinationLng ?? this.destinationLng,
      distanceKm: distanceKm ?? this.distanceKm,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      waypointsJson: waypointsJson is String?
          ? waypointsJson
          : this.waypointsJson,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CommuteRouteUpdateTable extends _is.UpdateTable<CommuteRouteTable> {
  CommuteRouteUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> corridorCode(String value) => _is.ColumnValue(
    table.corridorCode,
    value,
  );

  _is.ColumnValue<String, String> originLabel(String value) => _is.ColumnValue(
    table.originLabel,
    value,
  );

  _is.ColumnValue<double, double> originLat(double value) => _is.ColumnValue(
    table.originLat,
    value,
  );

  _is.ColumnValue<double, double> originLng(double value) => _is.ColumnValue(
    table.originLng,
    value,
  );

  _is.ColumnValue<String, String> destinationLabel(String value) =>
      _is.ColumnValue(
        table.destinationLabel,
        value,
      );

  _is.ColumnValue<double, double> destinationLat(double value) =>
      _is.ColumnValue(
        table.destinationLat,
        value,
      );

  _is.ColumnValue<double, double> destinationLng(double value) =>
      _is.ColumnValue(
        table.destinationLng,
        value,
      );

  _is.ColumnValue<double, double> distanceKm(double value) => _is.ColumnValue(
    table.distanceKm,
    value,
  );

  _is.ColumnValue<int, int> estimatedMinutes(int value) => _is.ColumnValue(
    table.estimatedMinutes,
    value,
  );

  _is.ColumnValue<String, String> waypointsJson(String? value) =>
      _is.ColumnValue(
        table.waypointsJson,
        value,
      );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CommuteRouteTable extends _is.Table<int?> {
  CommuteRouteTable({super.tableRelation}) : super(tableName: 'commute_route') {
    updateTable = CommuteRouteUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    corridorCode = _is.ColumnString(
      'corridorCode',
      this,
    );
    originLabel = _is.ColumnString(
      'originLabel',
      this,
    );
    originLat = _is.ColumnDouble(
      'originLat',
      this,
    );
    originLng = _is.ColumnDouble(
      'originLng',
      this,
    );
    destinationLabel = _is.ColumnString(
      'destinationLabel',
      this,
    );
    destinationLat = _is.ColumnDouble(
      'destinationLat',
      this,
    );
    destinationLng = _is.ColumnDouble(
      'destinationLng',
      this,
    );
    distanceKm = _is.ColumnDouble(
      'distanceKm',
      this,
    );
    estimatedMinutes = _is.ColumnInt(
      'estimatedMinutes',
      this,
    );
    waypointsJson = _is.ColumnString(
      'waypointsJson',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CommuteRouteUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString corridorCode;

  late final _is.ColumnString originLabel;

  late final _is.ColumnDouble originLat;

  late final _is.ColumnDouble originLng;

  late final _is.ColumnString destinationLabel;

  late final _is.ColumnDouble destinationLat;

  late final _is.ColumnDouble destinationLng;

  late final _is.ColumnDouble distanceKm;

  late final _is.ColumnInt estimatedMinutes;

  late final _is.ColumnString waypointsJson;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    corridorCode,
    originLabel,
    originLat,
    originLng,
    destinationLabel,
    destinationLat,
    destinationLng,
    distanceKm,
    estimatedMinutes,
    waypointsJson,
    isActive,
    createdAt,
  ];
}

class CommuteRouteInclude extends _is.IncludeObject {
  CommuteRouteInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CommuteRoute.t;
}

class CommuteRouteIncludeList extends _is.IncludeList {
  CommuteRouteIncludeList._({
    _is.WhereExpressionBuilder<CommuteRouteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CommuteRoute.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CommuteRoute.t;
}

class CommuteRouteRepository {
  const CommuteRouteRepository._();

  /// Returns a list of [CommuteRoute]s matching the given query parameters.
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
  Future<List<CommuteRoute>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuteRouteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuteRouteTable>? orderBy,
    _is.OrderByListBuilder<CommuteRouteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CommuteRoute>(
      where: where?.call(CommuteRoute.t),
      orderBy: orderBy?.call(CommuteRoute.t),
      orderByList: orderByList?.call(CommuteRoute.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CommuteRoute]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CommuteRoute.t`.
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
  _ida.Stream<List<CommuteRoute>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuteRouteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuteRouteTable>? orderBy,
    _is.OrderByListBuilder<CommuteRouteTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CommuteRoute>(
      where: where?.call(CommuteRoute.t),
      orderBy: orderBy?.call(CommuteRoute.t),
      orderByList: orderByList?.call(CommuteRoute.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CommuteRoute] matching the given query parameters.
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
  Future<CommuteRoute?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuteRouteTable>? where,
    int? offset,
    _is.OrderByBuilder<CommuteRouteTable>? orderBy,
    _is.OrderByListBuilder<CommuteRouteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CommuteRoute>(
      where: where?.call(CommuteRoute.t),
      orderBy: orderBy?.call(CommuteRoute.t),
      orderByList: orderByList?.call(CommuteRoute.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CommuteRoute] by its [id] or null if no such row exists.
  Future<CommuteRoute?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CommuteRoute>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CommuteRoute]s in the list and returns the inserted rows.
  ///
  /// The returned [CommuteRoute]s will have their `id` fields set.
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
  Future<List<CommuteRoute>> insert(
    _is.DatabaseSession session,
    List<CommuteRoute> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CommuteRoute>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CommuteRoute] and returns the inserted row.
  ///
  /// The returned [CommuteRoute] will have its `id` field set.
  Future<CommuteRoute> insertRow(
    _is.DatabaseSession session,
    CommuteRoute row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CommuteRoute>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CommuteRoute]s in the list and returns the resulting rows.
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
  /// The returned [CommuteRoute]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommuteRoute>> upsert(
    _is.DatabaseSession session,
    List<CommuteRoute> rows, {
    required _is.ColumnSelections<CommuteRouteTable> conflictColumns,
    _is.ColumnSelections<CommuteRouteTable>? updateColumns,
    _is.WhereExpressionBuilder<CommuteRouteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CommuteRoute>(
      rows,
      conflictColumns: conflictColumns(CommuteRoute.t),
      updateColumns: updateColumns?.call(CommuteRoute.t),
      updateWhere: updateWhere?.call(CommuteRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CommuteRoute] and returns the resulting row.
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
  /// The returned [CommuteRoute] will have its `id` field set.
  Future<CommuteRoute?> upsertRow(
    _is.DatabaseSession session,
    CommuteRoute row, {
    required _is.ColumnSelections<CommuteRouteTable> conflictColumns,
    _is.ColumnSelections<CommuteRouteTable>? updateColumns,
    _is.WhereExpressionBuilder<CommuteRouteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CommuteRoute>(
      row,
      conflictColumns: conflictColumns(CommuteRoute.t),
      updateColumns: updateColumns?.call(CommuteRoute.t),
      updateWhere: updateWhere?.call(CommuteRoute.t),
      transaction: transaction,
    );
  }

  /// Updates all [CommuteRoute]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommuteRoute>> update(
    _is.DatabaseSession session,
    List<CommuteRoute> rows, {
    _is.ColumnSelections<CommuteRouteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CommuteRoute>(
      rows,
      columns: columns?.call(CommuteRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CommuteRoute]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CommuteRoute> updateRow(
    _is.DatabaseSession session,
    CommuteRoute row, {
    _is.ColumnSelections<CommuteRouteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CommuteRoute>(
      row,
      columns: columns?.call(CommuteRoute.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CommuteRoute] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CommuteRoute?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CommuteRouteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CommuteRoute>(
      id,
      columnValues: columnValues(CommuteRoute.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CommuteRoute]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommuteRoute>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CommuteRouteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CommuteRouteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuteRouteTable>? orderBy,
    _is.OrderByListBuilder<CommuteRouteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CommuteRoute>(
      columnValues: columnValues(CommuteRoute.t.updateTable),
      where: where(CommuteRoute.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommuteRoute.t),
      orderByList: orderByList?.call(CommuteRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CommuteRoute]s in the list and returns the deleted rows.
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
  Future<List<CommuteRoute>> delete(
    _is.DatabaseSession session,
    List<CommuteRoute> rows, {
    _is.OrderByBuilder<CommuteRouteTable>? orderBy,
    _is.OrderByListBuilder<CommuteRouteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CommuteRoute>(
      rows,
      orderBy: orderBy?.call(CommuteRoute.t),
      orderByList: orderByList?.call(CommuteRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CommuteRoute].
  Future<CommuteRoute> deleteRow(
    _is.DatabaseSession session,
    CommuteRoute row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CommuteRoute>(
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
  Future<List<CommuteRoute>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommuteRouteTable> where,
    _is.OrderByBuilder<CommuteRouteTable>? orderBy,
    _is.OrderByListBuilder<CommuteRouteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CommuteRoute>(
      where: where(CommuteRoute.t),
      orderBy: orderBy?.call(CommuteRoute.t),
      orderByList: orderByList?.call(CommuteRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuteRouteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CommuteRoute>(
      where: where?.call(CommuteRoute.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CommuteRoute] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommuteRouteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CommuteRoute>(
      where: where(CommuteRoute.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

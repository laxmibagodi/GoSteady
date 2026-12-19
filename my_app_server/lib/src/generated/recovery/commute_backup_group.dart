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
import '../enums/commuter_type.dart' as _ijdtj6h9;

abstract class CommuteBackupGroup
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CommuteBackupGroup._({
    this.id,
    required this.name,
    required this.corridorCode,
    required this.commuterType,
    required this.originLabel,
    required this.destinationLabel,
    required this.departureWindow,
    bool? isPrimary,
    int? maxMembers,
    int? activeSeatsAvailable,
    this.createdByUserId,
    bool? isActive,
    DateTime? createdAt,
  }) : isPrimary = isPrimary ?? false,
       maxMembers = maxMembers ?? 12,
       activeSeatsAvailable = activeSeatsAvailable ?? 0,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory CommuteBackupGroup({
    int? id,
    required String name,
    required String corridorCode,
    required _ijdtj6h9.CommuterType commuterType,
    required String originLabel,
    required String destinationLabel,
    required String departureWindow,
    bool? isPrimary,
    int? maxMembers,
    int? activeSeatsAvailable,
    int? createdByUserId,
    bool? isActive,
    DateTime? createdAt,
  }) = _CommuteBackupGroupImpl;

  factory CommuteBackupGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommuteBackupGroup(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      corridorCode: jsonSerialization['corridorCode'] as String,
      commuterType: _ijdtj6h9.CommuterType.fromJson(
        (jsonSerialization['commuterType'] as String),
      ),
      originLabel: jsonSerialization['originLabel'] as String,
      destinationLabel: jsonSerialization['destinationLabel'] as String,
      departureWindow: jsonSerialization['departureWindow'] as String,
      isPrimary: jsonSerialization['isPrimary'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPrimary']),
      maxMembers: jsonSerialization['maxMembers'] as int?,
      activeSeatsAvailable: jsonSerialization['activeSeatsAvailable'] as int?,
      createdByUserId: jsonSerialization['createdByUserId'] as int?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CommuteBackupGroupTable();

  static const db = CommuteBackupGroupRepository._();

  @override
  int? id;

  String name;

  String corridorCode;

  _ijdtj6h9.CommuterType commuterType;

  String originLabel;

  String destinationLabel;

  String departureWindow;

  bool isPrimary;

  int maxMembers;

  int activeSeatsAvailable;

  int? createdByUserId;

  bool isActive;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CommuteBackupGroup]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CommuteBackupGroup copyWith({
    int? id,
    String? name,
    String? corridorCode,
    _ijdtj6h9.CommuterType? commuterType,
    String? originLabel,
    String? destinationLabel,
    String? departureWindow,
    bool? isPrimary,
    int? maxMembers,
    int? activeSeatsAvailable,
    int? createdByUserId,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommuteBackupGroup',
      if (id != null) 'id': id,
      'name': name,
      'corridorCode': corridorCode,
      'commuterType': commuterType.toJson(),
      'originLabel': originLabel,
      'destinationLabel': destinationLabel,
      'departureWindow': departureWindow,
      'isPrimary': isPrimary,
      'maxMembers': maxMembers,
      'activeSeatsAvailable': activeSeatsAvailable,
      if (createdByUserId != null) 'createdByUserId': createdByUserId,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommuteBackupGroup',
      if (id != null) 'id': id,
      'name': name,
      'corridorCode': corridorCode,
      'commuterType': commuterType.toJson(),
      'originLabel': originLabel,
      'destinationLabel': destinationLabel,
      'departureWindow': departureWindow,
      'isPrimary': isPrimary,
      'maxMembers': maxMembers,
      'activeSeatsAvailable': activeSeatsAvailable,
      if (createdByUserId != null) 'createdByUserId': createdByUserId,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  static CommuteBackupGroupInclude include() {
    return CommuteBackupGroupInclude._();
  }

  static CommuteBackupGroupIncludeList includeList({
    _is.WhereExpressionBuilder<CommuteBackupGroupTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuteBackupGroupTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupTable>? orderByList,
    CommuteBackupGroupInclude? include,
  }) {
    return CommuteBackupGroupIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommuteBackupGroup.t),
      orderByList: orderByList?.call(CommuteBackupGroup.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommuteBackupGroupImpl extends CommuteBackupGroup {
  _CommuteBackupGroupImpl({
    int? id,
    required String name,
    required String corridorCode,
    required _ijdtj6h9.CommuterType commuterType,
    required String originLabel,
    required String destinationLabel,
    required String departureWindow,
    bool? isPrimary,
    int? maxMembers,
    int? activeSeatsAvailable,
    int? createdByUserId,
    bool? isActive,
    DateTime? createdAt,
  }) : super._(
         id: id,
         name: name,
         corridorCode: corridorCode,
         commuterType: commuterType,
         originLabel: originLabel,
         destinationLabel: destinationLabel,
         departureWindow: departureWindow,
         isPrimary: isPrimary,
         maxMembers: maxMembers,
         activeSeatsAvailable: activeSeatsAvailable,
         createdByUserId: createdByUserId,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CommuteBackupGroup]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CommuteBackupGroup copyWith({
    Object? id = _Undefined,
    String? name,
    String? corridorCode,
    _ijdtj6h9.CommuterType? commuterType,
    String? originLabel,
    String? destinationLabel,
    String? departureWindow,
    bool? isPrimary,
    int? maxMembers,
    int? activeSeatsAvailable,
    Object? createdByUserId = _Undefined,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return CommuteBackupGroup(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      corridorCode: corridorCode ?? this.corridorCode,
      commuterType: commuterType ?? this.commuterType,
      originLabel: originLabel ?? this.originLabel,
      destinationLabel: destinationLabel ?? this.destinationLabel,
      departureWindow: departureWindow ?? this.departureWindow,
      isPrimary: isPrimary ?? this.isPrimary,
      maxMembers: maxMembers ?? this.maxMembers,
      activeSeatsAvailable: activeSeatsAvailable ?? this.activeSeatsAvailable,
      createdByUserId: createdByUserId is int?
          ? createdByUserId
          : this.createdByUserId,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CommuteBackupGroupUpdateTable
    extends _is.UpdateTable<CommuteBackupGroupTable> {
  CommuteBackupGroupUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> corridorCode(String value) => _is.ColumnValue(
    table.corridorCode,
    value,
  );

  _is.ColumnValue<_ijdtj6h9.CommuterType, _ijdtj6h9.CommuterType> commuterType(
    _ijdtj6h9.CommuterType value,
  ) => _is.ColumnValue(
    table.commuterType,
    value,
  );

  _is.ColumnValue<String, String> originLabel(String value) => _is.ColumnValue(
    table.originLabel,
    value,
  );

  _is.ColumnValue<String, String> destinationLabel(String value) =>
      _is.ColumnValue(
        table.destinationLabel,
        value,
      );

  _is.ColumnValue<String, String> departureWindow(String value) =>
      _is.ColumnValue(
        table.departureWindow,
        value,
      );

  _is.ColumnValue<bool, bool> isPrimary(bool value) => _is.ColumnValue(
    table.isPrimary,
    value,
  );

  _is.ColumnValue<int, int> maxMembers(int value) => _is.ColumnValue(
    table.maxMembers,
    value,
  );

  _is.ColumnValue<int, int> activeSeatsAvailable(int value) => _is.ColumnValue(
    table.activeSeatsAvailable,
    value,
  );

  _is.ColumnValue<int, int> createdByUserId(int? value) => _is.ColumnValue(
    table.createdByUserId,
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

class CommuteBackupGroupTable extends _is.Table<int?> {
  CommuteBackupGroupTable({super.tableRelation})
    : super(tableName: 'commute_backup_group') {
    updateTable = CommuteBackupGroupUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    corridorCode = _is.ColumnString(
      'corridorCode',
      this,
    );
    commuterType = _is.ColumnEnum(
      'commuterType',
      this,
      _is.EnumSerialization.byName,
    );
    originLabel = _is.ColumnString(
      'originLabel',
      this,
    );
    destinationLabel = _is.ColumnString(
      'destinationLabel',
      this,
    );
    departureWindow = _is.ColumnString(
      'departureWindow',
      this,
    );
    isPrimary = _is.ColumnBool(
      'isPrimary',
      this,
      hasDefault: true,
    );
    maxMembers = _is.ColumnInt(
      'maxMembers',
      this,
      hasDefault: true,
    );
    activeSeatsAvailable = _is.ColumnInt(
      'activeSeatsAvailable',
      this,
      hasDefault: true,
    );
    createdByUserId = _is.ColumnInt(
      'createdByUserId',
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

  late final CommuteBackupGroupUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString corridorCode;

  late final _is.ColumnEnum<_ijdtj6h9.CommuterType> commuterType;

  late final _is.ColumnString originLabel;

  late final _is.ColumnString destinationLabel;

  late final _is.ColumnString departureWindow;

  late final _is.ColumnBool isPrimary;

  late final _is.ColumnInt maxMembers;

  late final _is.ColumnInt activeSeatsAvailable;

  late final _is.ColumnInt createdByUserId;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    corridorCode,
    commuterType,
    originLabel,
    destinationLabel,
    departureWindow,
    isPrimary,
    maxMembers,
    activeSeatsAvailable,
    createdByUserId,
    isActive,
    createdAt,
  ];
}

class CommuteBackupGroupInclude extends _is.IncludeObject {
  CommuteBackupGroupInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CommuteBackupGroup.t;
}

class CommuteBackupGroupIncludeList extends _is.IncludeList {
  CommuteBackupGroupIncludeList._({
    _is.WhereExpressionBuilder<CommuteBackupGroupTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CommuteBackupGroup.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CommuteBackupGroup.t;
}

class CommuteBackupGroupRepository {
  const CommuteBackupGroupRepository._();

  /// Returns a list of [CommuteBackupGroup]s matching the given query parameters.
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
  Future<List<CommuteBackupGroup>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuteBackupGroupTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuteBackupGroupTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CommuteBackupGroup>(
      where: where?.call(CommuteBackupGroup.t),
      orderBy: orderBy?.call(CommuteBackupGroup.t),
      orderByList: orderByList?.call(CommuteBackupGroup.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CommuteBackupGroup]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CommuteBackupGroup.t`.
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
  _ida.Stream<List<CommuteBackupGroup>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuteBackupGroupTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuteBackupGroupTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CommuteBackupGroup>(
      where: where?.call(CommuteBackupGroup.t),
      orderBy: orderBy?.call(CommuteBackupGroup.t),
      orderByList: orderByList?.call(CommuteBackupGroup.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CommuteBackupGroup] matching the given query parameters.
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
  Future<CommuteBackupGroup?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuteBackupGroupTable>? where,
    int? offset,
    _is.OrderByBuilder<CommuteBackupGroupTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CommuteBackupGroup>(
      where: where?.call(CommuteBackupGroup.t),
      orderBy: orderBy?.call(CommuteBackupGroup.t),
      orderByList: orderByList?.call(CommuteBackupGroup.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CommuteBackupGroup] by its [id] or null if no such row exists.
  Future<CommuteBackupGroup?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CommuteBackupGroup>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CommuteBackupGroup]s in the list and returns the inserted rows.
  ///
  /// The returned [CommuteBackupGroup]s will have their `id` fields set.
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
  Future<List<CommuteBackupGroup>> insert(
    _is.DatabaseSession session,
    List<CommuteBackupGroup> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CommuteBackupGroup>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CommuteBackupGroup] and returns the inserted row.
  ///
  /// The returned [CommuteBackupGroup] will have its `id` field set.
  Future<CommuteBackupGroup> insertRow(
    _is.DatabaseSession session,
    CommuteBackupGroup row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CommuteBackupGroup>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CommuteBackupGroup]s in the list and returns the resulting rows.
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
  /// The returned [CommuteBackupGroup]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommuteBackupGroup>> upsert(
    _is.DatabaseSession session,
    List<CommuteBackupGroup> rows, {
    required _is.ColumnSelections<CommuteBackupGroupTable> conflictColumns,
    _is.ColumnSelections<CommuteBackupGroupTable>? updateColumns,
    _is.WhereExpressionBuilder<CommuteBackupGroupTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CommuteBackupGroup>(
      rows,
      conflictColumns: conflictColumns(CommuteBackupGroup.t),
      updateColumns: updateColumns?.call(CommuteBackupGroup.t),
      updateWhere: updateWhere?.call(CommuteBackupGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CommuteBackupGroup] and returns the resulting row.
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
  /// The returned [CommuteBackupGroup] will have its `id` field set.
  Future<CommuteBackupGroup?> upsertRow(
    _is.DatabaseSession session,
    CommuteBackupGroup row, {
    required _is.ColumnSelections<CommuteBackupGroupTable> conflictColumns,
    _is.ColumnSelections<CommuteBackupGroupTable>? updateColumns,
    _is.WhereExpressionBuilder<CommuteBackupGroupTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CommuteBackupGroup>(
      row,
      conflictColumns: conflictColumns(CommuteBackupGroup.t),
      updateColumns: updateColumns?.call(CommuteBackupGroup.t),
      updateWhere: updateWhere?.call(CommuteBackupGroup.t),
      transaction: transaction,
    );
  }

  /// Updates all [CommuteBackupGroup]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommuteBackupGroup>> update(
    _is.DatabaseSession session,
    List<CommuteBackupGroup> rows, {
    _is.ColumnSelections<CommuteBackupGroupTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CommuteBackupGroup>(
      rows,
      columns: columns?.call(CommuteBackupGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CommuteBackupGroup]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CommuteBackupGroup> updateRow(
    _is.DatabaseSession session,
    CommuteBackupGroup row, {
    _is.ColumnSelections<CommuteBackupGroupTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CommuteBackupGroup>(
      row,
      columns: columns?.call(CommuteBackupGroup.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CommuteBackupGroup] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CommuteBackupGroup?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CommuteBackupGroupUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CommuteBackupGroup>(
      id,
      columnValues: columnValues(CommuteBackupGroup.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CommuteBackupGroup]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommuteBackupGroup>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CommuteBackupGroupUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CommuteBackupGroupTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuteBackupGroupTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CommuteBackupGroup>(
      columnValues: columnValues(CommuteBackupGroup.t.updateTable),
      where: where(CommuteBackupGroup.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommuteBackupGroup.t),
      orderByList: orderByList?.call(CommuteBackupGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CommuteBackupGroup]s in the list and returns the deleted rows.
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
  Future<List<CommuteBackupGroup>> delete(
    _is.DatabaseSession session,
    List<CommuteBackupGroup> rows, {
    _is.OrderByBuilder<CommuteBackupGroupTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CommuteBackupGroup>(
      rows,
      orderBy: orderBy?.call(CommuteBackupGroup.t),
      orderByList: orderByList?.call(CommuteBackupGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CommuteBackupGroup].
  Future<CommuteBackupGroup> deleteRow(
    _is.DatabaseSession session,
    CommuteBackupGroup row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CommuteBackupGroup>(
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
  Future<List<CommuteBackupGroup>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommuteBackupGroupTable> where,
    _is.OrderByBuilder<CommuteBackupGroupTable>? orderBy,
    _is.OrderByListBuilder<CommuteBackupGroupTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CommuteBackupGroup>(
      where: where(CommuteBackupGroup.t),
      orderBy: orderBy?.call(CommuteBackupGroup.t),
      orderByList: orderByList?.call(CommuteBackupGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuteBackupGroupTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CommuteBackupGroup>(
      where: where?.call(CommuteBackupGroup.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CommuteBackupGroup] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommuteBackupGroupTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CommuteBackupGroup>(
      where: where(CommuteBackupGroup.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

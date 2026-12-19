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

abstract class RewardAchievement
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RewardAchievement._({
    this.id,
    required this.userId,
    required this.badgeCode,
    required this.title,
    required this.description,
    required this.points,
    DateTime? unlockedAt,
  }) : unlockedAt = unlockedAt ?? DateTime.now();

  factory RewardAchievement({
    int? id,
    required int userId,
    required String badgeCode,
    required String title,
    required String description,
    required int points,
    DateTime? unlockedAt,
  }) = _RewardAchievementImpl;

  factory RewardAchievement.fromJson(Map<String, dynamic> jsonSerialization) {
    return RewardAchievement(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      badgeCode: jsonSerialization['badgeCode'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      points: jsonSerialization['points'] as int,
      unlockedAt: jsonSerialization['unlockedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['unlockedAt']),
    );
  }

  static final t = RewardAchievementTable();

  static const db = RewardAchievementRepository._();

  @override
  int? id;

  int userId;

  String badgeCode;

  String title;

  String description;

  int points;

  DateTime unlockedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RewardAchievement]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RewardAchievement copyWith({
    int? id,
    int? userId,
    String? badgeCode,
    String? title,
    String? description,
    int? points,
    DateTime? unlockedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RewardAchievement',
      if (id != null) 'id': id,
      'userId': userId,
      'badgeCode': badgeCode,
      'title': title,
      'description': description,
      'points': points,
      'unlockedAt': unlockedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RewardAchievement',
      if (id != null) 'id': id,
      'userId': userId,
      'badgeCode': badgeCode,
      'title': title,
      'description': description,
      'points': points,
      'unlockedAt': unlockedAt.toJson(),
    };
  }

  static RewardAchievementInclude include() {
    return RewardAchievementInclude._();
  }

  static RewardAchievementIncludeList includeList({
    _is.WhereExpressionBuilder<RewardAchievementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardAchievementTable>? orderBy,
    _is.OrderByListBuilder<RewardAchievementTable>? orderByList,
    RewardAchievementInclude? include,
  }) {
    return RewardAchievementIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RewardAchievement.t),
      orderByList: orderByList?.call(RewardAchievement.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RewardAchievementImpl extends RewardAchievement {
  _RewardAchievementImpl({
    int? id,
    required int userId,
    required String badgeCode,
    required String title,
    required String description,
    required int points,
    DateTime? unlockedAt,
  }) : super._(
         id: id,
         userId: userId,
         badgeCode: badgeCode,
         title: title,
         description: description,
         points: points,
         unlockedAt: unlockedAt,
       );

  /// Returns a shallow copy of this [RewardAchievement]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RewardAchievement copyWith({
    Object? id = _Undefined,
    int? userId,
    String? badgeCode,
    String? title,
    String? description,
    int? points,
    DateTime? unlockedAt,
  }) {
    return RewardAchievement(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      badgeCode: badgeCode ?? this.badgeCode,
      title: title ?? this.title,
      description: description ?? this.description,
      points: points ?? this.points,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }
}

class RewardAchievementUpdateTable
    extends _is.UpdateTable<RewardAchievementTable> {
  RewardAchievementUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> badgeCode(String value) => _is.ColumnValue(
    table.badgeCode,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<int, int> points(int value) => _is.ColumnValue(
    table.points,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> unlockedAt(DateTime value) =>
      _is.ColumnValue(
        table.unlockedAt,
        value,
      );
}

class RewardAchievementTable extends _is.Table<int?> {
  RewardAchievementTable({super.tableRelation})
    : super(tableName: 'reward_achievement') {
    updateTable = RewardAchievementUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    badgeCode = _is.ColumnString(
      'badgeCode',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    points = _is.ColumnInt(
      'points',
      this,
    );
    unlockedAt = _is.ColumnDateTime(
      'unlockedAt',
      this,
      hasDefault: true,
    );
  }

  late final RewardAchievementUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnString badgeCode;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnInt points;

  late final _is.ColumnDateTime unlockedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    badgeCode,
    title,
    description,
    points,
    unlockedAt,
  ];
}

class RewardAchievementInclude extends _is.IncludeObject {
  RewardAchievementInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RewardAchievement.t;
}

class RewardAchievementIncludeList extends _is.IncludeList {
  RewardAchievementIncludeList._({
    _is.WhereExpressionBuilder<RewardAchievementTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RewardAchievement.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RewardAchievement.t;
}

class RewardAchievementRepository {
  const RewardAchievementRepository._();

  /// Returns a list of [RewardAchievement]s matching the given query parameters.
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
  Future<List<RewardAchievement>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardAchievementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardAchievementTable>? orderBy,
    _is.OrderByListBuilder<RewardAchievementTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RewardAchievement>(
      where: where?.call(RewardAchievement.t),
      orderBy: orderBy?.call(RewardAchievement.t),
      orderByList: orderByList?.call(RewardAchievement.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RewardAchievement]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RewardAchievement.t`.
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
  _ida.Stream<List<RewardAchievement>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardAchievementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardAchievementTable>? orderBy,
    _is.OrderByListBuilder<RewardAchievementTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RewardAchievement>(
      where: where?.call(RewardAchievement.t),
      orderBy: orderBy?.call(RewardAchievement.t),
      orderByList: orderByList?.call(RewardAchievement.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RewardAchievement] matching the given query parameters.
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
  Future<RewardAchievement?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardAchievementTable>? where,
    int? offset,
    _is.OrderByBuilder<RewardAchievementTable>? orderBy,
    _is.OrderByListBuilder<RewardAchievementTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RewardAchievement>(
      where: where?.call(RewardAchievement.t),
      orderBy: orderBy?.call(RewardAchievement.t),
      orderByList: orderByList?.call(RewardAchievement.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RewardAchievement] by its [id] or null if no such row exists.
  Future<RewardAchievement?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RewardAchievement>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RewardAchievement]s in the list and returns the inserted rows.
  ///
  /// The returned [RewardAchievement]s will have their `id` fields set.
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
  Future<List<RewardAchievement>> insert(
    _is.DatabaseSession session,
    List<RewardAchievement> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RewardAchievement>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RewardAchievement] and returns the inserted row.
  ///
  /// The returned [RewardAchievement] will have its `id` field set.
  Future<RewardAchievement> insertRow(
    _is.DatabaseSession session,
    RewardAchievement row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RewardAchievement>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RewardAchievement]s in the list and returns the resulting rows.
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
  /// The returned [RewardAchievement]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RewardAchievement>> upsert(
    _is.DatabaseSession session,
    List<RewardAchievement> rows, {
    required _is.ColumnSelections<RewardAchievementTable> conflictColumns,
    _is.ColumnSelections<RewardAchievementTable>? updateColumns,
    _is.WhereExpressionBuilder<RewardAchievementTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RewardAchievement>(
      rows,
      conflictColumns: conflictColumns(RewardAchievement.t),
      updateColumns: updateColumns?.call(RewardAchievement.t),
      updateWhere: updateWhere?.call(RewardAchievement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RewardAchievement] and returns the resulting row.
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
  /// The returned [RewardAchievement] will have its `id` field set.
  Future<RewardAchievement?> upsertRow(
    _is.DatabaseSession session,
    RewardAchievement row, {
    required _is.ColumnSelections<RewardAchievementTable> conflictColumns,
    _is.ColumnSelections<RewardAchievementTable>? updateColumns,
    _is.WhereExpressionBuilder<RewardAchievementTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RewardAchievement>(
      row,
      conflictColumns: conflictColumns(RewardAchievement.t),
      updateColumns: updateColumns?.call(RewardAchievement.t),
      updateWhere: updateWhere?.call(RewardAchievement.t),
      transaction: transaction,
    );
  }

  /// Updates all [RewardAchievement]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RewardAchievement>> update(
    _is.DatabaseSession session,
    List<RewardAchievement> rows, {
    _is.ColumnSelections<RewardAchievementTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RewardAchievement>(
      rows,
      columns: columns?.call(RewardAchievement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RewardAchievement]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RewardAchievement> updateRow(
    _is.DatabaseSession session,
    RewardAchievement row, {
    _is.ColumnSelections<RewardAchievementTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RewardAchievement>(
      row,
      columns: columns?.call(RewardAchievement.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RewardAchievement] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RewardAchievement?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RewardAchievementUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RewardAchievement>(
      id,
      columnValues: columnValues(RewardAchievement.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RewardAchievement]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RewardAchievement>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RewardAchievementUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RewardAchievementTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardAchievementTable>? orderBy,
    _is.OrderByListBuilder<RewardAchievementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RewardAchievement>(
      columnValues: columnValues(RewardAchievement.t.updateTable),
      where: where(RewardAchievement.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RewardAchievement.t),
      orderByList: orderByList?.call(RewardAchievement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RewardAchievement]s in the list and returns the deleted rows.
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
  Future<List<RewardAchievement>> delete(
    _is.DatabaseSession session,
    List<RewardAchievement> rows, {
    _is.OrderByBuilder<RewardAchievementTable>? orderBy,
    _is.OrderByListBuilder<RewardAchievementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RewardAchievement>(
      rows,
      orderBy: orderBy?.call(RewardAchievement.t),
      orderByList: orderByList?.call(RewardAchievement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RewardAchievement].
  Future<RewardAchievement> deleteRow(
    _is.DatabaseSession session,
    RewardAchievement row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RewardAchievement>(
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
  Future<List<RewardAchievement>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RewardAchievementTable> where,
    _is.OrderByBuilder<RewardAchievementTable>? orderBy,
    _is.OrderByListBuilder<RewardAchievementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RewardAchievement>(
      where: where(RewardAchievement.t),
      orderBy: orderBy?.call(RewardAchievement.t),
      orderByList: orderByList?.call(RewardAchievement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardAchievementTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RewardAchievement>(
      where: where?.call(RewardAchievement.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RewardAchievement] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RewardAchievementTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RewardAchievement>(
      where: where(RewardAchievement.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

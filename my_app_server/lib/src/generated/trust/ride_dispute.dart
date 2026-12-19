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
import '../enums/dispute_category.dart' as _iya7sffc;
import '../enums/dispute_status.dart' as _ilhe6t2j;

abstract class RideDispute
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideDispute._({
    this.id,
    required this.rideId,
    required this.filedByUserId,
    this.againstUserId,
    required this.category,
    required this.description,
    this.evidenceSummary,
    _ilhe6t2j.DisputeStatus? status,
    this.adminReviewerId,
    this.resolutionNote,
    this.appealNote,
    bool? trustScoreAdjusted,
    DateTime? createdAt,
    this.resolvedAt,
  }) : status = status ?? _ilhe6t2j.DisputeStatus.open,
       trustScoreAdjusted = trustScoreAdjusted ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory RideDispute({
    int? id,
    required int rideId,
    required int filedByUserId,
    int? againstUserId,
    required _iya7sffc.DisputeCategory category,
    required String description,
    String? evidenceSummary,
    _ilhe6t2j.DisputeStatus? status,
    int? adminReviewerId,
    String? resolutionNote,
    String? appealNote,
    bool? trustScoreAdjusted,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) = _RideDisputeImpl;

  factory RideDispute.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideDispute(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      filedByUserId: jsonSerialization['filedByUserId'] as int,
      againstUserId: jsonSerialization['againstUserId'] as int?,
      category: _iya7sffc.DisputeCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      description: jsonSerialization['description'] as String,
      evidenceSummary: jsonSerialization['evidenceSummary'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _ilhe6t2j.DisputeStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      adminReviewerId: jsonSerialization['adminReviewerId'] as int?,
      resolutionNote: jsonSerialization['resolutionNote'] as String?,
      appealNote: jsonSerialization['appealNote'] as String?,
      trustScoreAdjusted: jsonSerialization['trustScoreAdjusted'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['trustScoreAdjusted'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
    );
  }

  static final t = RideDisputeTable();

  static const db = RideDisputeRepository._();

  @override
  int? id;

  int rideId;

  int filedByUserId;

  int? againstUserId;

  _iya7sffc.DisputeCategory category;

  String description;

  String? evidenceSummary;

  _ilhe6t2j.DisputeStatus status;

  int? adminReviewerId;

  String? resolutionNote;

  String? appealNote;

  bool trustScoreAdjusted;

  DateTime createdAt;

  DateTime? resolvedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideDispute]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideDispute copyWith({
    int? id,
    int? rideId,
    int? filedByUserId,
    int? againstUserId,
    _iya7sffc.DisputeCategory? category,
    String? description,
    String? evidenceSummary,
    _ilhe6t2j.DisputeStatus? status,
    int? adminReviewerId,
    String? resolutionNote,
    String? appealNote,
    bool? trustScoreAdjusted,
    DateTime? createdAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideDispute',
      if (id != null) 'id': id,
      'rideId': rideId,
      'filedByUserId': filedByUserId,
      if (againstUserId != null) 'againstUserId': againstUserId,
      'category': category.toJson(),
      'description': description,
      if (evidenceSummary != null) 'evidenceSummary': evidenceSummary,
      'status': status.toJson(),
      if (adminReviewerId != null) 'adminReviewerId': adminReviewerId,
      if (resolutionNote != null) 'resolutionNote': resolutionNote,
      if (appealNote != null) 'appealNote': appealNote,
      'trustScoreAdjusted': trustScoreAdjusted,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideDispute',
      if (id != null) 'id': id,
      'rideId': rideId,
      'filedByUserId': filedByUserId,
      if (againstUserId != null) 'againstUserId': againstUserId,
      'category': category.toJson(),
      'description': description,
      if (evidenceSummary != null) 'evidenceSummary': evidenceSummary,
      'status': status.toJson(),
      if (adminReviewerId != null) 'adminReviewerId': adminReviewerId,
      if (resolutionNote != null) 'resolutionNote': resolutionNote,
      if (appealNote != null) 'appealNote': appealNote,
      'trustScoreAdjusted': trustScoreAdjusted,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  static RideDisputeInclude include() {
    return RideDisputeInclude._();
  }

  static RideDisputeIncludeList includeList({
    _is.WhereExpressionBuilder<RideDisputeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDisputeTable>? orderBy,
    _is.OrderByListBuilder<RideDisputeTable>? orderByList,
    RideDisputeInclude? include,
  }) {
    return RideDisputeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideDispute.t),
      orderByList: orderByList?.call(RideDispute.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideDisputeImpl extends RideDispute {
  _RideDisputeImpl({
    int? id,
    required int rideId,
    required int filedByUserId,
    int? againstUserId,
    required _iya7sffc.DisputeCategory category,
    required String description,
    String? evidenceSummary,
    _ilhe6t2j.DisputeStatus? status,
    int? adminReviewerId,
    String? resolutionNote,
    String? appealNote,
    bool? trustScoreAdjusted,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         rideId: rideId,
         filedByUserId: filedByUserId,
         againstUserId: againstUserId,
         category: category,
         description: description,
         evidenceSummary: evidenceSummary,
         status: status,
         adminReviewerId: adminReviewerId,
         resolutionNote: resolutionNote,
         appealNote: appealNote,
         trustScoreAdjusted: trustScoreAdjusted,
         createdAt: createdAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [RideDispute]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideDispute copyWith({
    Object? id = _Undefined,
    int? rideId,
    int? filedByUserId,
    Object? againstUserId = _Undefined,
    _iya7sffc.DisputeCategory? category,
    String? description,
    Object? evidenceSummary = _Undefined,
    _ilhe6t2j.DisputeStatus? status,
    Object? adminReviewerId = _Undefined,
    Object? resolutionNote = _Undefined,
    Object? appealNote = _Undefined,
    bool? trustScoreAdjusted,
    DateTime? createdAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
  }) {
    return RideDispute(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      filedByUserId: filedByUserId ?? this.filedByUserId,
      againstUserId: againstUserId is int? ? againstUserId : this.againstUserId,
      category: category ?? this.category,
      description: description ?? this.description,
      evidenceSummary: evidenceSummary is String?
          ? evidenceSummary
          : this.evidenceSummary,
      status: status ?? this.status,
      adminReviewerId: adminReviewerId is int?
          ? adminReviewerId
          : this.adminReviewerId,
      resolutionNote: resolutionNote is String?
          ? resolutionNote
          : this.resolutionNote,
      appealNote: appealNote is String? ? appealNote : this.appealNote,
      trustScoreAdjusted: trustScoreAdjusted ?? this.trustScoreAdjusted,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}

class RideDisputeUpdateTable extends _is.UpdateTable<RideDisputeTable> {
  RideDisputeUpdateTable(super.table);

  _is.ColumnValue<int, int> rideId(int value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<int, int> filedByUserId(int value) => _is.ColumnValue(
    table.filedByUserId,
    value,
  );

  _is.ColumnValue<int, int> againstUserId(int? value) => _is.ColumnValue(
    table.againstUserId,
    value,
  );

  _is.ColumnValue<_iya7sffc.DisputeCategory, _iya7sffc.DisputeCategory>
  category(_iya7sffc.DisputeCategory value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> evidenceSummary(String? value) =>
      _is.ColumnValue(
        table.evidenceSummary,
        value,
      );

  _is.ColumnValue<_ilhe6t2j.DisputeStatus, _ilhe6t2j.DisputeStatus> status(
    _ilhe6t2j.DisputeStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> adminReviewerId(int? value) => _is.ColumnValue(
    table.adminReviewerId,
    value,
  );

  _is.ColumnValue<String, String> resolutionNote(String? value) =>
      _is.ColumnValue(
        table.resolutionNote,
        value,
      );

  _is.ColumnValue<String, String> appealNote(String? value) => _is.ColumnValue(
    table.appealNote,
    value,
  );

  _is.ColumnValue<bool, bool> trustScoreAdjusted(bool value) => _is.ColumnValue(
    table.trustScoreAdjusted,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );
}

class RideDisputeTable extends _is.Table<int?> {
  RideDisputeTable({super.tableRelation}) : super(tableName: 'ride_dispute') {
    updateTable = RideDisputeUpdateTable(this);
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    filedByUserId = _is.ColumnInt(
      'filedByUserId',
      this,
    );
    againstUserId = _is.ColumnInt(
      'againstUserId',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    evidenceSummary = _is.ColumnString(
      'evidenceSummary',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    adminReviewerId = _is.ColumnInt(
      'adminReviewerId',
      this,
    );
    resolutionNote = _is.ColumnString(
      'resolutionNote',
      this,
    );
    appealNote = _is.ColumnString(
      'appealNote',
      this,
    );
    trustScoreAdjusted = _is.ColumnBool(
      'trustScoreAdjusted',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
      this,
    );
  }

  late final RideDisputeUpdateTable updateTable;

  late final _is.ColumnInt rideId;

  late final _is.ColumnInt filedByUserId;

  late final _is.ColumnInt againstUserId;

  late final _is.ColumnEnum<_iya7sffc.DisputeCategory> category;

  late final _is.ColumnString description;

  late final _is.ColumnString evidenceSummary;

  late final _is.ColumnEnum<_ilhe6t2j.DisputeStatus> status;

  late final _is.ColumnInt adminReviewerId;

  late final _is.ColumnString resolutionNote;

  late final _is.ColumnString appealNote;

  late final _is.ColumnBool trustScoreAdjusted;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime resolvedAt;

  @override
  List<_is.Column> get columns => [
    id,
    rideId,
    filedByUserId,
    againstUserId,
    category,
    description,
    evidenceSummary,
    status,
    adminReviewerId,
    resolutionNote,
    appealNote,
    trustScoreAdjusted,
    createdAt,
    resolvedAt,
  ];
}

class RideDisputeInclude extends _is.IncludeObject {
  RideDisputeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideDispute.t;
}

class RideDisputeIncludeList extends _is.IncludeList {
  RideDisputeIncludeList._({
    _is.WhereExpressionBuilder<RideDisputeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideDispute.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideDispute.t;
}

class RideDisputeRepository {
  const RideDisputeRepository._();

  /// Returns a list of [RideDispute]s matching the given query parameters.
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
  Future<List<RideDispute>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDisputeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDisputeTable>? orderBy,
    _is.OrderByListBuilder<RideDisputeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideDispute>(
      where: where?.call(RideDispute.t),
      orderBy: orderBy?.call(RideDispute.t),
      orderByList: orderByList?.call(RideDispute.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideDispute]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideDispute.t`.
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
  _ida.Stream<List<RideDispute>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDisputeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDisputeTable>? orderBy,
    _is.OrderByListBuilder<RideDisputeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideDispute>(
      where: where?.call(RideDispute.t),
      orderBy: orderBy?.call(RideDispute.t),
      orderByList: orderByList?.call(RideDispute.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideDispute] matching the given query parameters.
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
  Future<RideDispute?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDisputeTable>? where,
    int? offset,
    _is.OrderByBuilder<RideDisputeTable>? orderBy,
    _is.OrderByListBuilder<RideDisputeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideDispute>(
      where: where?.call(RideDispute.t),
      orderBy: orderBy?.call(RideDispute.t),
      orderByList: orderByList?.call(RideDispute.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideDispute] by its [id] or null if no such row exists.
  Future<RideDispute?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideDispute>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideDispute]s in the list and returns the inserted rows.
  ///
  /// The returned [RideDispute]s will have their `id` fields set.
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
  Future<List<RideDispute>> insert(
    _is.DatabaseSession session,
    List<RideDispute> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideDispute>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideDispute] and returns the inserted row.
  ///
  /// The returned [RideDispute] will have its `id` field set.
  Future<RideDispute> insertRow(
    _is.DatabaseSession session,
    RideDispute row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideDispute>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideDispute]s in the list and returns the resulting rows.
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
  /// The returned [RideDispute]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideDispute>> upsert(
    _is.DatabaseSession session,
    List<RideDispute> rows, {
    required _is.ColumnSelections<RideDisputeTable> conflictColumns,
    _is.ColumnSelections<RideDisputeTable>? updateColumns,
    _is.WhereExpressionBuilder<RideDisputeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideDispute>(
      rows,
      conflictColumns: conflictColumns(RideDispute.t),
      updateColumns: updateColumns?.call(RideDispute.t),
      updateWhere: updateWhere?.call(RideDispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideDispute] and returns the resulting row.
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
  /// The returned [RideDispute] will have its `id` field set.
  Future<RideDispute?> upsertRow(
    _is.DatabaseSession session,
    RideDispute row, {
    required _is.ColumnSelections<RideDisputeTable> conflictColumns,
    _is.ColumnSelections<RideDisputeTable>? updateColumns,
    _is.WhereExpressionBuilder<RideDisputeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideDispute>(
      row,
      conflictColumns: conflictColumns(RideDispute.t),
      updateColumns: updateColumns?.call(RideDispute.t),
      updateWhere: updateWhere?.call(RideDispute.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideDispute]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideDispute>> update(
    _is.DatabaseSession session,
    List<RideDispute> rows, {
    _is.ColumnSelections<RideDisputeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideDispute>(
      rows,
      columns: columns?.call(RideDispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideDispute]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideDispute> updateRow(
    _is.DatabaseSession session,
    RideDispute row, {
    _is.ColumnSelections<RideDisputeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideDispute>(
      row,
      columns: columns?.call(RideDispute.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideDispute] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideDispute?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideDisputeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideDispute>(
      id,
      columnValues: columnValues(RideDispute.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideDispute]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideDispute>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideDisputeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideDisputeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDisputeTable>? orderBy,
    _is.OrderByListBuilder<RideDisputeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideDispute>(
      columnValues: columnValues(RideDispute.t.updateTable),
      where: where(RideDispute.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideDispute.t),
      orderByList: orderByList?.call(RideDispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideDispute]s in the list and returns the deleted rows.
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
  Future<List<RideDispute>> delete(
    _is.DatabaseSession session,
    List<RideDispute> rows, {
    _is.OrderByBuilder<RideDisputeTable>? orderBy,
    _is.OrderByListBuilder<RideDisputeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideDispute>(
      rows,
      orderBy: orderBy?.call(RideDispute.t),
      orderByList: orderByList?.call(RideDispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideDispute].
  Future<RideDispute> deleteRow(
    _is.DatabaseSession session,
    RideDispute row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideDispute>(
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
  Future<List<RideDispute>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideDisputeTable> where,
    _is.OrderByBuilder<RideDisputeTable>? orderBy,
    _is.OrderByListBuilder<RideDisputeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideDispute>(
      where: where(RideDispute.t),
      orderBy: orderBy?.call(RideDispute.t),
      orderByList: orderByList?.call(RideDispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDisputeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideDispute>(
      where: where?.call(RideDispute.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideDispute] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideDisputeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideDispute>(
      where: where(RideDispute.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

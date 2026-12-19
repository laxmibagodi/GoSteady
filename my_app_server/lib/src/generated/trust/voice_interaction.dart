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
import '../enums/voice_intent.dart' as _ip2p184j;

abstract class VoiceInteraction
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  VoiceInteraction._({
    this.id,
    required this.userId,
    required this.providerName,
    bool? isMockProvider,
    required this.transcript,
    required this.detectedIntent,
    required this.responseText,
    bool? requiresConfirmation,
    bool? wasConfirmed,
    DateTime? createdAt,
  }) : isMockProvider = isMockProvider ?? true,
       requiresConfirmation = requiresConfirmation ?? false,
       wasConfirmed = wasConfirmed ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory VoiceInteraction({
    int? id,
    required int userId,
    required String providerName,
    bool? isMockProvider,
    required String transcript,
    required _ip2p184j.VoiceIntent detectedIntent,
    required String responseText,
    bool? requiresConfirmation,
    bool? wasConfirmed,
    DateTime? createdAt,
  }) = _VoiceInteractionImpl;

  factory VoiceInteraction.fromJson(Map<String, dynamic> jsonSerialization) {
    return VoiceInteraction(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      providerName: jsonSerialization['providerName'] as String,
      isMockProvider: jsonSerialization['isMockProvider'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isMockProvider']),
      transcript: jsonSerialization['transcript'] as String,
      detectedIntent: _ip2p184j.VoiceIntent.fromJson(
        (jsonSerialization['detectedIntent'] as String),
      ),
      responseText: jsonSerialization['responseText'] as String,
      requiresConfirmation: jsonSerialization['requiresConfirmation'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['requiresConfirmation'],
            ),
      wasConfirmed: jsonSerialization['wasConfirmed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['wasConfirmed']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = VoiceInteractionTable();

  static const db = VoiceInteractionRepository._();

  @override
  int? id;

  int userId;

  String providerName;

  bool isMockProvider;

  String transcript;

  _ip2p184j.VoiceIntent detectedIntent;

  String responseText;

  bool requiresConfirmation;

  bool wasConfirmed;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [VoiceInteraction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  VoiceInteraction copyWith({
    int? id,
    int? userId,
    String? providerName,
    bool? isMockProvider,
    String? transcript,
    _ip2p184j.VoiceIntent? detectedIntent,
    String? responseText,
    bool? requiresConfirmation,
    bool? wasConfirmed,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VoiceInteraction',
      if (id != null) 'id': id,
      'userId': userId,
      'providerName': providerName,
      'isMockProvider': isMockProvider,
      'transcript': transcript,
      'detectedIntent': detectedIntent.toJson(),
      'responseText': responseText,
      'requiresConfirmation': requiresConfirmation,
      'wasConfirmed': wasConfirmed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VoiceInteraction',
      if (id != null) 'id': id,
      'userId': userId,
      'providerName': providerName,
      'isMockProvider': isMockProvider,
      'transcript': transcript,
      'detectedIntent': detectedIntent.toJson(),
      'responseText': responseText,
      'requiresConfirmation': requiresConfirmation,
      'wasConfirmed': wasConfirmed,
      'createdAt': createdAt.toJson(),
    };
  }

  static VoiceInteractionInclude include() {
    return VoiceInteractionInclude._();
  }

  static VoiceInteractionIncludeList includeList({
    _is.WhereExpressionBuilder<VoiceInteractionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VoiceInteractionTable>? orderBy,
    _is.OrderByListBuilder<VoiceInteractionTable>? orderByList,
    VoiceInteractionInclude? include,
  }) {
    return VoiceInteractionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VoiceInteraction.t),
      orderByList: orderByList?.call(VoiceInteraction.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VoiceInteractionImpl extends VoiceInteraction {
  _VoiceInteractionImpl({
    int? id,
    required int userId,
    required String providerName,
    bool? isMockProvider,
    required String transcript,
    required _ip2p184j.VoiceIntent detectedIntent,
    required String responseText,
    bool? requiresConfirmation,
    bool? wasConfirmed,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         providerName: providerName,
         isMockProvider: isMockProvider,
         transcript: transcript,
         detectedIntent: detectedIntent,
         responseText: responseText,
         requiresConfirmation: requiresConfirmation,
         wasConfirmed: wasConfirmed,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [VoiceInteraction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  VoiceInteraction copyWith({
    Object? id = _Undefined,
    int? userId,
    String? providerName,
    bool? isMockProvider,
    String? transcript,
    _ip2p184j.VoiceIntent? detectedIntent,
    String? responseText,
    bool? requiresConfirmation,
    bool? wasConfirmed,
    DateTime? createdAt,
  }) {
    return VoiceInteraction(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      providerName: providerName ?? this.providerName,
      isMockProvider: isMockProvider ?? this.isMockProvider,
      transcript: transcript ?? this.transcript,
      detectedIntent: detectedIntent ?? this.detectedIntent,
      responseText: responseText ?? this.responseText,
      requiresConfirmation: requiresConfirmation ?? this.requiresConfirmation,
      wasConfirmed: wasConfirmed ?? this.wasConfirmed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class VoiceInteractionUpdateTable
    extends _is.UpdateTable<VoiceInteractionTable> {
  VoiceInteractionUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> providerName(String value) => _is.ColumnValue(
    table.providerName,
    value,
  );

  _is.ColumnValue<bool, bool> isMockProvider(bool value) => _is.ColumnValue(
    table.isMockProvider,
    value,
  );

  _is.ColumnValue<String, String> transcript(String value) => _is.ColumnValue(
    table.transcript,
    value,
  );

  _is.ColumnValue<_ip2p184j.VoiceIntent, _ip2p184j.VoiceIntent> detectedIntent(
    _ip2p184j.VoiceIntent value,
  ) => _is.ColumnValue(
    table.detectedIntent,
    value,
  );

  _is.ColumnValue<String, String> responseText(String value) => _is.ColumnValue(
    table.responseText,
    value,
  );

  _is.ColumnValue<bool, bool> requiresConfirmation(bool value) =>
      _is.ColumnValue(
        table.requiresConfirmation,
        value,
      );

  _is.ColumnValue<bool, bool> wasConfirmed(bool value) => _is.ColumnValue(
    table.wasConfirmed,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class VoiceInteractionTable extends _is.Table<int?> {
  VoiceInteractionTable({super.tableRelation})
    : super(tableName: 'voice_interaction') {
    updateTable = VoiceInteractionUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    providerName = _is.ColumnString(
      'providerName',
      this,
    );
    isMockProvider = _is.ColumnBool(
      'isMockProvider',
      this,
      hasDefault: true,
    );
    transcript = _is.ColumnString(
      'transcript',
      this,
    );
    detectedIntent = _is.ColumnEnum(
      'detectedIntent',
      this,
      _is.EnumSerialization.byName,
    );
    responseText = _is.ColumnString(
      'responseText',
      this,
    );
    requiresConfirmation = _is.ColumnBool(
      'requiresConfirmation',
      this,
      hasDefault: true,
    );
    wasConfirmed = _is.ColumnBool(
      'wasConfirmed',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final VoiceInteractionUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnString providerName;

  late final _is.ColumnBool isMockProvider;

  late final _is.ColumnString transcript;

  late final _is.ColumnEnum<_ip2p184j.VoiceIntent> detectedIntent;

  late final _is.ColumnString responseText;

  late final _is.ColumnBool requiresConfirmation;

  late final _is.ColumnBool wasConfirmed;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    providerName,
    isMockProvider,
    transcript,
    detectedIntent,
    responseText,
    requiresConfirmation,
    wasConfirmed,
    createdAt,
  ];
}

class VoiceInteractionInclude extends _is.IncludeObject {
  VoiceInteractionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => VoiceInteraction.t;
}

class VoiceInteractionIncludeList extends _is.IncludeList {
  VoiceInteractionIncludeList._({
    _is.WhereExpressionBuilder<VoiceInteractionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(VoiceInteraction.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => VoiceInteraction.t;
}

class VoiceInteractionRepository {
  const VoiceInteractionRepository._();

  /// Returns a list of [VoiceInteraction]s matching the given query parameters.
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
  Future<List<VoiceInteraction>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VoiceInteractionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VoiceInteractionTable>? orderBy,
    _is.OrderByListBuilder<VoiceInteractionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<VoiceInteraction>(
      where: where?.call(VoiceInteraction.t),
      orderBy: orderBy?.call(VoiceInteraction.t),
      orderByList: orderByList?.call(VoiceInteraction.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [VoiceInteraction]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `VoiceInteraction.t`.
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
  _ida.Stream<List<VoiceInteraction>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VoiceInteractionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VoiceInteractionTable>? orderBy,
    _is.OrderByListBuilder<VoiceInteractionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<VoiceInteraction>(
      where: where?.call(VoiceInteraction.t),
      orderBy: orderBy?.call(VoiceInteraction.t),
      orderByList: orderByList?.call(VoiceInteraction.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [VoiceInteraction] matching the given query parameters.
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
  Future<VoiceInteraction?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VoiceInteractionTable>? where,
    int? offset,
    _is.OrderByBuilder<VoiceInteractionTable>? orderBy,
    _is.OrderByListBuilder<VoiceInteractionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<VoiceInteraction>(
      where: where?.call(VoiceInteraction.t),
      orderBy: orderBy?.call(VoiceInteraction.t),
      orderByList: orderByList?.call(VoiceInteraction.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [VoiceInteraction] by its [id] or null if no such row exists.
  Future<VoiceInteraction?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<VoiceInteraction>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [VoiceInteraction]s in the list and returns the inserted rows.
  ///
  /// The returned [VoiceInteraction]s will have their `id` fields set.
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
  Future<List<VoiceInteraction>> insert(
    _is.DatabaseSession session,
    List<VoiceInteraction> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<VoiceInteraction>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [VoiceInteraction] and returns the inserted row.
  ///
  /// The returned [VoiceInteraction] will have its `id` field set.
  Future<VoiceInteraction> insertRow(
    _is.DatabaseSession session,
    VoiceInteraction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<VoiceInteraction>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [VoiceInteraction]s in the list and returns the resulting rows.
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
  /// The returned [VoiceInteraction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VoiceInteraction>> upsert(
    _is.DatabaseSession session,
    List<VoiceInteraction> rows, {
    required _is.ColumnSelections<VoiceInteractionTable> conflictColumns,
    _is.ColumnSelections<VoiceInteractionTable>? updateColumns,
    _is.WhereExpressionBuilder<VoiceInteractionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<VoiceInteraction>(
      rows,
      conflictColumns: conflictColumns(VoiceInteraction.t),
      updateColumns: updateColumns?.call(VoiceInteraction.t),
      updateWhere: updateWhere?.call(VoiceInteraction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [VoiceInteraction] and returns the resulting row.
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
  /// The returned [VoiceInteraction] will have its `id` field set.
  Future<VoiceInteraction?> upsertRow(
    _is.DatabaseSession session,
    VoiceInteraction row, {
    required _is.ColumnSelections<VoiceInteractionTable> conflictColumns,
    _is.ColumnSelections<VoiceInteractionTable>? updateColumns,
    _is.WhereExpressionBuilder<VoiceInteractionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<VoiceInteraction>(
      row,
      conflictColumns: conflictColumns(VoiceInteraction.t),
      updateColumns: updateColumns?.call(VoiceInteraction.t),
      updateWhere: updateWhere?.call(VoiceInteraction.t),
      transaction: transaction,
    );
  }

  /// Updates all [VoiceInteraction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VoiceInteraction>> update(
    _is.DatabaseSession session,
    List<VoiceInteraction> rows, {
    _is.ColumnSelections<VoiceInteractionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<VoiceInteraction>(
      rows,
      columns: columns?.call(VoiceInteraction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [VoiceInteraction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<VoiceInteraction> updateRow(
    _is.DatabaseSession session,
    VoiceInteraction row, {
    _is.ColumnSelections<VoiceInteractionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<VoiceInteraction>(
      row,
      columns: columns?.call(VoiceInteraction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VoiceInteraction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<VoiceInteraction?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<VoiceInteractionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<VoiceInteraction>(
      id,
      columnValues: columnValues(VoiceInteraction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [VoiceInteraction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VoiceInteraction>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VoiceInteractionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<VoiceInteractionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VoiceInteractionTable>? orderBy,
    _is.OrderByListBuilder<VoiceInteractionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<VoiceInteraction>(
      columnValues: columnValues(VoiceInteraction.t.updateTable),
      where: where(VoiceInteraction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VoiceInteraction.t),
      orderByList: orderByList?.call(VoiceInteraction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [VoiceInteraction]s in the list and returns the deleted rows.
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
  Future<List<VoiceInteraction>> delete(
    _is.DatabaseSession session,
    List<VoiceInteraction> rows, {
    _is.OrderByBuilder<VoiceInteractionTable>? orderBy,
    _is.OrderByListBuilder<VoiceInteractionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<VoiceInteraction>(
      rows,
      orderBy: orderBy?.call(VoiceInteraction.t),
      orderByList: orderByList?.call(VoiceInteraction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [VoiceInteraction].
  Future<VoiceInteraction> deleteRow(
    _is.DatabaseSession session,
    VoiceInteraction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<VoiceInteraction>(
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
  Future<List<VoiceInteraction>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VoiceInteractionTable> where,
    _is.OrderByBuilder<VoiceInteractionTable>? orderBy,
    _is.OrderByListBuilder<VoiceInteractionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<VoiceInteraction>(
      where: where(VoiceInteraction.t),
      orderBy: orderBy?.call(VoiceInteraction.t),
      orderByList: orderByList?.call(VoiceInteraction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VoiceInteractionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<VoiceInteraction>(
      where: where?.call(VoiceInteraction.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [VoiceInteraction] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VoiceInteractionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<VoiceInteraction>(
      where: where(VoiceInteraction.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

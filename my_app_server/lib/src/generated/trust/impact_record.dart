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

abstract class ImpactRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ImpactRecord._({
    this.id,
    this.rideId,
    this.userId,
    required this.passengersTransported,
    required this.sharedDistanceKm,
    required this.driverDetourKm,
    required this.estimatedVktAvoidedKm,
    required this.estimatedNetVktAvoidedKm,
    required this.estimatedCo2AvoidedKg,
    double? emissionFactorKgPerKm,
    required this.assumptionNote,
    bool? isEstimate,
    DateTime? recordedAt,
  }) : emissionFactorKgPerKm = emissionFactorKgPerKm ?? 0.171,
       isEstimate = isEstimate ?? true,
       recordedAt = recordedAt ?? DateTime.now();

  factory ImpactRecord({
    int? id,
    int? rideId,
    int? userId,
    required int passengersTransported,
    required double sharedDistanceKm,
    required double driverDetourKm,
    required double estimatedVktAvoidedKm,
    required double estimatedNetVktAvoidedKm,
    required double estimatedCo2AvoidedKg,
    double? emissionFactorKgPerKm,
    required String assumptionNote,
    bool? isEstimate,
    DateTime? recordedAt,
  }) = _ImpactRecordImpl;

  factory ImpactRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ImpactRecord(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int?,
      userId: jsonSerialization['userId'] as int?,
      passengersTransported: jsonSerialization['passengersTransported'] as int,
      sharedDistanceKm: (jsonSerialization['sharedDistanceKm'] as num)
          .toDouble(),
      driverDetourKm: (jsonSerialization['driverDetourKm'] as num).toDouble(),
      estimatedVktAvoidedKm: (jsonSerialization['estimatedVktAvoidedKm'] as num)
          .toDouble(),
      estimatedNetVktAvoidedKm:
          (jsonSerialization['estimatedNetVktAvoidedKm'] as num).toDouble(),
      estimatedCo2AvoidedKg: (jsonSerialization['estimatedCo2AvoidedKg'] as num)
          .toDouble(),
      emissionFactorKgPerKm:
          (jsonSerialization['emissionFactorKgPerKm'] as num?)?.toDouble(),
      assumptionNote: jsonSerialization['assumptionNote'] as String,
      isEstimate: jsonSerialization['isEstimate'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isEstimate']),
      recordedAt: jsonSerialization['recordedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['recordedAt']),
    );
  }

  static final t = ImpactRecordTable();

  static const db = ImpactRecordRepository._();

  @override
  int? id;

  int? rideId;

  int? userId;

  int passengersTransported;

  double sharedDistanceKm;

  double driverDetourKm;

  double estimatedVktAvoidedKm;

  double estimatedNetVktAvoidedKm;

  double estimatedCo2AvoidedKg;

  double emissionFactorKgPerKm;

  String assumptionNote;

  bool isEstimate;

  DateTime recordedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ImpactRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ImpactRecord copyWith({
    int? id,
    int? rideId,
    int? userId,
    int? passengersTransported,
    double? sharedDistanceKm,
    double? driverDetourKm,
    double? estimatedVktAvoidedKm,
    double? estimatedNetVktAvoidedKm,
    double? estimatedCo2AvoidedKg,
    double? emissionFactorKgPerKm,
    String? assumptionNote,
    bool? isEstimate,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ImpactRecord',
      if (id != null) 'id': id,
      if (rideId != null) 'rideId': rideId,
      if (userId != null) 'userId': userId,
      'passengersTransported': passengersTransported,
      'sharedDistanceKm': sharedDistanceKm,
      'driverDetourKm': driverDetourKm,
      'estimatedVktAvoidedKm': estimatedVktAvoidedKm,
      'estimatedNetVktAvoidedKm': estimatedNetVktAvoidedKm,
      'estimatedCo2AvoidedKg': estimatedCo2AvoidedKg,
      'emissionFactorKgPerKm': emissionFactorKgPerKm,
      'assumptionNote': assumptionNote,
      'isEstimate': isEstimate,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ImpactRecord',
      if (id != null) 'id': id,
      if (rideId != null) 'rideId': rideId,
      if (userId != null) 'userId': userId,
      'passengersTransported': passengersTransported,
      'sharedDistanceKm': sharedDistanceKm,
      'driverDetourKm': driverDetourKm,
      'estimatedVktAvoidedKm': estimatedVktAvoidedKm,
      'estimatedNetVktAvoidedKm': estimatedNetVktAvoidedKm,
      'estimatedCo2AvoidedKg': estimatedCo2AvoidedKg,
      'emissionFactorKgPerKm': emissionFactorKgPerKm,
      'assumptionNote': assumptionNote,
      'isEstimate': isEstimate,
      'recordedAt': recordedAt.toJson(),
    };
  }

  static ImpactRecordInclude include() {
    return ImpactRecordInclude._();
  }

  static ImpactRecordIncludeList includeList({
    _is.WhereExpressionBuilder<ImpactRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ImpactRecordTable>? orderBy,
    _is.OrderByListBuilder<ImpactRecordTable>? orderByList,
    ImpactRecordInclude? include,
  }) {
    return ImpactRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ImpactRecord.t),
      orderByList: orderByList?.call(ImpactRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ImpactRecordImpl extends ImpactRecord {
  _ImpactRecordImpl({
    int? id,
    int? rideId,
    int? userId,
    required int passengersTransported,
    required double sharedDistanceKm,
    required double driverDetourKm,
    required double estimatedVktAvoidedKm,
    required double estimatedNetVktAvoidedKm,
    required double estimatedCo2AvoidedKg,
    double? emissionFactorKgPerKm,
    required String assumptionNote,
    bool? isEstimate,
    DateTime? recordedAt,
  }) : super._(
         id: id,
         rideId: rideId,
         userId: userId,
         passengersTransported: passengersTransported,
         sharedDistanceKm: sharedDistanceKm,
         driverDetourKm: driverDetourKm,
         estimatedVktAvoidedKm: estimatedVktAvoidedKm,
         estimatedNetVktAvoidedKm: estimatedNetVktAvoidedKm,
         estimatedCo2AvoidedKg: estimatedCo2AvoidedKg,
         emissionFactorKgPerKm: emissionFactorKgPerKm,
         assumptionNote: assumptionNote,
         isEstimate: isEstimate,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [ImpactRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ImpactRecord copyWith({
    Object? id = _Undefined,
    Object? rideId = _Undefined,
    Object? userId = _Undefined,
    int? passengersTransported,
    double? sharedDistanceKm,
    double? driverDetourKm,
    double? estimatedVktAvoidedKm,
    double? estimatedNetVktAvoidedKm,
    double? estimatedCo2AvoidedKg,
    double? emissionFactorKgPerKm,
    String? assumptionNote,
    bool? isEstimate,
    DateTime? recordedAt,
  }) {
    return ImpactRecord(
      id: id is int? ? id : this.id,
      rideId: rideId is int? ? rideId : this.rideId,
      userId: userId is int? ? userId : this.userId,
      passengersTransported:
          passengersTransported ?? this.passengersTransported,
      sharedDistanceKm: sharedDistanceKm ?? this.sharedDistanceKm,
      driverDetourKm: driverDetourKm ?? this.driverDetourKm,
      estimatedVktAvoidedKm:
          estimatedVktAvoidedKm ?? this.estimatedVktAvoidedKm,
      estimatedNetVktAvoidedKm:
          estimatedNetVktAvoidedKm ?? this.estimatedNetVktAvoidedKm,
      estimatedCo2AvoidedKg:
          estimatedCo2AvoidedKg ?? this.estimatedCo2AvoidedKg,
      emissionFactorKgPerKm:
          emissionFactorKgPerKm ?? this.emissionFactorKgPerKm,
      assumptionNote: assumptionNote ?? this.assumptionNote,
      isEstimate: isEstimate ?? this.isEstimate,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}

class ImpactRecordUpdateTable extends _is.UpdateTable<ImpactRecordTable> {
  ImpactRecordUpdateTable(super.table);

  _is.ColumnValue<int, int> rideId(int? value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<int, int> userId(int? value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> passengersTransported(int value) => _is.ColumnValue(
    table.passengersTransported,
    value,
  );

  _is.ColumnValue<double, double> sharedDistanceKm(double value) =>
      _is.ColumnValue(
        table.sharedDistanceKm,
        value,
      );

  _is.ColumnValue<double, double> driverDetourKm(double value) =>
      _is.ColumnValue(
        table.driverDetourKm,
        value,
      );

  _is.ColumnValue<double, double> estimatedVktAvoidedKm(double value) =>
      _is.ColumnValue(
        table.estimatedVktAvoidedKm,
        value,
      );

  _is.ColumnValue<double, double> estimatedNetVktAvoidedKm(double value) =>
      _is.ColumnValue(
        table.estimatedNetVktAvoidedKm,
        value,
      );

  _is.ColumnValue<double, double> estimatedCo2AvoidedKg(double value) =>
      _is.ColumnValue(
        table.estimatedCo2AvoidedKg,
        value,
      );

  _is.ColumnValue<double, double> emissionFactorKgPerKm(double value) =>
      _is.ColumnValue(
        table.emissionFactorKgPerKm,
        value,
      );

  _is.ColumnValue<String, String> assumptionNote(String value) =>
      _is.ColumnValue(
        table.assumptionNote,
        value,
      );

  _is.ColumnValue<bool, bool> isEstimate(bool value) => _is.ColumnValue(
    table.isEstimate,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> recordedAt(DateTime value) =>
      _is.ColumnValue(
        table.recordedAt,
        value,
      );
}

class ImpactRecordTable extends _is.Table<int?> {
  ImpactRecordTable({super.tableRelation}) : super(tableName: 'impact_record') {
    updateTable = ImpactRecordUpdateTable(this);
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    passengersTransported = _is.ColumnInt(
      'passengersTransported',
      this,
    );
    sharedDistanceKm = _is.ColumnDouble(
      'sharedDistanceKm',
      this,
    );
    driverDetourKm = _is.ColumnDouble(
      'driverDetourKm',
      this,
    );
    estimatedVktAvoidedKm = _is.ColumnDouble(
      'estimatedVktAvoidedKm',
      this,
    );
    estimatedNetVktAvoidedKm = _is.ColumnDouble(
      'estimatedNetVktAvoidedKm',
      this,
    );
    estimatedCo2AvoidedKg = _is.ColumnDouble(
      'estimatedCo2AvoidedKg',
      this,
    );
    emissionFactorKgPerKm = _is.ColumnDouble(
      'emissionFactorKgPerKm',
      this,
      hasDefault: true,
    );
    assumptionNote = _is.ColumnString(
      'assumptionNote',
      this,
    );
    isEstimate = _is.ColumnBool(
      'isEstimate',
      this,
      hasDefault: true,
    );
    recordedAt = _is.ColumnDateTime(
      'recordedAt',
      this,
      hasDefault: true,
    );
  }

  late final ImpactRecordUpdateTable updateTable;

  late final _is.ColumnInt rideId;

  late final _is.ColumnInt userId;

  late final _is.ColumnInt passengersTransported;

  late final _is.ColumnDouble sharedDistanceKm;

  late final _is.ColumnDouble driverDetourKm;

  late final _is.ColumnDouble estimatedVktAvoidedKm;

  late final _is.ColumnDouble estimatedNetVktAvoidedKm;

  late final _is.ColumnDouble estimatedCo2AvoidedKg;

  late final _is.ColumnDouble emissionFactorKgPerKm;

  late final _is.ColumnString assumptionNote;

  late final _is.ColumnBool isEstimate;

  late final _is.ColumnDateTime recordedAt;

  @override
  List<_is.Column> get columns => [
    id,
    rideId,
    userId,
    passengersTransported,
    sharedDistanceKm,
    driverDetourKm,
    estimatedVktAvoidedKm,
    estimatedNetVktAvoidedKm,
    estimatedCo2AvoidedKg,
    emissionFactorKgPerKm,
    assumptionNote,
    isEstimate,
    recordedAt,
  ];
}

class ImpactRecordInclude extends _is.IncludeObject {
  ImpactRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ImpactRecord.t;
}

class ImpactRecordIncludeList extends _is.IncludeList {
  ImpactRecordIncludeList._({
    _is.WhereExpressionBuilder<ImpactRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ImpactRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ImpactRecord.t;
}

class ImpactRecordRepository {
  const ImpactRecordRepository._();

  /// Returns a list of [ImpactRecord]s matching the given query parameters.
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
  Future<List<ImpactRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ImpactRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ImpactRecordTable>? orderBy,
    _is.OrderByListBuilder<ImpactRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ImpactRecord>(
      where: where?.call(ImpactRecord.t),
      orderBy: orderBy?.call(ImpactRecord.t),
      orderByList: orderByList?.call(ImpactRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ImpactRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ImpactRecord.t`.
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
  _ida.Stream<List<ImpactRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ImpactRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ImpactRecordTable>? orderBy,
    _is.OrderByListBuilder<ImpactRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ImpactRecord>(
      where: where?.call(ImpactRecord.t),
      orderBy: orderBy?.call(ImpactRecord.t),
      orderByList: orderByList?.call(ImpactRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ImpactRecord] matching the given query parameters.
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
  Future<ImpactRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ImpactRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<ImpactRecordTable>? orderBy,
    _is.OrderByListBuilder<ImpactRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ImpactRecord>(
      where: where?.call(ImpactRecord.t),
      orderBy: orderBy?.call(ImpactRecord.t),
      orderByList: orderByList?.call(ImpactRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ImpactRecord] by its [id] or null if no such row exists.
  Future<ImpactRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ImpactRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ImpactRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [ImpactRecord]s will have their `id` fields set.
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
  Future<List<ImpactRecord>> insert(
    _is.DatabaseSession session,
    List<ImpactRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ImpactRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ImpactRecord] and returns the inserted row.
  ///
  /// The returned [ImpactRecord] will have its `id` field set.
  Future<ImpactRecord> insertRow(
    _is.DatabaseSession session,
    ImpactRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ImpactRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ImpactRecord]s in the list and returns the resulting rows.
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
  /// The returned [ImpactRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ImpactRecord>> upsert(
    _is.DatabaseSession session,
    List<ImpactRecord> rows, {
    required _is.ColumnSelections<ImpactRecordTable> conflictColumns,
    _is.ColumnSelections<ImpactRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ImpactRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ImpactRecord>(
      rows,
      conflictColumns: conflictColumns(ImpactRecord.t),
      updateColumns: updateColumns?.call(ImpactRecord.t),
      updateWhere: updateWhere?.call(ImpactRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ImpactRecord] and returns the resulting row.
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
  /// The returned [ImpactRecord] will have its `id` field set.
  Future<ImpactRecord?> upsertRow(
    _is.DatabaseSession session,
    ImpactRecord row, {
    required _is.ColumnSelections<ImpactRecordTable> conflictColumns,
    _is.ColumnSelections<ImpactRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ImpactRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ImpactRecord>(
      row,
      conflictColumns: conflictColumns(ImpactRecord.t),
      updateColumns: updateColumns?.call(ImpactRecord.t),
      updateWhere: updateWhere?.call(ImpactRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [ImpactRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ImpactRecord>> update(
    _is.DatabaseSession session,
    List<ImpactRecord> rows, {
    _is.ColumnSelections<ImpactRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ImpactRecord>(
      rows,
      columns: columns?.call(ImpactRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ImpactRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ImpactRecord> updateRow(
    _is.DatabaseSession session,
    ImpactRecord row, {
    _is.ColumnSelections<ImpactRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ImpactRecord>(
      row,
      columns: columns?.call(ImpactRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ImpactRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ImpactRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ImpactRecordUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ImpactRecord>(
      id,
      columnValues: columnValues(ImpactRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ImpactRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ImpactRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ImpactRecordUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ImpactRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ImpactRecordTable>? orderBy,
    _is.OrderByListBuilder<ImpactRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ImpactRecord>(
      columnValues: columnValues(ImpactRecord.t.updateTable),
      where: where(ImpactRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ImpactRecord.t),
      orderByList: orderByList?.call(ImpactRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ImpactRecord]s in the list and returns the deleted rows.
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
  Future<List<ImpactRecord>> delete(
    _is.DatabaseSession session,
    List<ImpactRecord> rows, {
    _is.OrderByBuilder<ImpactRecordTable>? orderBy,
    _is.OrderByListBuilder<ImpactRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ImpactRecord>(
      rows,
      orderBy: orderBy?.call(ImpactRecord.t),
      orderByList: orderByList?.call(ImpactRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ImpactRecord].
  Future<ImpactRecord> deleteRow(
    _is.DatabaseSession session,
    ImpactRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ImpactRecord>(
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
  Future<List<ImpactRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ImpactRecordTable> where,
    _is.OrderByBuilder<ImpactRecordTable>? orderBy,
    _is.OrderByListBuilder<ImpactRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ImpactRecord>(
      where: where(ImpactRecord.t),
      orderBy: orderBy?.call(ImpactRecord.t),
      orderByList: orderByList?.call(ImpactRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ImpactRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ImpactRecord>(
      where: where?.call(ImpactRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ImpactRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ImpactRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ImpactRecord>(
      where: where(ImpactRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

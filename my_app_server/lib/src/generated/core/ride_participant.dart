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
import '../enums/participant_status.dart' as _inqvpcsk;

abstract class RideParticipant
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideParticipant._({
    this.id,
    required this.rideId,
    required this.passengerId,
    required this.pickupLabel,
    required this.pickupLat,
    required this.pickupLng,
    required this.dropLabel,
    required this.dropLat,
    required this.dropLng,
    _inqvpcsk.ParticipantStatus? status,
    bool? isBackupReplacement,
    this.replacedFromRideId,
    double? detourKm,
    DateTime? requestedAt,
    this.confirmedAt,
    this.checkedInAt,
    this.completedAt,
    this.cancelledAt,
  }) : status = status ?? _inqvpcsk.ParticipantStatus.requested,
       isBackupReplacement = isBackupReplacement ?? false,
       detourKm = detourKm ?? 0.0,
       requestedAt = requestedAt ?? DateTime.now();

  factory RideParticipant({
    int? id,
    required int rideId,
    required int passengerId,
    required String pickupLabel,
    required double pickupLat,
    required double pickupLng,
    required String dropLabel,
    required double dropLat,
    required double dropLng,
    _inqvpcsk.ParticipantStatus? status,
    bool? isBackupReplacement,
    int? replacedFromRideId,
    double? detourKm,
    DateTime? requestedAt,
    DateTime? confirmedAt,
    DateTime? checkedInAt,
    DateTime? completedAt,
    DateTime? cancelledAt,
  }) = _RideParticipantImpl;

  factory RideParticipant.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideParticipant(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      passengerId: jsonSerialization['passengerId'] as int,
      pickupLabel: jsonSerialization['pickupLabel'] as String,
      pickupLat: (jsonSerialization['pickupLat'] as num).toDouble(),
      pickupLng: (jsonSerialization['pickupLng'] as num).toDouble(),
      dropLabel: jsonSerialization['dropLabel'] as String,
      dropLat: (jsonSerialization['dropLat'] as num).toDouble(),
      dropLng: (jsonSerialization['dropLng'] as num).toDouble(),
      status: jsonSerialization['status'] == null
          ? null
          : _inqvpcsk.ParticipantStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      isBackupReplacement: jsonSerialization['isBackupReplacement'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isBackupReplacement'],
            ),
      replacedFromRideId: jsonSerialization['replacedFromRideId'] as int?,
      detourKm: (jsonSerialization['detourKm'] as num?)?.toDouble(),
      requestedAt: jsonSerialization['requestedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['requestedAt'],
            ),
      confirmedAt: jsonSerialization['confirmedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['confirmedAt'],
            ),
      checkedInAt: jsonSerialization['checkedInAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['checkedInAt'],
            ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      cancelledAt: jsonSerialization['cancelledAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['cancelledAt'],
            ),
    );
  }

  static final t = RideParticipantTable();

  static const db = RideParticipantRepository._();

  @override
  int? id;

  int rideId;

  int passengerId;

  String pickupLabel;

  double pickupLat;

  double pickupLng;

  String dropLabel;

  double dropLat;

  double dropLng;

  _inqvpcsk.ParticipantStatus status;

  bool isBackupReplacement;

  int? replacedFromRideId;

  double detourKm;

  DateTime requestedAt;

  DateTime? confirmedAt;

  DateTime? checkedInAt;

  DateTime? completedAt;

  DateTime? cancelledAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideParticipant]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideParticipant copyWith({
    int? id,
    int? rideId,
    int? passengerId,
    String? pickupLabel,
    double? pickupLat,
    double? pickupLng,
    String? dropLabel,
    double? dropLat,
    double? dropLng,
    _inqvpcsk.ParticipantStatus? status,
    bool? isBackupReplacement,
    int? replacedFromRideId,
    double? detourKm,
    DateTime? requestedAt,
    DateTime? confirmedAt = const _is.$UndefinedDateTime(),
    DateTime? checkedInAt = const _is.$UndefinedDateTime(),
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    DateTime? cancelledAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideParticipant',
      if (id != null) 'id': id,
      'rideId': rideId,
      'passengerId': passengerId,
      'pickupLabel': pickupLabel,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLabel': dropLabel,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'status': status.toJson(),
      'isBackupReplacement': isBackupReplacement,
      if (replacedFromRideId != null) 'replacedFromRideId': replacedFromRideId,
      'detourKm': detourKm,
      'requestedAt': requestedAt.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
      if (checkedInAt != null) 'checkedInAt': checkedInAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideParticipant',
      if (id != null) 'id': id,
      'rideId': rideId,
      'passengerId': passengerId,
      'pickupLabel': pickupLabel,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLabel': dropLabel,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'status': status.toJson(),
      'isBackupReplacement': isBackupReplacement,
      if (replacedFromRideId != null) 'replacedFromRideId': replacedFromRideId,
      'detourKm': detourKm,
      'requestedAt': requestedAt.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
      if (checkedInAt != null) 'checkedInAt': checkedInAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
    };
  }

  static RideParticipantInclude include() {
    return RideParticipantInclude._();
  }

  static RideParticipantIncludeList includeList({
    _is.WhereExpressionBuilder<RideParticipantTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideParticipantTable>? orderBy,
    _is.OrderByListBuilder<RideParticipantTable>? orderByList,
    RideParticipantInclude? include,
  }) {
    return RideParticipantIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideParticipant.t),
      orderByList: orderByList?.call(RideParticipant.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideParticipantImpl extends RideParticipant {
  _RideParticipantImpl({
    int? id,
    required int rideId,
    required int passengerId,
    required String pickupLabel,
    required double pickupLat,
    required double pickupLng,
    required String dropLabel,
    required double dropLat,
    required double dropLng,
    _inqvpcsk.ParticipantStatus? status,
    bool? isBackupReplacement,
    int? replacedFromRideId,
    double? detourKm,
    DateTime? requestedAt,
    DateTime? confirmedAt,
    DateTime? checkedInAt,
    DateTime? completedAt,
    DateTime? cancelledAt,
  }) : super._(
         id: id,
         rideId: rideId,
         passengerId: passengerId,
         pickupLabel: pickupLabel,
         pickupLat: pickupLat,
         pickupLng: pickupLng,
         dropLabel: dropLabel,
         dropLat: dropLat,
         dropLng: dropLng,
         status: status,
         isBackupReplacement: isBackupReplacement,
         replacedFromRideId: replacedFromRideId,
         detourKm: detourKm,
         requestedAt: requestedAt,
         confirmedAt: confirmedAt,
         checkedInAt: checkedInAt,
         completedAt: completedAt,
         cancelledAt: cancelledAt,
       );

  /// Returns a shallow copy of this [RideParticipant]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideParticipant copyWith({
    Object? id = _Undefined,
    int? rideId,
    int? passengerId,
    String? pickupLabel,
    double? pickupLat,
    double? pickupLng,
    String? dropLabel,
    double? dropLat,
    double? dropLng,
    _inqvpcsk.ParticipantStatus? status,
    bool? isBackupReplacement,
    Object? replacedFromRideId = _Undefined,
    double? detourKm,
    DateTime? requestedAt,
    DateTime? confirmedAt = const _is.$UndefinedDateTime(),
    DateTime? checkedInAt = const _is.$UndefinedDateTime(),
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    DateTime? cancelledAt = const _is.$UndefinedDateTime(),
  }) {
    return RideParticipant(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      passengerId: passengerId ?? this.passengerId,
      pickupLabel: pickupLabel ?? this.pickupLabel,
      pickupLat: pickupLat ?? this.pickupLat,
      pickupLng: pickupLng ?? this.pickupLng,
      dropLabel: dropLabel ?? this.dropLabel,
      dropLat: dropLat ?? this.dropLat,
      dropLng: dropLng ?? this.dropLng,
      status: status ?? this.status,
      isBackupReplacement: isBackupReplacement ?? this.isBackupReplacement,
      replacedFromRideId: replacedFromRideId is int?
          ? replacedFromRideId
          : this.replacedFromRideId,
      detourKm: detourKm ?? this.detourKm,
      requestedAt: requestedAt ?? this.requestedAt,
      confirmedAt: confirmedAt is _is.UndefinedSentinel
          ? this.confirmedAt
          : confirmedAt,
      checkedInAt: checkedInAt is _is.UndefinedSentinel
          ? this.checkedInAt
          : checkedInAt,
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      cancelledAt: cancelledAt is _is.UndefinedSentinel
          ? this.cancelledAt
          : cancelledAt,
    );
  }
}

class RideParticipantUpdateTable extends _is.UpdateTable<RideParticipantTable> {
  RideParticipantUpdateTable(super.table);

  _is.ColumnValue<int, int> rideId(int value) => _is.ColumnValue(
    table.rideId,
    value,
  );

  _is.ColumnValue<int, int> passengerId(int value) => _is.ColumnValue(
    table.passengerId,
    value,
  );

  _is.ColumnValue<String, String> pickupLabel(String value) => _is.ColumnValue(
    table.pickupLabel,
    value,
  );

  _is.ColumnValue<double, double> pickupLat(double value) => _is.ColumnValue(
    table.pickupLat,
    value,
  );

  _is.ColumnValue<double, double> pickupLng(double value) => _is.ColumnValue(
    table.pickupLng,
    value,
  );

  _is.ColumnValue<String, String> dropLabel(String value) => _is.ColumnValue(
    table.dropLabel,
    value,
  );

  _is.ColumnValue<double, double> dropLat(double value) => _is.ColumnValue(
    table.dropLat,
    value,
  );

  _is.ColumnValue<double, double> dropLng(double value) => _is.ColumnValue(
    table.dropLng,
    value,
  );

  _is.ColumnValue<_inqvpcsk.ParticipantStatus, _inqvpcsk.ParticipantStatus>
  status(_inqvpcsk.ParticipantStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<bool, bool> isBackupReplacement(bool value) =>
      _is.ColumnValue(
        table.isBackupReplacement,
        value,
      );

  _is.ColumnValue<int, int> replacedFromRideId(int? value) => _is.ColumnValue(
    table.replacedFromRideId,
    value,
  );

  _is.ColumnValue<double, double> detourKm(double value) => _is.ColumnValue(
    table.detourKm,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> requestedAt(DateTime value) =>
      _is.ColumnValue(
        table.requestedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> confirmedAt(DateTime? value) =>
      _is.ColumnValue(
        table.confirmedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> checkedInAt(DateTime? value) =>
      _is.ColumnValue(
        table.checkedInAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> cancelledAt(DateTime? value) =>
      _is.ColumnValue(
        table.cancelledAt,
        value,
      );
}

class RideParticipantTable extends _is.Table<int?> {
  RideParticipantTable({super.tableRelation})
    : super(tableName: 'ride_participant') {
    updateTable = RideParticipantUpdateTable(this);
    rideId = _is.ColumnInt(
      'rideId',
      this,
    );
    passengerId = _is.ColumnInt(
      'passengerId',
      this,
    );
    pickupLabel = _is.ColumnString(
      'pickupLabel',
      this,
    );
    pickupLat = _is.ColumnDouble(
      'pickupLat',
      this,
    );
    pickupLng = _is.ColumnDouble(
      'pickupLng',
      this,
    );
    dropLabel = _is.ColumnString(
      'dropLabel',
      this,
    );
    dropLat = _is.ColumnDouble(
      'dropLat',
      this,
    );
    dropLng = _is.ColumnDouble(
      'dropLng',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    isBackupReplacement = _is.ColumnBool(
      'isBackupReplacement',
      this,
      hasDefault: true,
    );
    replacedFromRideId = _is.ColumnInt(
      'replacedFromRideId',
      this,
    );
    detourKm = _is.ColumnDouble(
      'detourKm',
      this,
      hasDefault: true,
    );
    requestedAt = _is.ColumnDateTime(
      'requestedAt',
      this,
      hasDefault: true,
    );
    confirmedAt = _is.ColumnDateTime(
      'confirmedAt',
      this,
    );
    checkedInAt = _is.ColumnDateTime(
      'checkedInAt',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
    cancelledAt = _is.ColumnDateTime(
      'cancelledAt',
      this,
    );
  }

  late final RideParticipantUpdateTable updateTable;

  late final _is.ColumnInt rideId;

  late final _is.ColumnInt passengerId;

  late final _is.ColumnString pickupLabel;

  late final _is.ColumnDouble pickupLat;

  late final _is.ColumnDouble pickupLng;

  late final _is.ColumnString dropLabel;

  late final _is.ColumnDouble dropLat;

  late final _is.ColumnDouble dropLng;

  late final _is.ColumnEnum<_inqvpcsk.ParticipantStatus> status;

  late final _is.ColumnBool isBackupReplacement;

  late final _is.ColumnInt replacedFromRideId;

  late final _is.ColumnDouble detourKm;

  late final _is.ColumnDateTime requestedAt;

  late final _is.ColumnDateTime confirmedAt;

  late final _is.ColumnDateTime checkedInAt;

  late final _is.ColumnDateTime completedAt;

  late final _is.ColumnDateTime cancelledAt;

  @override
  List<_is.Column> get columns => [
    id,
    rideId,
    passengerId,
    pickupLabel,
    pickupLat,
    pickupLng,
    dropLabel,
    dropLat,
    dropLng,
    status,
    isBackupReplacement,
    replacedFromRideId,
    detourKm,
    requestedAt,
    confirmedAt,
    checkedInAt,
    completedAt,
    cancelledAt,
  ];
}

class RideParticipantInclude extends _is.IncludeObject {
  RideParticipantInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideParticipant.t;
}

class RideParticipantIncludeList extends _is.IncludeList {
  RideParticipantIncludeList._({
    _is.WhereExpressionBuilder<RideParticipantTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideParticipant.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideParticipant.t;
}

class RideParticipantRepository {
  const RideParticipantRepository._();

  /// Returns a list of [RideParticipant]s matching the given query parameters.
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
  Future<List<RideParticipant>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideParticipantTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideParticipantTable>? orderBy,
    _is.OrderByListBuilder<RideParticipantTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideParticipant>(
      where: where?.call(RideParticipant.t),
      orderBy: orderBy?.call(RideParticipant.t),
      orderByList: orderByList?.call(RideParticipant.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideParticipant]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideParticipant.t`.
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
  _ida.Stream<List<RideParticipant>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideParticipantTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideParticipantTable>? orderBy,
    _is.OrderByListBuilder<RideParticipantTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideParticipant>(
      where: where?.call(RideParticipant.t),
      orderBy: orderBy?.call(RideParticipant.t),
      orderByList: orderByList?.call(RideParticipant.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideParticipant] matching the given query parameters.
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
  Future<RideParticipant?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideParticipantTable>? where,
    int? offset,
    _is.OrderByBuilder<RideParticipantTable>? orderBy,
    _is.OrderByListBuilder<RideParticipantTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideParticipant>(
      where: where?.call(RideParticipant.t),
      orderBy: orderBy?.call(RideParticipant.t),
      orderByList: orderByList?.call(RideParticipant.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideParticipant] by its [id] or null if no such row exists.
  Future<RideParticipant?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideParticipant>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideParticipant]s in the list and returns the inserted rows.
  ///
  /// The returned [RideParticipant]s will have their `id` fields set.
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
  Future<List<RideParticipant>> insert(
    _is.DatabaseSession session,
    List<RideParticipant> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideParticipant>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideParticipant] and returns the inserted row.
  ///
  /// The returned [RideParticipant] will have its `id` field set.
  Future<RideParticipant> insertRow(
    _is.DatabaseSession session,
    RideParticipant row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideParticipant>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideParticipant]s in the list and returns the resulting rows.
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
  /// The returned [RideParticipant]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideParticipant>> upsert(
    _is.DatabaseSession session,
    List<RideParticipant> rows, {
    required _is.ColumnSelections<RideParticipantTable> conflictColumns,
    _is.ColumnSelections<RideParticipantTable>? updateColumns,
    _is.WhereExpressionBuilder<RideParticipantTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideParticipant>(
      rows,
      conflictColumns: conflictColumns(RideParticipant.t),
      updateColumns: updateColumns?.call(RideParticipant.t),
      updateWhere: updateWhere?.call(RideParticipant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideParticipant] and returns the resulting row.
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
  /// The returned [RideParticipant] will have its `id` field set.
  Future<RideParticipant?> upsertRow(
    _is.DatabaseSession session,
    RideParticipant row, {
    required _is.ColumnSelections<RideParticipantTable> conflictColumns,
    _is.ColumnSelections<RideParticipantTable>? updateColumns,
    _is.WhereExpressionBuilder<RideParticipantTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideParticipant>(
      row,
      conflictColumns: conflictColumns(RideParticipant.t),
      updateColumns: updateColumns?.call(RideParticipant.t),
      updateWhere: updateWhere?.call(RideParticipant.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideParticipant]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideParticipant>> update(
    _is.DatabaseSession session,
    List<RideParticipant> rows, {
    _is.ColumnSelections<RideParticipantTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideParticipant>(
      rows,
      columns: columns?.call(RideParticipant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideParticipant]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideParticipant> updateRow(
    _is.DatabaseSession session,
    RideParticipant row, {
    _is.ColumnSelections<RideParticipantTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideParticipant>(
      row,
      columns: columns?.call(RideParticipant.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideParticipant] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideParticipant?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideParticipantUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideParticipant>(
      id,
      columnValues: columnValues(RideParticipant.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideParticipant]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideParticipant>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideParticipantUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RideParticipantTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideParticipantTable>? orderBy,
    _is.OrderByListBuilder<RideParticipantTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideParticipant>(
      columnValues: columnValues(RideParticipant.t.updateTable),
      where: where(RideParticipant.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideParticipant.t),
      orderByList: orderByList?.call(RideParticipant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideParticipant]s in the list and returns the deleted rows.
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
  Future<List<RideParticipant>> delete(
    _is.DatabaseSession session,
    List<RideParticipant> rows, {
    _is.OrderByBuilder<RideParticipantTable>? orderBy,
    _is.OrderByListBuilder<RideParticipantTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideParticipant>(
      rows,
      orderBy: orderBy?.call(RideParticipant.t),
      orderByList: orderByList?.call(RideParticipant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideParticipant].
  Future<RideParticipant> deleteRow(
    _is.DatabaseSession session,
    RideParticipant row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideParticipant>(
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
  Future<List<RideParticipant>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideParticipantTable> where,
    _is.OrderByBuilder<RideParticipantTable>? orderBy,
    _is.OrderByListBuilder<RideParticipantTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideParticipant>(
      where: where(RideParticipant.t),
      orderBy: orderBy?.call(RideParticipant.t),
      orderByList: orderByList?.call(RideParticipant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideParticipantTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideParticipant>(
      where: where?.call(RideParticipant.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideParticipant] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideParticipantTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideParticipant>(
      where: where(RideParticipant.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

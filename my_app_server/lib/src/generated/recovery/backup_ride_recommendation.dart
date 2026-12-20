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
import '../enums/recommendation_status.dart' as _i985piwj;

abstract class BackupRideRecommendation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  BackupRideRecommendation._({
    this.id,
    required this.recoveryRequestId,
    required this.passengerId,
    required this.candidateRideId,
    required this.driverName,
    double? driverTrustScore,
    required this.pickupPoint,
    required this.departureTime,
    required this.estimatedArrivalTime,
    required this.availableSeatsSnapshot,
    required this.routeOverlapPct,
    required this.additionalDetourKm,
    required this.compatibilityScore,
    required this.explanation,
    required this.rank,
    bool? isRescueGroupOption,
    _i985piwj.RecommendationStatus? status,
    required this.expiresAt,
    this.respondedAt,
    DateTime? createdAt,
  }) : driverTrustScore = driverTrustScore ?? 85.0,
       isRescueGroupOption = isRescueGroupOption ?? false,
       status = status ?? _i985piwj.RecommendationStatus.pending,
       createdAt = createdAt ?? DateTime.now();

  factory BackupRideRecommendation({
    int? id,
    required int recoveryRequestId,
    required int passengerId,
    required int candidateRideId,
    required String driverName,
    double? driverTrustScore,
    required String pickupPoint,
    required DateTime departureTime,
    required DateTime estimatedArrivalTime,
    required int availableSeatsSnapshot,
    required double routeOverlapPct,
    required double additionalDetourKm,
    required double compatibilityScore,
    required String explanation,
    required int rank,
    bool? isRescueGroupOption,
    _i985piwj.RecommendationStatus? status,
    required DateTime expiresAt,
    DateTime? respondedAt,
    DateTime? createdAt,
  }) = _BackupRideRecommendationImpl;

  factory BackupRideRecommendation.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return BackupRideRecommendation(
      id: jsonSerialization['id'] as int?,
      recoveryRequestId: jsonSerialization['recoveryRequestId'] as int,
      passengerId: jsonSerialization['passengerId'] as int,
      candidateRideId: jsonSerialization['candidateRideId'] as int,
      driverName: jsonSerialization['driverName'] as String,
      driverTrustScore: (jsonSerialization['driverTrustScore'] as num?)
          ?.toDouble(),
      pickupPoint: jsonSerialization['pickupPoint'] as String,
      departureTime: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureTime'],
      ),
      estimatedArrivalTime: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['estimatedArrivalTime'],
      ),
      availableSeatsSnapshot:
          jsonSerialization['availableSeatsSnapshot'] as int,
      routeOverlapPct: (jsonSerialization['routeOverlapPct'] as num).toDouble(),
      additionalDetourKm: (jsonSerialization['additionalDetourKm'] as num)
          .toDouble(),
      compatibilityScore: (jsonSerialization['compatibilityScore'] as num)
          .toDouble(),
      explanation: jsonSerialization['explanation'] as String,
      rank: jsonSerialization['rank'] as int,
      isRescueGroupOption: jsonSerialization['isRescueGroupOption'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isRescueGroupOption'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _i985piwj.RecommendationStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      respondedAt: jsonSerialization['respondedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['respondedAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = BackupRideRecommendationTable();

  static const db = BackupRideRecommendationRepository._();

  @override
  int? id;

  int recoveryRequestId;

  int passengerId;

  int candidateRideId;

  String driverName;

  double driverTrustScore;

  String pickupPoint;

  DateTime departureTime;

  DateTime estimatedArrivalTime;

  int availableSeatsSnapshot;

  double routeOverlapPct;

  double additionalDetourKm;

  double compatibilityScore;

  String explanation;

  int rank;

  bool isRescueGroupOption;

  _i985piwj.RecommendationStatus status;

  DateTime expiresAt;

  DateTime? respondedAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [BackupRideRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  BackupRideRecommendation copyWith({
    int? id,
    int? recoveryRequestId,
    int? passengerId,
    int? candidateRideId,
    String? driverName,
    double? driverTrustScore,
    String? pickupPoint,
    DateTime? departureTime,
    DateTime? estimatedArrivalTime,
    int? availableSeatsSnapshot,
    double? routeOverlapPct,
    double? additionalDetourKm,
    double? compatibilityScore,
    String? explanation,
    int? rank,
    bool? isRescueGroupOption,
    _i985piwj.RecommendationStatus? status,
    DateTime? expiresAt,
    DateTime? respondedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BackupRideRecommendation',
      if (id != null) 'id': id,
      'recoveryRequestId': recoveryRequestId,
      'passengerId': passengerId,
      'candidateRideId': candidateRideId,
      'driverName': driverName,
      'driverTrustScore': driverTrustScore,
      'pickupPoint': pickupPoint,
      'departureTime': departureTime.toJson(),
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'availableSeatsSnapshot': availableSeatsSnapshot,
      'routeOverlapPct': routeOverlapPct,
      'additionalDetourKm': additionalDetourKm,
      'compatibilityScore': compatibilityScore,
      'explanation': explanation,
      'rank': rank,
      'isRescueGroupOption': isRescueGroupOption,
      'status': status.toJson(),
      'expiresAt': expiresAt.toJson(),
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BackupRideRecommendation',
      if (id != null) 'id': id,
      'recoveryRequestId': recoveryRequestId,
      'passengerId': passengerId,
      'candidateRideId': candidateRideId,
      'driverName': driverName,
      'driverTrustScore': driverTrustScore,
      'pickupPoint': pickupPoint,
      'departureTime': departureTime.toJson(),
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'availableSeatsSnapshot': availableSeatsSnapshot,
      'routeOverlapPct': routeOverlapPct,
      'additionalDetourKm': additionalDetourKm,
      'compatibilityScore': compatibilityScore,
      'explanation': explanation,
      'rank': rank,
      'isRescueGroupOption': isRescueGroupOption,
      'status': status.toJson(),
      'expiresAt': expiresAt.toJson(),
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static BackupRideRecommendationInclude include() {
    return BackupRideRecommendationInclude._();
  }

  static BackupRideRecommendationIncludeList includeList({
    _is.WhereExpressionBuilder<BackupRideRecommendationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BackupRideRecommendationTable>? orderBy,
    _is.OrderByListBuilder<BackupRideRecommendationTable>? orderByList,
    BackupRideRecommendationInclude? include,
  }) {
    return BackupRideRecommendationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BackupRideRecommendation.t),
      orderByList: orderByList?.call(BackupRideRecommendation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BackupRideRecommendationImpl extends BackupRideRecommendation {
  _BackupRideRecommendationImpl({
    int? id,
    required int recoveryRequestId,
    required int passengerId,
    required int candidateRideId,
    required String driverName,
    double? driverTrustScore,
    required String pickupPoint,
    required DateTime departureTime,
    required DateTime estimatedArrivalTime,
    required int availableSeatsSnapshot,
    required double routeOverlapPct,
    required double additionalDetourKm,
    required double compatibilityScore,
    required String explanation,
    required int rank,
    bool? isRescueGroupOption,
    _i985piwj.RecommendationStatus? status,
    required DateTime expiresAt,
    DateTime? respondedAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         recoveryRequestId: recoveryRequestId,
         passengerId: passengerId,
         candidateRideId: candidateRideId,
         driverName: driverName,
         driverTrustScore: driverTrustScore,
         pickupPoint: pickupPoint,
         departureTime: departureTime,
         estimatedArrivalTime: estimatedArrivalTime,
         availableSeatsSnapshot: availableSeatsSnapshot,
         routeOverlapPct: routeOverlapPct,
         additionalDetourKm: additionalDetourKm,
         compatibilityScore: compatibilityScore,
         explanation: explanation,
         rank: rank,
         isRescueGroupOption: isRescueGroupOption,
         status: status,
         expiresAt: expiresAt,
         respondedAt: respondedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [BackupRideRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  BackupRideRecommendation copyWith({
    Object? id = _Undefined,
    int? recoveryRequestId,
    int? passengerId,
    int? candidateRideId,
    String? driverName,
    double? driverTrustScore,
    String? pickupPoint,
    DateTime? departureTime,
    DateTime? estimatedArrivalTime,
    int? availableSeatsSnapshot,
    double? routeOverlapPct,
    double? additionalDetourKm,
    double? compatibilityScore,
    String? explanation,
    int? rank,
    bool? isRescueGroupOption,
    _i985piwj.RecommendationStatus? status,
    DateTime? expiresAt,
    DateTime? respondedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return BackupRideRecommendation(
      id: id is int? ? id : this.id,
      recoveryRequestId: recoveryRequestId ?? this.recoveryRequestId,
      passengerId: passengerId ?? this.passengerId,
      candidateRideId: candidateRideId ?? this.candidateRideId,
      driverName: driverName ?? this.driverName,
      driverTrustScore: driverTrustScore ?? this.driverTrustScore,
      pickupPoint: pickupPoint ?? this.pickupPoint,
      departureTime: departureTime ?? this.departureTime,
      estimatedArrivalTime: estimatedArrivalTime ?? this.estimatedArrivalTime,
      availableSeatsSnapshot:
          availableSeatsSnapshot ?? this.availableSeatsSnapshot,
      routeOverlapPct: routeOverlapPct ?? this.routeOverlapPct,
      additionalDetourKm: additionalDetourKm ?? this.additionalDetourKm,
      compatibilityScore: compatibilityScore ?? this.compatibilityScore,
      explanation: explanation ?? this.explanation,
      rank: rank ?? this.rank,
      isRescueGroupOption: isRescueGroupOption ?? this.isRescueGroupOption,
      status: status ?? this.status,
      expiresAt: expiresAt ?? this.expiresAt,
      respondedAt: respondedAt is _is.UndefinedSentinel
          ? this.respondedAt
          : respondedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class BackupRideRecommendationUpdateTable
    extends _is.UpdateTable<BackupRideRecommendationTable> {
  BackupRideRecommendationUpdateTable(super.table);

  _is.ColumnValue<int, int> recoveryRequestId(int value) => _is.ColumnValue(
    table.recoveryRequestId,
    value,
  );

  _is.ColumnValue<int, int> passengerId(int value) => _is.ColumnValue(
    table.passengerId,
    value,
  );

  _is.ColumnValue<int, int> candidateRideId(int value) => _is.ColumnValue(
    table.candidateRideId,
    value,
  );

  _is.ColumnValue<String, String> driverName(String value) => _is.ColumnValue(
    table.driverName,
    value,
  );

  _is.ColumnValue<double, double> driverTrustScore(double value) =>
      _is.ColumnValue(
        table.driverTrustScore,
        value,
      );

  _is.ColumnValue<String, String> pickupPoint(String value) => _is.ColumnValue(
    table.pickupPoint,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> departureTime(DateTime value) =>
      _is.ColumnValue(
        table.departureTime,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> estimatedArrivalTime(DateTime value) =>
      _is.ColumnValue(
        table.estimatedArrivalTime,
        value,
      );

  _is.ColumnValue<int, int> availableSeatsSnapshot(int value) =>
      _is.ColumnValue(
        table.availableSeatsSnapshot,
        value,
      );

  _is.ColumnValue<double, double> routeOverlapPct(double value) =>
      _is.ColumnValue(
        table.routeOverlapPct,
        value,
      );

  _is.ColumnValue<double, double> additionalDetourKm(double value) =>
      _is.ColumnValue(
        table.additionalDetourKm,
        value,
      );

  _is.ColumnValue<double, double> compatibilityScore(double value) =>
      _is.ColumnValue(
        table.compatibilityScore,
        value,
      );

  _is.ColumnValue<String, String> explanation(String value) => _is.ColumnValue(
    table.explanation,
    value,
  );

  _is.ColumnValue<int, int> rank(int value) => _is.ColumnValue(
    table.rank,
    value,
  );

  _is.ColumnValue<bool, bool> isRescueGroupOption(bool value) =>
      _is.ColumnValue(
        table.isRescueGroupOption,
        value,
      );

  _is.ColumnValue<
    _i985piwj.RecommendationStatus,
    _i985piwj.RecommendationStatus
  >
  status(_i985piwj.RecommendationStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> respondedAt(DateTime? value) =>
      _is.ColumnValue(
        table.respondedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class BackupRideRecommendationTable extends _is.Table<int?> {
  BackupRideRecommendationTable({super.tableRelation})
    : super(tableName: 'backup_ride_recommendation') {
    updateTable = BackupRideRecommendationUpdateTable(this);
    recoveryRequestId = _is.ColumnInt(
      'recoveryRequestId',
      this,
    );
    passengerId = _is.ColumnInt(
      'passengerId',
      this,
    );
    candidateRideId = _is.ColumnInt(
      'candidateRideId',
      this,
    );
    driverName = _is.ColumnString(
      'driverName',
      this,
    );
    driverTrustScore = _is.ColumnDouble(
      'driverTrustScore',
      this,
      hasDefault: true,
    );
    pickupPoint = _is.ColumnString(
      'pickupPoint',
      this,
    );
    departureTime = _is.ColumnDateTime(
      'departureTime',
      this,
    );
    estimatedArrivalTime = _is.ColumnDateTime(
      'estimatedArrivalTime',
      this,
    );
    availableSeatsSnapshot = _is.ColumnInt(
      'availableSeatsSnapshot',
      this,
    );
    routeOverlapPct = _is.ColumnDouble(
      'routeOverlapPct',
      this,
    );
    additionalDetourKm = _is.ColumnDouble(
      'additionalDetourKm',
      this,
    );
    compatibilityScore = _is.ColumnDouble(
      'compatibilityScore',
      this,
    );
    explanation = _is.ColumnString(
      'explanation',
      this,
    );
    rank = _is.ColumnInt(
      'rank',
      this,
    );
    isRescueGroupOption = _is.ColumnBool(
      'isRescueGroupOption',
      this,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    respondedAt = _is.ColumnDateTime(
      'respondedAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final BackupRideRecommendationUpdateTable updateTable;

  late final _is.ColumnInt recoveryRequestId;

  late final _is.ColumnInt passengerId;

  late final _is.ColumnInt candidateRideId;

  late final _is.ColumnString driverName;

  late final _is.ColumnDouble driverTrustScore;

  late final _is.ColumnString pickupPoint;

  late final _is.ColumnDateTime departureTime;

  late final _is.ColumnDateTime estimatedArrivalTime;

  late final _is.ColumnInt availableSeatsSnapshot;

  late final _is.ColumnDouble routeOverlapPct;

  late final _is.ColumnDouble additionalDetourKm;

  late final _is.ColumnDouble compatibilityScore;

  late final _is.ColumnString explanation;

  late final _is.ColumnInt rank;

  late final _is.ColumnBool isRescueGroupOption;

  late final _is.ColumnEnum<_i985piwj.RecommendationStatus> status;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime respondedAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    recoveryRequestId,
    passengerId,
    candidateRideId,
    driverName,
    driverTrustScore,
    pickupPoint,
    departureTime,
    estimatedArrivalTime,
    availableSeatsSnapshot,
    routeOverlapPct,
    additionalDetourKm,
    compatibilityScore,
    explanation,
    rank,
    isRescueGroupOption,
    status,
    expiresAt,
    respondedAt,
    createdAt,
  ];
}

class BackupRideRecommendationInclude extends _is.IncludeObject {
  BackupRideRecommendationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => BackupRideRecommendation.t;
}

class BackupRideRecommendationIncludeList extends _is.IncludeList {
  BackupRideRecommendationIncludeList._({
    _is.WhereExpressionBuilder<BackupRideRecommendationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BackupRideRecommendation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => BackupRideRecommendation.t;
}

class BackupRideRecommendationRepository {
  const BackupRideRecommendationRepository._();

  /// Returns a list of [BackupRideRecommendation]s matching the given query parameters.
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
  Future<List<BackupRideRecommendation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BackupRideRecommendationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BackupRideRecommendationTable>? orderBy,
    _is.OrderByListBuilder<BackupRideRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BackupRideRecommendation>(
      where: where?.call(BackupRideRecommendation.t),
      orderBy: orderBy?.call(BackupRideRecommendation.t),
      orderByList: orderByList?.call(BackupRideRecommendation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [BackupRideRecommendation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `BackupRideRecommendation.t`.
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
  _ida.Stream<List<BackupRideRecommendation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BackupRideRecommendationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BackupRideRecommendationTable>? orderBy,
    _is.OrderByListBuilder<BackupRideRecommendationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<BackupRideRecommendation>(
      where: where?.call(BackupRideRecommendation.t),
      orderBy: orderBy?.call(BackupRideRecommendation.t),
      orderByList: orderByList?.call(BackupRideRecommendation.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [BackupRideRecommendation] matching the given query parameters.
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
  Future<BackupRideRecommendation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BackupRideRecommendationTable>? where,
    int? offset,
    _is.OrderByBuilder<BackupRideRecommendationTable>? orderBy,
    _is.OrderByListBuilder<BackupRideRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BackupRideRecommendation>(
      where: where?.call(BackupRideRecommendation.t),
      orderBy: orderBy?.call(BackupRideRecommendation.t),
      orderByList: orderByList?.call(BackupRideRecommendation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BackupRideRecommendation] by its [id] or null if no such row exists.
  Future<BackupRideRecommendation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BackupRideRecommendation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BackupRideRecommendation]s in the list and returns the inserted rows.
  ///
  /// The returned [BackupRideRecommendation]s will have their `id` fields set.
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
  Future<List<BackupRideRecommendation>> insert(
    _is.DatabaseSession session,
    List<BackupRideRecommendation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<BackupRideRecommendation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [BackupRideRecommendation] and returns the inserted row.
  ///
  /// The returned [BackupRideRecommendation] will have its `id` field set.
  Future<BackupRideRecommendation> insertRow(
    _is.DatabaseSession session,
    BackupRideRecommendation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<BackupRideRecommendation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [BackupRideRecommendation]s in the list and returns the resulting rows.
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
  /// The returned [BackupRideRecommendation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BackupRideRecommendation>> upsert(
    _is.DatabaseSession session,
    List<BackupRideRecommendation> rows, {
    required _is.ColumnSelections<BackupRideRecommendationTable>
    conflictColumns,
    _is.ColumnSelections<BackupRideRecommendationTable>? updateColumns,
    _is.WhereExpressionBuilder<BackupRideRecommendationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<BackupRideRecommendation>(
      rows,
      conflictColumns: conflictColumns(BackupRideRecommendation.t),
      updateColumns: updateColumns?.call(BackupRideRecommendation.t),
      updateWhere: updateWhere?.call(BackupRideRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [BackupRideRecommendation] and returns the resulting row.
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
  /// The returned [BackupRideRecommendation] will have its `id` field set.
  Future<BackupRideRecommendation?> upsertRow(
    _is.DatabaseSession session,
    BackupRideRecommendation row, {
    required _is.ColumnSelections<BackupRideRecommendationTable>
    conflictColumns,
    _is.ColumnSelections<BackupRideRecommendationTable>? updateColumns,
    _is.WhereExpressionBuilder<BackupRideRecommendationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<BackupRideRecommendation>(
      row,
      conflictColumns: conflictColumns(BackupRideRecommendation.t),
      updateColumns: updateColumns?.call(BackupRideRecommendation.t),
      updateWhere: updateWhere?.call(BackupRideRecommendation.t),
      transaction: transaction,
    );
  }

  /// Updates all [BackupRideRecommendation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BackupRideRecommendation>> update(
    _is.DatabaseSession session,
    List<BackupRideRecommendation> rows, {
    _is.ColumnSelections<BackupRideRecommendationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<BackupRideRecommendation>(
      rows,
      columns: columns?.call(BackupRideRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [BackupRideRecommendation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BackupRideRecommendation> updateRow(
    _is.DatabaseSession session,
    BackupRideRecommendation row, {
    _is.ColumnSelections<BackupRideRecommendationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<BackupRideRecommendation>(
      row,
      columns: columns?.call(BackupRideRecommendation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BackupRideRecommendation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BackupRideRecommendation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BackupRideRecommendationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<BackupRideRecommendation>(
      id,
      columnValues: columnValues(BackupRideRecommendation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BackupRideRecommendation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BackupRideRecommendation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BackupRideRecommendationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<BackupRideRecommendationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BackupRideRecommendationTable>? orderBy,
    _is.OrderByListBuilder<BackupRideRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<BackupRideRecommendation>(
      columnValues: columnValues(BackupRideRecommendation.t.updateTable),
      where: where(BackupRideRecommendation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BackupRideRecommendation.t),
      orderByList: orderByList?.call(BackupRideRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [BackupRideRecommendation]s in the list and returns the deleted rows.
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
  Future<List<BackupRideRecommendation>> delete(
    _is.DatabaseSession session,
    List<BackupRideRecommendation> rows, {
    _is.OrderByBuilder<BackupRideRecommendationTable>? orderBy,
    _is.OrderByListBuilder<BackupRideRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<BackupRideRecommendation>(
      rows,
      orderBy: orderBy?.call(BackupRideRecommendation.t),
      orderByList: orderByList?.call(BackupRideRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [BackupRideRecommendation].
  Future<BackupRideRecommendation> deleteRow(
    _is.DatabaseSession session,
    BackupRideRecommendation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BackupRideRecommendation>(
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
  Future<List<BackupRideRecommendation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BackupRideRecommendationTable> where,
    _is.OrderByBuilder<BackupRideRecommendationTable>? orderBy,
    _is.OrderByListBuilder<BackupRideRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<BackupRideRecommendation>(
      where: where(BackupRideRecommendation.t),
      orderBy: orderBy?.call(BackupRideRecommendation.t),
      orderByList: orderByList?.call(BackupRideRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BackupRideRecommendationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<BackupRideRecommendation>(
      where: where?.call(BackupRideRecommendation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BackupRideRecommendation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BackupRideRecommendationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BackupRideRecommendation>(
      where: where(BackupRideRecommendation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

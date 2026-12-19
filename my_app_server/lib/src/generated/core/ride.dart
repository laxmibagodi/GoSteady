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
import '../enums/ride_status.dart' as _i2fcs87v;

abstract class Ride implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Ride._({
    this.id,
    required this.driverId,
    this.vehicleId,
    this.routeId,
    required this.title,
    required this.corridorCode,
    required this.originLabel,
    required this.originLat,
    required this.originLng,
    required this.destinationLabel,
    required this.destinationLat,
    required this.destinationLng,
    required this.distanceKm,
    required this.departureTime,
    required this.estimatedArrivalTime,
    bool? isRecurring,
    this.recurrenceDays,
    required this.totalSeats,
    required this.availableSeats,
    double? maxDetourKm,
    int? currentDelayMinutes,
    this.lastLat,
    this.lastLng,
    this.lastLocationAt,
    _i2fcs87v.RideStatus? status,
    this.cancellationReason,
    bool? isEmergency,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isRecurring = isRecurring ?? false,
       maxDetourKm = maxDetourKm ?? 3.0,
       currentDelayMinutes = currentDelayMinutes ?? 0,
       status = status ?? _i2fcs87v.RideStatus.scheduled,
       isEmergency = isEmergency ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Ride({
    int? id,
    required int driverId,
    int? vehicleId,
    int? routeId,
    required String title,
    required String corridorCode,
    required String originLabel,
    required double originLat,
    required double originLng,
    required String destinationLabel,
    required double destinationLat,
    required double destinationLng,
    required double distanceKm,
    required DateTime departureTime,
    required DateTime estimatedArrivalTime,
    bool? isRecurring,
    String? recurrenceDays,
    required int totalSeats,
    required int availableSeats,
    double? maxDetourKm,
    int? currentDelayMinutes,
    double? lastLat,
    double? lastLng,
    DateTime? lastLocationAt,
    _i2fcs87v.RideStatus? status,
    String? cancellationReason,
    bool? isEmergency,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RideImpl;

  factory Ride.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ride(
      id: jsonSerialization['id'] as int?,
      driverId: jsonSerialization['driverId'] as int,
      vehicleId: jsonSerialization['vehicleId'] as int?,
      routeId: jsonSerialization['routeId'] as int?,
      title: jsonSerialization['title'] as String,
      corridorCode: jsonSerialization['corridorCode'] as String,
      originLabel: jsonSerialization['originLabel'] as String,
      originLat: (jsonSerialization['originLat'] as num).toDouble(),
      originLng: (jsonSerialization['originLng'] as num).toDouble(),
      destinationLabel: jsonSerialization['destinationLabel'] as String,
      destinationLat: (jsonSerialization['destinationLat'] as num).toDouble(),
      destinationLng: (jsonSerialization['destinationLng'] as num).toDouble(),
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      departureTime: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureTime'],
      ),
      estimatedArrivalTime: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['estimatedArrivalTime'],
      ),
      isRecurring: jsonSerialization['isRecurring'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isRecurring']),
      recurrenceDays: jsonSerialization['recurrenceDays'] as String?,
      totalSeats: jsonSerialization['totalSeats'] as int,
      availableSeats: jsonSerialization['availableSeats'] as int,
      maxDetourKm: (jsonSerialization['maxDetourKm'] as num?)?.toDouble(),
      currentDelayMinutes: jsonSerialization['currentDelayMinutes'] as int?,
      lastLat: (jsonSerialization['lastLat'] as num?)?.toDouble(),
      lastLng: (jsonSerialization['lastLng'] as num?)?.toDouble(),
      lastLocationAt: jsonSerialization['lastLocationAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastLocationAt'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _i2fcs87v.RideStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      cancellationReason: jsonSerialization['cancellationReason'] as String?,
      isEmergency: jsonSerialization['isEmergency'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isEmergency']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = RideTable();

  static const db = RideRepository._();

  @override
  int? id;

  int driverId;

  int? vehicleId;

  int? routeId;

  String title;

  String corridorCode;

  String originLabel;

  double originLat;

  double originLng;

  String destinationLabel;

  double destinationLat;

  double destinationLng;

  double distanceKm;

  DateTime departureTime;

  DateTime estimatedArrivalTime;

  bool isRecurring;

  String? recurrenceDays;

  int totalSeats;

  int availableSeats;

  double maxDetourKm;

  int currentDelayMinutes;

  double? lastLat;

  double? lastLng;

  DateTime? lastLocationAt;

  _i2fcs87v.RideStatus status;

  String? cancellationReason;

  bool isEmergency;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Ride copyWith({
    int? id,
    int? driverId,
    int? vehicleId,
    int? routeId,
    String? title,
    String? corridorCode,
    String? originLabel,
    double? originLat,
    double? originLng,
    String? destinationLabel,
    double? destinationLat,
    double? destinationLng,
    double? distanceKm,
    DateTime? departureTime,
    DateTime? estimatedArrivalTime,
    bool? isRecurring,
    String? recurrenceDays,
    int? totalSeats,
    int? availableSeats,
    double? maxDetourKm,
    int? currentDelayMinutes,
    double? lastLat,
    double? lastLng,
    DateTime? lastLocationAt = const _is.$UndefinedDateTime(),
    _i2fcs87v.RideStatus? status,
    String? cancellationReason,
    bool? isEmergency,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ride',
      if (id != null) 'id': id,
      'driverId': driverId,
      if (vehicleId != null) 'vehicleId': vehicleId,
      if (routeId != null) 'routeId': routeId,
      'title': title,
      'corridorCode': corridorCode,
      'originLabel': originLabel,
      'originLat': originLat,
      'originLng': originLng,
      'destinationLabel': destinationLabel,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'distanceKm': distanceKm,
      'departureTime': departureTime.toJson(),
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'isRecurring': isRecurring,
      if (recurrenceDays != null) 'recurrenceDays': recurrenceDays,
      'totalSeats': totalSeats,
      'availableSeats': availableSeats,
      'maxDetourKm': maxDetourKm,
      'currentDelayMinutes': currentDelayMinutes,
      if (lastLat != null) 'lastLat': lastLat,
      if (lastLng != null) 'lastLng': lastLng,
      if (lastLocationAt != null) 'lastLocationAt': lastLocationAt?.toJson(),
      'status': status.toJson(),
      if (cancellationReason != null) 'cancellationReason': cancellationReason,
      'isEmergency': isEmergency,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Ride',
      if (id != null) 'id': id,
      'driverId': driverId,
      if (vehicleId != null) 'vehicleId': vehicleId,
      if (routeId != null) 'routeId': routeId,
      'title': title,
      'corridorCode': corridorCode,
      'originLabel': originLabel,
      'originLat': originLat,
      'originLng': originLng,
      'destinationLabel': destinationLabel,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'distanceKm': distanceKm,
      'departureTime': departureTime.toJson(),
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'isRecurring': isRecurring,
      if (recurrenceDays != null) 'recurrenceDays': recurrenceDays,
      'totalSeats': totalSeats,
      'availableSeats': availableSeats,
      'maxDetourKm': maxDetourKm,
      'currentDelayMinutes': currentDelayMinutes,
      if (lastLat != null) 'lastLat': lastLat,
      if (lastLng != null) 'lastLng': lastLng,
      if (lastLocationAt != null) 'lastLocationAt': lastLocationAt?.toJson(),
      'status': status.toJson(),
      if (cancellationReason != null) 'cancellationReason': cancellationReason,
      'isEmergency': isEmergency,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RideInclude include() {
    return RideInclude._();
  }

  static RideIncludeList includeList({
    _is.WhereExpressionBuilder<RideTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    RideInclude? include,
  }) {
    return RideIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideImpl extends Ride {
  _RideImpl({
    int? id,
    required int driverId,
    int? vehicleId,
    int? routeId,
    required String title,
    required String corridorCode,
    required String originLabel,
    required double originLat,
    required double originLng,
    required String destinationLabel,
    required double destinationLat,
    required double destinationLng,
    required double distanceKm,
    required DateTime departureTime,
    required DateTime estimatedArrivalTime,
    bool? isRecurring,
    String? recurrenceDays,
    required int totalSeats,
    required int availableSeats,
    double? maxDetourKm,
    int? currentDelayMinutes,
    double? lastLat,
    double? lastLng,
    DateTime? lastLocationAt,
    _i2fcs87v.RideStatus? status,
    String? cancellationReason,
    bool? isEmergency,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         driverId: driverId,
         vehicleId: vehicleId,
         routeId: routeId,
         title: title,
         corridorCode: corridorCode,
         originLabel: originLabel,
         originLat: originLat,
         originLng: originLng,
         destinationLabel: destinationLabel,
         destinationLat: destinationLat,
         destinationLng: destinationLng,
         distanceKm: distanceKm,
         departureTime: departureTime,
         estimatedArrivalTime: estimatedArrivalTime,
         isRecurring: isRecurring,
         recurrenceDays: recurrenceDays,
         totalSeats: totalSeats,
         availableSeats: availableSeats,
         maxDetourKm: maxDetourKm,
         currentDelayMinutes: currentDelayMinutes,
         lastLat: lastLat,
         lastLng: lastLng,
         lastLocationAt: lastLocationAt,
         status: status,
         cancellationReason: cancellationReason,
         isEmergency: isEmergency,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Ride copyWith({
    Object? id = _Undefined,
    int? driverId,
    Object? vehicleId = _Undefined,
    Object? routeId = _Undefined,
    String? title,
    String? corridorCode,
    String? originLabel,
    double? originLat,
    double? originLng,
    String? destinationLabel,
    double? destinationLat,
    double? destinationLng,
    double? distanceKm,
    DateTime? departureTime,
    DateTime? estimatedArrivalTime,
    bool? isRecurring,
    Object? recurrenceDays = _Undefined,
    int? totalSeats,
    int? availableSeats,
    double? maxDetourKm,
    int? currentDelayMinutes,
    Object? lastLat = _Undefined,
    Object? lastLng = _Undefined,
    DateTime? lastLocationAt = const _is.$UndefinedDateTime(),
    _i2fcs87v.RideStatus? status,
    Object? cancellationReason = _Undefined,
    bool? isEmergency,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Ride(
      id: id is int? ? id : this.id,
      driverId: driverId ?? this.driverId,
      vehicleId: vehicleId is int? ? vehicleId : this.vehicleId,
      routeId: routeId is int? ? routeId : this.routeId,
      title: title ?? this.title,
      corridorCode: corridorCode ?? this.corridorCode,
      originLabel: originLabel ?? this.originLabel,
      originLat: originLat ?? this.originLat,
      originLng: originLng ?? this.originLng,
      destinationLabel: destinationLabel ?? this.destinationLabel,
      destinationLat: destinationLat ?? this.destinationLat,
      destinationLng: destinationLng ?? this.destinationLng,
      distanceKm: distanceKm ?? this.distanceKm,
      departureTime: departureTime ?? this.departureTime,
      estimatedArrivalTime: estimatedArrivalTime ?? this.estimatedArrivalTime,
      isRecurring: isRecurring ?? this.isRecurring,
      recurrenceDays: recurrenceDays is String?
          ? recurrenceDays
          : this.recurrenceDays,
      totalSeats: totalSeats ?? this.totalSeats,
      availableSeats: availableSeats ?? this.availableSeats,
      maxDetourKm: maxDetourKm ?? this.maxDetourKm,
      currentDelayMinutes: currentDelayMinutes ?? this.currentDelayMinutes,
      lastLat: lastLat is double? ? lastLat : this.lastLat,
      lastLng: lastLng is double? ? lastLng : this.lastLng,
      lastLocationAt: lastLocationAt is _is.UndefinedSentinel
          ? this.lastLocationAt
          : lastLocationAt,
      status: status ?? this.status,
      cancellationReason: cancellationReason is String?
          ? cancellationReason
          : this.cancellationReason,
      isEmergency: isEmergency ?? this.isEmergency,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RideUpdateTable extends _is.UpdateTable<RideTable> {
  RideUpdateTable(super.table);

  _is.ColumnValue<int, int> driverId(int value) => _is.ColumnValue(
    table.driverId,
    value,
  );

  _is.ColumnValue<int, int> vehicleId(int? value) => _is.ColumnValue(
    table.vehicleId,
    value,
  );

  _is.ColumnValue<int, int> routeId(int? value) => _is.ColumnValue(
    table.routeId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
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

  _is.ColumnValue<bool, bool> isRecurring(bool value) => _is.ColumnValue(
    table.isRecurring,
    value,
  );

  _is.ColumnValue<String, String> recurrenceDays(String? value) =>
      _is.ColumnValue(
        table.recurrenceDays,
        value,
      );

  _is.ColumnValue<int, int> totalSeats(int value) => _is.ColumnValue(
    table.totalSeats,
    value,
  );

  _is.ColumnValue<int, int> availableSeats(int value) => _is.ColumnValue(
    table.availableSeats,
    value,
  );

  _is.ColumnValue<double, double> maxDetourKm(double value) => _is.ColumnValue(
    table.maxDetourKm,
    value,
  );

  _is.ColumnValue<int, int> currentDelayMinutes(int value) => _is.ColumnValue(
    table.currentDelayMinutes,
    value,
  );

  _is.ColumnValue<double, double> lastLat(double? value) => _is.ColumnValue(
    table.lastLat,
    value,
  );

  _is.ColumnValue<double, double> lastLng(double? value) => _is.ColumnValue(
    table.lastLng,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> lastLocationAt(DateTime? value) =>
      _is.ColumnValue(
        table.lastLocationAt,
        value,
      );

  _is.ColumnValue<_i2fcs87v.RideStatus, _i2fcs87v.RideStatus> status(
    _i2fcs87v.RideStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> cancellationReason(String? value) =>
      _is.ColumnValue(
        table.cancellationReason,
        value,
      );

  _is.ColumnValue<bool, bool> isEmergency(bool value) => _is.ColumnValue(
    table.isEmergency,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class RideTable extends _is.Table<int?> {
  RideTable({super.tableRelation}) : super(tableName: 'ride') {
    updateTable = RideUpdateTable(this);
    driverId = _is.ColumnInt(
      'driverId',
      this,
    );
    vehicleId = _is.ColumnInt(
      'vehicleId',
      this,
    );
    routeId = _is.ColumnInt(
      'routeId',
      this,
    );
    title = _is.ColumnString(
      'title',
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
    departureTime = _is.ColumnDateTime(
      'departureTime',
      this,
    );
    estimatedArrivalTime = _is.ColumnDateTime(
      'estimatedArrivalTime',
      this,
    );
    isRecurring = _is.ColumnBool(
      'isRecurring',
      this,
      hasDefault: true,
    );
    recurrenceDays = _is.ColumnString(
      'recurrenceDays',
      this,
    );
    totalSeats = _is.ColumnInt(
      'totalSeats',
      this,
    );
    availableSeats = _is.ColumnInt(
      'availableSeats',
      this,
    );
    maxDetourKm = _is.ColumnDouble(
      'maxDetourKm',
      this,
      hasDefault: true,
    );
    currentDelayMinutes = _is.ColumnInt(
      'currentDelayMinutes',
      this,
      hasDefault: true,
    );
    lastLat = _is.ColumnDouble(
      'lastLat',
      this,
    );
    lastLng = _is.ColumnDouble(
      'lastLng',
      this,
    );
    lastLocationAt = _is.ColumnDateTime(
      'lastLocationAt',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    cancellationReason = _is.ColumnString(
      'cancellationReason',
      this,
    );
    isEmergency = _is.ColumnBool(
      'isEmergency',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final RideUpdateTable updateTable;

  late final _is.ColumnInt driverId;

  late final _is.ColumnInt vehicleId;

  late final _is.ColumnInt routeId;

  late final _is.ColumnString title;

  late final _is.ColumnString corridorCode;

  late final _is.ColumnString originLabel;

  late final _is.ColumnDouble originLat;

  late final _is.ColumnDouble originLng;

  late final _is.ColumnString destinationLabel;

  late final _is.ColumnDouble destinationLat;

  late final _is.ColumnDouble destinationLng;

  late final _is.ColumnDouble distanceKm;

  late final _is.ColumnDateTime departureTime;

  late final _is.ColumnDateTime estimatedArrivalTime;

  late final _is.ColumnBool isRecurring;

  late final _is.ColumnString recurrenceDays;

  late final _is.ColumnInt totalSeats;

  late final _is.ColumnInt availableSeats;

  late final _is.ColumnDouble maxDetourKm;

  late final _is.ColumnInt currentDelayMinutes;

  late final _is.ColumnDouble lastLat;

  late final _is.ColumnDouble lastLng;

  late final _is.ColumnDateTime lastLocationAt;

  late final _is.ColumnEnum<_i2fcs87v.RideStatus> status;

  late final _is.ColumnString cancellationReason;

  late final _is.ColumnBool isEmergency;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    driverId,
    vehicleId,
    routeId,
    title,
    corridorCode,
    originLabel,
    originLat,
    originLng,
    destinationLabel,
    destinationLat,
    destinationLng,
    distanceKm,
    departureTime,
    estimatedArrivalTime,
    isRecurring,
    recurrenceDays,
    totalSeats,
    availableSeats,
    maxDetourKm,
    currentDelayMinutes,
    lastLat,
    lastLng,
    lastLocationAt,
    status,
    cancellationReason,
    isEmergency,
    createdAt,
    updatedAt,
  ];
}

class RideInclude extends _is.IncludeObject {
  RideInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Ride.t;
}

class RideIncludeList extends _is.IncludeList {
  RideIncludeList._({
    _is.WhereExpressionBuilder<RideTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Ride.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Ride.t;
}

class RideRepository {
  const RideRepository._();

  /// Returns a list of [Ride]s matching the given query parameters.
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
  Future<List<Ride>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Ride>(
      where: where?.call(Ride.t),
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Ride]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Ride.t`.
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
  _ida.Stream<List<Ride>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Ride>(
      where: where?.call(Ride.t),
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Ride] matching the given query parameters.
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
  Future<Ride?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideTable>? where,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Ride>(
      where: where?.call(Ride.t),
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Ride] by its [id] or null if no such row exists.
  Future<Ride?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Ride>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Ride]s in the list and returns the inserted rows.
  ///
  /// The returned [Ride]s will have their `id` fields set.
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
  Future<List<Ride>> insert(
    _is.DatabaseSession session,
    List<Ride> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Ride>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Ride] and returns the inserted row.
  ///
  /// The returned [Ride] will have its `id` field set.
  Future<Ride> insertRow(
    _is.DatabaseSession session,
    Ride row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Ride>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Ride]s in the list and returns the resulting rows.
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
  /// The returned [Ride]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ride>> upsert(
    _is.DatabaseSession session,
    List<Ride> rows, {
    required _is.ColumnSelections<RideTable> conflictColumns,
    _is.ColumnSelections<RideTable>? updateColumns,
    _is.WhereExpressionBuilder<RideTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Ride>(
      rows,
      conflictColumns: conflictColumns(Ride.t),
      updateColumns: updateColumns?.call(Ride.t),
      updateWhere: updateWhere?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Ride] and returns the resulting row.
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
  /// The returned [Ride] will have its `id` field set.
  Future<Ride?> upsertRow(
    _is.DatabaseSession session,
    Ride row, {
    required _is.ColumnSelections<RideTable> conflictColumns,
    _is.ColumnSelections<RideTable>? updateColumns,
    _is.WhereExpressionBuilder<RideTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Ride>(
      row,
      conflictColumns: conflictColumns(Ride.t),
      updateColumns: updateColumns?.call(Ride.t),
      updateWhere: updateWhere?.call(Ride.t),
      transaction: transaction,
    );
  }

  /// Updates all [Ride]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ride>> update(
    _is.DatabaseSession session,
    List<Ride> rows, {
    _is.ColumnSelections<RideTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Ride>(
      rows,
      columns: columns?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Ride]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Ride> updateRow(
    _is.DatabaseSession session,
    Ride row, {
    _is.ColumnSelections<RideTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Ride>(
      row,
      columns: columns?.call(Ride.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Ride] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Ride?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Ride>(
      id,
      columnValues: columnValues(Ride.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Ride]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ride>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Ride>(
      columnValues: columnValues(Ride.t.updateTable),
      where: where(Ride.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Ride]s in the list and returns the deleted rows.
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
  Future<List<Ride>> delete(
    _is.DatabaseSession session,
    List<Ride> rows, {
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Ride>(
      rows,
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Ride].
  Future<Ride> deleteRow(
    _is.DatabaseSession session,
    Ride row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Ride>(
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
  Future<List<Ride>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideTable> where,
    _is.OrderByBuilder<RideTable>? orderBy,
    _is.OrderByListBuilder<RideTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Ride>(
      where: where(Ride.t),
      orderBy: orderBy?.call(Ride.t),
      orderByList: orderByList?.call(Ride.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Ride>(
      where: where?.call(Ride.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Ride] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Ride>(
      where: where(Ride.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../enums/ride_status.dart' as _i2fcs87v;

abstract class Ride
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      departureTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureTime'],
      ),
      estimatedArrivalTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['estimatedArrivalTime'],
      ),
      isRecurring: jsonSerialization['isRecurring'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isRecurring']),
      recurrenceDays: jsonSerialization['recurrenceDays'] as String?,
      totalSeats: jsonSerialization['totalSeats'] as int,
      availableSeats: jsonSerialization['availableSeats'] as int,
      maxDetourKm: (jsonSerialization['maxDetourKm'] as num?)?.toDouble(),
      currentDelayMinutes: jsonSerialization['currentDelayMinutes'] as int?,
      lastLat: (jsonSerialization['lastLat'] as num?)?.toDouble(),
      lastLng: (jsonSerialization['lastLng'] as num?)?.toDouble(),
      lastLocationAt: jsonSerialization['lastLocationAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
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
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isEmergency']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? lastLocationAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? lastLocationAt = const _isc.$UndefinedDateTime(),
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
      lastLocationAt: lastLocationAt is _isc.UndefinedSentinel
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

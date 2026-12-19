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

abstract class RouteEtaInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RouteEtaInfo._({
    required this.rideId,
    required this.distanceKm,
    required this.estimatedMinutes,
    required this.delayMinutes,
    required this.estimatedArrivalTime,
    required this.isDelayed,
    required this.severity,
    required this.providerName,
    required this.isEstimated,
    required this.message,
  });

  factory RouteEtaInfo({
    required int rideId,
    required double distanceKm,
    required int estimatedMinutes,
    required int delayMinutes,
    required DateTime estimatedArrivalTime,
    required bool isDelayed,
    required String severity,
    required String providerName,
    required bool isEstimated,
    required String message,
  }) = _RouteEtaInfoImpl;

  factory RouteEtaInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return RouteEtaInfo(
      rideId: jsonSerialization['rideId'] as int,
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      delayMinutes: jsonSerialization['delayMinutes'] as int,
      estimatedArrivalTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['estimatedArrivalTime'],
      ),
      isDelayed: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isDelayed'],
      ),
      severity: jsonSerialization['severity'] as String,
      providerName: jsonSerialization['providerName'] as String,
      isEstimated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isEstimated'],
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  int rideId;

  double distanceKm;

  int estimatedMinutes;

  int delayMinutes;

  DateTime estimatedArrivalTime;

  bool isDelayed;

  String severity;

  String providerName;

  bool isEstimated;

  String message;

  /// Returns a shallow copy of this [RouteEtaInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RouteEtaInfo copyWith({
    int? rideId,
    double? distanceKm,
    int? estimatedMinutes,
    int? delayMinutes,
    DateTime? estimatedArrivalTime,
    bool? isDelayed,
    String? severity,
    String? providerName,
    bool? isEstimated,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RouteEtaInfo',
      'rideId': rideId,
      'distanceKm': distanceKm,
      'estimatedMinutes': estimatedMinutes,
      'delayMinutes': delayMinutes,
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'isDelayed': isDelayed,
      'severity': severity,
      'providerName': providerName,
      'isEstimated': isEstimated,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RouteEtaInfo',
      'rideId': rideId,
      'distanceKm': distanceKm,
      'estimatedMinutes': estimatedMinutes,
      'delayMinutes': delayMinutes,
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'isDelayed': isDelayed,
      'severity': severity,
      'providerName': providerName,
      'isEstimated': isEstimated,
      'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RouteEtaInfoImpl extends RouteEtaInfo {
  _RouteEtaInfoImpl({
    required int rideId,
    required double distanceKm,
    required int estimatedMinutes,
    required int delayMinutes,
    required DateTime estimatedArrivalTime,
    required bool isDelayed,
    required String severity,
    required String providerName,
    required bool isEstimated,
    required String message,
  }) : super._(
         rideId: rideId,
         distanceKm: distanceKm,
         estimatedMinutes: estimatedMinutes,
         delayMinutes: delayMinutes,
         estimatedArrivalTime: estimatedArrivalTime,
         isDelayed: isDelayed,
         severity: severity,
         providerName: providerName,
         isEstimated: isEstimated,
         message: message,
       );

  /// Returns a shallow copy of this [RouteEtaInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RouteEtaInfo copyWith({
    int? rideId,
    double? distanceKm,
    int? estimatedMinutes,
    int? delayMinutes,
    DateTime? estimatedArrivalTime,
    bool? isDelayed,
    String? severity,
    String? providerName,
    bool? isEstimated,
    String? message,
  }) {
    return RouteEtaInfo(
      rideId: rideId ?? this.rideId,
      distanceKm: distanceKm ?? this.distanceKm,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      delayMinutes: delayMinutes ?? this.delayMinutes,
      estimatedArrivalTime: estimatedArrivalTime ?? this.estimatedArrivalTime,
      isDelayed: isDelayed ?? this.isDelayed,
      severity: severity ?? this.severity,
      providerName: providerName ?? this.providerName,
      isEstimated: isEstimated ?? this.isEstimated,
      message: message ?? this.message,
    );
  }
}

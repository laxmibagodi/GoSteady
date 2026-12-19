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

abstract class DriverSimulationState
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DriverSimulationState._({
    required this.rideId,
    required this.currentLat,
    required this.currentLng,
    required this.progressPct,
    required this.remainingDistanceKm,
    required this.estimatedMinutes,
    required this.statusLabel,
    required this.isSimulated,
    required this.isArrived,
    required this.disclaimer,
    required this.updatedAt,
  });

  factory DriverSimulationState({
    required int rideId,
    required double currentLat,
    required double currentLng,
    required double progressPct,
    required double remainingDistanceKm,
    required int estimatedMinutes,
    required String statusLabel,
    required bool isSimulated,
    required bool isArrived,
    required String disclaimer,
    required DateTime updatedAt,
  }) = _DriverSimulationStateImpl;

  factory DriverSimulationState.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DriverSimulationState(
      rideId: jsonSerialization['rideId'] as int,
      currentLat: (jsonSerialization['currentLat'] as num).toDouble(),
      currentLng: (jsonSerialization['currentLng'] as num).toDouble(),
      progressPct: (jsonSerialization['progressPct'] as num).toDouble(),
      remainingDistanceKm: (jsonSerialization['remainingDistanceKm'] as num)
          .toDouble(),
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      statusLabel: jsonSerialization['statusLabel'] as String,
      isSimulated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulated'],
      ),
      isArrived: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isArrived'],
      ),
      disclaimer: jsonSerialization['disclaimer'] as String,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  int rideId;

  double currentLat;

  double currentLng;

  double progressPct;

  double remainingDistanceKm;

  int estimatedMinutes;

  String statusLabel;

  bool isSimulated;

  bool isArrived;

  String disclaimer;

  DateTime updatedAt;

  /// Returns a shallow copy of this [DriverSimulationState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DriverSimulationState copyWith({
    int? rideId,
    double? currentLat,
    double? currentLng,
    double? progressPct,
    double? remainingDistanceKm,
    int? estimatedMinutes,
    String? statusLabel,
    bool? isSimulated,
    bool? isArrived,
    String? disclaimer,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DriverSimulationState',
      'rideId': rideId,
      'currentLat': currentLat,
      'currentLng': currentLng,
      'progressPct': progressPct,
      'remainingDistanceKm': remainingDistanceKm,
      'estimatedMinutes': estimatedMinutes,
      'statusLabel': statusLabel,
      'isSimulated': isSimulated,
      'isArrived': isArrived,
      'disclaimer': disclaimer,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DriverSimulationState',
      'rideId': rideId,
      'currentLat': currentLat,
      'currentLng': currentLng,
      'progressPct': progressPct,
      'remainingDistanceKm': remainingDistanceKm,
      'estimatedMinutes': estimatedMinutes,
      'statusLabel': statusLabel,
      'isSimulated': isSimulated,
      'isArrived': isArrived,
      'disclaimer': disclaimer,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DriverSimulationStateImpl extends DriverSimulationState {
  _DriverSimulationStateImpl({
    required int rideId,
    required double currentLat,
    required double currentLng,
    required double progressPct,
    required double remainingDistanceKm,
    required int estimatedMinutes,
    required String statusLabel,
    required bool isSimulated,
    required bool isArrived,
    required String disclaimer,
    required DateTime updatedAt,
  }) : super._(
         rideId: rideId,
         currentLat: currentLat,
         currentLng: currentLng,
         progressPct: progressPct,
         remainingDistanceKm: remainingDistanceKm,
         estimatedMinutes: estimatedMinutes,
         statusLabel: statusLabel,
         isSimulated: isSimulated,
         isArrived: isArrived,
         disclaimer: disclaimer,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DriverSimulationState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DriverSimulationState copyWith({
    int? rideId,
    double? currentLat,
    double? currentLng,
    double? progressPct,
    double? remainingDistanceKm,
    int? estimatedMinutes,
    String? statusLabel,
    bool? isSimulated,
    bool? isArrived,
    String? disclaimer,
    DateTime? updatedAt,
  }) {
    return DriverSimulationState(
      rideId: rideId ?? this.rideId,
      currentLat: currentLat ?? this.currentLat,
      currentLng: currentLng ?? this.currentLng,
      progressPct: progressPct ?? this.progressPct,
      remainingDistanceKm: remainingDistanceKm ?? this.remainingDistanceKm,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      statusLabel: statusLabel ?? this.statusLabel,
      isSimulated: isSimulated ?? this.isSimulated,
      isArrived: isArrived ?? this.isArrived,
      disclaimer: disclaimer ?? this.disclaimer,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

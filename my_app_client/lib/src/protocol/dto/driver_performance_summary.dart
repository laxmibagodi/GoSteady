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
import 'package:my_app_client/src/protocol/protocol.dart' as _i1y7gueo;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class DriverPerformanceSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DriverPerformanceSummary._({
    required this.onTimePct,
    required this.cancellationRatePct,
    required this.avgDelayMinutes,
    required this.completedRides,
    required this.cancelledRides,
    required this.seatUtilizationPct,
    required this.sharedDistanceKm,
    required this.estimatedCo2Kg,
    required this.reliabilityPoints,
    required this.rewardPoints,
    required this.tierBadge,
    required this.weeklyCompleted,
    required this.recommendations,
  });

  factory DriverPerformanceSummary({
    required double onTimePct,
    required double cancellationRatePct,
    required double avgDelayMinutes,
    required int completedRides,
    required int cancelledRides,
    required double seatUtilizationPct,
    required double sharedDistanceKm,
    required double estimatedCo2Kg,
    required int reliabilityPoints,
    required int rewardPoints,
    required String tierBadge,
    required List<int> weeklyCompleted,
    required List<String> recommendations,
  }) = _DriverPerformanceSummaryImpl;

  factory DriverPerformanceSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DriverPerformanceSummary(
      onTimePct: (jsonSerialization['onTimePct'] as num).toDouble(),
      cancellationRatePct: (jsonSerialization['cancellationRatePct'] as num)
          .toDouble(),
      avgDelayMinutes: (jsonSerialization['avgDelayMinutes'] as num).toDouble(),
      completedRides: jsonSerialization['completedRides'] as int,
      cancelledRides: jsonSerialization['cancelledRides'] as int,
      seatUtilizationPct: (jsonSerialization['seatUtilizationPct'] as num)
          .toDouble(),
      sharedDistanceKm: (jsonSerialization['sharedDistanceKm'] as num)
          .toDouble(),
      estimatedCo2Kg: (jsonSerialization['estimatedCo2Kg'] as num).toDouble(),
      reliabilityPoints: jsonSerialization['reliabilityPoints'] as int,
      rewardPoints: jsonSerialization['rewardPoints'] as int,
      tierBadge: jsonSerialization['tierBadge'] as String,
      weeklyCompleted: _i1y7gueo.Protocol().deserialize<List<int>>(
        jsonSerialization['weeklyCompleted'],
      ),
      recommendations: _i1y7gueo.Protocol().deserialize<List<String>>(
        jsonSerialization['recommendations'],
      ),
    );
  }

  double onTimePct;

  double cancellationRatePct;

  double avgDelayMinutes;

  int completedRides;

  int cancelledRides;

  double seatUtilizationPct;

  double sharedDistanceKm;

  double estimatedCo2Kg;

  int reliabilityPoints;

  int rewardPoints;

  String tierBadge;

  List<int> weeklyCompleted;

  List<String> recommendations;

  /// Returns a shallow copy of this [DriverPerformanceSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DriverPerformanceSummary copyWith({
    double? onTimePct,
    double? cancellationRatePct,
    double? avgDelayMinutes,
    int? completedRides,
    int? cancelledRides,
    double? seatUtilizationPct,
    double? sharedDistanceKm,
    double? estimatedCo2Kg,
    int? reliabilityPoints,
    int? rewardPoints,
    String? tierBadge,
    List<int>? weeklyCompleted,
    List<String>? recommendations,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DriverPerformanceSummary',
      'onTimePct': onTimePct,
      'cancellationRatePct': cancellationRatePct,
      'avgDelayMinutes': avgDelayMinutes,
      'completedRides': completedRides,
      'cancelledRides': cancelledRides,
      'seatUtilizationPct': seatUtilizationPct,
      'sharedDistanceKm': sharedDistanceKm,
      'estimatedCo2Kg': estimatedCo2Kg,
      'reliabilityPoints': reliabilityPoints,
      'rewardPoints': rewardPoints,
      'tierBadge': tierBadge,
      'weeklyCompleted': weeklyCompleted.toJson(),
      'recommendations': recommendations.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DriverPerformanceSummary',
      'onTimePct': onTimePct,
      'cancellationRatePct': cancellationRatePct,
      'avgDelayMinutes': avgDelayMinutes,
      'completedRides': completedRides,
      'cancelledRides': cancelledRides,
      'seatUtilizationPct': seatUtilizationPct,
      'sharedDistanceKm': sharedDistanceKm,
      'estimatedCo2Kg': estimatedCo2Kg,
      'reliabilityPoints': reliabilityPoints,
      'rewardPoints': rewardPoints,
      'tierBadge': tierBadge,
      'weeklyCompleted': weeklyCompleted.toJson(),
      'recommendations': recommendations.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DriverPerformanceSummaryImpl extends DriverPerformanceSummary {
  _DriverPerformanceSummaryImpl({
    required double onTimePct,
    required double cancellationRatePct,
    required double avgDelayMinutes,
    required int completedRides,
    required int cancelledRides,
    required double seatUtilizationPct,
    required double sharedDistanceKm,
    required double estimatedCo2Kg,
    required int reliabilityPoints,
    required int rewardPoints,
    required String tierBadge,
    required List<int> weeklyCompleted,
    required List<String> recommendations,
  }) : super._(
         onTimePct: onTimePct,
         cancellationRatePct: cancellationRatePct,
         avgDelayMinutes: avgDelayMinutes,
         completedRides: completedRides,
         cancelledRides: cancelledRides,
         seatUtilizationPct: seatUtilizationPct,
         sharedDistanceKm: sharedDistanceKm,
         estimatedCo2Kg: estimatedCo2Kg,
         reliabilityPoints: reliabilityPoints,
         rewardPoints: rewardPoints,
         tierBadge: tierBadge,
         weeklyCompleted: weeklyCompleted,
         recommendations: recommendations,
       );

  /// Returns a shallow copy of this [DriverPerformanceSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DriverPerformanceSummary copyWith({
    double? onTimePct,
    double? cancellationRatePct,
    double? avgDelayMinutes,
    int? completedRides,
    int? cancelledRides,
    double? seatUtilizationPct,
    double? sharedDistanceKm,
    double? estimatedCo2Kg,
    int? reliabilityPoints,
    int? rewardPoints,
    String? tierBadge,
    List<int>? weeklyCompleted,
    List<String>? recommendations,
  }) {
    return DriverPerformanceSummary(
      onTimePct: onTimePct ?? this.onTimePct,
      cancellationRatePct: cancellationRatePct ?? this.cancellationRatePct,
      avgDelayMinutes: avgDelayMinutes ?? this.avgDelayMinutes,
      completedRides: completedRides ?? this.completedRides,
      cancelledRides: cancelledRides ?? this.cancelledRides,
      seatUtilizationPct: seatUtilizationPct ?? this.seatUtilizationPct,
      sharedDistanceKm: sharedDistanceKm ?? this.sharedDistanceKm,
      estimatedCo2Kg: estimatedCo2Kg ?? this.estimatedCo2Kg,
      reliabilityPoints: reliabilityPoints ?? this.reliabilityPoints,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      tierBadge: tierBadge ?? this.tierBadge,
      weeklyCompleted:
          weeklyCompleted ?? this.weeklyCompleted.map((e0) => e0).toList(),
      recommendations:
          recommendations ?? this.recommendations.map((e0) => e0).toList(),
    );
  }
}

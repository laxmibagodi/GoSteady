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
import '../core/ride.dart' as _iu6rhp55;
import '../core/ride_participant.dart' as _i3mlo3ef;
import '../trust/trust_score_history.dart' as _iuw2hzc2;

abstract class DriverDashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DriverDashboardSummary._({
    required this.activeRides,
    required this.completedRides,
    required this.availableSeats,
    required this.upcomingPassengers,
    required this.trustScore,
    required this.rewardPoints,
    required this.reliabilityPoints,
    required this.tierBadge,
    required this.isOnline,
    required this.onTimePct,
    required this.onTimeRidesCount,
    this.nextRide,
    required this.pendingRequests,
    required this.recentEvents,
    required this.weeklyCompleted,
    required this.weeklyCancelled,
    required this.weeklyBookings,
  });

  factory DriverDashboardSummary({
    required int activeRides,
    required int completedRides,
    required int availableSeats,
    required int upcomingPassengers,
    required double trustScore,
    required int rewardPoints,
    required int reliabilityPoints,
    required String tierBadge,
    required bool isOnline,
    required double onTimePct,
    required int onTimeRidesCount,
    _iu6rhp55.Ride? nextRide,
    required List<_i3mlo3ef.RideParticipant> pendingRequests,
    required List<_iuw2hzc2.TrustScoreHistory> recentEvents,
    required List<int> weeklyCompleted,
    required List<int> weeklyCancelled,
    required List<int> weeklyBookings,
  }) = _DriverDashboardSummaryImpl;

  factory DriverDashboardSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DriverDashboardSummary(
      activeRides: jsonSerialization['activeRides'] as int,
      completedRides: jsonSerialization['completedRides'] as int,
      availableSeats: jsonSerialization['availableSeats'] as int,
      upcomingPassengers: jsonSerialization['upcomingPassengers'] as int,
      trustScore: (jsonSerialization['trustScore'] as num).toDouble(),
      rewardPoints: jsonSerialization['rewardPoints'] as int,
      reliabilityPoints: jsonSerialization['reliabilityPoints'] as int,
      tierBadge: jsonSerialization['tierBadge'] as String,
      isOnline: _isc.BoolJsonExtension.fromJson(jsonSerialization['isOnline']),
      onTimePct: (jsonSerialization['onTimePct'] as num).toDouble(),
      onTimeRidesCount: jsonSerialization['onTimeRidesCount'] as int,
      nextRide: jsonSerialization['nextRide'] == null
          ? null
          : _i1y7gueo.Protocol().deserialize<_iu6rhp55.Ride>(
              jsonSerialization['nextRide'],
            ),
      pendingRequests: _i1y7gueo.Protocol()
          .deserialize<List<_i3mlo3ef.RideParticipant>>(
            jsonSerialization['pendingRequests'],
          ),
      recentEvents: _i1y7gueo.Protocol()
          .deserialize<List<_iuw2hzc2.TrustScoreHistory>>(
            jsonSerialization['recentEvents'],
          ),
      weeklyCompleted: _i1y7gueo.Protocol().deserialize<List<int>>(
        jsonSerialization['weeklyCompleted'],
      ),
      weeklyCancelled: _i1y7gueo.Protocol().deserialize<List<int>>(
        jsonSerialization['weeklyCancelled'],
      ),
      weeklyBookings: _i1y7gueo.Protocol().deserialize<List<int>>(
        jsonSerialization['weeklyBookings'],
      ),
    );
  }

  int activeRides;

  int completedRides;

  int availableSeats;

  int upcomingPassengers;

  double trustScore;

  int rewardPoints;

  int reliabilityPoints;

  String tierBadge;

  bool isOnline;

  double onTimePct;

  int onTimeRidesCount;

  _iu6rhp55.Ride? nextRide;

  List<_i3mlo3ef.RideParticipant> pendingRequests;

  List<_iuw2hzc2.TrustScoreHistory> recentEvents;

  List<int> weeklyCompleted;

  List<int> weeklyCancelled;

  List<int> weeklyBookings;

  /// Returns a shallow copy of this [DriverDashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DriverDashboardSummary copyWith({
    int? activeRides,
    int? completedRides,
    int? availableSeats,
    int? upcomingPassengers,
    double? trustScore,
    int? rewardPoints,
    int? reliabilityPoints,
    String? tierBadge,
    bool? isOnline,
    double? onTimePct,
    int? onTimeRidesCount,
    _iu6rhp55.Ride? nextRide =
        const _UndefinedDriverDashboardSummary$nextRide(),
    List<_i3mlo3ef.RideParticipant>? pendingRequests,
    List<_iuw2hzc2.TrustScoreHistory>? recentEvents,
    List<int>? weeklyCompleted,
    List<int>? weeklyCancelled,
    List<int>? weeklyBookings,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DriverDashboardSummary',
      'activeRides': activeRides,
      'completedRides': completedRides,
      'availableSeats': availableSeats,
      'upcomingPassengers': upcomingPassengers,
      'trustScore': trustScore,
      'rewardPoints': rewardPoints,
      'reliabilityPoints': reliabilityPoints,
      'tierBadge': tierBadge,
      'isOnline': isOnline,
      'onTimePct': onTimePct,
      'onTimeRidesCount': onTimeRidesCount,
      if (nextRide != null) 'nextRide': nextRide?.toJson(),
      'pendingRequests': pendingRequests.toJson(valueToJson: (v) => v.toJson()),
      'recentEvents': recentEvents.toJson(valueToJson: (v) => v.toJson()),
      'weeklyCompleted': weeklyCompleted.toJson(),
      'weeklyCancelled': weeklyCancelled.toJson(),
      'weeklyBookings': weeklyBookings.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DriverDashboardSummary',
      'activeRides': activeRides,
      'completedRides': completedRides,
      'availableSeats': availableSeats,
      'upcomingPassengers': upcomingPassengers,
      'trustScore': trustScore,
      'rewardPoints': rewardPoints,
      'reliabilityPoints': reliabilityPoints,
      'tierBadge': tierBadge,
      'isOnline': isOnline,
      'onTimePct': onTimePct,
      'onTimeRidesCount': onTimeRidesCount,
      if (nextRide != null) 'nextRide': nextRide?.toJsonForProtocol(),
      'pendingRequests': pendingRequests.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentEvents': recentEvents.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'weeklyCompleted': weeklyCompleted.toJson(),
      'weeklyCancelled': weeklyCancelled.toJson(),
      'weeklyBookings': weeklyBookings.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedDriverDashboardSummary$nextRide extends _isc.UndefinedSentinel
    implements _iu6rhp55.Ride {
  const _UndefinedDriverDashboardSummary$nextRide();
}

class _DriverDashboardSummaryImpl extends DriverDashboardSummary {
  _DriverDashboardSummaryImpl({
    required int activeRides,
    required int completedRides,
    required int availableSeats,
    required int upcomingPassengers,
    required double trustScore,
    required int rewardPoints,
    required int reliabilityPoints,
    required String tierBadge,
    required bool isOnline,
    required double onTimePct,
    required int onTimeRidesCount,
    _iu6rhp55.Ride? nextRide,
    required List<_i3mlo3ef.RideParticipant> pendingRequests,
    required List<_iuw2hzc2.TrustScoreHistory> recentEvents,
    required List<int> weeklyCompleted,
    required List<int> weeklyCancelled,
    required List<int> weeklyBookings,
  }) : super._(
         activeRides: activeRides,
         completedRides: completedRides,
         availableSeats: availableSeats,
         upcomingPassengers: upcomingPassengers,
         trustScore: trustScore,
         rewardPoints: rewardPoints,
         reliabilityPoints: reliabilityPoints,
         tierBadge: tierBadge,
         isOnline: isOnline,
         onTimePct: onTimePct,
         onTimeRidesCount: onTimeRidesCount,
         nextRide: nextRide,
         pendingRequests: pendingRequests,
         recentEvents: recentEvents,
         weeklyCompleted: weeklyCompleted,
         weeklyCancelled: weeklyCancelled,
         weeklyBookings: weeklyBookings,
       );

  /// Returns a shallow copy of this [DriverDashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DriverDashboardSummary copyWith({
    int? activeRides,
    int? completedRides,
    int? availableSeats,
    int? upcomingPassengers,
    double? trustScore,
    int? rewardPoints,
    int? reliabilityPoints,
    String? tierBadge,
    bool? isOnline,
    double? onTimePct,
    int? onTimeRidesCount,
    _iu6rhp55.Ride? nextRide =
        const _UndefinedDriverDashboardSummary$nextRide(),
    List<_i3mlo3ef.RideParticipant>? pendingRequests,
    List<_iuw2hzc2.TrustScoreHistory>? recentEvents,
    List<int>? weeklyCompleted,
    List<int>? weeklyCancelled,
    List<int>? weeklyBookings,
  }) {
    return DriverDashboardSummary(
      activeRides: activeRides ?? this.activeRides,
      completedRides: completedRides ?? this.completedRides,
      availableSeats: availableSeats ?? this.availableSeats,
      upcomingPassengers: upcomingPassengers ?? this.upcomingPassengers,
      trustScore: trustScore ?? this.trustScore,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      reliabilityPoints: reliabilityPoints ?? this.reliabilityPoints,
      tierBadge: tierBadge ?? this.tierBadge,
      isOnline: isOnline ?? this.isOnline,
      onTimePct: onTimePct ?? this.onTimePct,
      onTimeRidesCount: onTimeRidesCount ?? this.onTimeRidesCount,
      nextRide: nextRide is _isc.UndefinedSentinel
          ? this.nextRide?.copyWith()
          : nextRide,
      pendingRequests:
          pendingRequests ??
          this.pendingRequests.map((e0) => e0.copyWith()).toList(),
      recentEvents:
          recentEvents ?? this.recentEvents.map((e0) => e0.copyWith()).toList(),
      weeklyCompleted:
          weeklyCompleted ?? this.weeklyCompleted.map((e0) => e0).toList(),
      weeklyCancelled:
          weeklyCancelled ?? this.weeklyCancelled.map((e0) => e0).toList(),
      weeklyBookings:
          weeklyBookings ?? this.weeklyBookings.map((e0) => e0).toList(),
    );
  }
}

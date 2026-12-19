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
import '../dto/sdg_impact_summary.dart' as _iyovvus2;

abstract class AdminAnalyticsSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AdminAnalyticsSnapshot._({
    required this.totalUsers,
    required this.activeRides,
    required this.completedRides,
    required this.cancelledRides,
    required this.recoveryRequests,
    required this.successfulRecoveries,
    required this.failedRecoveries,
    required this.rescueFallbacks,
    required this.avgRecoverySeconds,
    required this.openDisputes,
    required this.resolvedDisputes,
    required this.totalNoShows,
    required this.trustScoreBands,
    required this.sdgImpact,
  });

  factory AdminAnalyticsSnapshot({
    required int totalUsers,
    required int activeRides,
    required int completedRides,
    required int cancelledRides,
    required int recoveryRequests,
    required int successfulRecoveries,
    required int failedRecoveries,
    required int rescueFallbacks,
    required double avgRecoverySeconds,
    required int openDisputes,
    required int resolvedDisputes,
    required int totalNoShows,
    required Map<String, int> trustScoreBands,
    required _iyovvus2.SdgImpactSummary sdgImpact,
  }) = _AdminAnalyticsSnapshotImpl;

  factory AdminAnalyticsSnapshot.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AdminAnalyticsSnapshot(
      totalUsers: jsonSerialization['totalUsers'] as int,
      activeRides: jsonSerialization['activeRides'] as int,
      completedRides: jsonSerialization['completedRides'] as int,
      cancelledRides: jsonSerialization['cancelledRides'] as int,
      recoveryRequests: jsonSerialization['recoveryRequests'] as int,
      successfulRecoveries: jsonSerialization['successfulRecoveries'] as int,
      failedRecoveries: jsonSerialization['failedRecoveries'] as int,
      rescueFallbacks: jsonSerialization['rescueFallbacks'] as int,
      avgRecoverySeconds: (jsonSerialization['avgRecoverySeconds'] as num)
          .toDouble(),
      openDisputes: jsonSerialization['openDisputes'] as int,
      resolvedDisputes: jsonSerialization['resolvedDisputes'] as int,
      totalNoShows: jsonSerialization['totalNoShows'] as int,
      trustScoreBands: _i1y7gueo.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['trustScoreBands'],
      ),
      sdgImpact: _i1y7gueo.Protocol().deserialize<_iyovvus2.SdgImpactSummary>(
        jsonSerialization['sdgImpact'],
      ),
    );
  }

  int totalUsers;

  int activeRides;

  int completedRides;

  int cancelledRides;

  int recoveryRequests;

  int successfulRecoveries;

  int failedRecoveries;

  int rescueFallbacks;

  double avgRecoverySeconds;

  int openDisputes;

  int resolvedDisputes;

  int totalNoShows;

  Map<String, int> trustScoreBands;

  _iyovvus2.SdgImpactSummary sdgImpact;

  /// Returns a shallow copy of this [AdminAnalyticsSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminAnalyticsSnapshot copyWith({
    int? totalUsers,
    int? activeRides,
    int? completedRides,
    int? cancelledRides,
    int? recoveryRequests,
    int? successfulRecoveries,
    int? failedRecoveries,
    int? rescueFallbacks,
    double? avgRecoverySeconds,
    int? openDisputes,
    int? resolvedDisputes,
    int? totalNoShows,
    Map<String, int>? trustScoreBands,
    _iyovvus2.SdgImpactSummary? sdgImpact,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminAnalyticsSnapshot',
      'totalUsers': totalUsers,
      'activeRides': activeRides,
      'completedRides': completedRides,
      'cancelledRides': cancelledRides,
      'recoveryRequests': recoveryRequests,
      'successfulRecoveries': successfulRecoveries,
      'failedRecoveries': failedRecoveries,
      'rescueFallbacks': rescueFallbacks,
      'avgRecoverySeconds': avgRecoverySeconds,
      'openDisputes': openDisputes,
      'resolvedDisputes': resolvedDisputes,
      'totalNoShows': totalNoShows,
      'trustScoreBands': trustScoreBands.toJson(),
      'sdgImpact': sdgImpact.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminAnalyticsSnapshot',
      'totalUsers': totalUsers,
      'activeRides': activeRides,
      'completedRides': completedRides,
      'cancelledRides': cancelledRides,
      'recoveryRequests': recoveryRequests,
      'successfulRecoveries': successfulRecoveries,
      'failedRecoveries': failedRecoveries,
      'rescueFallbacks': rescueFallbacks,
      'avgRecoverySeconds': avgRecoverySeconds,
      'openDisputes': openDisputes,
      'resolvedDisputes': resolvedDisputes,
      'totalNoShows': totalNoShows,
      'trustScoreBands': trustScoreBands.toJson(),
      'sdgImpact': sdgImpact.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AdminAnalyticsSnapshotImpl extends AdminAnalyticsSnapshot {
  _AdminAnalyticsSnapshotImpl({
    required int totalUsers,
    required int activeRides,
    required int completedRides,
    required int cancelledRides,
    required int recoveryRequests,
    required int successfulRecoveries,
    required int failedRecoveries,
    required int rescueFallbacks,
    required double avgRecoverySeconds,
    required int openDisputes,
    required int resolvedDisputes,
    required int totalNoShows,
    required Map<String, int> trustScoreBands,
    required _iyovvus2.SdgImpactSummary sdgImpact,
  }) : super._(
         totalUsers: totalUsers,
         activeRides: activeRides,
         completedRides: completedRides,
         cancelledRides: cancelledRides,
         recoveryRequests: recoveryRequests,
         successfulRecoveries: successfulRecoveries,
         failedRecoveries: failedRecoveries,
         rescueFallbacks: rescueFallbacks,
         avgRecoverySeconds: avgRecoverySeconds,
         openDisputes: openDisputes,
         resolvedDisputes: resolvedDisputes,
         totalNoShows: totalNoShows,
         trustScoreBands: trustScoreBands,
         sdgImpact: sdgImpact,
       );

  /// Returns a shallow copy of this [AdminAnalyticsSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AdminAnalyticsSnapshot copyWith({
    int? totalUsers,
    int? activeRides,
    int? completedRides,
    int? cancelledRides,
    int? recoveryRequests,
    int? successfulRecoveries,
    int? failedRecoveries,
    int? rescueFallbacks,
    double? avgRecoverySeconds,
    int? openDisputes,
    int? resolvedDisputes,
    int? totalNoShows,
    Map<String, int>? trustScoreBands,
    _iyovvus2.SdgImpactSummary? sdgImpact,
  }) {
    return AdminAnalyticsSnapshot(
      totalUsers: totalUsers ?? this.totalUsers,
      activeRides: activeRides ?? this.activeRides,
      completedRides: completedRides ?? this.completedRides,
      cancelledRides: cancelledRides ?? this.cancelledRides,
      recoveryRequests: recoveryRequests ?? this.recoveryRequests,
      successfulRecoveries: successfulRecoveries ?? this.successfulRecoveries,
      failedRecoveries: failedRecoveries ?? this.failedRecoveries,
      rescueFallbacks: rescueFallbacks ?? this.rescueFallbacks,
      avgRecoverySeconds: avgRecoverySeconds ?? this.avgRecoverySeconds,
      openDisputes: openDisputes ?? this.openDisputes,
      resolvedDisputes: resolvedDisputes ?? this.resolvedDisputes,
      totalNoShows: totalNoShows ?? this.totalNoShows,
      trustScoreBands:
          trustScoreBands ??
          this.trustScoreBands.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      sdgImpact: sdgImpact ?? this.sdgImpact.copyWith(),
    );
  }
}

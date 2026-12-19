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
import '../core/user_profile.dart' as _isj1wcqb;
import '../dto/recovery_snapshot.dart' as _ibygwe9g;
import '../enums/risk_level.dart' as _i26m2afg;
import '../recovery/commute_backup_group.dart' as _iho6v4tz;
import '../trust/app_notification.dart' as _ib12qhhx;

abstract class CommuteDashboardSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CommuteDashboardSnapshot._({
    required this.profile,
    required this.upcomingDriverRides,
    required this.upcomingPassengerParticipations,
    this.activeRecovery,
    required this.recentNotifications,
    required this.trustScore,
    required this.riskLevel,
    required this.carbonAvoidedKg,
    this.primaryGroup,
    this.backupGroup,
    required this.unreadNotificationsCount,
  });

  factory CommuteDashboardSnapshot({
    required _isj1wcqb.UserProfile profile,
    required List<_iu6rhp55.Ride> upcomingDriverRides,
    required List<_i3mlo3ef.RideParticipant> upcomingPassengerParticipations,
    _ibygwe9g.RecoverySnapshot? activeRecovery,
    required List<_ib12qhhx.AppNotification> recentNotifications,
    required double trustScore,
    required _i26m2afg.RiskLevel riskLevel,
    required double carbonAvoidedKg,
    _iho6v4tz.CommuteBackupGroup? primaryGroup,
    _iho6v4tz.CommuteBackupGroup? backupGroup,
    required int unreadNotificationsCount,
  }) = _CommuteDashboardSnapshotImpl;

  factory CommuteDashboardSnapshot.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CommuteDashboardSnapshot(
      profile: _i1y7gueo.Protocol().deserialize<_isj1wcqb.UserProfile>(
        jsonSerialization['profile'],
      ),
      upcomingDriverRides: _i1y7gueo.Protocol()
          .deserialize<List<_iu6rhp55.Ride>>(
            jsonSerialization['upcomingDriverRides'],
          ),
      upcomingPassengerParticipations: _i1y7gueo.Protocol()
          .deserialize<List<_i3mlo3ef.RideParticipant>>(
            jsonSerialization['upcomingPassengerParticipations'],
          ),
      activeRecovery: jsonSerialization['activeRecovery'] == null
          ? null
          : _i1y7gueo.Protocol().deserialize<_ibygwe9g.RecoverySnapshot>(
              jsonSerialization['activeRecovery'],
            ),
      recentNotifications: _i1y7gueo.Protocol()
          .deserialize<List<_ib12qhhx.AppNotification>>(
            jsonSerialization['recentNotifications'],
          ),
      trustScore: (jsonSerialization['trustScore'] as num).toDouble(),
      riskLevel: _i26m2afg.RiskLevel.fromJson(
        (jsonSerialization['riskLevel'] as String),
      ),
      carbonAvoidedKg: (jsonSerialization['carbonAvoidedKg'] as num).toDouble(),
      primaryGroup: jsonSerialization['primaryGroup'] == null
          ? null
          : _i1y7gueo.Protocol().deserialize<_iho6v4tz.CommuteBackupGroup>(
              jsonSerialization['primaryGroup'],
            ),
      backupGroup: jsonSerialization['backupGroup'] == null
          ? null
          : _i1y7gueo.Protocol().deserialize<_iho6v4tz.CommuteBackupGroup>(
              jsonSerialization['backupGroup'],
            ),
      unreadNotificationsCount:
          jsonSerialization['unreadNotificationsCount'] as int,
    );
  }

  _isj1wcqb.UserProfile profile;

  List<_iu6rhp55.Ride> upcomingDriverRides;

  List<_i3mlo3ef.RideParticipant> upcomingPassengerParticipations;

  _ibygwe9g.RecoverySnapshot? activeRecovery;

  List<_ib12qhhx.AppNotification> recentNotifications;

  double trustScore;

  _i26m2afg.RiskLevel riskLevel;

  double carbonAvoidedKg;

  _iho6v4tz.CommuteBackupGroup? primaryGroup;

  _iho6v4tz.CommuteBackupGroup? backupGroup;

  int unreadNotificationsCount;

  /// Returns a shallow copy of this [CommuteDashboardSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CommuteDashboardSnapshot copyWith({
    _isj1wcqb.UserProfile? profile,
    List<_iu6rhp55.Ride>? upcomingDriverRides,
    List<_i3mlo3ef.RideParticipant>? upcomingPassengerParticipations,
    _ibygwe9g.RecoverySnapshot? activeRecovery =
        const _UndefinedCommuteDashboardSnapshot$activeRecovery(),
    List<_ib12qhhx.AppNotification>? recentNotifications,
    double? trustScore,
    _i26m2afg.RiskLevel? riskLevel,
    double? carbonAvoidedKg,
    _iho6v4tz.CommuteBackupGroup? primaryGroup =
        const _UndefinedCommuteDashboardSnapshot$primaryGroup(),
    _iho6v4tz.CommuteBackupGroup? backupGroup =
        const _UndefinedCommuteDashboardSnapshot$primaryGroup(),
    int? unreadNotificationsCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommuteDashboardSnapshot',
      'profile': profile.toJson(),
      'upcomingDriverRides': upcomingDriverRides.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'upcomingPassengerParticipations': upcomingPassengerParticipations.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      if (activeRecovery != null) 'activeRecovery': activeRecovery?.toJson(),
      'recentNotifications': recentNotifications.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'trustScore': trustScore,
      'riskLevel': riskLevel.toJson(),
      'carbonAvoidedKg': carbonAvoidedKg,
      if (primaryGroup != null) 'primaryGroup': primaryGroup?.toJson(),
      if (backupGroup != null) 'backupGroup': backupGroup?.toJson(),
      'unreadNotificationsCount': unreadNotificationsCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommuteDashboardSnapshot',
      'profile': profile.toJsonForProtocol(),
      'upcomingDriverRides': upcomingDriverRides.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'upcomingPassengerParticipations': upcomingPassengerParticipations.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      if (activeRecovery != null)
        'activeRecovery': activeRecovery?.toJsonForProtocol(),
      'recentNotifications': recentNotifications.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'trustScore': trustScore,
      'riskLevel': riskLevel.toJson(),
      'carbonAvoidedKg': carbonAvoidedKg,
      if (primaryGroup != null)
        'primaryGroup': primaryGroup?.toJsonForProtocol(),
      if (backupGroup != null) 'backupGroup': backupGroup?.toJsonForProtocol(),
      'unreadNotificationsCount': unreadNotificationsCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedCommuteDashboardSnapshot$activeRecovery
    extends _isc.UndefinedSentinel
    implements _ibygwe9g.RecoverySnapshot {
  const _UndefinedCommuteDashboardSnapshot$activeRecovery();
}

class _UndefinedCommuteDashboardSnapshot$primaryGroup
    extends _isc.UndefinedSentinel
    implements _iho6v4tz.CommuteBackupGroup {
  const _UndefinedCommuteDashboardSnapshot$primaryGroup();
}

class _CommuteDashboardSnapshotImpl extends CommuteDashboardSnapshot {
  _CommuteDashboardSnapshotImpl({
    required _isj1wcqb.UserProfile profile,
    required List<_iu6rhp55.Ride> upcomingDriverRides,
    required List<_i3mlo3ef.RideParticipant> upcomingPassengerParticipations,
    _ibygwe9g.RecoverySnapshot? activeRecovery,
    required List<_ib12qhhx.AppNotification> recentNotifications,
    required double trustScore,
    required _i26m2afg.RiskLevel riskLevel,
    required double carbonAvoidedKg,
    _iho6v4tz.CommuteBackupGroup? primaryGroup,
    _iho6v4tz.CommuteBackupGroup? backupGroup,
    required int unreadNotificationsCount,
  }) : super._(
         profile: profile,
         upcomingDriverRides: upcomingDriverRides,
         upcomingPassengerParticipations: upcomingPassengerParticipations,
         activeRecovery: activeRecovery,
         recentNotifications: recentNotifications,
         trustScore: trustScore,
         riskLevel: riskLevel,
         carbonAvoidedKg: carbonAvoidedKg,
         primaryGroup: primaryGroup,
         backupGroup: backupGroup,
         unreadNotificationsCount: unreadNotificationsCount,
       );

  /// Returns a shallow copy of this [CommuteDashboardSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CommuteDashboardSnapshot copyWith({
    _isj1wcqb.UserProfile? profile,
    List<_iu6rhp55.Ride>? upcomingDriverRides,
    List<_i3mlo3ef.RideParticipant>? upcomingPassengerParticipations,
    _ibygwe9g.RecoverySnapshot? activeRecovery =
        const _UndefinedCommuteDashboardSnapshot$activeRecovery(),
    List<_ib12qhhx.AppNotification>? recentNotifications,
    double? trustScore,
    _i26m2afg.RiskLevel? riskLevel,
    double? carbonAvoidedKg,
    _iho6v4tz.CommuteBackupGroup? primaryGroup =
        const _UndefinedCommuteDashboardSnapshot$primaryGroup(),
    _iho6v4tz.CommuteBackupGroup? backupGroup =
        const _UndefinedCommuteDashboardSnapshot$primaryGroup(),
    int? unreadNotificationsCount,
  }) {
    return CommuteDashboardSnapshot(
      profile: profile ?? this.profile.copyWith(),
      upcomingDriverRides:
          upcomingDriverRides ??
          this.upcomingDriverRides.map((e0) => e0.copyWith()).toList(),
      upcomingPassengerParticipations:
          upcomingPassengerParticipations ??
          this.upcomingPassengerParticipations
              .map((e0) => e0.copyWith())
              .toList(),
      activeRecovery: activeRecovery is _isc.UndefinedSentinel
          ? this.activeRecovery?.copyWith()
          : activeRecovery,
      recentNotifications:
          recentNotifications ??
          this.recentNotifications.map((e0) => e0.copyWith()).toList(),
      trustScore: trustScore ?? this.trustScore,
      riskLevel: riskLevel ?? this.riskLevel,
      carbonAvoidedKg: carbonAvoidedKg ?? this.carbonAvoidedKg,
      primaryGroup: primaryGroup is _isc.UndefinedSentinel
          ? this.primaryGroup?.copyWith()
          : primaryGroup,
      backupGroup: backupGroup is _isc.UndefinedSentinel
          ? this.backupGroup?.copyWith()
          : backupGroup,
      unreadNotificationsCount:
          unreadNotificationsCount ?? this.unreadNotificationsCount,
    );
  }
}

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
import '../recovery/backup_ride_recommendation.dart' as _izw2gfh2;
import '../recovery/commute_backup_group.dart' as _iho6v4tz;
import '../recovery/recovery_request.dart' as _isq0igrl;
import '../recovery/ride_disruption.dart' as _ics7w0p2;

abstract class RecoverySnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecoverySnapshot._({
    required this.request,
    required this.disruption,
    required this.originalRide,
    required this.recommendations,
    this.fallbackGroup,
    required this.affectedParticipants,
  });

  factory RecoverySnapshot({
    required _isq0igrl.RecoveryRequest request,
    required _ics7w0p2.RideDisruption disruption,
    required _iu6rhp55.Ride originalRide,
    required List<_izw2gfh2.BackupRideRecommendation> recommendations,
    _iho6v4tz.CommuteBackupGroup? fallbackGroup,
    required List<_i3mlo3ef.RideParticipant> affectedParticipants,
  }) = _RecoverySnapshotImpl;

  factory RecoverySnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecoverySnapshot(
      request: _i1y7gueo.Protocol().deserialize<_isq0igrl.RecoveryRequest>(
        jsonSerialization['request'],
      ),
      disruption: _i1y7gueo.Protocol().deserialize<_ics7w0p2.RideDisruption>(
        jsonSerialization['disruption'],
      ),
      originalRide: _i1y7gueo.Protocol().deserialize<_iu6rhp55.Ride>(
        jsonSerialization['originalRide'],
      ),
      recommendations: _i1y7gueo.Protocol()
          .deserialize<List<_izw2gfh2.BackupRideRecommendation>>(
            jsonSerialization['recommendations'],
          ),
      fallbackGroup: jsonSerialization['fallbackGroup'] == null
          ? null
          : _i1y7gueo.Protocol().deserialize<_iho6v4tz.CommuteBackupGroup>(
              jsonSerialization['fallbackGroup'],
            ),
      affectedParticipants: _i1y7gueo.Protocol()
          .deserialize<List<_i3mlo3ef.RideParticipant>>(
            jsonSerialization['affectedParticipants'],
          ),
    );
  }

  _isq0igrl.RecoveryRequest request;

  _ics7w0p2.RideDisruption disruption;

  _iu6rhp55.Ride originalRide;

  List<_izw2gfh2.BackupRideRecommendation> recommendations;

  _iho6v4tz.CommuteBackupGroup? fallbackGroup;

  List<_i3mlo3ef.RideParticipant> affectedParticipants;

  /// Returns a shallow copy of this [RecoverySnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecoverySnapshot copyWith({
    _isq0igrl.RecoveryRequest? request,
    _ics7w0p2.RideDisruption? disruption,
    _iu6rhp55.Ride? originalRide,
    List<_izw2gfh2.BackupRideRecommendation>? recommendations,
    _iho6v4tz.CommuteBackupGroup? fallbackGroup =
        const _UndefinedRecoverySnapshot$fallbackGroup(),
    List<_i3mlo3ef.RideParticipant>? affectedParticipants,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecoverySnapshot',
      'request': request.toJson(),
      'disruption': disruption.toJson(),
      'originalRide': originalRide.toJson(),
      'recommendations': recommendations.toJson(valueToJson: (v) => v.toJson()),
      if (fallbackGroup != null) 'fallbackGroup': fallbackGroup?.toJson(),
      'affectedParticipants': affectedParticipants.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecoverySnapshot',
      'request': request.toJsonForProtocol(),
      'disruption': disruption.toJsonForProtocol(),
      'originalRide': originalRide.toJsonForProtocol(),
      'recommendations': recommendations.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      if (fallbackGroup != null)
        'fallbackGroup': fallbackGroup?.toJsonForProtocol(),
      'affectedParticipants': affectedParticipants.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedRecoverySnapshot$fallbackGroup extends _isc.UndefinedSentinel
    implements _iho6v4tz.CommuteBackupGroup {
  const _UndefinedRecoverySnapshot$fallbackGroup();
}

class _RecoverySnapshotImpl extends RecoverySnapshot {
  _RecoverySnapshotImpl({
    required _isq0igrl.RecoveryRequest request,
    required _ics7w0p2.RideDisruption disruption,
    required _iu6rhp55.Ride originalRide,
    required List<_izw2gfh2.BackupRideRecommendation> recommendations,
    _iho6v4tz.CommuteBackupGroup? fallbackGroup,
    required List<_i3mlo3ef.RideParticipant> affectedParticipants,
  }) : super._(
         request: request,
         disruption: disruption,
         originalRide: originalRide,
         recommendations: recommendations,
         fallbackGroup: fallbackGroup,
         affectedParticipants: affectedParticipants,
       );

  /// Returns a shallow copy of this [RecoverySnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecoverySnapshot copyWith({
    _isq0igrl.RecoveryRequest? request,
    _ics7w0p2.RideDisruption? disruption,
    _iu6rhp55.Ride? originalRide,
    List<_izw2gfh2.BackupRideRecommendation>? recommendations,
    _iho6v4tz.CommuteBackupGroup? fallbackGroup =
        const _UndefinedRecoverySnapshot$fallbackGroup(),
    List<_i3mlo3ef.RideParticipant>? affectedParticipants,
  }) {
    return RecoverySnapshot(
      request: request ?? this.request.copyWith(),
      disruption: disruption ?? this.disruption.copyWith(),
      originalRide: originalRide ?? this.originalRide.copyWith(),
      recommendations:
          recommendations ??
          this.recommendations.map((e0) => e0.copyWith()).toList(),
      fallbackGroup: fallbackGroup is _isc.UndefinedSentinel
          ? this.fallbackGroup?.copyWith()
          : fallbackGroup,
      affectedParticipants:
          affectedParticipants ??
          this.affectedParticipants.map((e0) => e0.copyWith()).toList(),
    );
  }
}

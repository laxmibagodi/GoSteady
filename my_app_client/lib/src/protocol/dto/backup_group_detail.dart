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
import '../recovery/commute_backup_group.dart' as _iho6v4tz;
import '../recovery/commute_backup_group_member.dart' as _idevx4et;

abstract class BackupGroupDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BackupGroupDetail._({
    required this.group,
    required this.members,
    required this.memberNames,
    required this.compatibleRides,
  });

  factory BackupGroupDetail({
    required _iho6v4tz.CommuteBackupGroup group,
    required List<_idevx4et.CommuteBackupGroupMember> members,
    required Map<int, String> memberNames,
    required List<_iu6rhp55.Ride> compatibleRides,
  }) = _BackupGroupDetailImpl;

  factory BackupGroupDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return BackupGroupDetail(
      group: _i1y7gueo.Protocol().deserialize<_iho6v4tz.CommuteBackupGroup>(
        jsonSerialization['group'],
      ),
      members: _i1y7gueo.Protocol()
          .deserialize<List<_idevx4et.CommuteBackupGroupMember>>(
            jsonSerialization['members'],
          ),
      memberNames: _i1y7gueo.Protocol().deserialize<Map<int, String>>(
        jsonSerialization['memberNames'],
      ),
      compatibleRides: _i1y7gueo.Protocol().deserialize<List<_iu6rhp55.Ride>>(
        jsonSerialization['compatibleRides'],
      ),
    );
  }

  _iho6v4tz.CommuteBackupGroup group;

  List<_idevx4et.CommuteBackupGroupMember> members;

  Map<int, String> memberNames;

  List<_iu6rhp55.Ride> compatibleRides;

  /// Returns a shallow copy of this [BackupGroupDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BackupGroupDetail copyWith({
    _iho6v4tz.CommuteBackupGroup? group,
    List<_idevx4et.CommuteBackupGroupMember>? members,
    Map<int, String>? memberNames,
    List<_iu6rhp55.Ride>? compatibleRides,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BackupGroupDetail',
      'group': group.toJson(),
      'members': members.toJson(valueToJson: (v) => v.toJson()),
      'memberNames': memberNames.toJson(),
      'compatibleRides': compatibleRides.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BackupGroupDetail',
      'group': group.toJsonForProtocol(),
      'members': members.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'memberNames': memberNames.toJson(),
      'compatibleRides': compatibleRides.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BackupGroupDetailImpl extends BackupGroupDetail {
  _BackupGroupDetailImpl({
    required _iho6v4tz.CommuteBackupGroup group,
    required List<_idevx4et.CommuteBackupGroupMember> members,
    required Map<int, String> memberNames,
    required List<_iu6rhp55.Ride> compatibleRides,
  }) : super._(
         group: group,
         members: members,
         memberNames: memberNames,
         compatibleRides: compatibleRides,
       );

  /// Returns a shallow copy of this [BackupGroupDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BackupGroupDetail copyWith({
    _iho6v4tz.CommuteBackupGroup? group,
    List<_idevx4et.CommuteBackupGroupMember>? members,
    Map<int, String>? memberNames,
    List<_iu6rhp55.Ride>? compatibleRides,
  }) {
    return BackupGroupDetail(
      group: group ?? this.group.copyWith(),
      members: members ?? this.members.map((e0) => e0.copyWith()).toList(),
      memberNames:
          memberNames ??
          this.memberNames.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      compatibleRides:
          compatibleRides ??
          this.compatibleRides.map((e0) => e0.copyWith()).toList(),
    );
  }
}

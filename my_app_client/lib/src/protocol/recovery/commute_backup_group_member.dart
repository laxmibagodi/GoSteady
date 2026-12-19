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

abstract class CommuteBackupGroupMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CommuteBackupGroupMember._({
    this.id,
    required this.groupId,
    required this.userId,
    String? memberRole,
    bool? hasBackupVehicle,
    int? backupSeatCapacity,
    DateTime? joinedAt,
  }) : memberRole = memberRole ?? 'member',
       hasBackupVehicle = hasBackupVehicle ?? false,
       backupSeatCapacity = backupSeatCapacity ?? 0,
       joinedAt = joinedAt ?? DateTime.now();

  factory CommuteBackupGroupMember({
    int? id,
    required int groupId,
    required int userId,
    String? memberRole,
    bool? hasBackupVehicle,
    int? backupSeatCapacity,
    DateTime? joinedAt,
  }) = _CommuteBackupGroupMemberImpl;

  factory CommuteBackupGroupMember.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CommuteBackupGroupMember(
      id: jsonSerialization['id'] as int?,
      groupId: jsonSerialization['groupId'] as int,
      userId: jsonSerialization['userId'] as int,
      memberRole: jsonSerialization['memberRole'] as String?,
      hasBackupVehicle: jsonSerialization['hasBackupVehicle'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['hasBackupVehicle'],
            ),
      backupSeatCapacity: jsonSerialization['backupSeatCapacity'] as int?,
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int groupId;

  int userId;

  String memberRole;

  bool hasBackupVehicle;

  int backupSeatCapacity;

  DateTime joinedAt;

  /// Returns a shallow copy of this [CommuteBackupGroupMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CommuteBackupGroupMember copyWith({
    int? id,
    int? groupId,
    int? userId,
    String? memberRole,
    bool? hasBackupVehicle,
    int? backupSeatCapacity,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommuteBackupGroupMember',
      if (id != null) 'id': id,
      'groupId': groupId,
      'userId': userId,
      'memberRole': memberRole,
      'hasBackupVehicle': hasBackupVehicle,
      'backupSeatCapacity': backupSeatCapacity,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommuteBackupGroupMember',
      if (id != null) 'id': id,
      'groupId': groupId,
      'userId': userId,
      'memberRole': memberRole,
      'hasBackupVehicle': hasBackupVehicle,
      'backupSeatCapacity': backupSeatCapacity,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommuteBackupGroupMemberImpl extends CommuteBackupGroupMember {
  _CommuteBackupGroupMemberImpl({
    int? id,
    required int groupId,
    required int userId,
    String? memberRole,
    bool? hasBackupVehicle,
    int? backupSeatCapacity,
    DateTime? joinedAt,
  }) : super._(
         id: id,
         groupId: groupId,
         userId: userId,
         memberRole: memberRole,
         hasBackupVehicle: hasBackupVehicle,
         backupSeatCapacity: backupSeatCapacity,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [CommuteBackupGroupMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CommuteBackupGroupMember copyWith({
    Object? id = _Undefined,
    int? groupId,
    int? userId,
    String? memberRole,
    bool? hasBackupVehicle,
    int? backupSeatCapacity,
    DateTime? joinedAt,
  }) {
    return CommuteBackupGroupMember(
      id: id is int? ? id : this.id,
      groupId: groupId ?? this.groupId,
      userId: userId ?? this.userId,
      memberRole: memberRole ?? this.memberRole,
      hasBackupVehicle: hasBackupVehicle ?? this.hasBackupVehicle,
      backupSeatCapacity: backupSeatCapacity ?? this.backupSeatCapacity,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}

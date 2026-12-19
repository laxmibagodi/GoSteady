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

abstract class DisputeAuditEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DisputeAuditEvent._({
    this.id,
    required this.disputeId,
    required this.actorUserId,
    required this.action,
    required this.detail,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory DisputeAuditEvent({
    int? id,
    required int disputeId,
    required int actorUserId,
    required String action,
    required String detail,
    DateTime? createdAt,
  }) = _DisputeAuditEventImpl;

  factory DisputeAuditEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return DisputeAuditEvent(
      id: jsonSerialization['id'] as int?,
      disputeId: jsonSerialization['disputeId'] as int,
      actorUserId: jsonSerialization['actorUserId'] as int,
      action: jsonSerialization['action'] as String,
      detail: jsonSerialization['detail'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int disputeId;

  int actorUserId;

  String action;

  String detail;

  DateTime createdAt;

  /// Returns a shallow copy of this [DisputeAuditEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DisputeAuditEvent copyWith({
    int? id,
    int? disputeId,
    int? actorUserId,
    String? action,
    String? detail,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DisputeAuditEvent',
      if (id != null) 'id': id,
      'disputeId': disputeId,
      'actorUserId': actorUserId,
      'action': action,
      'detail': detail,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DisputeAuditEvent',
      if (id != null) 'id': id,
      'disputeId': disputeId,
      'actorUserId': actorUserId,
      'action': action,
      'detail': detail,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DisputeAuditEventImpl extends DisputeAuditEvent {
  _DisputeAuditEventImpl({
    int? id,
    required int disputeId,
    required int actorUserId,
    required String action,
    required String detail,
    DateTime? createdAt,
  }) : super._(
         id: id,
         disputeId: disputeId,
         actorUserId: actorUserId,
         action: action,
         detail: detail,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DisputeAuditEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DisputeAuditEvent copyWith({
    Object? id = _Undefined,
    int? disputeId,
    int? actorUserId,
    String? action,
    String? detail,
    DateTime? createdAt,
  }) {
    return DisputeAuditEvent(
      id: id is int? ? id : this.id,
      disputeId: disputeId ?? this.disputeId,
      actorUserId: actorUserId ?? this.actorUserId,
      action: action ?? this.action,
      detail: detail ?? this.detail,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

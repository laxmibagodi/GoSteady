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

abstract class RideEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideEvent._({
    this.id,
    required this.rideId,
    this.actorUserId,
    required this.eventType,
    required this.summary,
    this.metadataJson,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory RideEvent({
    int? id,
    required int rideId,
    int? actorUserId,
    required String eventType,
    required String summary,
    String? metadataJson,
    DateTime? createdAt,
  }) = _RideEventImpl;

  factory RideEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideEvent(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      actorUserId: jsonSerialization['actorUserId'] as int?,
      eventType: jsonSerialization['eventType'] as String,
      summary: jsonSerialization['summary'] as String,
      metadataJson: jsonSerialization['metadataJson'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rideId;

  int? actorUserId;

  String eventType;

  String summary;

  String? metadataJson;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideEvent copyWith({
    int? id,
    int? rideId,
    int? actorUserId,
    String? eventType,
    String? summary,
    String? metadataJson,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideEvent',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (actorUserId != null) 'actorUserId': actorUserId,
      'eventType': eventType,
      'summary': summary,
      if (metadataJson != null) 'metadataJson': metadataJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideEvent',
      if (id != null) 'id': id,
      'rideId': rideId,
      if (actorUserId != null) 'actorUserId': actorUserId,
      'eventType': eventType,
      'summary': summary,
      if (metadataJson != null) 'metadataJson': metadataJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideEventImpl extends RideEvent {
  _RideEventImpl({
    int? id,
    required int rideId,
    int? actorUserId,
    required String eventType,
    required String summary,
    String? metadataJson,
    DateTime? createdAt,
  }) : super._(
         id: id,
         rideId: rideId,
         actorUserId: actorUserId,
         eventType: eventType,
         summary: summary,
         metadataJson: metadataJson,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideEvent copyWith({
    Object? id = _Undefined,
    int? rideId,
    Object? actorUserId = _Undefined,
    String? eventType,
    String? summary,
    Object? metadataJson = _Undefined,
    DateTime? createdAt,
  }) {
    return RideEvent(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      actorUserId: actorUserId is int? ? actorUserId : this.actorUserId,
      eventType: eventType ?? this.eventType,
      summary: summary ?? this.summary,
      metadataJson: metadataJson is String? ? metadataJson : this.metadataJson,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

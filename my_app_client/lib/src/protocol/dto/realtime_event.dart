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

abstract class RealtimeEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RealtimeEvent._({
    required this.eventType,
    this.rideId,
    this.recoveryRequestId,
    this.targetUserId,
    required this.title,
    required this.message,
    this.payloadJson,
    required this.timestamp,
  });

  factory RealtimeEvent({
    required String eventType,
    int? rideId,
    int? recoveryRequestId,
    int? targetUserId,
    required String title,
    required String message,
    String? payloadJson,
    required DateTime timestamp,
  }) = _RealtimeEventImpl;

  factory RealtimeEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return RealtimeEvent(
      eventType: jsonSerialization['eventType'] as String,
      rideId: jsonSerialization['rideId'] as int?,
      recoveryRequestId: jsonSerialization['recoveryRequestId'] as int?,
      targetUserId: jsonSerialization['targetUserId'] as int?,
      title: jsonSerialization['title'] as String,
      message: jsonSerialization['message'] as String,
      payloadJson: jsonSerialization['payloadJson'] as String?,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  String eventType;

  int? rideId;

  int? recoveryRequestId;

  int? targetUserId;

  String title;

  String message;

  String? payloadJson;

  DateTime timestamp;

  /// Returns a shallow copy of this [RealtimeEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RealtimeEvent copyWith({
    String? eventType,
    int? rideId,
    int? recoveryRequestId,
    int? targetUserId,
    String? title,
    String? message,
    String? payloadJson,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RealtimeEvent',
      'eventType': eventType,
      if (rideId != null) 'rideId': rideId,
      if (recoveryRequestId != null) 'recoveryRequestId': recoveryRequestId,
      if (targetUserId != null) 'targetUserId': targetUserId,
      'title': title,
      'message': message,
      if (payloadJson != null) 'payloadJson': payloadJson,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RealtimeEvent',
      'eventType': eventType,
      if (rideId != null) 'rideId': rideId,
      if (recoveryRequestId != null) 'recoveryRequestId': recoveryRequestId,
      if (targetUserId != null) 'targetUserId': targetUserId,
      'title': title,
      'message': message,
      if (payloadJson != null) 'payloadJson': payloadJson,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RealtimeEventImpl extends RealtimeEvent {
  _RealtimeEventImpl({
    required String eventType,
    int? rideId,
    int? recoveryRequestId,
    int? targetUserId,
    required String title,
    required String message,
    String? payloadJson,
    required DateTime timestamp,
  }) : super._(
         eventType: eventType,
         rideId: rideId,
         recoveryRequestId: recoveryRequestId,
         targetUserId: targetUserId,
         title: title,
         message: message,
         payloadJson: payloadJson,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [RealtimeEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RealtimeEvent copyWith({
    String? eventType,
    Object? rideId = _Undefined,
    Object? recoveryRequestId = _Undefined,
    Object? targetUserId = _Undefined,
    String? title,
    String? message,
    Object? payloadJson = _Undefined,
    DateTime? timestamp,
  }) {
    return RealtimeEvent(
      eventType: eventType ?? this.eventType,
      rideId: rideId is int? ? rideId : this.rideId,
      recoveryRequestId: recoveryRequestId is int?
          ? recoveryRequestId
          : this.recoveryRequestId,
      targetUserId: targetUserId is int? ? targetUserId : this.targetUserId,
      title: title ?? this.title,
      message: message ?? this.message,
      payloadJson: payloadJson is String? ? payloadJson : this.payloadJson,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}

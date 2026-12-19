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

abstract class ReliabilityEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReliabilityEvent._({
    this.id,
    required this.userId,
    this.rideId,
    required this.eventType,
    required this.impactWeight,
    bool? verified,
    bool? excludedAsEmergency,
    required this.note,
    DateTime? occurredAt,
  }) : verified = verified ?? true,
       excludedAsEmergency = excludedAsEmergency ?? false,
       occurredAt = occurredAt ?? DateTime.now();

  factory ReliabilityEvent({
    int? id,
    required int userId,
    int? rideId,
    required String eventType,
    required double impactWeight,
    bool? verified,
    bool? excludedAsEmergency,
    required String note,
    DateTime? occurredAt,
  }) = _ReliabilityEventImpl;

  factory ReliabilityEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReliabilityEvent(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      rideId: jsonSerialization['rideId'] as int?,
      eventType: jsonSerialization['eventType'] as String,
      impactWeight: (jsonSerialization['impactWeight'] as num).toDouble(),
      verified: jsonSerialization['verified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['verified']),
      excludedAsEmergency: jsonSerialization['excludedAsEmergency'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['excludedAsEmergency'],
            ),
      note: jsonSerialization['note'] as String,
      occurredAt: jsonSerialization['occurredAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['occurredAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  int? rideId;

  String eventType;

  double impactWeight;

  bool verified;

  bool excludedAsEmergency;

  String note;

  DateTime occurredAt;

  /// Returns a shallow copy of this [ReliabilityEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReliabilityEvent copyWith({
    int? id,
    int? userId,
    int? rideId,
    String? eventType,
    double? impactWeight,
    bool? verified,
    bool? excludedAsEmergency,
    String? note,
    DateTime? occurredAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReliabilityEvent',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      'eventType': eventType,
      'impactWeight': impactWeight,
      'verified': verified,
      'excludedAsEmergency': excludedAsEmergency,
      'note': note,
      'occurredAt': occurredAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReliabilityEvent',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      'eventType': eventType,
      'impactWeight': impactWeight,
      'verified': verified,
      'excludedAsEmergency': excludedAsEmergency,
      'note': note,
      'occurredAt': occurredAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReliabilityEventImpl extends ReliabilityEvent {
  _ReliabilityEventImpl({
    int? id,
    required int userId,
    int? rideId,
    required String eventType,
    required double impactWeight,
    bool? verified,
    bool? excludedAsEmergency,
    required String note,
    DateTime? occurredAt,
  }) : super._(
         id: id,
         userId: userId,
         rideId: rideId,
         eventType: eventType,
         impactWeight: impactWeight,
         verified: verified,
         excludedAsEmergency: excludedAsEmergency,
         note: note,
         occurredAt: occurredAt,
       );

  /// Returns a shallow copy of this [ReliabilityEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReliabilityEvent copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? rideId = _Undefined,
    String? eventType,
    double? impactWeight,
    bool? verified,
    bool? excludedAsEmergency,
    String? note,
    DateTime? occurredAt,
  }) {
    return ReliabilityEvent(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      rideId: rideId is int? ? rideId : this.rideId,
      eventType: eventType ?? this.eventType,
      impactWeight: impactWeight ?? this.impactWeight,
      verified: verified ?? this.verified,
      excludedAsEmergency: excludedAsEmergency ?? this.excludedAsEmergency,
      note: note ?? this.note,
      occurredAt: occurredAt ?? this.occurredAt,
    );
  }
}

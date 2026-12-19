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
import '../enums/recovery_status.dart' as _ig3oek5u;

abstract class RecoveryRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecoveryRequest._({
    this.id,
    required this.disruptionId,
    required this.originalRideId,
    _ig3oek5u.RecoveryStatus? status,
    required this.affectedPassengers,
    int? recoveredPassengers,
    bool? rescueFallbackUsed,
    this.fallbackGroupId,
    DateTime? startedAt,
    this.completedAt,
    this.avgRecoverySeconds,
    required this.summaryMessage,
  }) : status = status ?? _ig3oek5u.RecoveryStatus.pending,
       recoveredPassengers = recoveredPassengers ?? 0,
       rescueFallbackUsed = rescueFallbackUsed ?? false,
       startedAt = startedAt ?? DateTime.now();

  factory RecoveryRequest({
    int? id,
    required int disruptionId,
    required int originalRideId,
    _ig3oek5u.RecoveryStatus? status,
    required int affectedPassengers,
    int? recoveredPassengers,
    bool? rescueFallbackUsed,
    int? fallbackGroupId,
    DateTime? startedAt,
    DateTime? completedAt,
    double? avgRecoverySeconds,
    required String summaryMessage,
  }) = _RecoveryRequestImpl;

  factory RecoveryRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecoveryRequest(
      id: jsonSerialization['id'] as int?,
      disruptionId: jsonSerialization['disruptionId'] as int,
      originalRideId: jsonSerialization['originalRideId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _ig3oek5u.RecoveryStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      affectedPassengers: jsonSerialization['affectedPassengers'] as int,
      recoveredPassengers: jsonSerialization['recoveredPassengers'] as int?,
      rescueFallbackUsed: jsonSerialization['rescueFallbackUsed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['rescueFallbackUsed'],
            ),
      fallbackGroupId: jsonSerialization['fallbackGroupId'] as int?,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      avgRecoverySeconds: (jsonSerialization['avgRecoverySeconds'] as num?)
          ?.toDouble(),
      summaryMessage: jsonSerialization['summaryMessage'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int disruptionId;

  int originalRideId;

  _ig3oek5u.RecoveryStatus status;

  int affectedPassengers;

  int recoveredPassengers;

  bool rescueFallbackUsed;

  int? fallbackGroupId;

  DateTime startedAt;

  DateTime? completedAt;

  double? avgRecoverySeconds;

  String summaryMessage;

  /// Returns a shallow copy of this [RecoveryRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecoveryRequest copyWith({
    int? id,
    int? disruptionId,
    int? originalRideId,
    _ig3oek5u.RecoveryStatus? status,
    int? affectedPassengers,
    int? recoveredPassengers,
    bool? rescueFallbackUsed,
    int? fallbackGroupId,
    DateTime? startedAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    double? avgRecoverySeconds,
    String? summaryMessage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecoveryRequest',
      if (id != null) 'id': id,
      'disruptionId': disruptionId,
      'originalRideId': originalRideId,
      'status': status.toJson(),
      'affectedPassengers': affectedPassengers,
      'recoveredPassengers': recoveredPassengers,
      'rescueFallbackUsed': rescueFallbackUsed,
      if (fallbackGroupId != null) 'fallbackGroupId': fallbackGroupId,
      'startedAt': startedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      if (avgRecoverySeconds != null) 'avgRecoverySeconds': avgRecoverySeconds,
      'summaryMessage': summaryMessage,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecoveryRequest',
      if (id != null) 'id': id,
      'disruptionId': disruptionId,
      'originalRideId': originalRideId,
      'status': status.toJson(),
      'affectedPassengers': affectedPassengers,
      'recoveredPassengers': recoveredPassengers,
      'rescueFallbackUsed': rescueFallbackUsed,
      if (fallbackGroupId != null) 'fallbackGroupId': fallbackGroupId,
      'startedAt': startedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      if (avgRecoverySeconds != null) 'avgRecoverySeconds': avgRecoverySeconds,
      'summaryMessage': summaryMessage,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecoveryRequestImpl extends RecoveryRequest {
  _RecoveryRequestImpl({
    int? id,
    required int disruptionId,
    required int originalRideId,
    _ig3oek5u.RecoveryStatus? status,
    required int affectedPassengers,
    int? recoveredPassengers,
    bool? rescueFallbackUsed,
    int? fallbackGroupId,
    DateTime? startedAt,
    DateTime? completedAt,
    double? avgRecoverySeconds,
    required String summaryMessage,
  }) : super._(
         id: id,
         disruptionId: disruptionId,
         originalRideId: originalRideId,
         status: status,
         affectedPassengers: affectedPassengers,
         recoveredPassengers: recoveredPassengers,
         rescueFallbackUsed: rescueFallbackUsed,
         fallbackGroupId: fallbackGroupId,
         startedAt: startedAt,
         completedAt: completedAt,
         avgRecoverySeconds: avgRecoverySeconds,
         summaryMessage: summaryMessage,
       );

  /// Returns a shallow copy of this [RecoveryRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecoveryRequest copyWith({
    Object? id = _Undefined,
    int? disruptionId,
    int? originalRideId,
    _ig3oek5u.RecoveryStatus? status,
    int? affectedPassengers,
    int? recoveredPassengers,
    bool? rescueFallbackUsed,
    Object? fallbackGroupId = _Undefined,
    DateTime? startedAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    Object? avgRecoverySeconds = _Undefined,
    String? summaryMessage,
  }) {
    return RecoveryRequest(
      id: id is int? ? id : this.id,
      disruptionId: disruptionId ?? this.disruptionId,
      originalRideId: originalRideId ?? this.originalRideId,
      status: status ?? this.status,
      affectedPassengers: affectedPassengers ?? this.affectedPassengers,
      recoveredPassengers: recoveredPassengers ?? this.recoveredPassengers,
      rescueFallbackUsed: rescueFallbackUsed ?? this.rescueFallbackUsed,
      fallbackGroupId: fallbackGroupId is int?
          ? fallbackGroupId
          : this.fallbackGroupId,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      avgRecoverySeconds: avgRecoverySeconds is double?
          ? avgRecoverySeconds
          : this.avgRecoverySeconds,
      summaryMessage: summaryMessage ?? this.summaryMessage,
    );
  }
}

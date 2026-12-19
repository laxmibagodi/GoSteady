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

abstract class TrustScoreHistory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TrustScoreHistory._({
    this.id,
    required this.userId,
    this.rideId,
    this.disputeId,
    required this.previousScore,
    required this.newScore,
    required this.delta,
    required this.eventType,
    required this.reason,
    bool? isVerifiedSource,
    DateTime? createdAt,
  }) : isVerifiedSource = isVerifiedSource ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory TrustScoreHistory({
    int? id,
    required int userId,
    int? rideId,
    int? disputeId,
    required double previousScore,
    required double newScore,
    required double delta,
    required String eventType,
    required String reason,
    bool? isVerifiedSource,
    DateTime? createdAt,
  }) = _TrustScoreHistoryImpl;

  factory TrustScoreHistory.fromJson(Map<String, dynamic> jsonSerialization) {
    return TrustScoreHistory(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      rideId: jsonSerialization['rideId'] as int?,
      disputeId: jsonSerialization['disputeId'] as int?,
      previousScore: (jsonSerialization['previousScore'] as num).toDouble(),
      newScore: (jsonSerialization['newScore'] as num).toDouble(),
      delta: (jsonSerialization['delta'] as num).toDouble(),
      eventType: jsonSerialization['eventType'] as String,
      reason: jsonSerialization['reason'] as String,
      isVerifiedSource: jsonSerialization['isVerifiedSource'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isVerifiedSource'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  int? rideId;

  int? disputeId;

  double previousScore;

  double newScore;

  double delta;

  String eventType;

  String reason;

  bool isVerifiedSource;

  DateTime createdAt;

  /// Returns a shallow copy of this [TrustScoreHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TrustScoreHistory copyWith({
    int? id,
    int? userId,
    int? rideId,
    int? disputeId,
    double? previousScore,
    double? newScore,
    double? delta,
    String? eventType,
    String? reason,
    bool? isVerifiedSource,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TrustScoreHistory',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      if (disputeId != null) 'disputeId': disputeId,
      'previousScore': previousScore,
      'newScore': newScore,
      'delta': delta,
      'eventType': eventType,
      'reason': reason,
      'isVerifiedSource': isVerifiedSource,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TrustScoreHistory',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      if (disputeId != null) 'disputeId': disputeId,
      'previousScore': previousScore,
      'newScore': newScore,
      'delta': delta,
      'eventType': eventType,
      'reason': reason,
      'isVerifiedSource': isVerifiedSource,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TrustScoreHistoryImpl extends TrustScoreHistory {
  _TrustScoreHistoryImpl({
    int? id,
    required int userId,
    int? rideId,
    int? disputeId,
    required double previousScore,
    required double newScore,
    required double delta,
    required String eventType,
    required String reason,
    bool? isVerifiedSource,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         rideId: rideId,
         disputeId: disputeId,
         previousScore: previousScore,
         newScore: newScore,
         delta: delta,
         eventType: eventType,
         reason: reason,
         isVerifiedSource: isVerifiedSource,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TrustScoreHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TrustScoreHistory copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? rideId = _Undefined,
    Object? disputeId = _Undefined,
    double? previousScore,
    double? newScore,
    double? delta,
    String? eventType,
    String? reason,
    bool? isVerifiedSource,
    DateTime? createdAt,
  }) {
    return TrustScoreHistory(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      rideId: rideId is int? ? rideId : this.rideId,
      disputeId: disputeId is int? ? disputeId : this.disputeId,
      previousScore: previousScore ?? this.previousScore,
      newScore: newScore ?? this.newScore,
      delta: delta ?? this.delta,
      eventType: eventType ?? this.eventType,
      reason: reason ?? this.reason,
      isVerifiedSource: isVerifiedSource ?? this.isVerifiedSource,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

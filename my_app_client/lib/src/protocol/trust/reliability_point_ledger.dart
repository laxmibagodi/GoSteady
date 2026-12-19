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

abstract class ReliabilityPointLedger
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReliabilityPointLedger._({
    this.id,
    required this.userId,
    this.rideId,
    required this.eventType,
    required this.pointsDelta,
    required this.balanceAfter,
    String? policyVersion,
    this.noticeMinutes,
    this.penaltyRate,
    required this.calculationBreakdown,
    required this.idempotencyKey,
    bool? isReversed,
    this.reversedLedgerId,
    DateTime? createdAt,
  }) : policyVersion = policyVersion ?? 'v1',
       isReversed = isReversed ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory ReliabilityPointLedger({
    int? id,
    required int userId,
    int? rideId,
    required String eventType,
    required int pointsDelta,
    required int balanceAfter,
    String? policyVersion,
    int? noticeMinutes,
    double? penaltyRate,
    required String calculationBreakdown,
    required String idempotencyKey,
    bool? isReversed,
    int? reversedLedgerId,
    DateTime? createdAt,
  }) = _ReliabilityPointLedgerImpl;

  factory ReliabilityPointLedger.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ReliabilityPointLedger(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      rideId: jsonSerialization['rideId'] as int?,
      eventType: jsonSerialization['eventType'] as String,
      pointsDelta: jsonSerialization['pointsDelta'] as int,
      balanceAfter: jsonSerialization['balanceAfter'] as int,
      policyVersion: jsonSerialization['policyVersion'] as String?,
      noticeMinutes: jsonSerialization['noticeMinutes'] as int?,
      penaltyRate: (jsonSerialization['penaltyRate'] as num?)?.toDouble(),
      calculationBreakdown: jsonSerialization['calculationBreakdown'] as String,
      idempotencyKey: jsonSerialization['idempotencyKey'] as String,
      isReversed: jsonSerialization['isReversed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isReversed']),
      reversedLedgerId: jsonSerialization['reversedLedgerId'] as int?,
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

  String eventType;

  int pointsDelta;

  int balanceAfter;

  String policyVersion;

  int? noticeMinutes;

  double? penaltyRate;

  String calculationBreakdown;

  String idempotencyKey;

  bool isReversed;

  int? reversedLedgerId;

  DateTime createdAt;

  /// Returns a shallow copy of this [ReliabilityPointLedger]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReliabilityPointLedger copyWith({
    int? id,
    int? userId,
    int? rideId,
    String? eventType,
    int? pointsDelta,
    int? balanceAfter,
    String? policyVersion,
    int? noticeMinutes,
    double? penaltyRate,
    String? calculationBreakdown,
    String? idempotencyKey,
    bool? isReversed,
    int? reversedLedgerId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReliabilityPointLedger',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      'eventType': eventType,
      'pointsDelta': pointsDelta,
      'balanceAfter': balanceAfter,
      'policyVersion': policyVersion,
      if (noticeMinutes != null) 'noticeMinutes': noticeMinutes,
      if (penaltyRate != null) 'penaltyRate': penaltyRate,
      'calculationBreakdown': calculationBreakdown,
      'idempotencyKey': idempotencyKey,
      'isReversed': isReversed,
      if (reversedLedgerId != null) 'reversedLedgerId': reversedLedgerId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReliabilityPointLedger',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      'eventType': eventType,
      'pointsDelta': pointsDelta,
      'balanceAfter': balanceAfter,
      'policyVersion': policyVersion,
      if (noticeMinutes != null) 'noticeMinutes': noticeMinutes,
      if (penaltyRate != null) 'penaltyRate': penaltyRate,
      'calculationBreakdown': calculationBreakdown,
      'idempotencyKey': idempotencyKey,
      'isReversed': isReversed,
      if (reversedLedgerId != null) 'reversedLedgerId': reversedLedgerId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReliabilityPointLedgerImpl extends ReliabilityPointLedger {
  _ReliabilityPointLedgerImpl({
    int? id,
    required int userId,
    int? rideId,
    required String eventType,
    required int pointsDelta,
    required int balanceAfter,
    String? policyVersion,
    int? noticeMinutes,
    double? penaltyRate,
    required String calculationBreakdown,
    required String idempotencyKey,
    bool? isReversed,
    int? reversedLedgerId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         rideId: rideId,
         eventType: eventType,
         pointsDelta: pointsDelta,
         balanceAfter: balanceAfter,
         policyVersion: policyVersion,
         noticeMinutes: noticeMinutes,
         penaltyRate: penaltyRate,
         calculationBreakdown: calculationBreakdown,
         idempotencyKey: idempotencyKey,
         isReversed: isReversed,
         reversedLedgerId: reversedLedgerId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ReliabilityPointLedger]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReliabilityPointLedger copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? rideId = _Undefined,
    String? eventType,
    int? pointsDelta,
    int? balanceAfter,
    String? policyVersion,
    Object? noticeMinutes = _Undefined,
    Object? penaltyRate = _Undefined,
    String? calculationBreakdown,
    String? idempotencyKey,
    bool? isReversed,
    Object? reversedLedgerId = _Undefined,
    DateTime? createdAt,
  }) {
    return ReliabilityPointLedger(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      rideId: rideId is int? ? rideId : this.rideId,
      eventType: eventType ?? this.eventType,
      pointsDelta: pointsDelta ?? this.pointsDelta,
      balanceAfter: balanceAfter ?? this.balanceAfter,
      policyVersion: policyVersion ?? this.policyVersion,
      noticeMinutes: noticeMinutes is int? ? noticeMinutes : this.noticeMinutes,
      penaltyRate: penaltyRate is double? ? penaltyRate : this.penaltyRate,
      calculationBreakdown: calculationBreakdown ?? this.calculationBreakdown,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      isReversed: isReversed ?? this.isReversed,
      reversedLedgerId: reversedLedgerId is int?
          ? reversedLedgerId
          : this.reversedLedgerId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

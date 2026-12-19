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
import '../enums/risk_level.dart' as _i26m2afg;

abstract class PredictionRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PredictionRecord._({
    this.id,
    required this.userId,
    this.rideId,
    required this.predictorName,
    required this.riskLevel,
    required this.riskScore,
    required this.evidenceLevel,
    required this.indicatorsJson,
    required this.explanation,
    required this.recommendedAction,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory PredictionRecord({
    int? id,
    required int userId,
    int? rideId,
    required String predictorName,
    required _i26m2afg.RiskLevel riskLevel,
    required double riskScore,
    required String evidenceLevel,
    required String indicatorsJson,
    required String explanation,
    required String recommendedAction,
    DateTime? createdAt,
  }) = _PredictionRecordImpl;

  factory PredictionRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return PredictionRecord(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      rideId: jsonSerialization['rideId'] as int?,
      predictorName: jsonSerialization['predictorName'] as String,
      riskLevel: _i26m2afg.RiskLevel.fromJson(
        (jsonSerialization['riskLevel'] as String),
      ),
      riskScore: (jsonSerialization['riskScore'] as num).toDouble(),
      evidenceLevel: jsonSerialization['evidenceLevel'] as String,
      indicatorsJson: jsonSerialization['indicatorsJson'] as String,
      explanation: jsonSerialization['explanation'] as String,
      recommendedAction: jsonSerialization['recommendedAction'] as String,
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

  String predictorName;

  _i26m2afg.RiskLevel riskLevel;

  double riskScore;

  String evidenceLevel;

  String indicatorsJson;

  String explanation;

  String recommendedAction;

  DateTime createdAt;

  /// Returns a shallow copy of this [PredictionRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PredictionRecord copyWith({
    int? id,
    int? userId,
    int? rideId,
    String? predictorName,
    _i26m2afg.RiskLevel? riskLevel,
    double? riskScore,
    String? evidenceLevel,
    String? indicatorsJson,
    String? explanation,
    String? recommendedAction,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PredictionRecord',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      'predictorName': predictorName,
      'riskLevel': riskLevel.toJson(),
      'riskScore': riskScore,
      'evidenceLevel': evidenceLevel,
      'indicatorsJson': indicatorsJson,
      'explanation': explanation,
      'recommendedAction': recommendedAction,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PredictionRecord',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      'predictorName': predictorName,
      'riskLevel': riskLevel.toJson(),
      'riskScore': riskScore,
      'evidenceLevel': evidenceLevel,
      'indicatorsJson': indicatorsJson,
      'explanation': explanation,
      'recommendedAction': recommendedAction,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PredictionRecordImpl extends PredictionRecord {
  _PredictionRecordImpl({
    int? id,
    required int userId,
    int? rideId,
    required String predictorName,
    required _i26m2afg.RiskLevel riskLevel,
    required double riskScore,
    required String evidenceLevel,
    required String indicatorsJson,
    required String explanation,
    required String recommendedAction,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         rideId: rideId,
         predictorName: predictorName,
         riskLevel: riskLevel,
         riskScore: riskScore,
         evidenceLevel: evidenceLevel,
         indicatorsJson: indicatorsJson,
         explanation: explanation,
         recommendedAction: recommendedAction,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PredictionRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PredictionRecord copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? rideId = _Undefined,
    String? predictorName,
    _i26m2afg.RiskLevel? riskLevel,
    double? riskScore,
    String? evidenceLevel,
    String? indicatorsJson,
    String? explanation,
    String? recommendedAction,
    DateTime? createdAt,
  }) {
    return PredictionRecord(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      rideId: rideId is int? ? rideId : this.rideId,
      predictorName: predictorName ?? this.predictorName,
      riskLevel: riskLevel ?? this.riskLevel,
      riskScore: riskScore ?? this.riskScore,
      evidenceLevel: evidenceLevel ?? this.evidenceLevel,
      indicatorsJson: indicatorsJson ?? this.indicatorsJson,
      explanation: explanation ?? this.explanation,
      recommendedAction: recommendedAction ?? this.recommendedAction,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

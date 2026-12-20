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

abstract class NoShowPrediction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NoShowPrediction._({
    this.id,
    required this.rideId,
    required this.driverId,
    required this.prediction,
    required this.riskProbability,
    required this.riskCategory,
    required this.modelVersion,
    required this.predictionSource,
    DateTime? predictionTimestamp,
    required this.featureSnapshotJson,
    required this.explanation,
    String? status,
  }) : predictionTimestamp = predictionTimestamp ?? DateTime.now(),
       status = status ?? 'active';

  factory NoShowPrediction({
    int? id,
    required int rideId,
    required int driverId,
    required int prediction,
    required double riskProbability,
    required String riskCategory,
    required String modelVersion,
    required String predictionSource,
    DateTime? predictionTimestamp,
    required String featureSnapshotJson,
    required String explanation,
    String? status,
  }) = _NoShowPredictionImpl;

  factory NoShowPrediction.fromJson(Map<String, dynamic> jsonSerialization) {
    return NoShowPrediction(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      driverId: jsonSerialization['driverId'] as int,
      prediction: jsonSerialization['prediction'] as int,
      riskProbability: (jsonSerialization['riskProbability'] as num).toDouble(),
      riskCategory: jsonSerialization['riskCategory'] as String,
      modelVersion: jsonSerialization['modelVersion'] as String,
      predictionSource: jsonSerialization['predictionSource'] as String,
      predictionTimestamp: jsonSerialization['predictionTimestamp'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['predictionTimestamp'],
            ),
      featureSnapshotJson: jsonSerialization['featureSnapshotJson'] as String,
      explanation: jsonSerialization['explanation'] as String,
      status: jsonSerialization['status'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rideId;

  int driverId;

  int prediction;

  double riskProbability;

  String riskCategory;

  String modelVersion;

  String predictionSource;

  DateTime predictionTimestamp;

  String featureSnapshotJson;

  String explanation;

  String status;

  /// Returns a shallow copy of this [NoShowPrediction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NoShowPrediction copyWith({
    int? id,
    int? rideId,
    int? driverId,
    int? prediction,
    double? riskProbability,
    String? riskCategory,
    String? modelVersion,
    String? predictionSource,
    DateTime? predictionTimestamp,
    String? featureSnapshotJson,
    String? explanation,
    String? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NoShowPrediction',
      if (id != null) 'id': id,
      'rideId': rideId,
      'driverId': driverId,
      'prediction': prediction,
      'riskProbability': riskProbability,
      'riskCategory': riskCategory,
      'modelVersion': modelVersion,
      'predictionSource': predictionSource,
      'predictionTimestamp': predictionTimestamp.toJson(),
      'featureSnapshotJson': featureSnapshotJson,
      'explanation': explanation,
      'status': status,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NoShowPrediction',
      if (id != null) 'id': id,
      'rideId': rideId,
      'driverId': driverId,
      'prediction': prediction,
      'riskProbability': riskProbability,
      'riskCategory': riskCategory,
      'modelVersion': modelVersion,
      'predictionSource': predictionSource,
      'predictionTimestamp': predictionTimestamp.toJson(),
      'featureSnapshotJson': featureSnapshotJson,
      'explanation': explanation,
      'status': status,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NoShowPredictionImpl extends NoShowPrediction {
  _NoShowPredictionImpl({
    int? id,
    required int rideId,
    required int driverId,
    required int prediction,
    required double riskProbability,
    required String riskCategory,
    required String modelVersion,
    required String predictionSource,
    DateTime? predictionTimestamp,
    required String featureSnapshotJson,
    required String explanation,
    String? status,
  }) : super._(
         id: id,
         rideId: rideId,
         driverId: driverId,
         prediction: prediction,
         riskProbability: riskProbability,
         riskCategory: riskCategory,
         modelVersion: modelVersion,
         predictionSource: predictionSource,
         predictionTimestamp: predictionTimestamp,
         featureSnapshotJson: featureSnapshotJson,
         explanation: explanation,
         status: status,
       );

  /// Returns a shallow copy of this [NoShowPrediction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NoShowPrediction copyWith({
    Object? id = _Undefined,
    int? rideId,
    int? driverId,
    int? prediction,
    double? riskProbability,
    String? riskCategory,
    String? modelVersion,
    String? predictionSource,
    DateTime? predictionTimestamp,
    String? featureSnapshotJson,
    String? explanation,
    String? status,
  }) {
    return NoShowPrediction(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      driverId: driverId ?? this.driverId,
      prediction: prediction ?? this.prediction,
      riskProbability: riskProbability ?? this.riskProbability,
      riskCategory: riskCategory ?? this.riskCategory,
      modelVersion: modelVersion ?? this.modelVersion,
      predictionSource: predictionSource ?? this.predictionSource,
      predictionTimestamp: predictionTimestamp ?? this.predictionTimestamp,
      featureSnapshotJson: featureSnapshotJson ?? this.featureSnapshotJson,
      explanation: explanation ?? this.explanation,
      status: status ?? this.status,
    );
  }
}

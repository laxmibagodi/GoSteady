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

abstract class NoShowModelMetadata
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NoShowModelMetadata._({
    this.id,
    required this.modelVersion,
    required this.modelName,
    required this.trainedAt,
    required this.evaluationMetricsJson,
    bool? active,
    required this.artifactReference,
  }) : active = active ?? true;

  factory NoShowModelMetadata({
    int? id,
    required String modelVersion,
    required String modelName,
    required DateTime trainedAt,
    required String evaluationMetricsJson,
    bool? active,
    required String artifactReference,
  }) = _NoShowModelMetadataImpl;

  factory NoShowModelMetadata.fromJson(Map<String, dynamic> jsonSerialization) {
    return NoShowModelMetadata(
      id: jsonSerialization['id'] as int?,
      modelVersion: jsonSerialization['modelVersion'] as String,
      modelName: jsonSerialization['modelName'] as String,
      trainedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['trainedAt'],
      ),
      evaluationMetricsJson:
          jsonSerialization['evaluationMetricsJson'] as String,
      active: jsonSerialization['active'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['active']),
      artifactReference: jsonSerialization['artifactReference'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String modelVersion;

  String modelName;

  DateTime trainedAt;

  String evaluationMetricsJson;

  bool active;

  String artifactReference;

  /// Returns a shallow copy of this [NoShowModelMetadata]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NoShowModelMetadata copyWith({
    int? id,
    String? modelVersion,
    String? modelName,
    DateTime? trainedAt,
    String? evaluationMetricsJson,
    bool? active,
    String? artifactReference,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NoShowModelMetadata',
      if (id != null) 'id': id,
      'modelVersion': modelVersion,
      'modelName': modelName,
      'trainedAt': trainedAt.toJson(),
      'evaluationMetricsJson': evaluationMetricsJson,
      'active': active,
      'artifactReference': artifactReference,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NoShowModelMetadata',
      if (id != null) 'id': id,
      'modelVersion': modelVersion,
      'modelName': modelName,
      'trainedAt': trainedAt.toJson(),
      'evaluationMetricsJson': evaluationMetricsJson,
      'active': active,
      'artifactReference': artifactReference,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NoShowModelMetadataImpl extends NoShowModelMetadata {
  _NoShowModelMetadataImpl({
    int? id,
    required String modelVersion,
    required String modelName,
    required DateTime trainedAt,
    required String evaluationMetricsJson,
    bool? active,
    required String artifactReference,
  }) : super._(
         id: id,
         modelVersion: modelVersion,
         modelName: modelName,
         trainedAt: trainedAt,
         evaluationMetricsJson: evaluationMetricsJson,
         active: active,
         artifactReference: artifactReference,
       );

  /// Returns a shallow copy of this [NoShowModelMetadata]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NoShowModelMetadata copyWith({
    Object? id = _Undefined,
    String? modelVersion,
    String? modelName,
    DateTime? trainedAt,
    String? evaluationMetricsJson,
    bool? active,
    String? artifactReference,
  }) {
    return NoShowModelMetadata(
      id: id is int? ? id : this.id,
      modelVersion: modelVersion ?? this.modelVersion,
      modelName: modelName ?? this.modelName,
      trainedAt: trainedAt ?? this.trainedAt,
      evaluationMetricsJson:
          evaluationMetricsJson ?? this.evaluationMetricsJson,
      active: active ?? this.active,
      artifactReference: artifactReference ?? this.artifactReference,
    );
  }
}

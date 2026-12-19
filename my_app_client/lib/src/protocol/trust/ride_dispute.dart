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
import '../enums/dispute_category.dart' as _iya7sffc;
import '../enums/dispute_status.dart' as _ilhe6t2j;

abstract class RideDispute
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideDispute._({
    this.id,
    required this.rideId,
    required this.filedByUserId,
    this.againstUserId,
    required this.category,
    required this.description,
    this.evidenceSummary,
    _ilhe6t2j.DisputeStatus? status,
    this.adminReviewerId,
    this.resolutionNote,
    this.appealNote,
    bool? trustScoreAdjusted,
    DateTime? createdAt,
    this.resolvedAt,
  }) : status = status ?? _ilhe6t2j.DisputeStatus.open,
       trustScoreAdjusted = trustScoreAdjusted ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory RideDispute({
    int? id,
    required int rideId,
    required int filedByUserId,
    int? againstUserId,
    required _iya7sffc.DisputeCategory category,
    required String description,
    String? evidenceSummary,
    _ilhe6t2j.DisputeStatus? status,
    int? adminReviewerId,
    String? resolutionNote,
    String? appealNote,
    bool? trustScoreAdjusted,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) = _RideDisputeImpl;

  factory RideDispute.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideDispute(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      filedByUserId: jsonSerialization['filedByUserId'] as int,
      againstUserId: jsonSerialization['againstUserId'] as int?,
      category: _iya7sffc.DisputeCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      description: jsonSerialization['description'] as String,
      evidenceSummary: jsonSerialization['evidenceSummary'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _ilhe6t2j.DisputeStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      adminReviewerId: jsonSerialization['adminReviewerId'] as int?,
      resolutionNote: jsonSerialization['resolutionNote'] as String?,
      appealNote: jsonSerialization['appealNote'] as String?,
      trustScoreAdjusted: jsonSerialization['trustScoreAdjusted'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['trustScoreAdjusted'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rideId;

  int filedByUserId;

  int? againstUserId;

  _iya7sffc.DisputeCategory category;

  String description;

  String? evidenceSummary;

  _ilhe6t2j.DisputeStatus status;

  int? adminReviewerId;

  String? resolutionNote;

  String? appealNote;

  bool trustScoreAdjusted;

  DateTime createdAt;

  DateTime? resolvedAt;

  /// Returns a shallow copy of this [RideDispute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideDispute copyWith({
    int? id,
    int? rideId,
    int? filedByUserId,
    int? againstUserId,
    _iya7sffc.DisputeCategory? category,
    String? description,
    String? evidenceSummary,
    _ilhe6t2j.DisputeStatus? status,
    int? adminReviewerId,
    String? resolutionNote,
    String? appealNote,
    bool? trustScoreAdjusted,
    DateTime? createdAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideDispute',
      if (id != null) 'id': id,
      'rideId': rideId,
      'filedByUserId': filedByUserId,
      if (againstUserId != null) 'againstUserId': againstUserId,
      'category': category.toJson(),
      'description': description,
      if (evidenceSummary != null) 'evidenceSummary': evidenceSummary,
      'status': status.toJson(),
      if (adminReviewerId != null) 'adminReviewerId': adminReviewerId,
      if (resolutionNote != null) 'resolutionNote': resolutionNote,
      if (appealNote != null) 'appealNote': appealNote,
      'trustScoreAdjusted': trustScoreAdjusted,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideDispute',
      if (id != null) 'id': id,
      'rideId': rideId,
      'filedByUserId': filedByUserId,
      if (againstUserId != null) 'againstUserId': againstUserId,
      'category': category.toJson(),
      'description': description,
      if (evidenceSummary != null) 'evidenceSummary': evidenceSummary,
      'status': status.toJson(),
      if (adminReviewerId != null) 'adminReviewerId': adminReviewerId,
      if (resolutionNote != null) 'resolutionNote': resolutionNote,
      if (appealNote != null) 'appealNote': appealNote,
      'trustScoreAdjusted': trustScoreAdjusted,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideDisputeImpl extends RideDispute {
  _RideDisputeImpl({
    int? id,
    required int rideId,
    required int filedByUserId,
    int? againstUserId,
    required _iya7sffc.DisputeCategory category,
    required String description,
    String? evidenceSummary,
    _ilhe6t2j.DisputeStatus? status,
    int? adminReviewerId,
    String? resolutionNote,
    String? appealNote,
    bool? trustScoreAdjusted,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         rideId: rideId,
         filedByUserId: filedByUserId,
         againstUserId: againstUserId,
         category: category,
         description: description,
         evidenceSummary: evidenceSummary,
         status: status,
         adminReviewerId: adminReviewerId,
         resolutionNote: resolutionNote,
         appealNote: appealNote,
         trustScoreAdjusted: trustScoreAdjusted,
         createdAt: createdAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [RideDispute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideDispute copyWith({
    Object? id = _Undefined,
    int? rideId,
    int? filedByUserId,
    Object? againstUserId = _Undefined,
    _iya7sffc.DisputeCategory? category,
    String? description,
    Object? evidenceSummary = _Undefined,
    _ilhe6t2j.DisputeStatus? status,
    Object? adminReviewerId = _Undefined,
    Object? resolutionNote = _Undefined,
    Object? appealNote = _Undefined,
    bool? trustScoreAdjusted,
    DateTime? createdAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  }) {
    return RideDispute(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      filedByUserId: filedByUserId ?? this.filedByUserId,
      againstUserId: againstUserId is int? ? againstUserId : this.againstUserId,
      category: category ?? this.category,
      description: description ?? this.description,
      evidenceSummary: evidenceSummary is String?
          ? evidenceSummary
          : this.evidenceSummary,
      status: status ?? this.status,
      adminReviewerId: adminReviewerId is int?
          ? adminReviewerId
          : this.adminReviewerId,
      resolutionNote: resolutionNote is String?
          ? resolutionNote
          : this.resolutionNote,
      appealNote: appealNote is String? ? appealNote : this.appealNote,
      trustScoreAdjusted: trustScoreAdjusted ?? this.trustScoreAdjusted,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}

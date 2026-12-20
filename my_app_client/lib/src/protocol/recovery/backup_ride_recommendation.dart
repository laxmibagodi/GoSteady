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
import '../enums/recommendation_status.dart' as _i985piwj;

abstract class BackupRideRecommendation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BackupRideRecommendation._({
    this.id,
    required this.recoveryRequestId,
    required this.passengerId,
    required this.candidateRideId,
    required this.driverName,
    double? driverTrustScore,
    required this.pickupPoint,
    required this.departureTime,
    required this.estimatedArrivalTime,
    required this.availableSeatsSnapshot,
    required this.routeOverlapPct,
    required this.additionalDetourKm,
    required this.compatibilityScore,
    required this.explanation,
    required this.rank,
    bool? isRescueGroupOption,
    _i985piwj.RecommendationStatus? status,
    required this.expiresAt,
    this.respondedAt,
    DateTime? createdAt,
  }) : driverTrustScore = driverTrustScore ?? 85.0,
       isRescueGroupOption = isRescueGroupOption ?? false,
       status = status ?? _i985piwj.RecommendationStatus.pending,
       createdAt = createdAt ?? DateTime.now();

  factory BackupRideRecommendation({
    int? id,
    required int recoveryRequestId,
    required int passengerId,
    required int candidateRideId,
    required String driverName,
    double? driverTrustScore,
    required String pickupPoint,
    required DateTime departureTime,
    required DateTime estimatedArrivalTime,
    required int availableSeatsSnapshot,
    required double routeOverlapPct,
    required double additionalDetourKm,
    required double compatibilityScore,
    required String explanation,
    required int rank,
    bool? isRescueGroupOption,
    _i985piwj.RecommendationStatus? status,
    required DateTime expiresAt,
    DateTime? respondedAt,
    DateTime? createdAt,
  }) = _BackupRideRecommendationImpl;

  factory BackupRideRecommendation.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return BackupRideRecommendation(
      id: jsonSerialization['id'] as int?,
      recoveryRequestId: jsonSerialization['recoveryRequestId'] as int,
      passengerId: jsonSerialization['passengerId'] as int,
      candidateRideId: jsonSerialization['candidateRideId'] as int,
      driverName: jsonSerialization['driverName'] as String,
      driverTrustScore: (jsonSerialization['driverTrustScore'] as num?)
          ?.toDouble(),
      pickupPoint: jsonSerialization['pickupPoint'] as String,
      departureTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureTime'],
      ),
      estimatedArrivalTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['estimatedArrivalTime'],
      ),
      availableSeatsSnapshot:
          jsonSerialization['availableSeatsSnapshot'] as int,
      routeOverlapPct: (jsonSerialization['routeOverlapPct'] as num).toDouble(),
      additionalDetourKm: (jsonSerialization['additionalDetourKm'] as num)
          .toDouble(),
      compatibilityScore: (jsonSerialization['compatibilityScore'] as num)
          .toDouble(),
      explanation: jsonSerialization['explanation'] as String,
      rank: jsonSerialization['rank'] as int,
      isRescueGroupOption: jsonSerialization['isRescueGroupOption'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isRescueGroupOption'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _i985piwj.RecommendationStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      respondedAt: jsonSerialization['respondedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['respondedAt'],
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

  int recoveryRequestId;

  int passengerId;

  int candidateRideId;

  String driverName;

  double driverTrustScore;

  String pickupPoint;

  DateTime departureTime;

  DateTime estimatedArrivalTime;

  int availableSeatsSnapshot;

  double routeOverlapPct;

  double additionalDetourKm;

  double compatibilityScore;

  String explanation;

  int rank;

  bool isRescueGroupOption;

  _i985piwj.RecommendationStatus status;

  DateTime expiresAt;

  DateTime? respondedAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [BackupRideRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BackupRideRecommendation copyWith({
    int? id,
    int? recoveryRequestId,
    int? passengerId,
    int? candidateRideId,
    String? driverName,
    double? driverTrustScore,
    String? pickupPoint,
    DateTime? departureTime,
    DateTime? estimatedArrivalTime,
    int? availableSeatsSnapshot,
    double? routeOverlapPct,
    double? additionalDetourKm,
    double? compatibilityScore,
    String? explanation,
    int? rank,
    bool? isRescueGroupOption,
    _i985piwj.RecommendationStatus? status,
    DateTime? expiresAt,
    DateTime? respondedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BackupRideRecommendation',
      if (id != null) 'id': id,
      'recoveryRequestId': recoveryRequestId,
      'passengerId': passengerId,
      'candidateRideId': candidateRideId,
      'driverName': driverName,
      'driverTrustScore': driverTrustScore,
      'pickupPoint': pickupPoint,
      'departureTime': departureTime.toJson(),
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'availableSeatsSnapshot': availableSeatsSnapshot,
      'routeOverlapPct': routeOverlapPct,
      'additionalDetourKm': additionalDetourKm,
      'compatibilityScore': compatibilityScore,
      'explanation': explanation,
      'rank': rank,
      'isRescueGroupOption': isRescueGroupOption,
      'status': status.toJson(),
      'expiresAt': expiresAt.toJson(),
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BackupRideRecommendation',
      if (id != null) 'id': id,
      'recoveryRequestId': recoveryRequestId,
      'passengerId': passengerId,
      'candidateRideId': candidateRideId,
      'driverName': driverName,
      'driverTrustScore': driverTrustScore,
      'pickupPoint': pickupPoint,
      'departureTime': departureTime.toJson(),
      'estimatedArrivalTime': estimatedArrivalTime.toJson(),
      'availableSeatsSnapshot': availableSeatsSnapshot,
      'routeOverlapPct': routeOverlapPct,
      'additionalDetourKm': additionalDetourKm,
      'compatibilityScore': compatibilityScore,
      'explanation': explanation,
      'rank': rank,
      'isRescueGroupOption': isRescueGroupOption,
      'status': status.toJson(),
      'expiresAt': expiresAt.toJson(),
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BackupRideRecommendationImpl extends BackupRideRecommendation {
  _BackupRideRecommendationImpl({
    int? id,
    required int recoveryRequestId,
    required int passengerId,
    required int candidateRideId,
    required String driverName,
    double? driverTrustScore,
    required String pickupPoint,
    required DateTime departureTime,
    required DateTime estimatedArrivalTime,
    required int availableSeatsSnapshot,
    required double routeOverlapPct,
    required double additionalDetourKm,
    required double compatibilityScore,
    required String explanation,
    required int rank,
    bool? isRescueGroupOption,
    _i985piwj.RecommendationStatus? status,
    required DateTime expiresAt,
    DateTime? respondedAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         recoveryRequestId: recoveryRequestId,
         passengerId: passengerId,
         candidateRideId: candidateRideId,
         driverName: driverName,
         driverTrustScore: driverTrustScore,
         pickupPoint: pickupPoint,
         departureTime: departureTime,
         estimatedArrivalTime: estimatedArrivalTime,
         availableSeatsSnapshot: availableSeatsSnapshot,
         routeOverlapPct: routeOverlapPct,
         additionalDetourKm: additionalDetourKm,
         compatibilityScore: compatibilityScore,
         explanation: explanation,
         rank: rank,
         isRescueGroupOption: isRescueGroupOption,
         status: status,
         expiresAt: expiresAt,
         respondedAt: respondedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [BackupRideRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BackupRideRecommendation copyWith({
    Object? id = _Undefined,
    int? recoveryRequestId,
    int? passengerId,
    int? candidateRideId,
    String? driverName,
    double? driverTrustScore,
    String? pickupPoint,
    DateTime? departureTime,
    DateTime? estimatedArrivalTime,
    int? availableSeatsSnapshot,
    double? routeOverlapPct,
    double? additionalDetourKm,
    double? compatibilityScore,
    String? explanation,
    int? rank,
    bool? isRescueGroupOption,
    _i985piwj.RecommendationStatus? status,
    DateTime? expiresAt,
    DateTime? respondedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return BackupRideRecommendation(
      id: id is int? ? id : this.id,
      recoveryRequestId: recoveryRequestId ?? this.recoveryRequestId,
      passengerId: passengerId ?? this.passengerId,
      candidateRideId: candidateRideId ?? this.candidateRideId,
      driverName: driverName ?? this.driverName,
      driverTrustScore: driverTrustScore ?? this.driverTrustScore,
      pickupPoint: pickupPoint ?? this.pickupPoint,
      departureTime: departureTime ?? this.departureTime,
      estimatedArrivalTime: estimatedArrivalTime ?? this.estimatedArrivalTime,
      availableSeatsSnapshot:
          availableSeatsSnapshot ?? this.availableSeatsSnapshot,
      routeOverlapPct: routeOverlapPct ?? this.routeOverlapPct,
      additionalDetourKm: additionalDetourKm ?? this.additionalDetourKm,
      compatibilityScore: compatibilityScore ?? this.compatibilityScore,
      explanation: explanation ?? this.explanation,
      rank: rank ?? this.rank,
      isRescueGroupOption: isRescueGroupOption ?? this.isRescueGroupOption,
      status: status ?? this.status,
      expiresAt: expiresAt ?? this.expiresAt,
      respondedAt: respondedAt is _isc.UndefinedSentinel
          ? this.respondedAt
          : respondedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

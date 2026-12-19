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
import '../enums/participant_status.dart' as _inqvpcsk;

abstract class RideParticipant
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideParticipant._({
    this.id,
    required this.rideId,
    required this.passengerId,
    required this.pickupLabel,
    required this.pickupLat,
    required this.pickupLng,
    required this.dropLabel,
    required this.dropLat,
    required this.dropLng,
    _inqvpcsk.ParticipantStatus? status,
    bool? isBackupReplacement,
    this.replacedFromRideId,
    double? detourKm,
    DateTime? requestedAt,
    this.confirmedAt,
    this.checkedInAt,
    this.completedAt,
    this.cancelledAt,
  }) : status = status ?? _inqvpcsk.ParticipantStatus.requested,
       isBackupReplacement = isBackupReplacement ?? false,
       detourKm = detourKm ?? 0.0,
       requestedAt = requestedAt ?? DateTime.now();

  factory RideParticipant({
    int? id,
    required int rideId,
    required int passengerId,
    required String pickupLabel,
    required double pickupLat,
    required double pickupLng,
    required String dropLabel,
    required double dropLat,
    required double dropLng,
    _inqvpcsk.ParticipantStatus? status,
    bool? isBackupReplacement,
    int? replacedFromRideId,
    double? detourKm,
    DateTime? requestedAt,
    DateTime? confirmedAt,
    DateTime? checkedInAt,
    DateTime? completedAt,
    DateTime? cancelledAt,
  }) = _RideParticipantImpl;

  factory RideParticipant.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideParticipant(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      passengerId: jsonSerialization['passengerId'] as int,
      pickupLabel: jsonSerialization['pickupLabel'] as String,
      pickupLat: (jsonSerialization['pickupLat'] as num).toDouble(),
      pickupLng: (jsonSerialization['pickupLng'] as num).toDouble(),
      dropLabel: jsonSerialization['dropLabel'] as String,
      dropLat: (jsonSerialization['dropLat'] as num).toDouble(),
      dropLng: (jsonSerialization['dropLng'] as num).toDouble(),
      status: jsonSerialization['status'] == null
          ? null
          : _inqvpcsk.ParticipantStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      isBackupReplacement: jsonSerialization['isBackupReplacement'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isBackupReplacement'],
            ),
      replacedFromRideId: jsonSerialization['replacedFromRideId'] as int?,
      detourKm: (jsonSerialization['detourKm'] as num?)?.toDouble(),
      requestedAt: jsonSerialization['requestedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['requestedAt'],
            ),
      confirmedAt: jsonSerialization['confirmedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['confirmedAt'],
            ),
      checkedInAt: jsonSerialization['checkedInAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['checkedInAt'],
            ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      cancelledAt: jsonSerialization['cancelledAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['cancelledAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rideId;

  int passengerId;

  String pickupLabel;

  double pickupLat;

  double pickupLng;

  String dropLabel;

  double dropLat;

  double dropLng;

  _inqvpcsk.ParticipantStatus status;

  bool isBackupReplacement;

  int? replacedFromRideId;

  double detourKm;

  DateTime requestedAt;

  DateTime? confirmedAt;

  DateTime? checkedInAt;

  DateTime? completedAt;

  DateTime? cancelledAt;

  /// Returns a shallow copy of this [RideParticipant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideParticipant copyWith({
    int? id,
    int? rideId,
    int? passengerId,
    String? pickupLabel,
    double? pickupLat,
    double? pickupLng,
    String? dropLabel,
    double? dropLat,
    double? dropLng,
    _inqvpcsk.ParticipantStatus? status,
    bool? isBackupReplacement,
    int? replacedFromRideId,
    double? detourKm,
    DateTime? requestedAt,
    DateTime? confirmedAt = const _isc.$UndefinedDateTime(),
    DateTime? checkedInAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? cancelledAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideParticipant',
      if (id != null) 'id': id,
      'rideId': rideId,
      'passengerId': passengerId,
      'pickupLabel': pickupLabel,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLabel': dropLabel,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'status': status.toJson(),
      'isBackupReplacement': isBackupReplacement,
      if (replacedFromRideId != null) 'replacedFromRideId': replacedFromRideId,
      'detourKm': detourKm,
      'requestedAt': requestedAt.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
      if (checkedInAt != null) 'checkedInAt': checkedInAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideParticipant',
      if (id != null) 'id': id,
      'rideId': rideId,
      'passengerId': passengerId,
      'pickupLabel': pickupLabel,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLabel': dropLabel,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'status': status.toJson(),
      'isBackupReplacement': isBackupReplacement,
      if (replacedFromRideId != null) 'replacedFromRideId': replacedFromRideId,
      'detourKm': detourKm,
      'requestedAt': requestedAt.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
      if (checkedInAt != null) 'checkedInAt': checkedInAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideParticipantImpl extends RideParticipant {
  _RideParticipantImpl({
    int? id,
    required int rideId,
    required int passengerId,
    required String pickupLabel,
    required double pickupLat,
    required double pickupLng,
    required String dropLabel,
    required double dropLat,
    required double dropLng,
    _inqvpcsk.ParticipantStatus? status,
    bool? isBackupReplacement,
    int? replacedFromRideId,
    double? detourKm,
    DateTime? requestedAt,
    DateTime? confirmedAt,
    DateTime? checkedInAt,
    DateTime? completedAt,
    DateTime? cancelledAt,
  }) : super._(
         id: id,
         rideId: rideId,
         passengerId: passengerId,
         pickupLabel: pickupLabel,
         pickupLat: pickupLat,
         pickupLng: pickupLng,
         dropLabel: dropLabel,
         dropLat: dropLat,
         dropLng: dropLng,
         status: status,
         isBackupReplacement: isBackupReplacement,
         replacedFromRideId: replacedFromRideId,
         detourKm: detourKm,
         requestedAt: requestedAt,
         confirmedAt: confirmedAt,
         checkedInAt: checkedInAt,
         completedAt: completedAt,
         cancelledAt: cancelledAt,
       );

  /// Returns a shallow copy of this [RideParticipant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideParticipant copyWith({
    Object? id = _Undefined,
    int? rideId,
    int? passengerId,
    String? pickupLabel,
    double? pickupLat,
    double? pickupLng,
    String? dropLabel,
    double? dropLat,
    double? dropLng,
    _inqvpcsk.ParticipantStatus? status,
    bool? isBackupReplacement,
    Object? replacedFromRideId = _Undefined,
    double? detourKm,
    DateTime? requestedAt,
    DateTime? confirmedAt = const _isc.$UndefinedDateTime(),
    DateTime? checkedInAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? cancelledAt = const _isc.$UndefinedDateTime(),
  }) {
    return RideParticipant(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      passengerId: passengerId ?? this.passengerId,
      pickupLabel: pickupLabel ?? this.pickupLabel,
      pickupLat: pickupLat ?? this.pickupLat,
      pickupLng: pickupLng ?? this.pickupLng,
      dropLabel: dropLabel ?? this.dropLabel,
      dropLat: dropLat ?? this.dropLat,
      dropLng: dropLng ?? this.dropLng,
      status: status ?? this.status,
      isBackupReplacement: isBackupReplacement ?? this.isBackupReplacement,
      replacedFromRideId: replacedFromRideId is int?
          ? replacedFromRideId
          : this.replacedFromRideId,
      detourKm: detourKm ?? this.detourKm,
      requestedAt: requestedAt ?? this.requestedAt,
      confirmedAt: confirmedAt is _isc.UndefinedSentinel
          ? this.confirmedAt
          : confirmedAt,
      checkedInAt: checkedInAt is _isc.UndefinedSentinel
          ? this.checkedInAt
          : checkedInAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      cancelledAt: cancelledAt is _isc.UndefinedSentinel
          ? this.cancelledAt
          : cancelledAt,
    );
  }
}

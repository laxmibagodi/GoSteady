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

abstract class ImpactRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ImpactRecord._({
    this.id,
    this.rideId,
    this.userId,
    required this.passengersTransported,
    required this.sharedDistanceKm,
    required this.driverDetourKm,
    required this.estimatedVktAvoidedKm,
    required this.estimatedNetVktAvoidedKm,
    required this.estimatedCo2AvoidedKg,
    double? emissionFactorKgPerKm,
    required this.assumptionNote,
    bool? isEstimate,
    DateTime? recordedAt,
  }) : emissionFactorKgPerKm = emissionFactorKgPerKm ?? 0.171,
       isEstimate = isEstimate ?? true,
       recordedAt = recordedAt ?? DateTime.now();

  factory ImpactRecord({
    int? id,
    int? rideId,
    int? userId,
    required int passengersTransported,
    required double sharedDistanceKm,
    required double driverDetourKm,
    required double estimatedVktAvoidedKm,
    required double estimatedNetVktAvoidedKm,
    required double estimatedCo2AvoidedKg,
    double? emissionFactorKgPerKm,
    required String assumptionNote,
    bool? isEstimate,
    DateTime? recordedAt,
  }) = _ImpactRecordImpl;

  factory ImpactRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ImpactRecord(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int?,
      userId: jsonSerialization['userId'] as int?,
      passengersTransported: jsonSerialization['passengersTransported'] as int,
      sharedDistanceKm: (jsonSerialization['sharedDistanceKm'] as num)
          .toDouble(),
      driverDetourKm: (jsonSerialization['driverDetourKm'] as num).toDouble(),
      estimatedVktAvoidedKm: (jsonSerialization['estimatedVktAvoidedKm'] as num)
          .toDouble(),
      estimatedNetVktAvoidedKm:
          (jsonSerialization['estimatedNetVktAvoidedKm'] as num).toDouble(),
      estimatedCo2AvoidedKg: (jsonSerialization['estimatedCo2AvoidedKg'] as num)
          .toDouble(),
      emissionFactorKgPerKm:
          (jsonSerialization['emissionFactorKgPerKm'] as num?)?.toDouble(),
      assumptionNote: jsonSerialization['assumptionNote'] as String,
      isEstimate: jsonSerialization['isEstimate'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isEstimate']),
      recordedAt: jsonSerialization['recordedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['recordedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? rideId;

  int? userId;

  int passengersTransported;

  double sharedDistanceKm;

  double driverDetourKm;

  double estimatedVktAvoidedKm;

  double estimatedNetVktAvoidedKm;

  double estimatedCo2AvoidedKg;

  double emissionFactorKgPerKm;

  String assumptionNote;

  bool isEstimate;

  DateTime recordedAt;

  /// Returns a shallow copy of this [ImpactRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ImpactRecord copyWith({
    int? id,
    int? rideId,
    int? userId,
    int? passengersTransported,
    double? sharedDistanceKm,
    double? driverDetourKm,
    double? estimatedVktAvoidedKm,
    double? estimatedNetVktAvoidedKm,
    double? estimatedCo2AvoidedKg,
    double? emissionFactorKgPerKm,
    String? assumptionNote,
    bool? isEstimate,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ImpactRecord',
      if (id != null) 'id': id,
      if (rideId != null) 'rideId': rideId,
      if (userId != null) 'userId': userId,
      'passengersTransported': passengersTransported,
      'sharedDistanceKm': sharedDistanceKm,
      'driverDetourKm': driverDetourKm,
      'estimatedVktAvoidedKm': estimatedVktAvoidedKm,
      'estimatedNetVktAvoidedKm': estimatedNetVktAvoidedKm,
      'estimatedCo2AvoidedKg': estimatedCo2AvoidedKg,
      'emissionFactorKgPerKm': emissionFactorKgPerKm,
      'assumptionNote': assumptionNote,
      'isEstimate': isEstimate,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ImpactRecord',
      if (id != null) 'id': id,
      if (rideId != null) 'rideId': rideId,
      if (userId != null) 'userId': userId,
      'passengersTransported': passengersTransported,
      'sharedDistanceKm': sharedDistanceKm,
      'driverDetourKm': driverDetourKm,
      'estimatedVktAvoidedKm': estimatedVktAvoidedKm,
      'estimatedNetVktAvoidedKm': estimatedNetVktAvoidedKm,
      'estimatedCo2AvoidedKg': estimatedCo2AvoidedKg,
      'emissionFactorKgPerKm': emissionFactorKgPerKm,
      'assumptionNote': assumptionNote,
      'isEstimate': isEstimate,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ImpactRecordImpl extends ImpactRecord {
  _ImpactRecordImpl({
    int? id,
    int? rideId,
    int? userId,
    required int passengersTransported,
    required double sharedDistanceKm,
    required double driverDetourKm,
    required double estimatedVktAvoidedKm,
    required double estimatedNetVktAvoidedKm,
    required double estimatedCo2AvoidedKg,
    double? emissionFactorKgPerKm,
    required String assumptionNote,
    bool? isEstimate,
    DateTime? recordedAt,
  }) : super._(
         id: id,
         rideId: rideId,
         userId: userId,
         passengersTransported: passengersTransported,
         sharedDistanceKm: sharedDistanceKm,
         driverDetourKm: driverDetourKm,
         estimatedVktAvoidedKm: estimatedVktAvoidedKm,
         estimatedNetVktAvoidedKm: estimatedNetVktAvoidedKm,
         estimatedCo2AvoidedKg: estimatedCo2AvoidedKg,
         emissionFactorKgPerKm: emissionFactorKgPerKm,
         assumptionNote: assumptionNote,
         isEstimate: isEstimate,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [ImpactRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ImpactRecord copyWith({
    Object? id = _Undefined,
    Object? rideId = _Undefined,
    Object? userId = _Undefined,
    int? passengersTransported,
    double? sharedDistanceKm,
    double? driverDetourKm,
    double? estimatedVktAvoidedKm,
    double? estimatedNetVktAvoidedKm,
    double? estimatedCo2AvoidedKg,
    double? emissionFactorKgPerKm,
    String? assumptionNote,
    bool? isEstimate,
    DateTime? recordedAt,
  }) {
    return ImpactRecord(
      id: id is int? ? id : this.id,
      rideId: rideId is int? ? rideId : this.rideId,
      userId: userId is int? ? userId : this.userId,
      passengersTransported:
          passengersTransported ?? this.passengersTransported,
      sharedDistanceKm: sharedDistanceKm ?? this.sharedDistanceKm,
      driverDetourKm: driverDetourKm ?? this.driverDetourKm,
      estimatedVktAvoidedKm:
          estimatedVktAvoidedKm ?? this.estimatedVktAvoidedKm,
      estimatedNetVktAvoidedKm:
          estimatedNetVktAvoidedKm ?? this.estimatedNetVktAvoidedKm,
      estimatedCo2AvoidedKg:
          estimatedCo2AvoidedKg ?? this.estimatedCo2AvoidedKg,
      emissionFactorKgPerKm:
          emissionFactorKgPerKm ?? this.emissionFactorKgPerKm,
      assumptionNote: assumptionNote ?? this.assumptionNote,
      isEstimate: isEstimate ?? this.isEstimate,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}

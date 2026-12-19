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
import '../enums/disruption_type.dart' as _i8h7lul7;

abstract class RideDisruption
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideDisruption._({
    this.id,
    required this.rideId,
    required this.reportedByUserId,
    required this.disruptionType,
    required this.reason,
    bool? isEmergency,
    int? affectedPassengerCount,
    int? leadTimeMinutes,
    DateTime? createdAt,
  }) : isEmergency = isEmergency ?? false,
       affectedPassengerCount = affectedPassengerCount ?? 0,
       leadTimeMinutes = leadTimeMinutes ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory RideDisruption({
    int? id,
    required int rideId,
    required int reportedByUserId,
    required _i8h7lul7.DisruptionType disruptionType,
    required String reason,
    bool? isEmergency,
    int? affectedPassengerCount,
    int? leadTimeMinutes,
    DateTime? createdAt,
  }) = _RideDisruptionImpl;

  factory RideDisruption.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideDisruption(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      reportedByUserId: jsonSerialization['reportedByUserId'] as int,
      disruptionType: _i8h7lul7.DisruptionType.fromJson(
        (jsonSerialization['disruptionType'] as String),
      ),
      reason: jsonSerialization['reason'] as String,
      isEmergency: jsonSerialization['isEmergency'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isEmergency']),
      affectedPassengerCount:
          jsonSerialization['affectedPassengerCount'] as int?,
      leadTimeMinutes: jsonSerialization['leadTimeMinutes'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rideId;

  int reportedByUserId;

  _i8h7lul7.DisruptionType disruptionType;

  String reason;

  bool isEmergency;

  int affectedPassengerCount;

  int leadTimeMinutes;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideDisruption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideDisruption copyWith({
    int? id,
    int? rideId,
    int? reportedByUserId,
    _i8h7lul7.DisruptionType? disruptionType,
    String? reason,
    bool? isEmergency,
    int? affectedPassengerCount,
    int? leadTimeMinutes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideDisruption',
      if (id != null) 'id': id,
      'rideId': rideId,
      'reportedByUserId': reportedByUserId,
      'disruptionType': disruptionType.toJson(),
      'reason': reason,
      'isEmergency': isEmergency,
      'affectedPassengerCount': affectedPassengerCount,
      'leadTimeMinutes': leadTimeMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideDisruption',
      if (id != null) 'id': id,
      'rideId': rideId,
      'reportedByUserId': reportedByUserId,
      'disruptionType': disruptionType.toJson(),
      'reason': reason,
      'isEmergency': isEmergency,
      'affectedPassengerCount': affectedPassengerCount,
      'leadTimeMinutes': leadTimeMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideDisruptionImpl extends RideDisruption {
  _RideDisruptionImpl({
    int? id,
    required int rideId,
    required int reportedByUserId,
    required _i8h7lul7.DisruptionType disruptionType,
    required String reason,
    bool? isEmergency,
    int? affectedPassengerCount,
    int? leadTimeMinutes,
    DateTime? createdAt,
  }) : super._(
         id: id,
         rideId: rideId,
         reportedByUserId: reportedByUserId,
         disruptionType: disruptionType,
         reason: reason,
         isEmergency: isEmergency,
         affectedPassengerCount: affectedPassengerCount,
         leadTimeMinutes: leadTimeMinutes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideDisruption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideDisruption copyWith({
    Object? id = _Undefined,
    int? rideId,
    int? reportedByUserId,
    _i8h7lul7.DisruptionType? disruptionType,
    String? reason,
    bool? isEmergency,
    int? affectedPassengerCount,
    int? leadTimeMinutes,
    DateTime? createdAt,
  }) {
    return RideDisruption(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      reportedByUserId: reportedByUserId ?? this.reportedByUserId,
      disruptionType: disruptionType ?? this.disruptionType,
      reason: reason ?? this.reason,
      isEmergency: isEmergency ?? this.isEmergency,
      affectedPassengerCount:
          affectedPassengerCount ?? this.affectedPassengerCount,
      leadTimeMinutes: leadTimeMinutes ?? this.leadTimeMinutes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

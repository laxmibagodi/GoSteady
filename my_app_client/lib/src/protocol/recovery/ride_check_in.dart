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
import '../enums/check_in_type.dart' as _icnrgy8u;

abstract class RideCheckIn
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideCheckIn._({
    this.id,
    required this.rideId,
    required this.userId,
    required this.checkInType,
    this.note,
    this.lat,
    this.lng,
    bool? isVerified,
    DateTime? recordedAt,
  }) : isVerified = isVerified ?? true,
       recordedAt = recordedAt ?? DateTime.now();

  factory RideCheckIn({
    int? id,
    required int rideId,
    required int userId,
    required _icnrgy8u.CheckInType checkInType,
    String? note,
    double? lat,
    double? lng,
    bool? isVerified,
    DateTime? recordedAt,
  }) = _RideCheckInImpl;

  factory RideCheckIn.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideCheckIn(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      userId: jsonSerialization['userId'] as int,
      checkInType: _icnrgy8u.CheckInType.fromJson(
        (jsonSerialization['checkInType'] as String),
      ),
      note: jsonSerialization['note'] as String?,
      lat: (jsonSerialization['lat'] as num?)?.toDouble(),
      lng: (jsonSerialization['lng'] as num?)?.toDouble(),
      isVerified: jsonSerialization['isVerified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isVerified']),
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

  int rideId;

  int userId;

  _icnrgy8u.CheckInType checkInType;

  String? note;

  double? lat;

  double? lng;

  bool isVerified;

  DateTime recordedAt;

  /// Returns a shallow copy of this [RideCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideCheckIn copyWith({
    int? id,
    int? rideId,
    int? userId,
    _icnrgy8u.CheckInType? checkInType,
    String? note,
    double? lat,
    double? lng,
    bool? isVerified,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideCheckIn',
      if (id != null) 'id': id,
      'rideId': rideId,
      'userId': userId,
      'checkInType': checkInType.toJson(),
      if (note != null) 'note': note,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      'isVerified': isVerified,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideCheckIn',
      if (id != null) 'id': id,
      'rideId': rideId,
      'userId': userId,
      'checkInType': checkInType.toJson(),
      if (note != null) 'note': note,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      'isVerified': isVerified,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideCheckInImpl extends RideCheckIn {
  _RideCheckInImpl({
    int? id,
    required int rideId,
    required int userId,
    required _icnrgy8u.CheckInType checkInType,
    String? note,
    double? lat,
    double? lng,
    bool? isVerified,
    DateTime? recordedAt,
  }) : super._(
         id: id,
         rideId: rideId,
         userId: userId,
         checkInType: checkInType,
         note: note,
         lat: lat,
         lng: lng,
         isVerified: isVerified,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [RideCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideCheckIn copyWith({
    Object? id = _Undefined,
    int? rideId,
    int? userId,
    _icnrgy8u.CheckInType? checkInType,
    Object? note = _Undefined,
    Object? lat = _Undefined,
    Object? lng = _Undefined,
    bool? isVerified,
    DateTime? recordedAt,
  }) {
    return RideCheckIn(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      userId: userId ?? this.userId,
      checkInType: checkInType ?? this.checkInType,
      note: note is String? ? note : this.note,
      lat: lat is double? ? lat : this.lat,
      lng: lng is double? ? lng : this.lng,
      isVerified: isVerified ?? this.isVerified,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}

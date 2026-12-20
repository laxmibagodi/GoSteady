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

abstract class RideOutcome
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideOutcome._({
    this.id,
    required this.rideId,
    required this.driverId,
    required this.actualOutcome,
    this.actualCheckIn,
    this.actualCompletion,
    this.cancellationStatus,
    DateTime? verifiedAt,
  }) : verifiedAt = verifiedAt ?? DateTime.now();

  factory RideOutcome({
    int? id,
    required int rideId,
    required int driverId,
    required String actualOutcome,
    DateTime? actualCheckIn,
    DateTime? actualCompletion,
    String? cancellationStatus,
    DateTime? verifiedAt,
  }) = _RideOutcomeImpl;

  factory RideOutcome.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideOutcome(
      id: jsonSerialization['id'] as int?,
      rideId: jsonSerialization['rideId'] as int,
      driverId: jsonSerialization['driverId'] as int,
      actualOutcome: jsonSerialization['actualOutcome'] as String,
      actualCheckIn: jsonSerialization['actualCheckIn'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['actualCheckIn'],
            ),
      actualCompletion: jsonSerialization['actualCompletion'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['actualCompletion'],
            ),
      cancellationStatus: jsonSerialization['cancellationStatus'] as String?,
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['verifiedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rideId;

  int driverId;

  String actualOutcome;

  DateTime? actualCheckIn;

  DateTime? actualCompletion;

  String? cancellationStatus;

  DateTime verifiedAt;

  /// Returns a shallow copy of this [RideOutcome]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideOutcome copyWith({
    int? id,
    int? rideId,
    int? driverId,
    String? actualOutcome,
    DateTime? actualCheckIn = const _isc.$UndefinedDateTime(),
    DateTime? actualCompletion = const _isc.$UndefinedDateTime(),
    String? cancellationStatus,
    DateTime? verifiedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideOutcome',
      if (id != null) 'id': id,
      'rideId': rideId,
      'driverId': driverId,
      'actualOutcome': actualOutcome,
      if (actualCheckIn != null) 'actualCheckIn': actualCheckIn?.toJson(),
      if (actualCompletion != null)
        'actualCompletion': actualCompletion?.toJson(),
      if (cancellationStatus != null) 'cancellationStatus': cancellationStatus,
      'verifiedAt': verifiedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideOutcome',
      if (id != null) 'id': id,
      'rideId': rideId,
      'driverId': driverId,
      'actualOutcome': actualOutcome,
      if (actualCheckIn != null) 'actualCheckIn': actualCheckIn?.toJson(),
      if (actualCompletion != null)
        'actualCompletion': actualCompletion?.toJson(),
      if (cancellationStatus != null) 'cancellationStatus': cancellationStatus,
      'verifiedAt': verifiedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideOutcomeImpl extends RideOutcome {
  _RideOutcomeImpl({
    int? id,
    required int rideId,
    required int driverId,
    required String actualOutcome,
    DateTime? actualCheckIn,
    DateTime? actualCompletion,
    String? cancellationStatus,
    DateTime? verifiedAt,
  }) : super._(
         id: id,
         rideId: rideId,
         driverId: driverId,
         actualOutcome: actualOutcome,
         actualCheckIn: actualCheckIn,
         actualCompletion: actualCompletion,
         cancellationStatus: cancellationStatus,
         verifiedAt: verifiedAt,
       );

  /// Returns a shallow copy of this [RideOutcome]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideOutcome copyWith({
    Object? id = _Undefined,
    int? rideId,
    int? driverId,
    String? actualOutcome,
    DateTime? actualCheckIn = const _isc.$UndefinedDateTime(),
    DateTime? actualCompletion = const _isc.$UndefinedDateTime(),
    Object? cancellationStatus = _Undefined,
    DateTime? verifiedAt,
  }) {
    return RideOutcome(
      id: id is int? ? id : this.id,
      rideId: rideId ?? this.rideId,
      driverId: driverId ?? this.driverId,
      actualOutcome: actualOutcome ?? this.actualOutcome,
      actualCheckIn: actualCheckIn is _isc.UndefinedSentinel
          ? this.actualCheckIn
          : actualCheckIn,
      actualCompletion: actualCompletion is _isc.UndefinedSentinel
          ? this.actualCompletion
          : actualCompletion,
      cancellationStatus: cancellationStatus is String?
          ? cancellationStatus
          : this.cancellationStatus,
      verifiedAt: verifiedAt ?? this.verifiedAt,
    );
  }
}

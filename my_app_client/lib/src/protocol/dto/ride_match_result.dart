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
import 'package:my_app_client/src/protocol/protocol.dart' as _i1y7gueo;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../core/ride.dart' as _iu6rhp55;

abstract class RideMatchResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideMatchResult._({
    required this.ride,
    required this.driverName,
    required this.driverTrustScore,
    required this.routeOverlapPct,
    required this.timeDiffMinutes,
    required this.estimatedDetourKm,
    required this.compatibilityScore,
    required this.explanation,
  });

  factory RideMatchResult({
    required _iu6rhp55.Ride ride,
    required String driverName,
    required double driverTrustScore,
    required double routeOverlapPct,
    required int timeDiffMinutes,
    required double estimatedDetourKm,
    required double compatibilityScore,
    required String explanation,
  }) = _RideMatchResultImpl;

  factory RideMatchResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideMatchResult(
      ride: _i1y7gueo.Protocol().deserialize<_iu6rhp55.Ride>(
        jsonSerialization['ride'],
      ),
      driverName: jsonSerialization['driverName'] as String,
      driverTrustScore: (jsonSerialization['driverTrustScore'] as num)
          .toDouble(),
      routeOverlapPct: (jsonSerialization['routeOverlapPct'] as num).toDouble(),
      timeDiffMinutes: jsonSerialization['timeDiffMinutes'] as int,
      estimatedDetourKm: (jsonSerialization['estimatedDetourKm'] as num)
          .toDouble(),
      compatibilityScore: (jsonSerialization['compatibilityScore'] as num)
          .toDouble(),
      explanation: jsonSerialization['explanation'] as String,
    );
  }

  _iu6rhp55.Ride ride;

  String driverName;

  double driverTrustScore;

  double routeOverlapPct;

  int timeDiffMinutes;

  double estimatedDetourKm;

  double compatibilityScore;

  String explanation;

  /// Returns a shallow copy of this [RideMatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideMatchResult copyWith({
    _iu6rhp55.Ride? ride,
    String? driverName,
    double? driverTrustScore,
    double? routeOverlapPct,
    int? timeDiffMinutes,
    double? estimatedDetourKm,
    double? compatibilityScore,
    String? explanation,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideMatchResult',
      'ride': ride.toJson(),
      'driverName': driverName,
      'driverTrustScore': driverTrustScore,
      'routeOverlapPct': routeOverlapPct,
      'timeDiffMinutes': timeDiffMinutes,
      'estimatedDetourKm': estimatedDetourKm,
      'compatibilityScore': compatibilityScore,
      'explanation': explanation,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideMatchResult',
      'ride': ride.toJsonForProtocol(),
      'driverName': driverName,
      'driverTrustScore': driverTrustScore,
      'routeOverlapPct': routeOverlapPct,
      'timeDiffMinutes': timeDiffMinutes,
      'estimatedDetourKm': estimatedDetourKm,
      'compatibilityScore': compatibilityScore,
      'explanation': explanation,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RideMatchResultImpl extends RideMatchResult {
  _RideMatchResultImpl({
    required _iu6rhp55.Ride ride,
    required String driverName,
    required double driverTrustScore,
    required double routeOverlapPct,
    required int timeDiffMinutes,
    required double estimatedDetourKm,
    required double compatibilityScore,
    required String explanation,
  }) : super._(
         ride: ride,
         driverName: driverName,
         driverTrustScore: driverTrustScore,
         routeOverlapPct: routeOverlapPct,
         timeDiffMinutes: timeDiffMinutes,
         estimatedDetourKm: estimatedDetourKm,
         compatibilityScore: compatibilityScore,
         explanation: explanation,
       );

  /// Returns a shallow copy of this [RideMatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideMatchResult copyWith({
    _iu6rhp55.Ride? ride,
    String? driverName,
    double? driverTrustScore,
    double? routeOverlapPct,
    int? timeDiffMinutes,
    double? estimatedDetourKm,
    double? compatibilityScore,
    String? explanation,
  }) {
    return RideMatchResult(
      ride: ride ?? this.ride.copyWith(),
      driverName: driverName ?? this.driverName,
      driverTrustScore: driverTrustScore ?? this.driverTrustScore,
      routeOverlapPct: routeOverlapPct ?? this.routeOverlapPct,
      timeDiffMinutes: timeDiffMinutes ?? this.timeDiffMinutes,
      estimatedDetourKm: estimatedDetourKm ?? this.estimatedDetourKm,
      compatibilityScore: compatibilityScore ?? this.compatibilityScore,
      explanation: explanation ?? this.explanation,
    );
  }
}

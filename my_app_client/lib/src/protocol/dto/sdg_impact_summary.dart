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

abstract class SdgImpactSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SdgImpactSummary._({
    required this.totalSharedRides,
    required this.totalPassengersTransported,
    required this.estimatedVktAvoidedKm,
    required this.totalDetourKm,
    required this.estimatedNetVktAvoidedKm,
    required this.estimatedCo2AvoidedKg,
    required this.recoverySuccessRatePct,
    required this.participatingUsers,
    required this.assumptionNote,
    required this.isEstimate,
  });

  factory SdgImpactSummary({
    required int totalSharedRides,
    required int totalPassengersTransported,
    required double estimatedVktAvoidedKm,
    required double totalDetourKm,
    required double estimatedNetVktAvoidedKm,
    required double estimatedCo2AvoidedKg,
    required double recoverySuccessRatePct,
    required int participatingUsers,
    required String assumptionNote,
    required bool isEstimate,
  }) = _SdgImpactSummaryImpl;

  factory SdgImpactSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return SdgImpactSummary(
      totalSharedRides: jsonSerialization['totalSharedRides'] as int,
      totalPassengersTransported:
          jsonSerialization['totalPassengersTransported'] as int,
      estimatedVktAvoidedKm: (jsonSerialization['estimatedVktAvoidedKm'] as num)
          .toDouble(),
      totalDetourKm: (jsonSerialization['totalDetourKm'] as num).toDouble(),
      estimatedNetVktAvoidedKm:
          (jsonSerialization['estimatedNetVktAvoidedKm'] as num).toDouble(),
      estimatedCo2AvoidedKg: (jsonSerialization['estimatedCo2AvoidedKg'] as num)
          .toDouble(),
      recoverySuccessRatePct:
          (jsonSerialization['recoverySuccessRatePct'] as num).toDouble(),
      participatingUsers: jsonSerialization['participatingUsers'] as int,
      assumptionNote: jsonSerialization['assumptionNote'] as String,
      isEstimate: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isEstimate'],
      ),
    );
  }

  int totalSharedRides;

  int totalPassengersTransported;

  double estimatedVktAvoidedKm;

  double totalDetourKm;

  double estimatedNetVktAvoidedKm;

  double estimatedCo2AvoidedKg;

  double recoverySuccessRatePct;

  int participatingUsers;

  String assumptionNote;

  bool isEstimate;

  /// Returns a shallow copy of this [SdgImpactSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SdgImpactSummary copyWith({
    int? totalSharedRides,
    int? totalPassengersTransported,
    double? estimatedVktAvoidedKm,
    double? totalDetourKm,
    double? estimatedNetVktAvoidedKm,
    double? estimatedCo2AvoidedKg,
    double? recoverySuccessRatePct,
    int? participatingUsers,
    String? assumptionNote,
    bool? isEstimate,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SdgImpactSummary',
      'totalSharedRides': totalSharedRides,
      'totalPassengersTransported': totalPassengersTransported,
      'estimatedVktAvoidedKm': estimatedVktAvoidedKm,
      'totalDetourKm': totalDetourKm,
      'estimatedNetVktAvoidedKm': estimatedNetVktAvoidedKm,
      'estimatedCo2AvoidedKg': estimatedCo2AvoidedKg,
      'recoverySuccessRatePct': recoverySuccessRatePct,
      'participatingUsers': participatingUsers,
      'assumptionNote': assumptionNote,
      'isEstimate': isEstimate,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SdgImpactSummary',
      'totalSharedRides': totalSharedRides,
      'totalPassengersTransported': totalPassengersTransported,
      'estimatedVktAvoidedKm': estimatedVktAvoidedKm,
      'totalDetourKm': totalDetourKm,
      'estimatedNetVktAvoidedKm': estimatedNetVktAvoidedKm,
      'estimatedCo2AvoidedKg': estimatedCo2AvoidedKg,
      'recoverySuccessRatePct': recoverySuccessRatePct,
      'participatingUsers': participatingUsers,
      'assumptionNote': assumptionNote,
      'isEstimate': isEstimate,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SdgImpactSummaryImpl extends SdgImpactSummary {
  _SdgImpactSummaryImpl({
    required int totalSharedRides,
    required int totalPassengersTransported,
    required double estimatedVktAvoidedKm,
    required double totalDetourKm,
    required double estimatedNetVktAvoidedKm,
    required double estimatedCo2AvoidedKg,
    required double recoverySuccessRatePct,
    required int participatingUsers,
    required String assumptionNote,
    required bool isEstimate,
  }) : super._(
         totalSharedRides: totalSharedRides,
         totalPassengersTransported: totalPassengersTransported,
         estimatedVktAvoidedKm: estimatedVktAvoidedKm,
         totalDetourKm: totalDetourKm,
         estimatedNetVktAvoidedKm: estimatedNetVktAvoidedKm,
         estimatedCo2AvoidedKg: estimatedCo2AvoidedKg,
         recoverySuccessRatePct: recoverySuccessRatePct,
         participatingUsers: participatingUsers,
         assumptionNote: assumptionNote,
         isEstimate: isEstimate,
       );

  /// Returns a shallow copy of this [SdgImpactSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SdgImpactSummary copyWith({
    int? totalSharedRides,
    int? totalPassengersTransported,
    double? estimatedVktAvoidedKm,
    double? totalDetourKm,
    double? estimatedNetVktAvoidedKm,
    double? estimatedCo2AvoidedKg,
    double? recoverySuccessRatePct,
    int? participatingUsers,
    String? assumptionNote,
    bool? isEstimate,
  }) {
    return SdgImpactSummary(
      totalSharedRides: totalSharedRides ?? this.totalSharedRides,
      totalPassengersTransported:
          totalPassengersTransported ?? this.totalPassengersTransported,
      estimatedVktAvoidedKm:
          estimatedVktAvoidedKm ?? this.estimatedVktAvoidedKm,
      totalDetourKm: totalDetourKm ?? this.totalDetourKm,
      estimatedNetVktAvoidedKm:
          estimatedNetVktAvoidedKm ?? this.estimatedNetVktAvoidedKm,
      estimatedCo2AvoidedKg:
          estimatedCo2AvoidedKg ?? this.estimatedCo2AvoidedKg,
      recoverySuccessRatePct:
          recoverySuccessRatePct ?? this.recoverySuccessRatePct,
      participatingUsers: participatingUsers ?? this.participatingUsers,
      assumptionNote: assumptionNote ?? this.assumptionNote,
      isEstimate: isEstimate ?? this.isEstimate,
    );
  }
}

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
import '../trust/prediction_record.dart' as _ig8h4uli;
import '../trust/trust_score_history.dart' as _iuw2hzc2;

abstract class TrustSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TrustSummary._({
    required this.currentScore,
    required this.completedRides,
    required this.onTimeCheckIns,
    required this.validatedCancellations,
    required this.confirmedNoShows,
    required this.emergencyWaivers,
    required this.scoreHistory,
    required this.recommendations,
    this.latestPrediction,
  });

  factory TrustSummary({
    required double currentScore,
    required int completedRides,
    required int onTimeCheckIns,
    required int validatedCancellations,
    required int confirmedNoShows,
    required int emergencyWaivers,
    required List<_iuw2hzc2.TrustScoreHistory> scoreHistory,
    required List<String> recommendations,
    _ig8h4uli.PredictionRecord? latestPrediction,
  }) = _TrustSummaryImpl;

  factory TrustSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return TrustSummary(
      currentScore: (jsonSerialization['currentScore'] as num).toDouble(),
      completedRides: jsonSerialization['completedRides'] as int,
      onTimeCheckIns: jsonSerialization['onTimeCheckIns'] as int,
      validatedCancellations:
          jsonSerialization['validatedCancellations'] as int,
      confirmedNoShows: jsonSerialization['confirmedNoShows'] as int,
      emergencyWaivers: jsonSerialization['emergencyWaivers'] as int,
      scoreHistory: _i1y7gueo.Protocol()
          .deserialize<List<_iuw2hzc2.TrustScoreHistory>>(
            jsonSerialization['scoreHistory'],
          ),
      recommendations: _i1y7gueo.Protocol().deserialize<List<String>>(
        jsonSerialization['recommendations'],
      ),
      latestPrediction: jsonSerialization['latestPrediction'] == null
          ? null
          : _i1y7gueo.Protocol().deserialize<_ig8h4uli.PredictionRecord>(
              jsonSerialization['latestPrediction'],
            ),
    );
  }

  double currentScore;

  int completedRides;

  int onTimeCheckIns;

  int validatedCancellations;

  int confirmedNoShows;

  int emergencyWaivers;

  List<_iuw2hzc2.TrustScoreHistory> scoreHistory;

  List<String> recommendations;

  _ig8h4uli.PredictionRecord? latestPrediction;

  /// Returns a shallow copy of this [TrustSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TrustSummary copyWith({
    double? currentScore,
    int? completedRides,
    int? onTimeCheckIns,
    int? validatedCancellations,
    int? confirmedNoShows,
    int? emergencyWaivers,
    List<_iuw2hzc2.TrustScoreHistory>? scoreHistory,
    List<String>? recommendations,
    _ig8h4uli.PredictionRecord? latestPrediction =
        const _UndefinedTrustSummary$latestPrediction(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TrustSummary',
      'currentScore': currentScore,
      'completedRides': completedRides,
      'onTimeCheckIns': onTimeCheckIns,
      'validatedCancellations': validatedCancellations,
      'confirmedNoShows': confirmedNoShows,
      'emergencyWaivers': emergencyWaivers,
      'scoreHistory': scoreHistory.toJson(valueToJson: (v) => v.toJson()),
      'recommendations': recommendations.toJson(),
      if (latestPrediction != null)
        'latestPrediction': latestPrediction?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TrustSummary',
      'currentScore': currentScore,
      'completedRides': completedRides,
      'onTimeCheckIns': onTimeCheckIns,
      'validatedCancellations': validatedCancellations,
      'confirmedNoShows': confirmedNoShows,
      'emergencyWaivers': emergencyWaivers,
      'scoreHistory': scoreHistory.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recommendations': recommendations.toJson(),
      if (latestPrediction != null)
        'latestPrediction': latestPrediction?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedTrustSummary$latestPrediction extends _isc.UndefinedSentinel
    implements _ig8h4uli.PredictionRecord {
  const _UndefinedTrustSummary$latestPrediction();
}

class _TrustSummaryImpl extends TrustSummary {
  _TrustSummaryImpl({
    required double currentScore,
    required int completedRides,
    required int onTimeCheckIns,
    required int validatedCancellations,
    required int confirmedNoShows,
    required int emergencyWaivers,
    required List<_iuw2hzc2.TrustScoreHistory> scoreHistory,
    required List<String> recommendations,
    _ig8h4uli.PredictionRecord? latestPrediction,
  }) : super._(
         currentScore: currentScore,
         completedRides: completedRides,
         onTimeCheckIns: onTimeCheckIns,
         validatedCancellations: validatedCancellations,
         confirmedNoShows: confirmedNoShows,
         emergencyWaivers: emergencyWaivers,
         scoreHistory: scoreHistory,
         recommendations: recommendations,
         latestPrediction: latestPrediction,
       );

  /// Returns a shallow copy of this [TrustSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TrustSummary copyWith({
    double? currentScore,
    int? completedRides,
    int? onTimeCheckIns,
    int? validatedCancellations,
    int? confirmedNoShows,
    int? emergencyWaivers,
    List<_iuw2hzc2.TrustScoreHistory>? scoreHistory,
    List<String>? recommendations,
    _ig8h4uli.PredictionRecord? latestPrediction =
        const _UndefinedTrustSummary$latestPrediction(),
  }) {
    return TrustSummary(
      currentScore: currentScore ?? this.currentScore,
      completedRides: completedRides ?? this.completedRides,
      onTimeCheckIns: onTimeCheckIns ?? this.onTimeCheckIns,
      validatedCancellations:
          validatedCancellations ?? this.validatedCancellations,
      confirmedNoShows: confirmedNoShows ?? this.confirmedNoShows,
      emergencyWaivers: emergencyWaivers ?? this.emergencyWaivers,
      scoreHistory:
          scoreHistory ?? this.scoreHistory.map((e0) => e0.copyWith()).toList(),
      recommendations:
          recommendations ?? this.recommendations.map((e0) => e0).toList(),
      latestPrediction: latestPrediction is _isc.UndefinedSentinel
          ? this.latestPrediction?.copyWith()
          : latestPrediction,
    );
  }
}

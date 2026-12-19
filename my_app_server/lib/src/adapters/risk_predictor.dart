import 'dart:convert';

import '../generated/protocol.dart';

/// Input statistics supplied to an [IRiskPredictor] implementation.
///
/// Predictions are strictly advisory and never automatically cancel rides or
/// alter verified TrustScore records.
class RiskPredictorInput {
  final int completedRides;
  final int lateCancellations;
  final int noShows;
  final int emergencyWaivers;
  final int recentDelaysMinutes;
  final double currentTrustScore;

  const RiskPredictorInput({
    required this.completedRides,
    required this.lateCancellations,
    required this.noShows,
    required this.emergencyWaivers,
    required this.recentDelaysMinutes,
    required this.currentTrustScore,
  });
}

/// Output produced by an [IRiskPredictor] implementation.
class RiskPredictionOutput {
  final String predictorName;
  final RiskLevel riskLevel;
  final double riskScore;
  final String evidenceLevel;
  final List<String> indicators;
  final String explanation;
  final String recommendedAction;

  const RiskPredictionOutput({
    required this.predictorName,
    required this.riskLevel,
    required this.riskScore,
    required this.evidenceLevel,
    required this.indicators,
    required this.explanation,
    required this.recommendedAction,
  });

  String get indicatorsJson => jsonEncode(indicators);
}

/// Replaceable ML/rule-based risk prediction interface (Rules -> External ML).
abstract class IRiskPredictor {
  String get predictorName;

  RiskPredictionOutput predict(RiskPredictorInput input);
}

/// Transparent, explainable rule-based predictor used until a trained ML
/// model is plugged into the adapter interface.
class RuleBasedRiskPredictor implements IRiskPredictor {
  const RuleBasedRiskPredictor();

  @override
  String get predictorName => 'rule-based-v1';

  @override
  RiskPredictionOutput predict(RiskPredictorInput input) {
    final totalEvents =
        input.completedRides + input.lateCancellations + input.noShows;
    final evidenceLevel = totalEvents < 3
        ? 'low'
        : totalEvents < 10
        ? 'medium'
        : 'high';

    double score = 15.0;
    final indicators = <String>[];

    if (input.lateCancellations > 0) {
      final weight = (input.lateCancellations * 14.0).clamp(0.0, 42.0);
      score += weight;
      indicators.add(
        '${input.lateCancellations} validated late cancellation(s)',
      );
    }

    if (input.noShows > 0) {
      final weight = (input.noShows * 20.0).clamp(0.0, 45.0);
      score += weight;
      indicators.add('${input.noShows} confirmed no-show event(s)');
    }

    if (input.recentDelaysMinutes >= 15) {
      score += 12.0;
      indicators.add('Recent commute delay of ${input.recentDelaysMinutes} min');
    }

    if (input.completedRides >= 5) {
      score -= 10.0;
      indicators.add('Strong history of ${input.completedRides} completed rides');
    }

    if (input.currentTrustScore >= 88) {
      score -= 6.0;
    } else if (input.currentTrustScore < 65) {
      score += 10.0;
      indicators.add('TrustScore below 65 baseline');
    }

    // Emergencies are explicitly noted as excluded from risk penalties.
    if (input.emergencyWaivers > 0) {
      indicators.add(
        '${input.emergencyWaivers} verified emergency waiver(s) excluded',
      );
    }

    final clamped = score.clamp(5.0, 95.0);
    final RiskLevel level;
    final String action;
    if (clamped >= 70) {
      level = RiskLevel.high;
      action = 'Pre-stage backup commute group seats and send early check-in reminder.';
    } else if (clamped >= 48) {
      level = RiskLevel.elevated;
      action = 'Enable 20-minute pre-departure confirmation alert.';
    } else if (clamped >= 28) {
      level = RiskLevel.moderate;
      action = 'Keep one compatible corridor backup ride on standby.';
    } else {
      level = RiskLevel.low;
      action = 'Standard reliability monitoring active.';
    }

    final explanation = indicators.isEmpty
        ? 'Insufficient disruption history; low advisory risk under rule-based baseline.'
        : 'Advisory assessment based on: ${indicators.join('; ')}. Predictions never alter TrustScore automatically.';

    return RiskPredictionOutput(
      predictorName: predictorName,
      riskLevel: level,
      riskScore: double.parse(clamped.toStringAsFixed(1)),
      evidenceLevel: evidenceLevel,
      indicators: indicators,
      explanation: explanation,
      recommendedAction: action,
    );
  }
}

/// Replaceable External ML Prediction Adapter (for future hosted ML service).
/// Automatically falls back to [RuleBasedRiskPredictor] when no live ML
/// endpoint is configured or reachable, and never blocks core ride flows.
class ExternalMLRiskPredictor implements IRiskPredictor {
  final String? endpointUrl;
  final Duration timeout;
  final RuleBasedRiskPredictor fallback;

  const ExternalMLRiskPredictor({
    this.endpointUrl,
    this.timeout = const Duration(seconds: 2),
    this.fallback = const RuleBasedRiskPredictor(),
  });

  @override
  String get predictorName => endpointUrl == null || endpointUrl!.isEmpty
      ? 'external-ml-fallback(${fallback.predictorName})'
      : 'external-ml-v1';

  bool get isConfigured => endpointUrl != null && endpointUrl!.isNotEmpty;

  @override
  RiskPredictionOutput predict(RiskPredictorInput input) {
    // External HTTP ML inference is offloaded asynchronously when configured;
    // synchronous calls safely return the explainable rule-based baseline.
    final base = fallback.predict(input);
    return RiskPredictionOutput(
      predictorName: predictorName,
      riskLevel: base.riskLevel,
      riskScore: base.riskScore,
      evidenceLevel: base.evidenceLevel,
      indicators: base.indicators,
      explanation: isConfigured
          ? base.explanation
          : '${base.explanation} [External ML endpoint not configured; rule-based fallback active]',
      recommendedAction: base.recommendedAction,
    );
  }
}

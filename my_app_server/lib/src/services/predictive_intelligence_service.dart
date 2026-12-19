import 'package:serverpod/serverpod.dart';

import '../adapters/risk_predictor.dart';
import '../generated/protocol.dart';

/// M1 — Independent Predictive Reliability Intelligence service.
///
/// Runs explainable advisory risk assessments via [IRiskPredictor].
/// Never modifies TrustScore or automatically cancels rides.
class PredictiveIntelligenceService {
  final IRiskPredictor predictor;

  const PredictiveIntelligenceService({
    this.predictor = const RuleBasedRiskPredictor(),
  });

  Future<PredictionRecord> assessUser(
    Session session, {
    required int userId,
    int? rideId,
    bool persist = true,
  }) async {
    final profile = await UserProfile.db.findById(session, userId);
    if (profile == null) {
      throw RideSureException(
        code: 'USER_NOT_FOUND',
        message: 'User profile not found for risk assessment.',
      );
    }

    final events = await ReliabilityEvent.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );

    int lateCancellations = 0;
    int noShows = 0;
    int emergencyWaivers = 0;
    for (final e in events) {
      if (e.excludedAsEmergency) {
        emergencyWaivers++;
      } else if (e.eventType == 'late_cancellation') {
        lateCancellations++;
      } else if (e.eventType == 'no_show') {
        noShows++;
      }
    }

    int recentDelayMinutes = 0;
    if (rideId != null) {
      final ride = await Ride.db.findById(session, rideId);
      recentDelayMinutes = ride?.currentDelayMinutes ?? 0;
    }

    final output = predictor.predict(
      RiskPredictorInput(
        completedRides: profile.completedRidesCount,
        lateCancellations: lateCancellations,
        noShows: noShows,
        emergencyWaivers: emergencyWaivers,
        recentDelaysMinutes: recentDelayMinutes,
        currentTrustScore: profile.trustScore,
      ),
    );

    final record = PredictionRecord(
      userId: userId,
      rideId: rideId,
      predictorName: output.predictorName,
      riskLevel: output.riskLevel,
      riskScore: output.riskScore,
      evidenceLevel: output.evidenceLevel,
      indicatorsJson: output.indicatorsJson,
      explanation: output.explanation,
      recommendedAction: output.recommendedAction,
      createdAt: DateTime.now().toUtc(),
    );

    if (!persist) return record;
    return PredictionRecord.db.insertRow(session, record);
  }

  Future<PredictionRecord?> latestForUser(Session session, int userId) {
    return PredictionRecord.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }
}

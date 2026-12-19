import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../adapters/no_show_prediction_provider.dart';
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

  /// Generates or returns a cached (<15 min) [NoShowPrediction] for a ride
  /// using the 13-feature [FastApiNoShowPredictionProvider] schema.
  Future<NoShowPrediction> predictRideNoShow(
    Session session, {
    required int rideId,
    bool forceRefresh = false,
  }) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw RideSureException(code: 'RIDE_NOT_FOUND', message: 'Ride not found.');
    }

    final now = DateTime.now().toUtc();
    if (!forceRefresh) {
      final recent = await NoShowPrediction.db.findFirstRow(
        session,
        where: (t) => t.rideId.equals(rideId),
        orderBy: (t) => t.predictionTimestamp.desc(),
      );
      if (recent != null &&
          now.difference(recent.predictionTimestamp).inMinutes < 15) {
        return recent;
      }
    }

    final driver = await UserProfile.db.findById(session, ride.driverId);
    final driverEvents = await ReliabilityEvent.db.find(
      session,
      where: (t) => t.userId.equals(ride.driverId),
    );
    final noShows = driverEvents
        .where((e) => !e.excludedAsEmergency && e.eventType == 'no_show')
        .length;
    final cancels = driverEvents
        .where(
          (e) => !e.excludedAsEmergency && e.eventType == 'late_cancellation',
        )
        .length;
    final completed = driver?.completedRidesCount ?? 0;
    final denom = completed + noShows + cancels;
    final driverNoShowRate =
        denom == 0 ? 0.05 : (noShows / denom).clamp(0.0, 1.0);

    final participants = await RideParticipant.db.find(
      session,
      where: (t) => t.rideId.equals(rideId),
    );
    final checkIns = await RideCheckIn.db.find(
      session,
      where: (t) => t.rideId.equals(rideId),
    );
    final leadHours = ride.departureTime
        .difference(ride.createdAt)
        .inHours
        .clamp(0, 720)
        .toDouble();

    final features = NoShowFeatureInput(
      bookingLeadTimeHours: leadHours,
      departureHour: ride.departureTime.hour,
      dayOfWeek: (ride.departureTime.weekday - 1).clamp(0, 6),
      historicalDriverNoShowRate: double.parse(
        driverNoShowRate.toStringAsFixed(4),
      ),
      historicalCommuterNoShowRate: 0.04,
      driverCompletedRides: completed,
      commuterCompletedRides: participants.length,
      confirmationStatus:
          ride.status == RideStatus.confirmed ||
              ride.status == RideStatus.inProgress
          ? 'CONFIRMED'
          : 'PENDING',
      checkInStatus: checkIns.isNotEmpty ? 'CHECKED_IN' : 'PENDING',
      previousCancellationCount: cancels,
      weatherCondition: 'CLEAR',
      trafficLevel: ride.currentDelayMinutes >= 15 ? 'HIGH' : 'MODERATE',
      reminderSent: 1,
    );

    final ml = FastApiNoShowPredictionProvider();
    final res = await ml.predictNoShow(features);

    final existingMeta = await NoShowModelMetadata.db.findFirstRow(
      session,
      where: (t) => t.modelVersion.equals(res.modelVersion),
    );
    if (existingMeta == null) {
      await NoShowModelMetadata.db.insertRow(
        session,
        NoShowModelMetadata(
          modelVersion: res.modelVersion,
          modelName: res.modelName,
          trainedAt: now,
          evaluationMetricsJson: jsonEncode({
            'accuracy': 0.8725,
            'balanced_accuracy': 0.4958,
            'macro_f1': 0.4847,
            'roc_auc': 0.5179,
          }),
          active: true,
          artifactReference: 'ml_service/trained_models_v2/no_show_model.joblib',
        ),
      );
    }

    return NoShowPrediction.db.insertRow(
      session,
      NoShowPrediction(
        rideId: rideId,
        driverId: ride.driverId,
        prediction: res.prediction,
        riskProbability: res.riskProbability,
        riskCategory: res.riskCategory,
        modelVersion: res.modelVersion,
        predictionSource: res.predictionSource,
        predictionTimestamp: now,
        featureSnapshotJson: jsonEncode(features.toJson()),
        explanation: res.explanation,
        status: 'active',
      ),
    );
  }

  /// Persists the verified actual outcome of a ride separately from predictions.
  Future<RideOutcome> recordRideOutcome(
    Session session, {
    required int rideId,
    required int driverId,
    required String actualOutcome,
    DateTime? actualCheckIn,
    DateTime? actualCompletion,
    String? cancellationStatus,
  }) async {
    final now = DateTime.now().toUtc();
    final existing = await RideOutcome.db.findFirstRow(
      session,
      where: (t) => t.rideId.equals(rideId),
    );
    if (existing != null) {
      return RideOutcome.db.updateRow(
        session,
        existing.copyWith(
          actualOutcome: actualOutcome,
          actualCheckIn: actualCheckIn ?? existing.actualCheckIn,
          actualCompletion: actualCompletion ?? existing.actualCompletion,
          cancellationStatus: cancellationStatus ?? existing.cancellationStatus,
          verifiedAt: now,
        ),
      );
    }
    return RideOutcome.db.insertRow(
      session,
      RideOutcome(
        rideId: rideId,
        driverId: driverId,
        actualOutcome: actualOutcome,
        actualCheckIn: actualCheckIn,
        actualCompletion: actualCompletion,
        cancellationStatus: cancellationStatus,
        verifiedAt: now,
      ),
    );
  }
}

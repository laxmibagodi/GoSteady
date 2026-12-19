import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'notification_service.dart';

/// M6 — Verified Reliability Ledger & explainable TrustScore calculation.
///
/// Only verified events alter TrustScore. Predictive risk scores and genuine
/// emergencies never automatically penalize commuters.
class TrustScoreService {
  final NotificationService notifications;

  const TrustScoreService({
    this.notifications = const NotificationService(),
  });

  static double _clampScore(double value) =>
      double.parse(value.clamp(0.0, 100.0).toStringAsFixed(1));

  /// Records a verified reliability event and updates the user's TrustScore
  /// with full audit history.
  Future<TrustScoreHistory> recordVerifiedEvent(
    Session session, {
    required int userId,
    required String eventType,
    required double baseDelta,
    required String reason,
    int? rideId,
    int? disputeId,
    bool isEmergency = false,
    bool notifyUser = true,
  }) async {
    final profile = await UserProfile.db.findById(session, userId);
    if (profile == null) {
      throw RideSureException(
        code: 'USER_NOT_FOUND',
        message: 'User profile not found for TrustScore update.',
      );
    }

    // Emergencies are explicitly logged and waived without penalty.
    final effectiveDelta = isEmergency
        ? 0.0
        : _applyFairnessWeight(
            baseDelta: baseDelta,
            completedRides: profile.completedRidesCount,
          );

    final previousScore = profile.trustScore;
    final newScore = _clampScore(previousScore + effectiveDelta);
    final appliedDelta = double.parse(
      (newScore - previousScore).toStringAsFixed(1),
    );

    await ReliabilityEvent.db.insertRow(
      session,
      ReliabilityEvent(
        userId: userId,
        rideId: rideId,
        eventType: eventType,
        impactWeight: appliedDelta,
        verified: true,
        excludedAsEmergency: isEmergency,
        note: reason,
        occurredAt: DateTime.now().toUtc(),
      ),
    );

    final history = await TrustScoreHistory.db.insertRow(
      session,
      TrustScoreHistory(
        userId: userId,
        rideId: rideId,
        disputeId: disputeId,
        previousScore: previousScore,
        newScore: newScore,
        delta: appliedDelta,
        eventType: eventType,
        reason: isEmergency ? '$reason (Emergency waiver: no penalty)' : reason,
        isVerifiedSource: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    final nextCompleted = eventType == 'ride_completed'
        ? profile.completedRidesCount + 1
        : profile.completedRidesCount;

    await UserProfile.db.updateRow(
      session,
      profile.copyWith(
        trustScore: newScore,
        completedRidesCount: nextCompleted,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    if (notifyUser && appliedDelta != 0) {
      final sign = appliedDelta > 0 ? '+' : '';
      await notifications.notifyUser(
        session,
        userId: userId,
        rideId: rideId,
        type: NotificationType.trustScoreChange,
        title: 'TrustScore updated ($sign$appliedDelta)',
        body: '$reason. New TrustScore: $newScore/100.',
        eventType: 'trust_score_updated',
      );
    }

    return history;
  }

  /// New-user fairness: soften early negative deltas so new commuters aren't
  /// disproportionately penalized before building ride history.
  double _applyFairnessWeight({
    required double baseDelta,
    required int completedRides,
  }) {
    if (baseDelta < 0 && completedRides < 3) {
      return double.parse((baseDelta * 0.6).toStringAsFixed(1));
    }
    return baseDelta;
  }

  /// Builds an explainable breakdown summary for the Reliability Dashboard.
  Future<TrustSummary> buildSummary(
    Session session, {
    required int userId,
    PredictionRecord? latestPrediction,
  }) async {
    final profile = await UserProfile.db.findById(session, userId);
    if (profile == null) {
      throw RideSureException(
        code: 'USER_NOT_FOUND',
        message: 'User profile not found.',
      );
    }

    final events = await ReliabilityEvent.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.occurredAt.desc(),
    );

    final history = await TrustScoreHistory.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 25,
    );

    int onTimeCheckIns = 0;
    int validatedCancellations = 0;
    int confirmedNoShows = 0;
    int emergencyWaivers = 0;

    for (final e in events) {
      if (e.excludedAsEmergency) {
        emergencyWaivers++;
      } else if (e.eventType == 'punctual_checkin') {
        onTimeCheckIns++;
      } else if (e.eventType == 'late_cancellation') {
        validatedCancellations++;
      } else if (e.eventType == 'no_show') {
        confirmedNoShows++;
      }
    }

    final recommendations = <String>[];
    if (validatedCancellations > 0) {
      recommendations.add(
        'Cancel at least 60 minutes before departure to give the Zero-Stranding Engine more recovery lead time.',
      );
    }
    if (confirmedNoShows > 0) {
      recommendations.add(
        'Always submit a pickup check-in or release your seat early if plans change.',
      );
    }
    if (profile.completedRidesCount < 5) {
      recommendations.add(
        'Complete 5+ verified shared rides to build full reliability confidence.',
      );
    }
    if (recommendations.isEmpty) {
      recommendations.add(
        'Excellent commute reliability! Keep checking in on time to maintain priority backup matching.',
      );
    }

    return TrustSummary(
      currentScore: profile.trustScore,
      completedRides: profile.completedRidesCount,
      onTimeCheckIns: onTimeCheckIns,
      validatedCancellations: validatedCancellations,
      confirmedNoShows: confirmedNoShows,
      emergencyWaivers: emergencyWaivers,
      scoreHistory: history,
      recommendations: recommendations,
      latestPrediction: latestPrediction,
    );
  }
}

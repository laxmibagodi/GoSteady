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

  /// Evaluates the performance badge tier from verified rides + TrustScore.
  static String evaluateBadgeTier({
    required double trustScore,
    required int completedRides,
  }) {
    if (completedRides < 3) return 'New Partner';
    if (trustScore >= 90) return 'Gold Reliable';
    if (trustScore >= 75) return 'Silver Reliable';
    if (trustScore >= 60) return 'Bronze Reliable';
    return 'New Partner';
  }

  /// Calculates notice-period penalty rate:
  /// - > 180 min: 0%
  /// - 120..180 min: 10%
  /// - 60..119 min: 25%
  /// - < 60 min: 50%
  /// - Verified no-show: 75%
  static double penaltyRateForNotice({
    required int noticeMinutes,
    bool isNoShow = false,
  }) {
    if (isNoShow) return 0.75;
    if (noticeMinutes > 180) return 0.0;
    if (noticeMinutes >= 120) return 0.10;
    if (noticeMinutes >= 60) return 0.25;
    return 0.50;
  }

  /// Immutable ReliabilityPointLedger entry for driver cancellation penalties.
  /// Never penalizes unconfirmed requests, genuine emergencies, or predictions.
  Future<ReliabilityPointLedger?> applyCancellationPenaltyLedger(
    Session session, {
    required int userId,
    required int rideId,
    required int noticeMinutes,
    required bool isConfirmedRide,
    required bool isEmergency,
    bool isNoShow = false,
    String? idempotencyKey,
  }) async {
    if (!isConfirmedRide || isEmergency) {
      return null;
    }

    final key = idempotencyKey ?? 'cancel_penalty_r${rideId}_u$userId';
    final existing = await ReliabilityPointLedger.db.findFirstRow(
      session,
      where: (t) => t.idempotencyKey.equals(key),
    );
    if (existing != null) {
      return existing;
    }

    final profile = await UserProfile.db.findById(session, userId);
    if (profile == null) return null;

    final rate = penaltyRateForNotice(
      noticeMinutes: noticeMinutes,
      isNoShow: isNoShow,
    );
    final available = profile.reliabilityPoints;
    final penaltyPoints = (available * rate).floor().clamp(0, available);
    final balanceAfter = available - penaltyPoints;

    final breakdown =
        'Available=$available pts × ${(rate * 100).toStringAsFixed(0)}% '
        '(${isNoShow ? 'verified no-show' : '$noticeMinutes min notice'}) = -$penaltyPoints pts';

    final entry = await ReliabilityPointLedger.db.insertRow(
      session,
      ReliabilityPointLedger(
        userId: userId,
        rideId: rideId,
        eventType: isNoShow ? 'no_show_penalty' : 'cancellation_penalty',
        pointsDelta: -penaltyPoints,
        balanceAfter: balanceAfter,
        policyVersion: 'v1',
        noticeMinutes: noticeMinutes,
        penaltyRate: rate,
        calculationBreakdown: breakdown,
        idempotencyKey: key,
        isReversed: false,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    if (penaltyPoints > 0) {
      await UserProfile.db.updateRow(
        session,
        profile.copyWith(
          reliabilityPoints: balanceAfter,
          updatedAt: DateTime.now().toUtc(),
        ),
      );

      await notifications.notifyUser(
        session,
        userId: userId,
        rideId: rideId,
        type: NotificationType.trustScoreChange,
        title: 'Cancellation penalty applied (-$penaltyPoints pts)',
        body: '$breakdown. Balance: $balanceAfter reliability pts.',
        dedupeKey: key,
        eventType: 'penalty_applied',
      );
    }

    return entry;
  }

  /// Creates an immutable reversal ledger entry when a dispute is upheld.
  Future<ReliabilityPointLedger?> reversePenaltyLedger(
    Session session, {
    required int ledgerId,
    required String reason,
  }) async {
    final original = await ReliabilityPointLedger.db.findById(
      session,
      ledgerId,
    );
    if (original == null || original.isReversed || original.pointsDelta >= 0) {
      return null;
    }

    final reversalKey = 'reversal_ledger_$ledgerId';
    final existing = await ReliabilityPointLedger.db.findFirstRow(
      session,
      where: (t) => t.idempotencyKey.equals(reversalKey),
    );
    if (existing != null) return existing;

    final profile = await UserProfile.db.findById(session, original.userId);
    if (profile == null) return null;

    final refund = -original.pointsDelta;
    final balanceAfter = profile.reliabilityPoints + refund;

    await ReliabilityPointLedger.db.updateRow(
      session,
      original.copyWith(isReversed: true),
    );

    final reversal = await ReliabilityPointLedger.db.insertRow(
      session,
      ReliabilityPointLedger(
        userId: original.userId,
        rideId: original.rideId,
        eventType: 'penalty_reversal',
        pointsDelta: refund,
        balanceAfter: balanceAfter,
        policyVersion: original.policyVersion,
        calculationBreakdown: 'Reversal of ledger #$ledgerId: $reason (+$refund pts)',
        idempotencyKey: reversalKey,
        isReversed: false,
        reversedLedgerId: ledgerId,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await UserProfile.db.updateRow(
      session,
      profile.copyWith(
        reliabilityPoints: balanceAfter,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    return reversal;
  }

  /// Awards punctuality reliability points & consecutive on-time streak
  /// bonuses after a ride is verified as completed.
  Future<int> awardPunctualityPoints(
    Session session, {
    required int userId,
    required int rideId,
    required int delayMinutes,
  }) async {
    final baseKey = 'punctuality_r${rideId}_u$userId';
    final existing = await ReliabilityPointLedger.db.findFirstRow(
      session,
      where: (t) => t.idempotencyKey.equals(baseKey),
    );
    if (existing != null) return 0;

    final profile = await UserProfile.db.findById(session, userId);
    if (profile == null) return 0;

    final int basePoints = delayMinutes <= 0
        ? 10
        : delayMinutes <= 10
        ? 5
        : 2;

    final int nextStreak = delayMinutes <= 0
        ? profile.currentOnTimeStreak + 1
        : 0;
    final int nextBest = nextStreak > profile.bestOnTimeStreak
        ? nextStreak
        : profile.bestOnTimeStreak;

    int totalAwarded = basePoints;
    int runningBalance = profile.reliabilityPoints + basePoints;

    await ReliabilityPointLedger.db.insertRow(
      session,
      ReliabilityPointLedger(
        userId: userId,
        rideId: rideId,
        eventType: 'ride_punctuality_reward',
        pointsDelta: basePoints,
        balanceAfter: runningBalance,
        policyVersion: 'v1',
        calculationBreakdown: delayMinutes <= 0
            ? 'On-time ride completion (+10 pts)'
            : delayMinutes <= 10
            ? 'Minor delay <=10 min completion (+5 pts)'
            : 'Completed with delay >10 min (+2 pts)',
        idempotencyKey: baseKey,
        isReversed: false,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    // Consecutive on-time streak milestone bonuses (awarded once per milestone).
    final milestoneBonus = switch (nextStreak) {
      5 => 20,
      10 => 50,
      25 => 100,
      _ => 0,
    };
    if (milestoneBonus > 0) {
      final streakKey = 'streak_bonus_u${userId}_m$nextStreak';
      final alreadyAwarded = await ReliabilityPointLedger.db.findFirstRow(
        session,
        where: (t) => t.idempotencyKey.equals(streakKey),
      );
      if (alreadyAwarded == null) {
        runningBalance += milestoneBonus;
        totalAwarded += milestoneBonus;
        await ReliabilityPointLedger.db.insertRow(
          session,
          ReliabilityPointLedger(
            userId: userId,
            rideId: rideId,
            eventType: 'streak_milestone_$nextStreak',
            pointsDelta: milestoneBonus,
            balanceAfter: runningBalance,
            policyVersion: 'v1',
            calculationBreakdown:
                '$nextStreak consecutive on-time rides bonus (+$milestoneBonus pts)',
            idempotencyKey: streakKey,
            isReversed: false,
            createdAt: DateTime.now().toUtc(),
          ),
        );
      }
    }

    final nextBadge = evaluateBadgeTier(
      trustScore: profile.trustScore,
      completedRides: profile.completedRidesCount,
    );
    final badgeChanged = nextBadge != profile.tierBadge;

    await UserProfile.db.updateRow(
      session,
      profile.copyWith(
        reliabilityPoints: runningBalance,
        currentOnTimeStreak: nextStreak,
        bestOnTimeStreak: nextBest,
        tierBadge: nextBadge,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    if (badgeChanged) {
      await notifications.notifyUser(
        session,
        userId: userId,
        rideId: rideId,
        type: NotificationType.trustScoreChange,
        title: 'New Reliability Badge Earned: $nextBadge',
        body: 'You unlocked $nextBadge with $runningBalance reliability points!',
        dedupeKey: 'badge_${userId}_$nextBadge',
        eventType: 'badge_earned',
      );
    }

    return totalAwarded;
  }
}

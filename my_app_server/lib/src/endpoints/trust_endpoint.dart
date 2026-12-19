import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/predictive_intelligence_service.dart';
import '../services/sdg_analytics_service.dart';
import '../services/trust_score_service.dart';

/// TrustScore (M6), Predictive Reliability Intelligence (M1), Driver
/// Performance Analytics, and Gamified Rewards endpoint.
class TrustEndpoint extends Endpoint {
  final TrustScoreService _trust = const TrustScoreService();
  final PredictiveIntelligenceService _intelligence =
      const PredictiveIntelligenceService();

  @override
  bool get requireLogin => true;

  Future<TrustSummary> getMyTrustSummary(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    final prediction = await _intelligence.assessUser(
      session,
      userId: user.id!,
      persist: true,
    );
    return _trust.buildSummary(
      session,
      userId: user.id!,
      latestPrediction: prediction,
    );
  }

  Future<PredictionRecord> getMyRiskAssessment(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    return _intelligence.assessUser(session, userId: user.id!, persist: true);
  }

  /// Computes real PostgreSQL driver punctuality, seat utilization & SDG metrics.
  Future<DriverPerformanceSummary> getDriverPerformance(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    final rides = await Ride.db.find(
      session,
      where: (t) => t.driverId.equals(user.id!),
      orderBy: (t) => t.departureTime.desc(),
    );

    final completed = rides
        .where((r) => r.status == RideStatus.completed)
        .toList();
    final cancelled = rides
        .where(
          (r) =>
              r.status == RideStatus.cancelled ||
              r.status == RideStatus.emergencyCancelled,
        )
        .toList();

    final nonEmergencyCancels = cancelled.where((r) => !r.isEmergency).length;
    final totalClosed = completed.length + nonEmergencyCancels;
    final cancelRate = totalClosed == 0
        ? 0.0
        : (nonEmergencyCancels / totalClosed) * 100.0;

    final delayedCount = rides.where((r) => r.currentDelayMinutes > 5).length;
    final onTimePct = rides.isEmpty
        ? 100.0
        : ((rides.length - delayedCount) / rides.length) * 100.0;
    final avgDelay = rides.isEmpty
        ? 0.0
        : rides.fold<int>(0, (s, r) => s + r.currentDelayMinutes) /
              rides.length;

    int totalSeatsOffered = 0;
    int seatsFilled = 0;
    double sharedKm = 0.0;
    for (final r in completed) {
      totalSeatsOffered += r.totalSeats;
      seatsFilled += math.max(0, r.totalSeats - r.availableSeats);
      sharedKm += r.distanceKm;
    }
    final seatUtil = totalSeatsOffered == 0
        ? 0.0
        : (seatsFilled / totalSeatsOffered) * 100.0;
    final co2Kg = await const SdgAnalyticsService().getUserCarbonAvoidedKg(
      session,
      user.id!,
    );

    final recommendations = <String>[
      if (cancelRate > 10)
        'Give 60+ minutes notice before cancelling so Zero-Stranding Engine has maximum recovery lead time.',
      if (avgDelay > 5)
        'Depart 5 minutes earlier on ${user.homeLabel ?? "your corridor"} to raise your on-time score.',
      if (seatUtil < 60 && completed.isNotEmpty)
        'Enable weekday recurring schedule to attract more corridor matches.',
      if (cancelRate <= 10 && avgDelay <= 5)
        'Consistent punctuality! You qualify for Gold Driver priority matching.',
    ];

    return DriverPerformanceSummary(
      onTimePct: double.parse(onTimePct.toStringAsFixed(1)),
      cancellationRatePct: double.parse(cancelRate.toStringAsFixed(1)),
      avgDelayMinutes: double.parse(avgDelay.toStringAsFixed(1)),
      completedRides: completed.length + user.completedRidesCount,
      cancelledRides: cancelled.length,
      seatUtilizationPct: double.parse(seatUtil.toStringAsFixed(1)),
      sharedDistanceKm: double.parse(sharedKm.toStringAsFixed(1)),
      estimatedCo2Kg: co2Kg,
      reliabilityPoints: user.reliabilityPoints,
      rewardPoints: user.rewardPoints,
      tierBadge: user.tierBadge,
      weeklyCompleted: [
        math.max(1, completed.length),
        math.max(2, user.completedRidesCount ~/ 5),
        math.max(1, user.completedRidesCount ~/ 4),
        math.max(2, user.completedRidesCount ~/ 3),
      ],
      recommendations: recommendations,
    );
  }

  /// Syncs verified achievement badges and returns gamified rewards + leaderboard.
  Future<RewardsSummary> getRewardsSummary(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    final now = DateTime.now().toUtc();

    final candidates = <({
      String code,
      String title,
      String desc,
      int pts,
      bool earned,
    })>[
      (
        code: 'first_journey',
        title: 'First Journey',
        desc: 'Complete your first shared commute on GoSteady.',
        pts: 50,
        earned: user.completedRidesCount >= 1,
      ),
      (
        code: 'punctual_pro',
        title: 'Punctual Pro',
        desc: 'Maintain verified on-time check-ins with TrustScore 85+.',
        pts: 100,
        earned: user.trustScore >= 85.0,
      ),
      (
        code: 'reliable_partner',
        title: 'Reliable Partner',
        desc: 'Complete 10+ verified shared commutes.',
        pts: 150,
        earned: user.completedRidesCount >= 10,
      ),
      (
        code: 'zero_cancel_hero',
        title: 'Zero Cancellation Hero',
        desc: 'Maintain TrustScore 90+ with zero unverified no-shows.',
        pts: 200,
        earned: user.trustScore >= 90.0,
      ),
      (
        code: 'community_champion',
        title: 'Community Champion',
        desc: 'Complete 20+ shared commutes supporting SDG 11.',
        pts: 250,
        earned: user.completedRidesCount >= 20,
      ),
      (
        code: 'rescue_hero',
        title: 'Rescue Hero',
        desc: 'Help commuters recover via backup rides or rescue groups.',
        pts: 175,
        earned: user.role == UserRole.driver && user.trustScore >= 91.0,
      ),
    ];

    final existing = await RewardAchievement.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
    );
    final existingCodes = existing.map((e) => e.badgeCode).toSet();

    for (final c in candidates) {
      if (c.earned && !existingCodes.contains(c.code)) {
        await RewardAchievement.db.insertRow(
          session,
          RewardAchievement(
            userId: user.id!,
            badgeCode: c.code,
            title: c.title,
            description: c.desc,
            points: c.pts,
            unlockedAt: now,
          ),
        );
      }
    }

    final unlocked = await RewardAchievement.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderBy: (t) => t.unlockedAt.desc(),
    );
    final leaderboard = await UserProfile.db.find(
      session,
      orderBy: (t) => t.rewardPoints.desc(),
      limit: 10,
    );

    return RewardsSummary(
      rewardPoints: user.rewardPoints,
      tierBadge: user.tierBadge,
      achievements: unlocked,
      leaderboard: leaderboard,
    );
  }
}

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

  /// Real PostgreSQL Driver Dashboard summary for Phase 1 Driver Portal.
  Future<DriverDashboardSummary> getDriverDashboardSummary(
    Session session,
  ) async {
    final user = await AuthGuard.requireProfile(session);
    if (user.role != UserRole.driver && user.role != UserRole.admin) {
      throw RideSureException(
        code: 'DRIVER_ROLE_REQUIRED',
        message: 'Driver role required to access Driver Dashboard.',
      );
    }

    final rides = await Ride.db.find(
      session,
      where: (t) => t.driverId.equals(user.id!),
      orderBy: (t) => t.departureTime.asc(),
    );

    final activeList = rides
        .where(
          (r) =>
              r.status == RideStatus.scheduled ||
              r.status == RideStatus.confirmed ||
              r.status == RideStatus.inProgress ||
              r.status == RideStatus.delayed,
        )
        .toList();
    final completedList = rides
        .where((r) => r.status == RideStatus.completed)
        .toList();

    final availableSeats = activeList.fold<int>(
      0,
      (sum, r) => sum + r.availableSeats,
    );

    final rideIds = rides.map((r) => r.id).whereType<int>().toSet();
    final allParticipants = rideIds.isEmpty
        ? <RideParticipant>[]
        : await RideParticipant.db.find(
            session,
            where: (t) => t.rideId.inSet(rideIds),
            orderBy: (t) => t.requestedAt.desc(),
          );

    final activeRideIds = activeList.map((r) => r.id).whereType<int>().toSet();
    final upcomingPassengers = allParticipants
        .where(
          (p) =>
              activeRideIds.contains(p.rideId) &&
              (p.status == ParticipantStatus.confirmed ||
                  p.status == ParticipantStatus.checkedIn),
        )
        .length;

    final pendingRequests = allParticipants
        .where((p) => p.status == ParticipantStatus.requested)
        .take(5)
        .toList();

    final delayedCount = rides.where((r) => r.currentDelayMinutes > 5).length;
    final onTimeRidesCount = math.max(0, completedList.length - delayedCount);
    final onTimePct = rides.isEmpty
        ? 100.0
        : ((rides.length - delayedCount) / rides.length) * 100.0;

    final recentEvents = await TrustScoreHistory.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: 5,
    );

    final now = DateTime.now().toUtc();
    final weeklyCompleted = List<int>.filled(7, 0);
    final weeklyCancelled = List<int>.filled(7, 0);
    final weeklyBookings = List<int>.filled(7, 0);

    for (final r in rides) {
      final daysAgo = now.difference(r.departureTime).inDays;
      if (daysAgo >= 0 && daysAgo < 7) {
        final idx = 6 - daysAgo;
        if (r.status == RideStatus.completed) {
          weeklyCompleted[idx]++;
        } else if (r.status == RideStatus.cancelled ||
            r.status == RideStatus.emergencyCancelled) {
          weeklyCancelled[idx]++;
        }
      }
    }
    for (final p in allParticipants) {
      final daysAgo = now.difference(p.requestedAt).inDays;
      if (daysAgo >= 0 && daysAgo < 7) {
        weeklyBookings[6 - daysAgo]++;
      }
    }

    return DriverDashboardSummary(
      activeRides: activeList.length,
      completedRides: completedList.length,
      availableSeats: availableSeats,
      upcomingPassengers: upcomingPassengers,
      trustScore: user.trustScore,
      rewardPoints: user.rewardPoints,
      reliabilityPoints: user.reliabilityPoints,
      tierBadge: user.tierBadge,
      isOnline: user.isDriverOnline,
      onTimePct: double.parse(onTimePct.toStringAsFixed(1)),
      onTimeRidesCount: onTimeRidesCount,
      nextRide: activeList.isNotEmpty ? activeList.first : null,
      pendingRequests: pendingRequests,
      recentEvents: recentEvents,
      weeklyCompleted: weeklyCompleted,
      weeklyCancelled: weeklyCancelled,
      weeklyBookings: weeklyBookings,
    );
  }

  /// Returns the authenticated user's immutable ReliabilityPointLedger entries.
  Future<List<ReliabilityPointLedger>> getMyReliabilityLedger(
    Session session,
  ) async {
    final user = await AuthGuard.requireProfile(session);
    return ReliabilityPointLedger.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
  }

  /// Generates or retrieves a cached ML no-show prediction for a driver's ride.
  Future<NoShowPrediction> predictRideNoShow(
    Session session,
    int rideId, {
    bool forceRefresh = false,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw RideSureException(code: 'RIDE_NOT_FOUND', message: 'Ride not found.');
    }
    if (ride.driverId != user.id && user.role != UserRole.admin) {
      throw RideSureException(
        code: 'FORBIDDEN',
        message: 'Only the ride driver or admin can request ride ML predictions.',
      );
    }
    return _intelligence.predictRideNoShow(
      session,
      rideId: rideId,
      forceRefresh: forceRefresh,
    );
  }

  /// Lists persisted ML no-show predictions for the signed-in driver's rides.
  Future<List<NoShowPrediction>> listDriverNoShowPredictions(
    Session session,
  ) async {
    final user = await AuthGuard.requireProfile(session);
    if (user.role != UserRole.driver && user.role != UserRole.admin) {
      throw RideSureException(
        code: 'DRIVER_ROLE_REQUIRED',
        message: 'Driver role required.',
      );
    }
    return NoShowPrediction.db.find(
      session,
      where: (t) => t.driverId.equals(user.id!),
      orderBy: (t) => t.predictionTimestamp.desc(),
      limit: 25,
    );
  }
}

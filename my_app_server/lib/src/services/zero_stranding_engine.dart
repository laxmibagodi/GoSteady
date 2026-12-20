import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'notification_service.dart';
import 'rescue_network_service.dart';
import 'ride_lifecycle_service.dart';
import 'trust_score_service.dart';

/// M2 — Zero-Stranding Engine (Flagship Recovery Orchestrator).
///
/// Handles the complete cancellation-to-recovery pipeline:
/// 1. Idempotent disruption & unique [RecoveryRequest] creation.
/// 2. Identification of all affected confirmed/checked-in passengers.
/// 3. Route/time/capacity/detour matching & ranked recommendations.
/// 4. Explicit passenger consent (never auto-assigns without acceptance).
/// 5. Atomic transactional seat revalidation & reservation on acceptance.
/// 6. Rescue Network Service fallback when individual rides lack capacity.
/// 7. Event-driven notifications & live Serverpod stream updates.
class ZeroStrandingEngine {
  final RideLifecycleService lifecycle;
  final RescueNetworkService rescueNetwork;
  final NotificationService notifications;
  final TrustScoreService trustScores;

  const ZeroStrandingEngine({
    this.lifecycle = const RideLifecycleService(),
    this.rescueNetwork = const RescueNetworkService(),
    this.notifications = const NotificationService(),
    this.trustScores = const TrustScoreService(),
  });

  /// Cancels a ride (or records a breakdown/SOS disruption) and immediately
  /// orchestrates Zero-Stranding recovery for all affected passengers.
  Future<RecoverySnapshot> triggerDisruptionAndRecover(
    Session session, {
    required UserProfile actor,
    required int rideId,
    required DisruptionType disruptionType,
    required String reason,
    bool isEmergency = false,
  }) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw RideSureException(
        code: 'RIDE_NOT_FOUND',
        message: 'Ride not found.',
      );
    }

    if (ride.driverId != actor.id &&
        actor.role != UserRole.admin &&
        !isEmergency) {
      throw RideSureException(
        code: 'FORBIDDEN',
        message: 'Only the driver or admin can cancel this ride.',
      );
    }

    // Idempotency: return existing recovery snapshot if already initiated.
    final existingRequest = await RecoveryRequest.db.findFirstRow(
      session,
      where: (t) => t.originalRideId.equals(rideId),
    );
    if (existingRequest != null) {
      return getRecoverySnapshot(session, existingRequest.id!);
    }

    final now = DateTime.now().toUtc();
    final leadTimeMinutes = ride.departureTime.difference(now).inMinutes;

    // 1. Update ride status safely.
    final nextRideStatus =
        isEmergency ||
            disruptionType == DisruptionType.vehicleBreakdown ||
            disruptionType == DisruptionType.emergencySos
        ? RideStatus.emergencyCancelled
        : RideStatus.cancelled;

    final updatedRide = await Ride.db.updateRow(
      session,
      ride.copyWith(
        status: nextRideStatus,
        cancellationReason: reason.trim(),
        isEmergency: isEmergency || nextRideStatus == RideStatus.emergencyCancelled,
        updatedAt: now,
      ),
    );

    // 2. Identify all confirmed or checked-in passengers.
    final affected = await RideParticipant.db.find(
      session,
      where: (t) =>
          t.rideId.equals(rideId) &
          (t.status.equals(ParticipantStatus.confirmed) |
              t.status.equals(ParticipantStatus.checkedIn)),
    );

    for (final p in affected) {
      await RideParticipant.db.updateRow(
        session,
        p.copyWith(status: ParticipantStatus.disrupted),
      );
    }

    // 3. Persist disruption & unique recovery request.
    final disruption = await RideDisruption.db.insertRow(
      session,
      RideDisruption(
        rideId: rideId,
        reportedByUserId: actor.id!,
        disruptionType: disruptionType,
        reason: reason.trim(),
        isEmergency: updatedRide.isEmergency,
        affectedPassengerCount: affected.length,
        leadTimeMinutes: leadTimeMinutes,
        createdAt: now,
      ),
    );

    var request = await RecoveryRequest.db.insertRow(
      session,
      RecoveryRequest(
        disruptionId: disruption.id!,
        originalRideId: rideId,
        status: affected.isEmpty
            ? RecoveryStatus.recovered
            : RecoveryStatus.searching,
        affectedPassengers: affected.length,
        recoveredPassengers: 0,
        rescueFallbackUsed: false,
        startedAt: now,
        completedAt: affected.isEmpty ? now : null,
        summaryMessage: affected.isEmpty
            ? 'Ride cancelled with no affected passengers.'
            : 'Your ride has been disrupted. RideSure is finding your alternative commute.',
      ),
    );

    // 4. TrustScore impact: waive penalty for genuine emergencies.
    if (ride.driverId == actor.id && disruptionType != DisruptionType.severeDelay) {
      if (updatedRide.isEmergency) {
        await trustScores.recordVerifiedEvent(
          session,
          userId: actor.id!,
          rideId: rideId,
          eventType: 'emergency_waived',
          baseDelta: 0.0,
          isEmergency: true,
          reason: 'Emergency disruption reported: ${reason.trim()}',
          notifyUser: false,
        );
      } else if (leadTimeMinutes < 120) {
        await trustScores.recordVerifiedEvent(
          session,
          userId: actor.id!,
          rideId: rideId,
          eventType: 'late_cancellation',
          baseDelta: leadTimeMinutes < 30 ? -6.0 : -3.5,
          reason: 'Cancelled confirmed ride with $leadTimeMinutes min lead time',
        );
      }
      await trustScores.applyCancellationPenaltyLedger(
        session,
        userId: actor.id!,
        rideId: rideId,
        noticeMinutes: leadTimeMinutes,
        isConfirmedRide:
            affected.isNotEmpty || ride.status == RideStatus.confirmed,
        isEmergency: updatedRide.isEmergency,
      );
    }

    // 5. Log audit event.
    await RideEvent.db.insertRow(
      session,
      RideEvent(
        rideId: rideId,
        actorUserId: actor.id,
        eventType: 'disruption_${disruptionType.name}',
        summary:
            'Disruption triggered (${disruptionType.name}): ${affected.length} passenger(s) affected.',
        createdAt: now,
      ),
    );

    // 6. Search compatible rides and build ranked recommendations per passenger.
    final createdRecs = <BackupRideRecommendation>[];
    int passengersWithIndividualMatch = 0;

    for (final passengerRow in affected) {
      final matches = await lifecycle.searchCompatibleRides(
        session,
        pickupLat: passengerRow.pickupLat,
        pickupLng: passengerRow.pickupLng,
        dropLat: passengerRow.dropLat,
        dropLng: passengerRow.dropLng,
        desiredDeparture: ride.departureTime,
        corridorCode: ride.corridorCode,
        excludeRideId: rideId,
        excludeDriverId: passengerRow.passengerId,
        maxWindowMinutes: 180,
        maxDetourKm: 8.0,
      );

      if (matches.isNotEmpty) {
        passengersWithIndividualMatch++;
      }

      final ranked = List<RideMatchResult>.from(matches)
        ..sort((a, b) => _reliabilityRankScore(b).compareTo(_reliabilityRankScore(a)));
      final topMatches = ranked.take(3).toList();
      for (var i = 0; i < topMatches.length; i++) {
        final m = topMatches[i];
        final rec = await BackupRideRecommendation.db.insertRow(
          session,
          BackupRideRecommendation(
            recoveryRequestId: request.id!,
            passengerId: passengerRow.passengerId,
            candidateRideId: m.ride.id!,
            driverName: m.driverName,
            driverTrustScore: m.driverTrustScore,
            pickupPoint: m.ride.originLabel,
            departureTime: m.ride.departureTime,
            estimatedArrivalTime: m.ride.estimatedArrivalTime,
            availableSeatsSnapshot: m.ride.availableSeats,
            routeOverlapPct: m.routeOverlapPct,
            additionalDetourKm: m.estimatedDetourKm,
            compatibilityScore: m.compatibilityScore,
            explanation: m.explanation,
            rank: i + 1,
            isRescueGroupOption: false,
            status: RecommendationStatus.pending,
            expiresAt: now.add(const Duration(minutes: 30)),
            createdAt: now,
          ),
        );
        createdRecs.add(rec);
      }

      await notifications.notifyUser(
        session,
        userId: passengerRow.passengerId,
        rideId: rideId,
        recoveryRequestId: request.id,
        type: updatedRide.isEmergency
            ? NotificationType.emergencyAlert
            : NotificationType.rideCancelled,
        title: updatedRide.isEmergency
            ? 'Emergency ride disruption'
            : 'Ride disrupted — backup options ready',
        body: topMatches.isNotEmpty
            ? 'Your ride "${ride.title}" was disrupted. RideSure found ${topMatches.length} backup option(s) for your consent.'
            : 'Your ride "${ride.title}" was disrupted. Activating the Commute Rescue Network to find a group fallback.',
        dedupeKey: 'disruption_${rideId}_${passengerRow.passengerId}',
        eventType: 'ride_disrupted',
        payloadJson: jsonEncode({'recoveryRequestId': request.id}),
        broadcastToAdmin: true,
      );
    }

    // 7. Rescue Network fallback if any passenger lacks a suitable individual ride.
    CommuteBackupGroup? fallbackGroup;
    bool rescueFallbackUsed = false;
    if (affected.isNotEmpty &&
        passengersWithIndividualMatch < affected.length) {
      rescueFallbackUsed = true;
      fallbackGroup = await rescueNetwork.findFallbackGroupForCorridor(
        session,
        corridorCode: ride.corridorCode,
        requiredSeats: affected.length - passengersWithIndividualMatch,
      );
    }

    // 8. Update recovery status & broadcast live progress.
    final nextStatus = affected.isEmpty
        ? RecoveryStatus.recovered
        : rescueFallbackUsed && createdRecs.isEmpty
        ? (fallbackGroup != null
              ? RecoveryStatus.rescueFallback
              : RecoveryStatus.failed)
        : RecoveryStatus.recommendationsSent;

    final summaryMessage = affected.isEmpty
        ? 'Ride cancelled with no affected passengers.'
        : nextStatus == RecoveryStatus.rescueFallback
        ? 'Individual backup rides full. Rescue Network activated group "${fallbackGroup?.name ?? "corridor backup"}".'
        : nextStatus == RecoveryStatus.failed
        ? 'No compatible rides or backup groups available right now. Emergency contact advised.'
        : 'Found ${createdRecs.length} compatible backup recommendation(s) across ${affected.length} affected passenger(s). Awaiting consent.';

    request = await RecoveryRequest.db.updateRow(
      session,
      request.copyWith(
        status: nextStatus,
        rescueFallbackUsed: rescueFallbackUsed,
        fallbackGroupId: fallbackGroup?.id,
        summaryMessage: summaryMessage,
      ),
    );

    await notifications.publishEvent(
      session,
      eventType: 'recovery_status_changed',
      rideId: rideId,
      recoveryRequestId: request.id,
      title: 'Zero-Stranding Recovery Active',
      message: summaryMessage,
      broadcastToAdmin: true,
    );

    return RecoverySnapshot(
      request: request,
      disruption: disruption,
      originalRide: updatedRide,
      recommendations: createdRecs,
      fallbackGroup: fallbackGroup,
      affectedParticipants: await RideParticipant.db.find(
        session,
        where: (t) => t.rideId.equals(rideId),
      ),
    );
  }

  /// Passenger explicitly accepts or rejects a backup recommendation.
  /// Acceptance revalidates seat availability inside an atomic transaction.
  Future<RecoverySnapshot> respondToRecommendation(
    Session session, {
    required UserProfile passenger,
    required int recommendationId,
    required bool accept,
  }) async {
    final rec = await BackupRideRecommendation.db.findById(
      session,
      recommendationId,
    );
    if (rec == null) {
      throw RideSureException(
        code: 'RECOMMENDATION_NOT_FOUND',
        message: 'Backup recommendation not found.',
      );
    }

    if (rec.passengerId != passenger.id && passenger.role != UserRole.admin) {
      throw RideSureException(
        code: 'FORBIDDEN',
        message: 'You can only respond to your own backup recommendations.',
      );
    }

    if (rec.status != RecommendationStatus.pending) {
      throw RideSureException(
        code: 'ALREADY_RESPONDED',
        message: 'This recommendation is already ${rec.status.name}.',
      );
    }

    final now = DateTime.now().toUtc();
    if (rec.expiresAt.isBefore(now)) {
      await BackupRideRecommendation.db.updateRow(
        session,
        rec.copyWith(status: RecommendationStatus.expired, respondedAt: now),
      );
      throw RideSureException(
        code: 'RECOMMENDATION_EXPIRED',
        message: 'This backup recommendation has expired. Please refresh options.',
      );
    }

    final request = await RecoveryRequest.db.findById(
      session,
      rec.recoveryRequestId,
    );
    if (request == null) {
      throw RideSureException(
        code: 'RECOVERY_NOT_FOUND',
        message: 'Recovery request not found.',
      );
    }

    if (!accept) {
      await BackupRideRecommendation.db.updateRow(
        session,
        rec.copyWith(status: RecommendationStatus.rejected, respondedAt: now),
      );
      return getRecoverySnapshot(session, request.id!);
    }

    // Revalidate passenger's original disrupted participation.
    final originalParticipation = await RideParticipant.db.findFirstRow(
      session,
      where: (t) =>
          t.rideId.equals(request.originalRideId) &
          t.passengerId.equals(rec.passengerId),
    );
    if (originalParticipation == null) {
      throw RideSureException(
        code: 'PARTICIPATION_NOT_FOUND',
        message: 'Original ride reservation not found.',
      );
    }

    if (originalParticipation.status == ParticipantStatus.recovered) {
      throw RideSureException(
        code: 'ALREADY_RECOVERED',
        message: 'You have already confirmed a replacement ride.',
      );
    }

    // Revalidate and atomically reserve seat on candidate backup ride.
    final replacementParticipant = await lifecycle.reserveSeatAtomically(
      session,
      rideId: rec.candidateRideId,
      passenger: passenger,
      pickupLabel: originalParticipation.pickupLabel,
      pickupLat: originalParticipation.pickupLat,
      pickupLng: originalParticipation.pickupLng,
      dropLabel: originalParticipation.dropLabel,
      dropLat: originalParticipation.dropLat,
      dropLng: originalParticipation.dropLng,
      autoConfirm: true,
      isBackupReplacement: true,
      replacedFromRideId: request.originalRideId,
    );

    // Mark recommendation accepted and supersede sibling pending options.
    await BackupRideRecommendation.db.updateRow(
      session,
      rec.copyWith(status: RecommendationStatus.accepted, respondedAt: now),
    );
    final siblingRecs = await BackupRideRecommendation.db.find(
      session,
      where: (t) =>
          t.recoveryRequestId.equals(request.id!) &
          t.passengerId.equals(rec.passengerId) &
          t.id.notEquals(rec.id!) &
          t.status.equals(RecommendationStatus.pending),
    );
    for (final s in siblingRecs) {
      await BackupRideRecommendation.db.updateRow(
        session,
        s.copyWith(status: RecommendationStatus.superseded, respondedAt: now),
      );
    }

    // Update original participation to recovered.
    await RideParticipant.db.updateRow(
      session,
      originalParticipation.copyWith(status: ParticipantStatus.recovered),
    );

    // Recompute recovery request progress & average recovery time.
    final recoveredCount = request.recoveredPassengers + 1;
    final allRecovered = recoveredCount >= request.affectedPassengers;
    final recoverySeconds = now
        .difference(request.startedAt)
        .inMilliseconds
        .clamp(0, 86400000) /
        1000.0;
    final prevAvg = request.avgRecoverySeconds ?? 0.0;
    final newAvg =
        ((prevAvg * request.recoveredPassengers) + recoverySeconds) /
        recoveredCount;

    final nextStatus = allRecovered
        ? RecoveryStatus.recovered
        : RecoveryStatus.partiallyRecovered;

    await RecoveryRequest.db.updateRow(
      session,
      request.copyWith(
        recoveredPassengers: recoveredCount,
        status: nextStatus,
        completedAt: allRecovered ? now : null,
        avgRecoverySeconds: double.parse(newAvg.toStringAsFixed(1)),
        summaryMessage: allRecovered
            ? 'All $recoveredCount affected passenger(s) safely recovered.'
            : '$recoveredCount of ${request.affectedPassengers} passenger(s) recovered. Remaining recommendations active.',
      ),
    );

    // Notify both passenger and replacement driver.
    final candidateRide = await Ride.db.findById(session, rec.candidateRideId);
    await notifications.notifyUser(
      session,
      userId: rec.passengerId,
      rideId: rec.candidateRideId,
      recoveryRequestId: request.id,
      type: NotificationType.replacementConfirmed,
      title: 'Backup ride confirmed!',
      body:
          'You are confirmed on "${candidateRide?.title ?? "replacement ride"}" with ${rec.driverName}.',
      eventType: 'replacement_confirmed',
      payloadJson: jsonEncode({'participantId': replacementParticipant.id}),
      broadcastToAdmin: true,
    );

    if (candidateRide != null) {
      await notifications.notifyUser(
        session,
        userId: candidateRide.driverId,
        rideId: candidateRide.id,
        recoveryRequestId: request.id,
        type: NotificationType.passengerAccepted,
        title: 'Zero-Stranding passenger added',
        body:
            '${passenger.fullName} joined your ride via RideSure recovery (${candidateRide.availableSeats} seat(s) left).',
        eventType: 'backup_passenger_joined',
      );
    }

    return getRecoverySnapshot(session, request.id!);
  }

  Future<RecoverySnapshot> getRecoverySnapshot(
    Session session,
    int recoveryRequestId,
  ) async {
    final request = await RecoveryRequest.db.findById(
      session,
      recoveryRequestId,
    );
    if (request == null) {
      throw RideSureException(
        code: 'RECOVERY_NOT_FOUND',
        message: 'Recovery request not found.',
      );
    }

    final disruption = await RideDisruption.db.findById(
      session,
      request.disruptionId,
    );
    final originalRide = await Ride.db.findById(
      session,
      request.originalRideId,
    );
    final recs = await BackupRideRecommendation.db.find(
      session,
      where: (t) => t.recoveryRequestId.equals(request.id!),
      orderByList: (t) => [t.passengerId.asc(), t.rank.asc()],
    );
    final fallbackGroup = request.fallbackGroupId == null
        ? null
        : await CommuteBackupGroup.db.findById(
            session,
            request.fallbackGroupId!,
          );
    final participants = await RideParticipant.db.find(
      session,
      where: (t) => t.rideId.equals(request.originalRideId),
    );

    return RecoverySnapshot(
      request: request,
      disruption: disruption!,
      originalRide: originalRide!,
      recommendations: recs,
      fallbackGroup: fallbackGroup,
      affectedParticipants: participants,
    );
  }

  Future<List<RecoverySnapshot>> listActiveRecoveries(Session session) async {
    final requests = await RecoveryRequest.db.find(
      session,
      orderBy: (t) => t.startedAt.desc(),
      limit: 15,
    );
    final snapshots = <RecoverySnapshot>[];
    for (final r in requests) {
      snapshots.add(await getRecoverySnapshot(session, r.id!));
    }
    return snapshots;
  }

  /// Reliability-priority ranking formula:
  /// 0.50 * DriverReliabilityScore + 0.20 * RouteCompatibilityScore +
  /// 0.15 * DepartureTimeScore + 0.10 * ETAScore + 0.05 * AvailabilityScore
  static double _reliabilityRankScore(RideMatchResult m) {
    final reliability = m.driverTrustScore.clamp(0.0, 100.0);
    final routeCompat = m.routeOverlapPct.clamp(0.0, 100.0);
    final timeCompat = (100.0 - (m.timeDiffMinutes.abs() * 0.8)).clamp(
      0.0,
      100.0,
    );
    final etaCompat = (100.0 - (m.estimatedDetourKm * 10.0)).clamp(0.0, 100.0);
    final availScore = (m.ride.availableSeats * 25.0).clamp(0.0, 100.0);
    return (0.50 * reliability) +
        (0.20 * routeCompat) +
        (0.15 * timeCompat) +
        (0.10 * etaCompat) +
        (0.05 * availScore);
  }
}

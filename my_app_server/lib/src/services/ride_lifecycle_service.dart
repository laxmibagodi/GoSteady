import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../adapters/routing_provider.dart';
import '../generated/protocol.dart';
import 'notification_service.dart';
import 'sdg_analytics_service.dart';
import 'trust_score_service.dart';

/// M5 — Ride Lifecycle Service.
///
/// Enforces valid ride state transitions, route matching, passenger requests,
/// driver confirmations, check-ins, completion, and concurrency-safe atomic
/// seat reservations using PostgreSQL transactions and `LockMode.forUpdate`.
class RideLifecycleService {
  final IRoutingProvider routing;
  final NotificationService notifications;
  final TrustScoreService trustScores;
  final SdgAnalyticsService sdgAnalytics;

  const RideLifecycleService({
    this.routing = const MockRoutingProvider(),
    this.notifications = const NotificationService(),
    this.trustScores = const TrustScoreService(),
    this.sdgAnalytics = const SdgAnalyticsService(),
  });

  static const Set<RideStatus> activeBookableStatuses = {
    RideStatus.scheduled,
    RideStatus.confirmed,
    RideStatus.delayed,
  };

  /// Validates state machine transitions so invalid updates are rejected.
  static bool canTransition(RideStatus from, RideStatus to) {
    if (from == to) return true;
    switch (from) {
      case RideStatus.scheduled:
        return to == RideStatus.confirmed ||
            to == RideStatus.inProgress ||
            to == RideStatus.delayed ||
            to == RideStatus.cancelled ||
            to == RideStatus.emergencyCancelled;
      case RideStatus.confirmed:
        return to == RideStatus.inProgress ||
            to == RideStatus.delayed ||
            to == RideStatus.cancelled ||
            to == RideStatus.emergencyCancelled;
      case RideStatus.delayed:
        return to == RideStatus.confirmed ||
            to == RideStatus.inProgress ||
            to == RideStatus.cancelled ||
            to == RideStatus.emergencyCancelled;
      case RideStatus.inProgress:
        return to == RideStatus.completed ||
            to == RideStatus.delayed ||
            to == RideStatus.emergencyCancelled;
      case RideStatus.completed:
      case RideStatus.cancelled:
      case RideStatus.emergencyCancelled:
        return false;
    }
  }

  Future<Ride> createRide(
    Session session, {
    required UserProfile driver,
    required String title,
    required String corridorCode,
    required String originLabel,
    required double originLat,
    required double originLng,
    required String destinationLabel,
    required double destinationLat,
    required double destinationLng,
    required DateTime departureTime,
    required int totalSeats,
    int? vehicleId,
    int? routeId,
    bool isRecurring = false,
    String? recurrenceDays,
    double maxDetourKm = 3.0,
  }) async {
    if (totalSeats < 1 || totalSeats > 6) {
      throw RideSureException(
        code: 'INVALID_SEATS',
        message: 'Total seats must be between 1 and 6.',
      );
    }

    final estimate = routing.estimateRoute(
      originLat: originLat,
      originLng: originLng,
      destinationLat: destinationLat,
      destinationLng: destinationLng,
    );

    final now = DateTime.now().toUtc();
    final depUtc = departureTime.toUtc();
    final etaUtc = depUtc.add(Duration(minutes: estimate.estimatedMinutes));

    final ride = await Ride.db.insertRow(
      session,
      Ride(
        driverId: driver.id!,
        vehicleId: vehicleId,
        routeId: routeId,
        title: title.trim(),
        corridorCode: corridorCode.trim(),
        originLabel: originLabel.trim(),
        originLat: originLat,
        originLng: originLng,
        destinationLabel: destinationLabel.trim(),
        destinationLat: destinationLat,
        destinationLng: destinationLng,
        distanceKm: estimate.distanceKm,
        departureTime: depUtc,
        estimatedArrivalTime: etaUtc,
        isRecurring: isRecurring,
        recurrenceDays: recurrenceDays,
        totalSeats: totalSeats,
        availableSeats: totalSeats,
        maxDetourKm: maxDetourKm.clamp(0.5, 15.0),
        status: RideStatus.confirmed,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await _logEvent(
      session,
      rideId: ride.id!,
      actorUserId: driver.id,
      eventType: 'ride_created',
      summary: '${driver.fullName} published "${ride.title}" with $totalSeats seats.',
    );

    return ride;
  }

  /// Finds compatible active rides ranked by overlap, time, detour, and TrustScore.
  Future<List<RideMatchResult>> searchCompatibleRides(
    Session session, {
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    DateTime? desiredDeparture,
    String? corridorCode,
    int? excludeRideId,
    int? excludeDriverId,
    int maxWindowMinutes = 120,
    double maxDetourKm = 6.0,
  }) async {
    final candidates = await Ride.db.find(
      session,
      where: (t) {
        var expr =
            t.status.inSet(activeBookableStatuses) &
            t.availableSeats.notEquals(0);
        if (corridorCode != null && corridorCode.trim().isNotEmpty) {
          expr = expr & t.corridorCode.equals(corridorCode.trim());
        }
        if (excludeRideId != null) {
          expr = expr & t.id.notEquals(excludeRideId);
        }
        if (excludeDriverId != null) {
          expr = expr & t.driverId.notEquals(excludeDriverId);
        }
        return expr;
      },
      orderBy: (t) => t.departureTime.asc(),
      limit: 50,
    );

    if (candidates.isEmpty) return [];

    final driverIds = candidates.map((r) => r.driverId).toSet();
    final drivers = await UserProfile.db.find(
      session,
      where: (t) => t.id.inSet(driverIds),
    );
    final driverMap = {for (final d in drivers) d.id!: d};

    final results = <RideMatchResult>[];
    for (final ride in candidates) {
      if (ride.availableSeats <= 0) continue;

      final timeDiff = desiredDeparture == null
          ? 0
          : ride.departureTime
                .difference(desiredDeparture.toUtc())
                .inMinutes
                .abs();
      if (desiredDeparture != null && timeDiff > maxWindowMinutes) {
        continue;
      }

      final metrics = routing.evaluateCompatibility(
        rideOriginLat: ride.originLat,
        rideOriginLng: ride.originLng,
        rideDestLat: ride.destinationLat,
        rideDestLng: ride.destinationLng,
        rideDistanceKm: ride.distanceKm,
        pickupLat: pickupLat,
        pickupLng: pickupLng,
        dropLat: dropLat,
        dropLng: dropLng,
      );

      final effectiveMaxDetour = math.max(maxDetourKm, ride.maxDetourKm);
      if (metrics.additionalDetourKm > effectiveMaxDetour) {
        continue;
      }

      final driver = driverMap[ride.driverId];
      final trustScore = driver?.trustScore ?? 80.0;
      final timeScore = desiredDeparture == null
          ? 100.0
          : (100.0 - (timeDiff / maxWindowMinutes) * 65.0).clamp(15.0, 100.0);
      final seatBonus = ride.availableSeats >= 2 ? 100.0 : 80.0;

      final compatibility =
          (metrics.routeOverlapPct * 0.45) +
          (timeScore * 0.25) +
          (trustScore * 0.20) +
          (seatBonus * 0.10);

      final explanation =
          '${metrics.routeOverlapPct.toStringAsFixed(0)}% route overlap, '
          '+${metrics.additionalDetourKm.toStringAsFixed(1)} km detour, '
          '${desiredDeparture == null ? "flexible timing" : "${timeDiff}m time difference"}, '
          'driver TrustScore ${trustScore.toStringAsFixed(0)}.';

      results.add(
        RideMatchResult(
          ride: ride,
          driverName: driver?.fullName ?? 'RideSure Driver',
          driverTrustScore: trustScore,
          routeOverlapPct: metrics.routeOverlapPct,
          timeDiffMinutes: timeDiff,
          estimatedDetourKm: metrics.additionalDetourKm,
          compatibilityScore: double.parse(
            compatibility.clamp(0.0, 100.0).toStringAsFixed(1),
          ),
          explanation: explanation,
        ),
      );
    }

    results.sort(
      (a, b) => b.compatibilityScore.compareTo(a.compatibilityScore),
    );
    return results;
  }

  /// Atomically reserves a seat for a passenger inside a PostgreSQL transaction
  /// with row-level `LockMode.forUpdate`. Prevents over-allocation and duplicate
  /// reservations under simultaneous requests.
  Future<RideParticipant> reserveSeatAtomically(
    Session session, {
    required int rideId,
    required UserProfile passenger,
    required String pickupLabel,
    required double pickupLat,
    required double pickupLng,
    required String dropLabel,
    required double dropLat,
    required double dropLng,
    bool autoConfirm = true,
    bool isBackupReplacement = false,
    int? replacedFromRideId,
  }) async {
    return session.db.transaction((tx) async {
      final ride = await Ride.db.findById(
        session,
        rideId,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );

      if (ride == null) {
        throw RideSureException(
          code: 'RIDE_NOT_FOUND',
          message: 'Ride not found.',
        );
      }

      if (!activeBookableStatuses.contains(ride.status)) {
        throw RideSureException(
          code: 'RIDE_NOT_ACTIVE',
          message: 'This ride is no longer accepting passengers.',
        );
      }

      if (ride.driverId == passenger.id) {
        throw RideSureException(
          code: 'SELF_JOIN',
          message: 'Drivers cannot join their own ride as a passenger.',
        );
      }

      final existing = await RideParticipant.db.findFirstRow(
        session,
        where: (t) =>
            t.rideId.equals(rideId) & t.passengerId.equals(passenger.id!),
        transaction: tx,
      );

      if (existing != null &&
          existing.status != ParticipantStatus.cancelled &&
          existing.status != ParticipantStatus.disrupted) {
        throw RideSureException(
          code: 'ALREADY_JOINED',
          message: 'You already have an active reservation on this ride.',
        );
      }

      if (ride.availableSeats <= 0) {
        throw RideSureException(
          code: 'RIDE_FULL',
          message: 'No seats remain on this ride.',
        );
      }

      final metrics = routing.evaluateCompatibility(
        rideOriginLat: ride.originLat,
        rideOriginLng: ride.originLng,
        rideDestLat: ride.destinationLat,
        rideDestLng: ride.destinationLng,
        rideDistanceKm: ride.distanceKm,
        pickupLat: pickupLat,
        pickupLng: pickupLng,
        dropLat: dropLat,
        dropLng: dropLng,
      );

      final now = DateTime.now().toUtc();
      final nextStatus = autoConfirm
          ? ParticipantStatus.confirmed
          : ParticipantStatus.requested;

      final RideParticipant participant;
      if (existing != null) {
        participant = await RideParticipant.db.updateRow(
          session,
          existing.copyWith(
            pickupLabel: pickupLabel.trim(),
            pickupLat: pickupLat,
            pickupLng: pickupLng,
            dropLabel: dropLabel.trim(),
            dropLat: dropLat,
            dropLng: dropLng,
            status: nextStatus,
            isBackupReplacement: isBackupReplacement,
            replacedFromRideId: replacedFromRideId,
            detourKm: metrics.additionalDetourKm,
            confirmedAt: autoConfirm ? now : null,
            cancelledAt: null,
          ),
          transaction: tx,
        );
      } else {
        participant = await RideParticipant.db.insertRow(
          session,
          RideParticipant(
            rideId: rideId,
            passengerId: passenger.id!,
            pickupLabel: pickupLabel.trim(),
            pickupLat: pickupLat,
            pickupLng: pickupLng,
            dropLabel: dropLabel.trim(),
            dropLat: dropLat,
            dropLng: dropLng,
            status: nextStatus,
            isBackupReplacement: isBackupReplacement,
            replacedFromRideId: replacedFromRideId,
            detourKm: metrics.additionalDetourKm,
            requestedAt: now,
            confirmedAt: autoConfirm ? now : null,
          ),
          transaction: tx,
        );
      }

      await Ride.db.updateRow(
        session,
        ride.copyWith(
          availableSeats: ride.availableSeats - 1,
          status: ride.status == RideStatus.scheduled
              ? RideStatus.confirmed
              : ride.status,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await RideEvent.db.insertRow(
        session,
        RideEvent(
          rideId: rideId,
          actorUserId: passenger.id,
          eventType: isBackupReplacement
              ? 'backup_seat_reserved'
              : 'seat_reserved',
          summary:
              '${passenger.fullName} reserved a seat (${ride.availableSeats - 1} left).',
          createdAt: now,
        ),
        transaction: tx,
      );

      return participant;
    });
  }

  /// Driver approves or rejects a pending passenger request.
  Future<RideParticipant> respondToPassengerRequest(
    Session session, {
    required UserProfile driver,
    required int participantId,
    required bool approve,
  }) async {
    final result = await session.db.transaction((tx) async {
      final participant = await RideParticipant.db.findById(
        session,
        participantId,
        transaction: tx,
      );
      if (participant == null) {
        throw RideSureException(
          code: 'PARTICIPANT_NOT_FOUND',
          message: 'Passenger request not found.',
        );
      }

      final ride = await Ride.db.findById(
        session,
        participant.rideId,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (ride == null) {
        throw RideSureException(
          code: 'RIDE_NOT_FOUND',
          message: 'Ride not found.',
        );
      }
      if (ride.driverId != driver.id && driver.role != UserRole.admin) {
        throw RideSureException(
          code: 'FORBIDDEN',
          message: 'Only the ride driver can manage passenger requests.',
        );
      }

      final now = DateTime.now().toUtc();
      if (approve) {
        final updated = await RideParticipant.db.updateRow(
          session,
          participant.copyWith(
            status: ParticipantStatus.confirmed,
            confirmedAt: now,
          ),
          transaction: tx,
        );
        return (updated, ride);
      } else {
        final updated = await RideParticipant.db.updateRow(
          session,
          participant.copyWith(
            status: ParticipantStatus.cancelled,
            cancelledAt: now,
          ),
          transaction: tx,
        );
        await Ride.db.updateRow(
          session,
          ride.copyWith(
            availableSeats: math.min(ride.totalSeats, ride.availableSeats + 1),
            updatedAt: now,
          ),
          transaction: tx,
        );
        return (updated, ride);
      }
    });

    await notifications.notifyUser(
      session,
      userId: result.$1.passengerId,
      rideId: result.$2.id,
      type: approve
          ? NotificationType.rideConfirmed
          : NotificationType.rideCancelled,
      title: approve ? 'Seat confirmed!' : 'Ride request declined',
      body: approve
          ? '${driver.fullName} confirmed your seat on "${result.$2.title}".'
          : 'Your request for "${result.$2.title}" was declined. Search other rides on this corridor.',
      eventType: approve ? 'passenger_confirmed' : 'passenger_declined',
    );

    return result.$1;
  }

  /// Records a ride check-in event and rewards verified punctuality.
  Future<RideCheckIn> recordCheckIn(
    Session session, {
    required UserProfile user,
    required int rideId,
    required CheckInType checkInType,
    String? note,
    double? lat,
    double? lng,
  }) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw RideSureException(
        code: 'RIDE_NOT_FOUND',
        message: 'Ride not found.',
      );
    }

    final now = DateTime.now().toUtc();
    final checkIn = await RideCheckIn.db.insertRow(
      session,
      RideCheckIn(
        rideId: rideId,
        userId: user.id!,
        checkInType: checkInType,
        note: note?.trim(),
        lat: lat,
        lng: lng,
        isVerified: true,
        recordedAt: now,
      ),
    );

    if (ride.driverId == user.id &&
        (checkInType == CheckInType.pickupArrived ||
            checkInType == CheckInType.departed)) {
      if (canTransition(ride.status, RideStatus.inProgress)) {
        await Ride.db.updateRow(
          session,
          ride.copyWith(status: RideStatus.inProgress, updatedAt: now),
        );
      }
    }

    final participation = await RideParticipant.db.findFirstRow(
      session,
      where: (t) => t.rideId.equals(rideId) & t.passengerId.equals(user.id!),
    );
    if (participation != null &&
        (checkInType == CheckInType.passengerConfirmed ||
            checkInType == CheckInType.pickupArrived)) {
      await RideParticipant.db.updateRow(
        session,
        participation.copyWith(
          status: ParticipantStatus.checkedIn,
          checkedInAt: now,
        ),
      );
    }

    if (checkInType == CheckInType.pickupArrived ||
        checkInType == CheckInType.driverConfirmed ||
        checkInType == CheckInType.passengerConfirmed) {
      await trustScores.recordVerifiedEvent(
        session,
        userId: user.id!,
        rideId: rideId,
        eventType: 'punctual_checkin',
        baseDelta: 1.0,
        reason: 'Verified on-time check-in for "${ride.title}"',
        notifyUser: false,
      );
    }

    await _logEvent(
      session,
      rideId: rideId,
      actorUserId: user.id,
      eventType: 'check_in_${checkInType.name}',
      summary: '${user.fullName} recorded ${checkInType.name} check-in.',
    );

    await notifications.publishEvent(
      session,
      eventType: 'check_in_recorded',
      rideId: rideId,
      title: 'Check-in update',
      message: '${user.fullName} checked in (${checkInType.name}).',
    );

    return checkIn;
  }

  /// Completes a ride, awards verified TrustScore updates, and persists SDG 11
  /// shared mobility impact estimates.
  Future<Ride> completeRide(
    Session session, {
    required UserProfile actor,
    required int rideId,
  }) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw RideSureException(
        code: 'RIDE_NOT_FOUND',
        message: 'Ride not found.',
      );
    }
    if (ride.driverId != actor.id && actor.role != UserRole.admin) {
      throw RideSureException(
        code: 'FORBIDDEN',
        message: 'Only the driver or admin can mark this ride completed.',
      );
    }
    if (!canTransition(ride.status, RideStatus.completed)) {
      throw RideSureException(
        code: 'INVALID_TRANSITION',
        message: 'Ride cannot transition from ${ride.status.name} to completed.',
      );
    }

    final now = DateTime.now().toUtc();
    final updatedRide = await Ride.db.updateRow(
      session,
      ride.copyWith(status: RideStatus.completed, updatedAt: now),
    );

    final participants = await RideParticipant.db.find(
      session,
      where: (t) =>
          t.rideId.equals(rideId) &
          (t.status.equals(ParticipantStatus.confirmed) |
              t.status.equals(ParticipantStatus.checkedIn)),
    );

    for (final p in participants) {
      await RideParticipant.db.updateRow(
        session,
        p.copyWith(status: ParticipantStatus.completed, completedAt: now),
      );
      await trustScores.recordVerifiedEvent(
        session,
        userId: p.passengerId,
        rideId: rideId,
        eventType: 'ride_completed',
        baseDelta: 2.0,
        reason: 'Completed shared ride "${ride.title}"',
        notifyUser: false,
      );
      await notifications.notifyUser(
        session,
        userId: p.passengerId,
        rideId: rideId,
        type: NotificationType.rideConfirmed,
        title: 'Ride completed',
        body: 'Thanks for commuting together on "${ride.title}". +2.0 TrustScore.',
        eventType: 'ride_completed',
      );
    }

    await trustScores.recordVerifiedEvent(
      session,
      userId: ride.driverId,
      rideId: rideId,
      eventType: 'ride_completed',
      baseDelta: 2.5,
      reason: 'Completed driving shared ride "${ride.title}"',
    );
    await trustScores.awardPunctualityPoints(
      session,
      userId: ride.driverId,
      rideId: rideId,
      delayMinutes: ride.currentDelayMinutes,
    );

    if (participants.isNotEmpty) {
      await sdgAnalytics.recordCompletedRideImpact(
        session,
        ride: updatedRide,
        completedParticipants: participants,
      );
    }

    await _logEvent(
      session,
      rideId: rideId,
      actorUserId: actor.id,
      eventType: 'ride_completed',
      summary:
          'Ride completed with ${participants.length} confirmed passenger(s).',
    );

    return updatedRide;
  }

  /// Passenger voluntarily cancels their own reservation and frees the seat.
  Future<void> cancelPassengerSeat(
    Session session, {
    required UserProfile passenger,
    required int rideId,
  }) async {
    final result = await session.db.transaction((tx) async {
      final ride = await Ride.db.findById(
        session,
        rideId,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      final participant = await RideParticipant.db.findFirstRow(
        session,
        where: (t) =>
            t.rideId.equals(rideId) & t.passengerId.equals(passenger.id!),
        transaction: tx,
      );
      if (ride == null || participant == null) {
        throw RideSureException(
          code: 'NOT_FOUND',
          message: 'Reservation not found.',
        );
      }
      if (participant.status == ParticipantStatus.cancelled) return (ride, 0);

      final leadMinutes = ride.departureTime
          .difference(DateTime.now().toUtc())
          .inMinutes;
      final now = DateTime.now().toUtc();
      await RideParticipant.db.updateRow(
        session,
        participant.copyWith(
          status: ParticipantStatus.cancelled,
          cancelledAt: now,
        ),
        transaction: tx,
      );
      await Ride.db.updateRow(
        session,
        ride.copyWith(
          availableSeats: math.min(ride.totalSeats, ride.availableSeats + 1),
          updatedAt: now,
        ),
        transaction: tx,
      );
      return (ride, leadMinutes);
    });

    if (result.$2 < 60 && result.$2 >= 0) {
      await trustScores.recordVerifiedEvent(
        session,
        userId: passenger.id!,
        rideId: rideId,
        eventType: 'late_cancellation',
        baseDelta: -3.0,
        reason: 'Cancelled seat less than 60 min before departure',
      );
    }

    await notifications.notifyUser(
      session,
      userId: result.$1.driverId,
      rideId: rideId,
      type: NotificationType.rideCancelled,
      title: 'Passenger cancelled',
      body: '${passenger.fullName} released their seat on "${result.$1.title}".',
      eventType: 'passenger_cancelled',
    );
  }

  Future<void> _logEvent(
    Session session, {
    required int rideId,
    int? actorUserId,
    required String eventType,
    required String summary,
  }) async {
    await RideEvent.db.insertRow(
      session,
      RideEvent(
        rideId: rideId,
        actorUserId: actorUserId,
        eventType: eventType,
        summary: summary,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }
}

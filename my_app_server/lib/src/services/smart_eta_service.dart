import 'package:serverpod/serverpod.dart';

import '../adapters/routing_provider.dart';
import '../generated/protocol.dart';
import 'notification_service.dart';
import 'zero_stranding_engine.dart';

/// M4 — Smart ETA & Ephemeral Location Delay Service.
///
/// Uses [IRoutingProvider] for ETA calculations (never fabricates GPS or
/// live traffic). Detects severe delays and notifies affected commuters.
class SmartEtaService {
  final IRoutingProvider routing;
  final NotificationService notifications;
  final ZeroStrandingEngine recoveryEngine;

  const SmartEtaService({
    this.routing = const MockRoutingProvider(),
    this.notifications = const NotificationService(),
    this.recoveryEngine = const ZeroStrandingEngine(),
  });

  static const int delayWarningThresholdMinutes = 10;
  static const int severeDelayThresholdMinutes = 25;

  Future<RouteEtaInfo> getRideEta(Session session, int rideId) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw RideSureException(
        code: 'RIDE_NOT_FOUND',
        message: 'Ride not found.',
      );
    }

    final originLat = ride.lastLat ?? ride.originLat;
    final originLng = ride.lastLng ?? ride.originLng;
    final estimate = routing.estimateRoute(
      originLat: originLat,
      originLng: originLng,
      destinationLat: ride.destinationLat,
      destinationLng: ride.destinationLng,
    );

    final delay = ride.currentDelayMinutes;
    final severity = delay >= severeDelayThresholdMinutes
        ? 'severe'
        : delay >= delayWarningThresholdMinutes
        ? 'warning'
        : 'normal';

    final message = delay >= severeDelayThresholdMinutes
        ? 'Severe delay of $delay min detected. Zero-Stranding backup options are available.'
        : delay >= delayWarningThresholdMinutes
        ? 'Estimated $delay min delay on "${ride.title}".'
        : 'Estimated arrival on schedule (${estimate.estimatedMinutes} min via ${estimate.providerName}).';

    return RouteEtaInfo(
      rideId: ride.id!,
      distanceKm: estimate.distanceKm,
      estimatedMinutes: estimate.estimatedMinutes,
      delayMinutes: delay,
      estimatedArrivalTime: ride.estimatedArrivalTime,
      isDelayed: delay >= delayWarningThresholdMinutes,
      severity: severity,
      providerName: estimate.providerName,
      isEstimated: estimate.isEstimated,
      message: message,
    );
  }

  /// Records a permitted ephemeral location update from the ride's driver.
  Future<Ride> updateDriverLocation(
    Session session, {
    required UserProfile driver,
    required int rideId,
    required double lat,
    required double lng,
  }) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw RideSureException(
        code: 'RIDE_NOT_FOUND',
        message: 'Ride not found.',
      );
    }
    if (ride.driverId != driver.id && driver.role != UserRole.admin) {
      throw RideSureException(
        code: 'FORBIDDEN',
        message: 'Only the assigned driver can update ride location.',
      );
    }

    final now = DateTime.now().toUtc();
    final estimate = routing.estimateRoute(
      originLat: lat,
      originLng: lng,
      destinationLat: ride.destinationLat,
      destinationLng: ride.destinationLng,
    );

    final updated = await Ride.db.updateRow(
      session,
      ride.copyWith(
        lastLat: lat,
        lastLng: lng,
        lastLocationAt: now,
        estimatedArrivalTime: now.add(
          Duration(minutes: estimate.estimatedMinutes + ride.currentDelayMinutes),
        ),
        updatedAt: now,
      ),
    );

    await notifications.publishEvent(
      session,
      eventType: 'eta_updated',
      rideId: rideId,
      title: 'ETA updated',
      message:
          'Estimated arrival in ${estimate.estimatedMinutes} min (${estimate.providerName}, estimated).',
      broadcastToAdmin: false,
    );

    return updated;
  }

  /// Reports a ride delay, alerts passengers, and triggers Zero-Stranding
  /// recommendations when delay exceeds [severeDelayThresholdMinutes].
  Future<RouteEtaInfo> reportDelay(
    Session session, {
    required UserProfile driver,
    required int rideId,
    required int delayMinutes,
    String? reason,
  }) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw RideSureException(
        code: 'RIDE_NOT_FOUND',
        message: 'Ride not found.',
      );
    }
    if (ride.driverId != driver.id && driver.role != UserRole.admin) {
      throw RideSureException(
        code: 'FORBIDDEN',
        message: 'Only the driver or admin can report a delay.',
      );
    }

    final clampedDelay = delayMinutes.clamp(0, 180);
    final now = DateTime.now().toUtc();
    final updatedEta = ride.estimatedArrivalTime.add(
      Duration(minutes: clampedDelay - ride.currentDelayMinutes),
    );

    await Ride.db.updateRow(
      session,
      ride.copyWith(
        currentDelayMinutes: clampedDelay,
        estimatedArrivalTime: updatedEta,
        status: clampedDelay >= delayWarningThresholdMinutes
            ? RideStatus.delayed
            : RideStatus.confirmed,
        updatedAt: now,
      ),
    );

    final passengers = await RideParticipant.db.find(
      session,
      where: (t) =>
          t.rideId.equals(rideId) &
          (t.status.equals(ParticipantStatus.confirmed) |
              t.status.equals(ParticipantStatus.checkedIn)),
    );

    final note = reason?.trim().isNotEmpty == true
        ? ' (${reason!.trim()})'
        : '';

    for (final p in passengers) {
      await notifications.notifyUser(
        session,
        userId: p.passengerId,
        rideId: rideId,
        type: NotificationType.delayAlert,
        title: clampedDelay >= severeDelayThresholdMinutes
            ? 'Severe delay ($clampedDelay min)'
            : 'Ride delayed ($clampedDelay min)',
        body: '"${ride.title}" is running $clampedDelay min late$note.',
        eventType: 'ride_delayed',
        broadcastToAdmin: clampedDelay >= severeDelayThresholdMinutes,
      );
    }

    if (clampedDelay >= severeDelayThresholdMinutes && passengers.isNotEmpty) {
      await recoveryEngine.triggerDisruptionAndRecover(
        session,
        actor: driver,
        rideId: rideId,
        disruptionType: DisruptionType.severeDelay,
        reason: 'Severe delay of $clampedDelay minutes$note',
        isEmergency: false,
      );
    }

    return getRideEta(session, rideId);
  }
}

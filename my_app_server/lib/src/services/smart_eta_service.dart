import 'package:serverpod/serverpod.dart';

import '../adapters/location_provider.dart';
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
  final ILocationProvider locationProvider;
  final NotificationService notifications;
  final ZeroStrandingEngine recoveryEngine;

  const SmartEtaService({
    this.routing = const MockRoutingProvider(),
    this.locationProvider = const SimulatedLocationProvider(),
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

  /// Starts DEMO / SIMULATED driver approach along the ride route toward pickup.
  Future<DriverSimulationState> startApproachSimulation(
    Session session, {
    required int rideId,
    IRoutingProvider? activeRouting,
  }) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw RideSureException(
        code: 'RIDE_NOT_FOUND',
        message: 'Ride not found.',
      );
    }
    if (ride.status == RideStatus.cancelled ||
        ride.status == RideStatus.emergencyCancelled ||
        ride.status == RideStatus.completed) {
      locationProvider.stopSimulation(rideId);
      throw RideSureException(
        code: 'INVALID_STATE',
        message: 'Cannot simulate location for ${ride.status.name} ride.',
      );
    }

    final router = activeRouting ?? routing;
    final route = await router.calculateRoute(
      originLat: ride.originLat,
      originLng: ride.originLng,
      destinationLat: ride.destinationLat,
      destinationLng: ride.destinationLng,
    );

    final state = locationProvider.startSimulation(
      rideId: rideId,
      routePolyline: route.polyline,
      targetLat: ride.destinationLat,
      targetLng: ride.destinationLng,
    );

    await Ride.db.updateRow(
      session,
      ride.copyWith(
        lastLat: state.currentLat,
        lastLng: state.currentLng,
        lastLocationAt: state.updatedAt,
        updatedAt: state.updatedAt,
      ),
    );

    await notifications.publishEvent(
      session,
      eventType: 'driver_simulation_update',
      rideId: rideId,
      title: 'Driver approaching (DEMO / SIMULATED)',
      message:
          '${state.statusLabel}: ${state.remainingDistanceKm} km away (~${state.estimatedMinutes} min).',
      broadcastToAdmin: true,
    );

    return state;
  }

  /// Advances the simulated driver marker along the route and notifies
  /// passengers when the driver arrives at pickup.
  Future<DriverSimulationState?> advanceApproachSimulation(
    Session session, {
    required int rideId,
    int stepIncrement = 2,
  }) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) return null;
    if (ride.status == RideStatus.cancelled ||
        ride.status == RideStatus.emergencyCancelled ||
        ride.status == RideStatus.completed) {
      locationProvider.stopSimulation(rideId);
      return null;
    }

    final state = locationProvider.advanceStep(
      rideId,
      stepIncrement: stepIncrement,
    );
    if (state == null) return null;

    await Ride.db.updateRow(
      session,
      ride.copyWith(
        lastLat: state.currentLat,
        lastLng: state.currentLng,
        lastLocationAt: state.updatedAt,
        updatedAt: state.updatedAt,
      ),
    );

    if (state.isArrived) {
      final passengers = await RideParticipant.db.find(
        session,
        where: (t) =>
            t.rideId.equals(rideId) &
            (t.status.equals(ParticipantStatus.confirmed) |
                t.status.equals(ParticipantStatus.checkedIn)),
      );
      for (final p in passengers) {
        await notifications.notifyUser(
          session,
          userId: p.passengerId,
          rideId: rideId,
          type: NotificationType.etaUpdate,
          title: 'Driver Arrived (DEMO / SIMULATED)',
          body: 'Driver has reached the pickup zone for "${ride.title}".',
          dedupeKey: 'sim_arrived_$rideId',
          eventType: 'driver_arrived',
        );
      }
    } else {
      await notifications.publishEvent(
        session,
        eventType: 'driver_simulation_update',
        rideId: rideId,
        title: 'ETA Update (DEMO / SIMULATED)',
        message:
            '${state.remainingDistanceKm} km remaining • ~${state.estimatedMinutes} min.',
      );
    }

    return state;
  }

  void stopApproachSimulation(int rideId) {
    locationProvider.stopSimulation(rideId);
  }
}

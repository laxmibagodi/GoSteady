import 'package:serverpod/serverpod.dart';

import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/ride_lifecycle_service.dart';
import '../services/zero_stranding_engine.dart';

/// Core Ride Lifecycle endpoint (M5): create, search, join, confirm, check-in,
/// complete, and cancel rides with strict state checks & atomic reservations.
class RideEndpoint extends Endpoint {
  final RideLifecycleService _lifecycle = const RideLifecycleService();
  final ZeroStrandingEngine _recovery = const ZeroStrandingEngine();

  @override
  bool get requireLogin => true;

  Future<List<CommuteRoute>> listRoutes(Session session) async {
    await AuthGuard.requireProfile(session);
    return CommuteRoute.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderBy: (t) => t.name.asc(),
    );
  }

  Future<Ride> createRide(
    Session session, {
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
    final user = await AuthGuard.requireProfile(session);
    if (user.role == UserRole.passenger) {
      // Allow commuter to start sharing a ride by upgrading role server-side.
      await UserProfile.db.updateRow(
        session,
        user.copyWith(role: UserRole.driver, updatedAt: DateTime.now().toUtc()),
      );
    }
    return _lifecycle.createRide(
      session,
      driver: user,
      title: title,
      corridorCode: corridorCode,
      originLabel: originLabel,
      originLat: originLat,
      originLng: originLng,
      destinationLabel: destinationLabel,
      destinationLat: destinationLat,
      destinationLng: destinationLng,
      departureTime: departureTime,
      totalSeats: totalSeats,
      vehicleId: vehicleId,
      routeId: routeId,
      isRecurring: isRecurring,
      recurrenceDays: recurrenceDays,
      maxDetourKm: maxDetourKm,
    );
  }

  Future<List<RideMatchResult>> searchRides(
    Session session, {
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    DateTime? desiredDeparture,
    String? corridorCode,
    double maxDetourKm = 6.0,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    return _lifecycle.searchCompatibleRides(
      session,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      dropLat: dropLat,
      dropLng: dropLng,
      desiredDeparture: desiredDeparture,
      corridorCode: corridorCode,
      excludeDriverId: user.id,
      maxDetourKm: maxDetourKm,
    );
  }

  Future<List<Ride>> listActiveRides(Session session) async {
    await AuthGuard.requireProfile(session);
    return Ride.db.find(
      session,
      where: (t) => t.status.inSet(RideLifecycleService.activeBookableStatuses),
      orderBy: (t) => t.departureTime.asc(),
      limit: 30,
    );
  }

  Future<List<Ride>> myDriverRides(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    return Ride.db.find(
      session,
      where: (t) => t.driverId.equals(user.id!),
      orderBy: (t) => t.departureTime.desc(),
      limit: 25,
    );
  }

  Future<List<RideParticipant>> myParticipations(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    return RideParticipant.db.find(
      session,
      where: (t) => t.passengerId.equals(user.id!),
      orderBy: (t) => t.requestedAt.desc(),
      limit: 25,
    );
  }

  Future<List<RideParticipant>> getRideParticipants(
    Session session,
    int rideId,
  ) async {
    await AuthGuard.requireProfile(session);
    return RideParticipant.db.find(
      session,
      where: (t) => t.rideId.equals(rideId),
      orderBy: (t) => t.requestedAt.asc(),
    );
  }

  Future<RideParticipant> joinRide(
    Session session, {
    required int rideId,
    required String pickupLabel,
    required double pickupLat,
    required double pickupLng,
    required String dropLabel,
    required double dropLat,
    required double dropLng,
    bool autoConfirm = true,
  }) async {
    final passenger = await AuthGuard.requireProfile(session);
    return _lifecycle.reserveSeatAtomically(
      session,
      rideId: rideId,
      passenger: passenger,
      pickupLabel: pickupLabel,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      dropLabel: dropLabel,
      dropLat: dropLat,
      dropLng: dropLng,
      autoConfirm: autoConfirm,
    );
  }

  Future<RideParticipant> respondToRequest(
    Session session, {
    required int participantId,
    required bool approve,
  }) async {
    final driver = await AuthGuard.requireProfile(session);
    return _lifecycle.respondToPassengerRequest(
      session,
      driver: driver,
      participantId: participantId,
      approve: approve,
    );
  }

  Future<RideCheckIn> checkIn(
    Session session, {
    required int rideId,
    required CheckInType checkInType,
    String? note,
    double? lat,
    double? lng,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    return _lifecycle.recordCheckIn(
      session,
      user: user,
      rideId: rideId,
      checkInType: checkInType,
      note: note,
      lat: lat,
      lng: lng,
    );
  }

  Future<List<RideCheckIn>> getRideCheckIns(
    Session session,
    int rideId,
  ) async {
    await AuthGuard.requireProfile(session);
    return RideCheckIn.db.find(
      session,
      where: (t) => t.rideId.equals(rideId),
      orderBy: (t) => t.recordedAt.desc(),
    );
  }

  Future<Ride> completeRide(Session session, int rideId) async {
    final actor = await AuthGuard.requireProfile(session);
    return _lifecycle.completeRide(session, actor: actor, rideId: rideId);
  }

  Future<void> cancelMySeat(Session session, int rideId) async {
    final passenger = await AuthGuard.requireProfile(session);
    await _lifecycle.cancelPassengerSeat(
      session,
      passenger: passenger,
      rideId: rideId,
    );
  }

  /// Driver cancels a confirmed ride and immediately triggers Zero-Stranding recovery.
  Future<RecoverySnapshot> cancelRide(
    Session session, {
    required int rideId,
    required String reason,
  }) async {
    final actor = await AuthGuard.requireProfile(session);
    return _recovery.triggerDisruptionAndRecover(
      session,
      actor: actor,
      rideId: rideId,
      disruptionType: DisruptionType.driverCancelled,
      reason: reason,
    );
  }
}

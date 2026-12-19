import 'package:serverpod/serverpod.dart';

import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/smart_eta_service.dart';

/// Smart ETA & Delay Tracking endpoint (M4).
class EtaEndpoint extends Endpoint {
  final SmartEtaService _service = const SmartEtaService();

  @override
  bool get requireLogin => true;

  Future<RouteEtaInfo> getRideEta(Session session, int rideId) async {
    await AuthGuard.requireProfile(session);
    return _service.getRideEta(session, rideId);
  }

  Future<Ride> updateDriverLocation(
    Session session, {
    required int rideId,
    required double lat,
    required double lng,
  }) async {
    final driver = await AuthGuard.requireProfile(session);
    return _service.updateDriverLocation(
      session,
      driver: driver,
      rideId: rideId,
      lat: lat,
      lng: lng,
    );
  }

  Future<RouteEtaInfo> reportDelay(
    Session session, {
    required int rideId,
    required int delayMinutes,
    String? reason,
  }) async {
    final driver = await AuthGuard.requireProfile(session);
    return _service.reportDelay(
      session,
      driver: driver,
      rideId: rideId,
      delayMinutes: delayMinutes,
      reason: reason,
    );
  }
}

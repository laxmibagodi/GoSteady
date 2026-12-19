import 'package:serverpod/serverpod.dart';

import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/emergency_service.dart';
import '../services/zero_stranding_engine.dart';

/// Flagship Zero-Stranding Recovery (M2) & Emergency SOS (M7) endpoint.
class RecoveryEndpoint extends Endpoint {
  final ZeroStrandingEngine _engine = const ZeroStrandingEngine();
  final EmergencyService _emergency = const EmergencyService();

  @override
  bool get requireLogin => true;

  Future<List<RecoverySnapshot>> listActiveRecoveries(Session session) async {
    await AuthGuard.requireProfile(session);
    return _engine.listActiveRecoveries(session);
  }

  Future<RecoverySnapshot> getRecoverySnapshot(
    Session session,
    int recoveryRequestId,
  ) async {
    await AuthGuard.requireProfile(session);
    return _engine.getRecoverySnapshot(session, recoveryRequestId);
  }

  Future<List<BackupRideRecommendation>> myPendingRecommendations(
    Session session,
  ) async {
    final user = await AuthGuard.requireProfile(session);
    return BackupRideRecommendation.db.find(
      session,
      where: (t) =>
          t.passengerId.equals(user.id!) &
          t.status.equals(RecommendationStatus.pending),
      orderBy: (t) => t.rank.asc(),
    );
  }

  Future<RecoverySnapshot> respondToRecommendation(
    Session session, {
    required int recommendationId,
    required bool accept,
  }) async {
    final passenger = await AuthGuard.requireProfile(session);
    return _engine.respondToRecommendation(
      session,
      passenger: passenger,
      recommendationId: recommendationId,
      accept: accept,
    );
  }

  Future<RecoverySnapshot> reportEmergency(
    Session session, {
    required int rideId,
    required DisruptionType disruptionType,
    required String description,
  }) async {
    final reporter = await AuthGuard.requireProfile(session);
    return _emergency.reportEmergency(
      session,
      reporter: reporter,
      rideId: rideId,
      disruptionType: disruptionType,
      description: description,
    );
  }
}

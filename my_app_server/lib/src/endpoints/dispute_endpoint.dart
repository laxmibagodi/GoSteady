import 'package:serverpod/serverpod.dart';

import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/dispute_service.dart';

/// Dispute submission, evidence metadata, appeal, and admin resolution (M8).
class DisputeEndpoint extends Endpoint {
  final DisputeService _service = const DisputeService();

  @override
  bool get requireLogin => true;

  Future<RideDispute> fileDispute(
    Session session, {
    required int rideId,
    required DisputeCategory category,
    required String description,
    int? againstUserId,
    String? evidenceSummary,
  }) async {
    final filer = await AuthGuard.requireProfile(session);
    return _service.fileDispute(
      session,
      filer: filer,
      rideId: rideId,
      category: category,
      description: description,
      againstUserId: againstUserId,
      evidenceSummary: evidenceSummary,
    );
  }

  Future<List<RideDispute>> myDisputes(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    return RideDispute.db.find(
      session,
      where: (t) => t.filedByUserId.equals(user.id!),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  Future<RideDispute> appealDispute(
    Session session, {
    required int disputeId,
    required String appealNote,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    return _service.appealDispute(
      session,
      filer: user,
      disputeId: disputeId,
      appealNote: appealNote,
    );
  }

  Future<List<DisputeAuditEvent>> getAuditTrail(
    Session session,
    int disputeId,
  ) async {
    final user = await AuthGuard.requireProfile(session);
    final dispute = await RideDispute.db.findById(session, disputeId);
    if (dispute == null) {
      throw RideSureException(
        code: 'DISPUTE_NOT_FOUND',
        message: 'Dispute not found.',
      );
    }
    AuthGuard.ensureOwnerOrAdmin(user, dispute.filedByUserId);
    return _service.getAuditTrail(session, disputeId);
  }

  Future<RideDispute> resolveDispute(
    Session session, {
    required int disputeId,
    required bool upheld,
    required String resolutionNote,
    double trustDelta = 0.0,
  }) async {
    final admin = await AuthGuard.requireAdmin(session);
    return _service.resolveDispute(
      session,
      admin: admin,
      disputeId: disputeId,
      upheld: upheld,
      resolutionNote: resolutionNote,
      trustDelta: trustDelta,
    );
  }
}

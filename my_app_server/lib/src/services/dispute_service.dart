import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'notification_service.dart';
import 'trust_score_service.dart';

/// M8 — Dispute Evidence, Appeal, and Admin Review Service.
///
/// Only verified admin resolution outcomes alter TrustScore. Every action
/// appends an immutable [DisputeAuditEvent].
class DisputeService {
  final NotificationService notifications;
  final TrustScoreService trustScores;

  const DisputeService({
    this.notifications = const NotificationService(),
    this.trustScores = const TrustScoreService(),
  });

  Future<RideDispute> fileDispute(
    Session session, {
    required UserProfile filer,
    required int rideId,
    required DisputeCategory category,
    required String description,
    int? againstUserId,
    String? evidenceSummary,
  }) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw RideSureException(
        code: 'RIDE_NOT_FOUND',
        message: 'Referenced ride not found.',
      );
    }

    final now = DateTime.now().toUtc();
    final dispute = await RideDispute.db.insertRow(
      session,
      RideDispute(
        rideId: rideId,
        filedByUserId: filer.id!,
        againstUserId: againstUserId,
        category: category,
        description: description.trim(),
        evidenceSummary: evidenceSummary?.trim(),
        status: DisputeStatus.open,
        createdAt: now,
      ),
    );

    await DisputeAuditEvent.db.insertRow(
      session,
      DisputeAuditEvent(
        disputeId: dispute.id!,
        actorUserId: filer.id!,
        action: 'filed',
        detail: 'Dispute filed (${category.name}): ${description.trim()}',
        createdAt: now,
      ),
    );

    final admins = await UserProfile.db.find(
      session,
      where: (t) => t.role.equals(UserRole.admin),
    );
    for (final admin in admins) {
      await notifications.notifyUser(
        session,
        userId: admin.id!,
        rideId: rideId,
        type: NotificationType.disputeUpdate,
        title: 'New dispute submitted',
        body: '${filer.fullName} opened a ${category.name} dispute.',
        eventType: 'dispute_created',
        broadcastToAdmin: true,
      );
    }

    return dispute;
  }

  Future<RideDispute> appealDispute(
    Session session, {
    required UserProfile filer,
    required int disputeId,
    required String appealNote,
  }) async {
    final dispute = await RideDispute.db.findById(session, disputeId);
    if (dispute == null) {
      throw RideSureException(
        code: 'DISPUTE_NOT_FOUND',
        message: 'Dispute not found.',
      );
    }
    if (dispute.filedByUserId != filer.id && filer.role != UserRole.admin) {
      throw RideSureException(
        code: 'FORBIDDEN',
        message: 'Only the dispute filer can submit an appeal.',
      );
    }

    final updated = await RideDispute.db.updateRow(
      session,
      dispute.copyWith(
        status: DisputeStatus.appealed,
        appealNote: appealNote.trim(),
      ),
    );

    await DisputeAuditEvent.db.insertRow(
      session,
      DisputeAuditEvent(
        disputeId: disputeId,
        actorUserId: filer.id!,
        action: 'appealed',
        detail: appealNote.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );

    return updated;
  }

  Future<RideDispute> resolveDispute(
    Session session, {
    required UserProfile admin,
    required int disputeId,
    required bool upheld,
    required String resolutionNote,
    double trustDelta = 0.0,
  }) async {
    final dispute = await RideDispute.db.findById(session, disputeId);
    if (dispute == null) {
      throw RideSureException(
        code: 'DISPUTE_NOT_FOUND',
        message: 'Dispute not found.',
      );
    }

    final now = DateTime.now().toUtc();
    final nextStatus = upheld
        ? DisputeStatus.resolvedValid
        : DisputeStatus.resolvedDismissed;

    final updated = await RideDispute.db.updateRow(
      session,
      dispute.copyWith(
        status: nextStatus,
        adminReviewerId: admin.id,
        resolutionNote: resolutionNote.trim(),
        trustScoreAdjusted: upheld && trustDelta != 0,
        resolvedAt: now,
      ),
    );

    await DisputeAuditEvent.db.insertRow(
      session,
      DisputeAuditEvent(
        disputeId: disputeId,
        actorUserId: admin.id!,
        action: upheld ? 'resolved_valid' : 'resolved_dismissed',
        detail: resolutionNote.trim(),
        createdAt: now,
      ),
    );

    if (upheld && trustDelta != 0 && dispute.againstUserId != null) {
      await trustScores.recordVerifiedEvent(
        session,
        userId: dispute.againstUserId!,
        rideId: dispute.rideId,
        disputeId: dispute.id,
        eventType: 'dispute_correction',
        baseDelta: trustDelta,
        reason: 'Verified dispute #${dispute.id}: ${resolutionNote.trim()}',
      );
    }

    await notifications.notifyUser(
      session,
      userId: dispute.filedByUserId,
      rideId: dispute.rideId,
      type: NotificationType.disputeUpdate,
      title: 'Dispute #${dispute.id} resolved',
      body: 'Status: ${nextStatus.name}. ${resolutionNote.trim()}',
      eventType: 'dispute_resolved',
      broadcastToAdmin: true,
    );

    return updated;
  }

  Future<List<DisputeAuditEvent>> getAuditTrail(
    Session session,
    int disputeId,
  ) {
    return DisputeAuditEvent.db.find(
      session,
      where: (t) => t.disputeId.equals(disputeId),
      orderBy: (t) => t.createdAt.asc(),
    );
  }
}

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'notification_service.dart';
import 'zero_stranding_engine.dart';

/// M7 — Emergency Disruption, Vehicle Breakdown & SOS Handler.
///
/// Logs emergency audit records, notifies emergency contacts & admins,
/// waives automatic TrustScore penalties, and immediately invokes the
/// Zero-Stranding Engine.
class EmergencyService {
  final ZeroStrandingEngine recoveryEngine;
  final NotificationService notifications;

  const EmergencyService({
    this.recoveryEngine = const ZeroStrandingEngine(),
    this.notifications = const NotificationService(),
  });

  Future<RecoverySnapshot> reportEmergency(
    Session session, {
    required UserProfile reporter,
    required int rideId,
    required DisruptionType disruptionType,
    required String description,
  }) async {
    final snapshot = await recoveryEngine.triggerDisruptionAndRecover(
      session,
      actor: reporter,
      rideId: rideId,
      disruptionType: disruptionType,
      reason: description,
      isEmergency: true,
    );

    await RideCheckIn.db.insertRow(
      session,
      RideCheckIn(
        rideId: rideId,
        userId: reporter.id!,
        checkInType: CheckInType.emergencyReport,
        note: description.trim(),
        isVerified: true,
        recordedAt: DateTime.now().toUtc(),
      ),
    );

    final contactInfo = reporter.emergencyContactName != null
        ? ' Emergency contact on file: ${reporter.emergencyContactName} (${reporter.emergencyContactPhone ?? "no phone"}). '
        : '';

    // Notify all admin accounts immediately.
    final admins = await UserProfile.db.find(
      session,
      where: (t) => t.role.equals(UserRole.admin),
    );
    for (final admin in admins) {
      await notifications.notifyUser(
        session,
        userId: admin.id!,
        rideId: rideId,
        recoveryRequestId: snapshot.request.id,
        type: NotificationType.emergencyAlert,
        title: 'SOS / Breakdown Alert',
        body:
            '${reporter.fullName} reported ${disruptionType.name} on "${snapshot.originalRide.title}": $description.$contactInfo',
        dedupeKey: 'emergency_admin_${rideId}_${admin.id}',
        eventType: 'emergency_alert',
        broadcastToAdmin: true,
      );
    }

    return snapshot;
  }
}

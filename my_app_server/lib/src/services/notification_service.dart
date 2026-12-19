import 'package:serverpod/serverpod.dart';

import '../adapters/notification_gateway.dart';
import '../generated/protocol.dart';

/// Event-driven notification service backing in-app persistence, deduplication,
/// replaceable push delivery, and real-time Serverpod stream broadcasts.
class NotificationService {
  final INotificationGateway gateway;

  const NotificationService({
    this.gateway = const LocalNotificationGateway(),
  });

  static String userChannel(int userId) => 'ridesure_user_$userId';
  static String rideChannel(int rideId) => 'ridesure_ride_$rideId';
  static const String adminChannel = 'ridesure_admin';

  /// Persists a notification (idempotent when [dedupeKey] is supplied),
  /// forwards to the push gateway, and emits a live [RealtimeEvent].
  Future<AppNotification> notifyUser(
    Session session, {
    required int userId,
    required NotificationType type,
    required String title,
    required String body,
    int? rideId,
    int? recoveryRequestId,
    String? dedupeKey,
    String eventType = 'notification',
    String? payloadJson,
    bool broadcastToAdmin = false,
  }) async {
    if (dedupeKey != null) {
      final existing = await AppNotification.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(userId) & t.dedupeKey.equals(dedupeKey),
      );
      if (existing != null) {
        return existing;
      }
    }

    var notification = AppNotification(
      userId: userId,
      rideId: rideId,
      recoveryRequestId: recoveryRequestId,
      type: type,
      title: title,
      body: body,
      dedupeKey: dedupeKey,
      isRead: false,
      deliveryStatus: 'pending',
    );
    notification = await AppNotification.db.insertRow(session, notification);

    final deliveryStatus = await gateway.sendPush(
      session: session,
      userId: userId,
      notification: notification,
    );
    notification = await AppNotification.db.updateRow(
      session,
      notification.copyWith(deliveryStatus: deliveryStatus),
    );

    final event = RealtimeEvent(
      eventType: eventType,
      rideId: rideId,
      recoveryRequestId: recoveryRequestId,
      targetUserId: userId,
      title: title,
      message: body,
      payloadJson: payloadJson,
      timestamp: DateTime.now().toUtc(),
    );

    await session.messages.postMessage(userChannel(userId), event);
    if (rideId != null) {
      await session.messages.postMessage(rideChannel(rideId), event);
    }
    if (broadcastToAdmin) {
      await session.messages.postMessage(adminChannel, event);
    }

    return notification;
  }

  /// Broadcasts a real-time event without creating an inbox row.
  Future<void> publishEvent(
    Session session, {
    required String eventType,
    required String title,
    required String message,
    int? targetUserId,
    int? rideId,
    int? recoveryRequestId,
    String? payloadJson,
    bool broadcastToAdmin = true,
  }) async {
    final event = RealtimeEvent(
      eventType: eventType,
      rideId: rideId,
      recoveryRequestId: recoveryRequestId,
      targetUserId: targetUserId,
      title: title,
      message: message,
      payloadJson: payloadJson,
      timestamp: DateTime.now().toUtc(),
    );

    if (targetUserId != null) {
      await session.messages.postMessage(userChannel(targetUserId), event);
    }
    if (rideId != null) {
      await session.messages.postMessage(rideChannel(rideId), event);
    }
    if (broadcastToAdmin) {
      await session.messages.postMessage(adminChannel, event);
    }
  }
}

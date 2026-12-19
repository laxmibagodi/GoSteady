import 'package:serverpod/serverpod.dart';

import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/notification_service.dart';

/// In-app notifications and authenticated real-time event streaming endpoint.
class NotificationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<AppNotification>> listMyNotifications(
    Session session, {
    int limit = 40,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    return AppNotification.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: limit.clamp(1, 100),
    );
  }

  Future<void> markAsRead(Session session, int notificationId) async {
    final user = await AuthGuard.requireProfile(session);
    final item = await AppNotification.db.findById(session, notificationId);
    if (item == null) return;
    AuthGuard.ensureOwnerOrAdmin(user, item.userId);
    await AppNotification.db.updateRow(session, item.copyWith(isRead: true));
  }

  Future<void> markAllAsRead(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    final unread = await AppNotification.db.find(
      session,
      where: (t) => t.userId.equals(user.id!) & t.isRead.equals(false),
    );
    for (final n in unread) {
      await AppNotification.db.updateRow(session, n.copyWith(isRead: true));
    }
  }

  /// Authenticated real-time stream scoped strictly to the signed-in user
  /// (plus admin operational events when the caller holds admin role).
  Stream<RealtimeEvent> events(Session session) async* {
    final user = await AuthGuard.requireProfile(session);
    final userStream = session.messages.createStream<RealtimeEvent>(
      NotificationService.userChannel(user.id!),
    );

    yield RealtimeEvent(
      eventType: 'stream_connected',
      targetUserId: user.id,
      title: 'Connected',
      message: 'Real-time RideSure updates active.',
      timestamp: DateTime.now().toUtc(),
    );

    await for (final event in userStream) {
      yield event;
    }
  }

  /// Authenticated stream for a specific ride's live status, check-in, and ETA updates.
  Stream<RealtimeEvent> rideEvents(Session session, int rideId) async* {
    await AuthGuard.requireProfile(session);
    final stream = session.messages.createStream<RealtimeEvent>(
      NotificationService.rideChannel(rideId),
    );
    await for (final event in stream) {
      yield event;
    }
  }
}

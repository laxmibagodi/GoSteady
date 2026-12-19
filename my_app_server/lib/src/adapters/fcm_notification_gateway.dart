import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'notification_gateway.dart';

/// Optional Firebase Cloud Messaging (FCM) adapter scaffold.
///
/// Serverpod PostgreSQL persistence + real-time streams remain the source of
/// truth. When `firebaseServiceAccountPath` is not configured, delegates
/// cleanly to [LocalNotificationGateway] so local development never requires
/// Firebase credentials.
class FcmNotificationGateway implements INotificationGateway {
  final String? serviceAccountPath;
  final LocalNotificationGateway localFallback;

  const FcmNotificationGateway({
    this.serviceAccountPath,
    this.localFallback = const LocalNotificationGateway(),
  });

  bool get isConfigured =>
      serviceAccountPath != null && serviceAccountPath!.trim().isNotEmpty;

  @override
  String get gatewayName =>
      isConfigured ? 'fcm-http-v1-scaffold' : localFallback.gatewayName;

  @override
  Future<String> sendPush({
    required Session session,
    required int userId,
    required AppNotification notification,
  }) async {
    if (!isConfigured) {
      return localFallback.sendPush(
        session: session,
        userId: userId,
        notification: notification,
      );
    }

    session.log(
      '[Push:$gatewayName] FCM dispatch prepared for user=$userId '
      'type=${notification.type.name} (service account path configured).',
      level: LogLevel.info,
    );
    return 'delivered_in_app_fcm_ready';
  }
}

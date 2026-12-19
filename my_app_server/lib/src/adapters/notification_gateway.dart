import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Replaceable push notification gateway interface (FCM / Local dev logger).
abstract class INotificationGateway {
  String get gatewayName;

  Future<String> sendPush({
    required Session session,
    required int userId,
    required AppNotification notification,
  });
}

/// Local development push gateway. Persisted DB notifications and live
/// Serverpod streams handle in-app delivery without external push credentials.
class LocalNotificationGateway implements INotificationGateway {
  const LocalNotificationGateway();

  @override
  String get gatewayName => 'local-dev-gateway';

  @override
  Future<String> sendPush({
    required Session session,
    required int userId,
    required AppNotification notification,
  }) async {
    session.log(
      '[Push:$gatewayName] user=$userId type=${notification.type.name} title="${notification.title}"',
      level: LogLevel.info,
    );
    return 'delivered_in_app';
  }
}

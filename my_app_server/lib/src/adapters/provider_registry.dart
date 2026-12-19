import 'dart:io';

import 'package:serverpod/serverpod.dart';

import 'fcm_notification_gateway.dart';
import 'geoapify_routing_provider.dart';
import 'gnani_vachana_provider.dart';

/// Central server-side registry reading external provider keys strictly from
/// `session.passwords` (gitignored `config/passwords.yaml`) or environment
/// variables. Zero hardcoded secrets.
class ProviderRegistry {
  const ProviderRegistry._();

  static String? _readSecret(
    Session session, {
    required String passwordKey,
    required String envKey,
  }) {
    final fromPod = session.passwords[passwordKey];
    if (fromPod != null && fromPod.trim().isNotEmpty) {
      return fromPod.trim();
    }
    final fromEnv = Platform.environment[envKey];
    if (fromEnv != null && fromEnv.trim().isNotEmpty) {
      return fromEnv.trim();
    }
    return null;
  }

  static GeoapifyRoutingProvider routing(Session session) {
    return GeoapifyRoutingProvider(
      geoapifyApiKey: _readSecret(
        session,
        passwordKey: 'geoapifyApiKey',
        envKey: 'GEOAPIFY_API_KEY',
      ),
      osrmBaseUrl:
          _readSecret(
            session,
            passwordKey: 'osrmBaseUrl',
            envKey: 'OSRM_BASE_URL',
          ) ??
          'https://router.project-osrm.org',
      osmTileUrl:
          _readSecret(
            session,
            passwordKey: 'osmTileUrl',
            envKey: 'OSM_TILE_URL',
          ) ??
          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
      nominatimBaseUrl:
          _readSecret(
            session,
            passwordKey: 'nominatimBaseUrl',
            envKey: 'NOMINATIM_BASE_URL',
          ) ??
          'https://nominatim.openstreetmap.org',
    );
  }

  static GnaniVachanaVoiceProvider gnani(Session session) {
    return GnaniVachanaVoiceProvider(
      apiKey: _readSecret(
        session,
        passwordKey: 'gnaniApiKey',
        envKey: 'GNANI_API_KEY',
      ),
      baseUrl:
          _readSecret(
            session,
            passwordKey: 'gnaniBaseUrl',
            envKey: 'GNANI_BASE_URL',
          ) ??
          'https://api.vachana.ai',
    );
  }

  static FcmNotificationGateway notifications(Session session) {
    return FcmNotificationGateway(
      serviceAccountPath: _readSecret(
        session,
        passwordKey: 'firebaseServiceAccountPath',
        envKey: 'FIREBASE_SERVICE_ACCOUNT_PATH',
      ),
    );
  }
}

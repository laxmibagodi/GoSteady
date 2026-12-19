import 'package:serverpod/serverpod.dart';

import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/seed_service.dart';

/// Development/Hackathon Demo endpoint for deterministic seeding and executing
/// the Zero-Stranding cancellation and breakdown demonstrations.
class DemoEndpoint extends Endpoint {
  final SeedService _seed = const SeedService();

  /// Idempotently loads demo dataset (development/test modes only).
  Future<Map<String, String>> ensureSeeded(Session session) async {
    if (session.serverpod.runMode == 'production') {
      throw RideSureException(
        code: 'DEMO_DISABLED',
        message: 'Demo seeding is disabled in production.',
      );
    }
    return _seed.ensureSeeded(session);
  }

  /// Triggers the flagship 3-passenger cancellation recovery scenario.
  Future<RecoverySnapshot> runCancellationDemo(
    Session session, {
    bool emergencyBreakdown = false,
  }) async {
    if (session.serverpod.runMode == 'production') {
      throw RideSureException(
        code: 'DEMO_DISABLED',
        message: 'Demo scenarios are disabled in production.',
      );
    }
    final actor = await AuthGuard.requireProfile(session);
    return _seed.runCancellationDemo(
      session,
      actor: actor,
      emergencyBreakdown: emergencyBreakdown,
    );
  }
}

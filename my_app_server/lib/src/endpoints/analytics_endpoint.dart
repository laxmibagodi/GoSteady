import 'package:serverpod/serverpod.dart';

import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/sdg_analytics_service.dart';

/// SDG 11 Sustainable Mobility Analytics endpoint (Targets 11.2 & 11.6).
class AnalyticsEndpoint extends Endpoint {
  final SdgAnalyticsService _sdg = const SdgAnalyticsService();

  @override
  bool get requireLogin => true;

  Future<SdgImpactSummary> getSdgSummary(Session session) async {
    await AuthGuard.requireProfile(session);
    return _sdg.getSummary(session);
  }

  Future<double> getMyCarbonAvoidedKg(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    return _sdg.getUserCarbonAvoidedKg(session, user.id!);
  }
}

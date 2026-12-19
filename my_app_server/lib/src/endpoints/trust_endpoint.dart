import 'package:serverpod/serverpod.dart';

import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/predictive_intelligence_service.dart';
import '../services/trust_score_service.dart';

/// TrustScore (M6) and Predictive Reliability Intelligence (M1) endpoint.
class TrustEndpoint extends Endpoint {
  final TrustScoreService _trust = const TrustScoreService();
  final PredictiveIntelligenceService _intelligence =
      const PredictiveIntelligenceService();

  @override
  bool get requireLogin => true;

  Future<TrustSummary> getMyTrustSummary(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    final prediction = await _intelligence.assessUser(
      session,
      userId: user.id!,
      persist: true,
    );
    return _trust.buildSummary(
      session,
      userId: user.id!,
      latestPrediction: prediction,
    );
  }

  Future<PredictionRecord> getMyRiskAssessment(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    return _intelligence.assessUser(session, userId: user.id!, persist: true);
  }
}

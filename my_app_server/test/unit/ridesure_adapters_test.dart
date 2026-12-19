import 'package:my_app_server/src/adapters/gnani_voice_provider.dart';
import 'package:my_app_server/src/adapters/risk_predictor.dart';
import 'package:my_app_server/src/adapters/routing_provider.dart';
import 'package:my_app_server/src/generated/protocol.dart';
import 'package:my_app_server/src/services/ride_lifecycle_service.dart';
import 'package:test/test.dart';

void main() {
  group('MockRoutingProvider', () {
    const provider = MockRoutingProvider();

    test('estimates realistic urban distance and ETA', () {
      final est = provider.estimateRoute(
        originLat: 12.9784,
        originLng: 77.6408,
        destinationLat: 13.1338,
        destinationLng: 77.5678,
      );
      expect(est.distanceKm, greaterThan(15));
      expect(est.estimatedMinutes, greaterThan(25));
      expect(est.isEstimated, isTrue);
      expect(est.providerName, 'mock-haversine-dev');
    });

    test('computes high overlap for collinear pickup and drop', () {
      final metrics = provider.evaluateCompatibility(
        rideOriginLat: 12.9719,
        rideOriginLng: 77.6412,
        rideDestLat: 13.1338,
        rideDestLng: 77.5678,
        rideDistanceKm: 23.4,
        pickupLat: 12.9784,
        pickupLng: 77.6408,
        dropLat: 13.1338,
        dropLng: 77.5678,
      );
      expect(metrics.routeOverlapPct, greaterThan(80));
      expect(metrics.additionalDetourKm, lessThan(3));
    });
  });

  group('RuleBasedRiskPredictor', () {
    const predictor = RuleBasedRiskPredictor();

    test('returns low risk for reliable commuter and notes emergency waivers', () {
      final out = predictor.predict(
        const RiskPredictorInput(
          completedRides: 15,
          lateCancellations: 0,
          noShows: 0,
          emergencyWaivers: 2,
          recentDelaysMinutes: 0,
          currentTrustScore: 92,
        ),
      );
      expect(out.riskLevel, RiskLevel.low);
      expect(out.explanation, contains('emergency waiver'));
    });

    test('returns high risk for repeated late cancellations and no-shows', () {
      final out = predictor.predict(
        const RiskPredictorInput(
          completedRides: 2,
          lateCancellations: 2,
          noShows: 2,
          emergencyWaivers: 0,
          recentDelaysMinutes: 20,
          currentTrustScore: 55,
        ),
      );
      expect(out.riskLevel, RiskLevel.high);
      expect(out.riskScore, greaterThanOrEqualTo(70));
    });
  });

  group('MockGnaniVoiceProvider', () {
    const voice = MockGnaniVoiceProvider();

    test('requires confirmation for breakdown and cancel commands', () async {
      final breakdown = await voice.interpretTranscript(
        transcript: 'Report a vehicle breakdown',
      );
      expect(breakdown.intent, VoiceIntent.reportBreakdown);
      expect(breakdown.requiresConfirmation, isTrue);
      expect(breakdown.isMockProvider, isTrue);

      final cancel = await voice.interpretTranscript(
        transcript: 'Cancel my ride now',
      );
      expect(cancel.intent, VoiceIntent.cancelRide);
      expect(cancel.requiresConfirmation, isTrue);
    });

    test('classifies core commuter intents accurately', () async {
      expect(
        (await voice.interpretTranscript(
          transcript: 'Find me a ride to college tomorrow morning',
        )).intent,
        VoiceIntent.findRide,
      );
      expect(
        (await voice.interpretTranscript(
          transcript: 'My driver cancelled. Find another ride.',
        )).intent,
        VoiceIntent.requestBackup,
      );
      expect(
        (await voice.interpretTranscript(
          transcript: "What's my TrustScore?",
        )).intent,
        VoiceIntent.checkTrustScore,
      );
      expect(
        (await voice.interpretTranscript(
          transcript: 'How much carbon emission have I helped avoid?',
        )).intent,
        VoiceIntent.checkCarbonImpact,
      );
    });
  });

  group('RideLifecycleService state machine', () {
    test('allows valid forward transitions and blocks terminal reversals', () {
      expect(
        RideLifecycleService.canTransition(
          RideStatus.scheduled,
          RideStatus.confirmed,
        ),
        isTrue,
      );
      expect(
        RideLifecycleService.canTransition(
          RideStatus.confirmed,
          RideStatus.cancelled,
        ),
        isTrue,
      );
      expect(
        RideLifecycleService.canTransition(
          RideStatus.completed,
          RideStatus.inProgress,
        ),
        isFalse,
      );
      expect(
        RideLifecycleService.canTransition(
          RideStatus.cancelled,
          RideStatus.confirmed,
        ),
        isFalse,
      );
    });
  });
}

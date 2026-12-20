import 'package:my_app_server/src/adapters/risk_predictor.dart';
import 'package:my_app_server/src/generated/protocol.dart';
import 'package:my_app_server/src/services/seed_service.dart';
import 'package:my_app_server/src/services/trust_score_service.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given seeded RideSure backend', (sessionBuilder, endpoints) {
    late TestSessionBuilder driverSession;
    late TestSessionBuilder passengerSession;
    late TestSessionBuilder adminSession;

    setUp(() async {
      final session = sessionBuilder.build();
      await const SeedService().ensureSeeded(session);

      final driver = (await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.email.equals(SeedService.demoDriverEmail),
      ))!;
      final passenger = (await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.email.equals(SeedService.demoPassengerEmail),
      ))!;
      final admin = (await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.email.equals(SeedService.demoAdminEmail),
      ))!;

      driverSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          driver.authUserId.uuid,
          const {},
        ),
      );
      passengerSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          passenger.authUserId.uuid,
          const {},
        ),
      );
      adminSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          admin.authUserId.uuid,
          {Scope.admin},
        ),
      );
    });

    test('when passenger calls admin dashboard then throws ADMIN_REQUIRED', () async {
      await expectLater(
        endpoints.admin.getDashboard(passengerSession),
        throwsA(isA<RideSureException>()),
      );
    });

    test('when driver cancels ride with 3 passengers then Zero-Stranding recovers idempotently', () async {
      final snap1 = await endpoints.demo.runCancellationDemo(
        driverSession,
        emergencyBreakdown: false,
      );
      expect(snap1.request.affectedPassengers, 3);
      expect(snap1.recommendations, isNotEmpty);

      // Re-running must return same recovery request (no duplicates).
      final snap2 = await endpoints.demo.runCancellationDemo(
        driverSession,
        emergencyBreakdown: false,
      );
      expect(snap2.request.id, snap1.request.id);

      // Passenger receives top 3 ranked backup drivers with TrustScores.
      final myRecs = await endpoints.recovery.myPendingRecommendations(
        passengerSession,
      );
      expect(myRecs.length, 3);
      for (final rec in myRecs) {
        expect(rec.driverTrustScore, greaterThanOrEqualTo(85.0));
      }

      // Passenger rejects rank #3, then accepts rank #1 atomically.
      await endpoints.recovery.respondToRecommendation(
        passengerSession,
        recommendationId: myRecs.last.id!,
        accept: false,
      );
      final afterAccept = await endpoints.recovery.respondToRecommendation(
        passengerSession,
        recommendationId: myRecs.first.id!,
        accept: true,
      );
      expect(afterAccept.request.recoveredPassengers, 1);

      // Admin sees live recovery stats from PostgreSQL.
      final adminData = await endpoints.admin.getDashboard(adminSession);
      expect(adminData.recoveryRequests, 1);
      expect(adminData.successfulRecoveries, 1);
      expect(adminData.sdgImpact.isEstimate, isTrue);
    });

    test('when emergency breakdown is reported then driver penalty is waived', () async {
      final session = sessionBuilder.build();
      final before = (await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.email.equals(SeedService.demoDriverEmail),
      ))!;

      await endpoints.demo.runCancellationDemo(
        driverSession,
        emergencyBreakdown: true,
      );

      final after = (await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.email.equals(SeedService.demoDriverEmail),
      ))!;
      expect(after.trustScore, before.trustScore);
    });

    test('when passenger files dispute and admin resolves then audit trail records both steps', () async {
      final rides = await endpoints.ride.listActiveRides(passengerSession);
      final dispute = await endpoints.dispute.fileDispute(
        passengerSession,
        rideId: rides.first.id!,
        category: DisputeCategory.lateCancellation,
        description: 'Driver cancelled late without prior message',
      );
      expect(dispute.status, DisputeStatus.open);

      final resolved = await endpoints.dispute.resolveDispute(
        adminSession,
        disputeId: dispute.id!,
        upheld: true,
        resolutionNote: 'Confirmed via ride event timestamps',
        trustDelta: 0.0,
      );
      expect(resolved.status, DisputeStatus.resolvedValid);

      final audit = await endpoints.dispute.getAuditTrail(
        passengerSession,
        dispute.id!,
      );
      expect(audit.length, 2);
    });

    test('when passenger uses voice assistant then returns real TrustScore and requires confirmation for breakdown', () async {
      final trustReply = await endpoints.voice.sendCommand(
        passengerSession,
        transcript: "What's my TrustScore?",
        locale: 'en-IN',
        confirmed: false,
      );
      expect(trustReply.intent, VoiceIntent.checkTrustScore);
      expect(
        trustReply.providerName,
        anyOf('gnani-vachana-v3', 'gnani-dev-fallback'),
      );
      expect(trustReply.responseText, contains('TrustScore'));

      final sosReply = await endpoints.voice.sendCommand(
        driverSession,
        transcript: 'Report a vehicle breakdown',
        locale: 'en-IN',
        confirmed: false,
      );
      expect(sosReply.requiresConfirmation, isTrue);
      expect(sosReply.confirmationAction, 'report_breakdown');
    });

    test('when driver queries performance and rewards then returns verified stats and badges', () async {
      final perf = await endpoints.trust.getDriverPerformance(driverSession);
      expect(perf.reliabilityPoints, greaterThanOrEqualTo(0));
      expect(perf.onTimePct, inInclusiveRange(0, 100));

      final rewards = await endpoints.trust.getRewardsSummary(driverSession);
      expect(rewards.achievements, isNotEmpty);
      expect(rewards.leaderboard, isNotEmpty);
    });

    test('when admin manages users and config then persists updates and rejects non-admin', () async {
      final users = await endpoints.admin.listUsers(adminSession);
      final driver = users.firstWhere(
        (u) => u.email == SeedService.demoDriverEmail,
      );

      await expectLater(
        () => endpoints.admin.verifyDriver(
          passengerSession,
          userId: driver.id!,
          verified: false,
        ),
        throwsA(anything),
      );

      final updatedDriver = await endpoints.admin.verifyDriver(
        adminSession,
        userId: driver.id!,
        verified: true,
      );
      expect(updatedDriver.isVerified, isTrue);

      final savedCfg = await endpoints.admin.updateSystemConfig(
        adminSession,
        cancellationGraceMinutes: 45,
        maxDetourKm: 6.0,
        recoveryWindowMinutes: 25,
        routingProviderMode: 'geoapify-osm',
        autoRescueFallback: true,
      );
      expect(savedCfg.cancellationGraceMinutes, 45);
      expect(savedCfg.maxDetourKm, 6.0);
    });

    test('when cancellation penalties and punctuality rewards run then ledger enforces rates, idempotency and reversals', () async {
      final session = sessionBuilder.build();
      const trust = TrustScoreService();

      expect(TrustScoreService.penaltyRateForNotice(noticeMinutes: 200), 0.0);
      expect(TrustScoreService.penaltyRateForNotice(noticeMinutes: 150), 0.10);
      expect(TrustScoreService.penaltyRateForNotice(noticeMinutes: 90), 0.25);
      expect(TrustScoreService.penaltyRateForNotice(noticeMinutes: 20), 0.50);
      expect(
        TrustScoreService.penaltyRateForNotice(
          noticeMinutes: 0,
          isNoShow: true,
        ),
        0.75,
      );

      final driver = (await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.email.equals(SeedService.demoDriverEmail),
      ))!;
      final startPts = driver.reliabilityPoints;

      // Emergency is waived
      final waived = await trust.applyCancellationPenaltyLedger(
        session,
        userId: driver.id!,
        rideId: 1,
        noticeMinutes: 10,
        isConfirmedRide: true,
        isEmergency: true,
      );
      expect(waived, isNull);

      // 20 min notice => 50% penalty, idempotent, then reversible
      final entry = await trust.applyCancellationPenaltyLedger(
        session,
        userId: driver.id!,
        rideId: 9991,
        noticeMinutes: 20,
        isConfirmedRide: true,
        isEmergency: false,
        idempotencyKey: 'test_penalty_9991',
      );
      expect(entry, isNotNull);
      expect(entry!.pointsDelta, -(startPts * 0.50).floor());

      final dup = await trust.applyCancellationPenaltyLedger(
        session,
        userId: driver.id!,
        rideId: 9991,
        noticeMinutes: 20,
        isConfirmedRide: true,
        isEmergency: false,
        idempotencyKey: 'test_penalty_9991',
      );
      expect(dup!.id, entry.id);

      final reversal = await trust.reversePenaltyLedger(
        session,
        ledgerId: entry.id!,
        reason: 'Dispute upheld in test',
      );
      expect(reversal, isNotNull);
      expect(reversal!.pointsDelta, -entry.pointsDelta);

      final afterReversal = (await UserProfile.db.findById(session, driver.id!))!;
      expect(afterReversal.reliabilityPoints, startPts);

      // Punctuality reward (+10 on-time)
      final awarded = await trust.awardPunctualityPoints(
        session,
        userId: driver.id!,
        rideId: 9992,
        delayMinutes: 0,
      );
      expect(awarded, greaterThanOrEqualTo(10));
    });

    test('when map approach simulation runs then advances along route and reaches DRIVER_ARRIVED', () async {
      final rides = await endpoints.ride.listActiveRides(passengerSession);
      final rideId = rides.first.id!;

      final simStart = await endpoints.eta.startLocationSimulation(
        passengerSession,
        rideId,
      );
      expect(simStart.isSimulated, isTrue);
      expect(simStart.disclaimer, contains('DEMO / SIMULATED'));
      expect(simStart.statusLabel, 'DRIVER_EN_ROUTE');

      var simEnd = await endpoints.eta.advanceLocationSimulation(
        passengerSession,
        rideId,
        stepIncrement: 50,
      );
      var guard = 0;
      while (simEnd != null && !simEnd.isArrived && guard < 20) {
        guard++;
        simEnd = await endpoints.eta.advanceLocationSimulation(
          passengerSession,
          rideId,
          stepIncrement: 50,
        );
      }
      expect(simEnd, isNotNull);
      expect(simEnd!.isArrived, isTrue);
      expect(simEnd.statusLabel, 'DRIVER_ARRIVED');
    });

    test('when external ML predictor is unconfigured then safely falls back to rule-based prediction', () async {
      const ml = ExternalMLRiskPredictor();
      expect(ml.isConfigured, isFalse);
      final out = ml.predict(
        const RiskPredictorInput(
          completedRides: 8,
          lateCancellations: 0,
          noShows: 0,
          emergencyWaivers: 0,
          recentDelaysMinutes: 0,
          currentTrustScore: 92,
        ),
      );
      expect(out.riskLevel, RiskLevel.low);
      expect(out.predictorName, contains('fallback'));
    });

    test('when non-owner or non-admin attempts privileged ride or admin action then backend rejects with exception', () async {
      final rides = await endpoints.ride.listActiveRides(driverSession);
      final ride = rides.first;

      await expectLater(
        () => endpoints.ride.cancelRide(
          passengerSession,
          rideId: ride.id!,
          reason: 'Unauthorized cancel attempt',
        ),
        throwsA(anything),
      );

      await expectLater(
        () => endpoints.ride.completeRide(passengerSession, ride.id!),
        throwsA(anything),
      );

      await expectLater(
        () => endpoints.admin.listAllRides(passengerSession),
        throwsA(anything),
      );

      await expectLater(
        () => endpoints.admin.setUserStatus(
          driverSession,
          userId: 1,
          status: 'suspended',
        ),
        throwsA(anything),
      );
    });

    test('when user registers with email, username & password then persists in DB and logs in with either username or email', () async {
      final authReg = await endpoints.ridesureAuth.registerWithEmailPassword(
        sessionBuilder,
        email: 'kiran.hyd@gosteady.test',
        username: 'kiranhyd',
        password: 'Password123!',
        roleKey: 'driver',
        fullName: 'Kiran Reddy',
      );
      expect(authReg.token, isNotEmpty);

      final loginByUsername = await endpoints.ridesureAuth.loginWithEmailPassword(
        sessionBuilder,
        identifier: 'kiranhyd',
        password: 'Password123!',
      );
      expect(loginByUsername.authUserId, authReg.authUserId);

      final loginByEmail = await endpoints.ridesureAuth.loginWithEmailPassword(
        sessionBuilder,
        identifier: 'kiran.hyd@gosteady.test',
        password: 'Password123!',
      );
      expect(loginByEmail.authUserId, authReg.authUserId);

      await expectLater(
        () => endpoints.ridesureAuth.loginWithEmailPassword(
          sessionBuilder,
          identifier: 'kiranhyd',
          password: 'WrongPassword',
        ),
        throwsA(anything),
      );
    });

    test('when local dev admin logs in and ML prediction runs then persists NoShowPrediction and enforces admin access', () async {
      final adminAuth = await endpoints.ridesureAuth.loginWithEmailPassword(
        sessionBuilder,
        identifier: SeedService.localAdminEmail,
        password: 'GoSteady@Admin2026!',
      );
      expect(adminAuth.token, isNotEmpty);

      final mlOverview = await endpoints.admin.getMlOverview(adminSession);
      expect(mlOverview['modelName'], isNotEmpty);

      await expectLater(
        () => endpoints.admin.getMlOverview(passengerSession),
        throwsA(anything),
      );

      final rides = await endpoints.ride.listActiveRides(driverSession);
      final pred = await endpoints.trust.predictRideNoShow(
        driverSession,
        rides.first.id!,
        forceRefresh: false,
      );
      expect(pred.riskCategory, anyOf('LOW', 'MODERATE', 'HIGH'));
      expect(pred.riskProbability, inInclusiveRange(0.0, 1.0));
      expect(pred.explanation, isNotEmpty);

      // Cached prediction returned within 15-minute window
      final cached = await endpoints.trust.predictRideNoShow(
        driverSession,
        rides.first.id!,
        forceRefresh: false,
      );
      expect(cached.id, pred.id);
    });
  });
}

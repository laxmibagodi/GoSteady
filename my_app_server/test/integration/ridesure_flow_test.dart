import 'package:my_app_server/src/generated/protocol.dart';
import 'package:my_app_server/src/services/seed_service.dart';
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

      // Passenger accepts top recommendation explicitly.
      final myRecs = await endpoints.recovery.myPendingRecommendations(
        passengerSession,
      );
      expect(myRecs, isNotEmpty);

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
  });
}

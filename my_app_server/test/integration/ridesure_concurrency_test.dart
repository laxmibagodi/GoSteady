import 'package:my_app_server/src/generated/protocol.dart';
import 'package:my_app_server/src/services/seed_service.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given a 1-seat ride with concurrent reservation attempts',
    (sessionBuilder, endpoints) {
      test(
        'when two passengers reserve simultaneously then only one succeeds and seats never go negative',
        () async {
          final session = sessionBuilder.build();
          await const SeedService().ensureSeeded(session);

          final driver = (await UserProfile.db.findFirstRow(
            session,
            where: (t) => t.email.equals(SeedService.demoDriverEmail),
          ))!;
          final p1 = (await UserProfile.db.findFirstRow(
            session,
            where: (t) => t.email.equals('meera.p@ridesure.demo'),
          ))!;
          final p2 = (await UserProfile.db.findFirstRow(
            session,
            where: (t) => t.email.equals('dev.p@ridesure.demo'),
          ))!;

          final driverSession = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              driver.authUserId.uuid,
              const {},
            ),
          );
          final p1Session = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              p1.authUserId.uuid,
              const {},
            ),
          );
          final p2Session = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              p2.authUserId.uuid,
              const {},
            ),
          );

          final ride = await endpoints.ride.createRide(
            driverSession,
            title: 'Single Seat Race Test',
            corridorCode: 'UNI-IND-BMS',
            originLabel: 'Indiranagar',
            originLat: 12.9784,
            originLng: 77.6408,
            destinationLabel: 'BMSIT',
            destinationLat: 13.1338,
            destinationLng: 77.5678,
            departureTime: DateTime.now().toUtc().add(const Duration(hours: 3)),
            totalSeats: 1,
            isRecurring: false,
            maxDetourKm: 3.0,
          );

          int successes = 0;
          int failures = 0;

          await Future.wait<void>([
            () async {
              try {
                await endpoints.ride.joinRide(
                  p1Session,
                  rideId: ride.id!,
                  pickupLabel: 'Indiranagar',
                  pickupLat: 12.9784,
                  pickupLng: 77.6408,
                  dropLabel: 'BMSIT',
                  dropLat: 13.1338,
                  dropLng: 77.5678,
                  autoConfirm: true,
                );
                successes++;
              } catch (_) {
                failures++;
              }
            }(),
            () async {
              try {
                await endpoints.ride.joinRide(
                  p2Session,
                  rideId: ride.id!,
                  pickupLabel: 'CMH Rd',
                  pickupLat: 12.9781,
                  pickupLng: 77.6371,
                  dropLabel: 'BMSIT',
                  dropLat: 13.1338,
                  dropLng: 77.5678,
                  autoConfirm: true,
                );
                successes++;
              } catch (_) {
                failures++;
              }
            }(),
          ]);

          expect(successes, 1);
          expect(failures, 1);

          final refreshed = await Ride.db.findById(session, ride.id!);
          expect(refreshed!.availableSeats, 0);
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}

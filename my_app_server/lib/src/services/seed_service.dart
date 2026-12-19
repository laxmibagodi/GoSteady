import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;

import '../generated/protocol.dart';
import 'sdg_analytics_service.dart';
import 'zero_stranding_engine.dart';

/// Deterministic seed data and executable hackathon demonstration scenarios.
///
/// Demo accounts (DEVELOPMENT / DEMO ONLY — never used in production):
/// - Passenger: `aarav.passenger@ridesure.demo`
/// - Driver:    `priya.driver@ridesure.demo`
/// - Admin:     `rohan.admin@ridesure.demo`
class SeedService {
  const SeedService();

  static const String demoPassengerEmail = 'aarav.passenger@ridesure.demo';
  static const String demoDriverEmail = 'priya.driver@ridesure.demo';
  static const String demoAdminEmail = 'rohan.admin@ridesure.demo';

  /// Idempotently seeds realistic college/office commuters, vehicles, routes,
  /// backup groups, confirmed rides, past SDG impact, and reliability history.
  Future<Map<String, String>> ensureSeeded(Session session) async {
    final existingCount = await UserProfile.db.count(session);
    if (existingCount >= 6) {
      return {
        'status': 'already_seeded',
        'message': 'RideSure demo dataset is already loaded.',
      };
    }

    final now = DateTime.now().toUtc();
    final morningBase = DateTime.utc(
      now.year,
      now.month,
      now.day,
      now.hour + 1,
      15,
    );

    // 1. Seed commuter profiles (creating real AuthUser rows when needed).
    final aarav = await _ensureUser(
      session,
      email: demoPassengerEmail,
      fullName: 'Aarav Kulkarni',
      phone: '+91-98450-11223',
      role: UserRole.passenger,
      commuterType: CommuterType.college,
      organization: 'BMS Institute of Technology',
      homeLabel: 'Indiranagar Metro',
      homeLat: 12.9784,
      homeLng: 77.6408,
      destLabel: 'BMSIT Campus',
      destLat: 13.1338,
      destLng: 77.5678,
      preferredDepartureTime: '08:15',
      emergencyContactName: 'Sunita Kulkarni',
      emergencyContactPhone: '+91-98450-11000',
      trustScore: 89.5,
      completedRides: 14,
      isDemoAccount: true,
    );

    final priya = await _ensureUser(
      session,
      email: demoDriverEmail,
      fullName: 'Priya Sharma',
      phone: '+91-98801-44556',
      role: UserRole.driver,
      commuterType: CommuterType.college,
      organization: 'BMS Institute of Technology',
      homeLabel: 'Indiranagar 100ft Rd',
      homeLat: 12.9719,
      homeLng: 77.6412,
      destLabel: 'BMSIT Campus',
      destLat: 13.1338,
      destLng: 77.5678,
      preferredDepartureTime: '08:10',
      emergencyContactName: 'Vikram Sharma',
      emergencyContactPhone: '+91-98801-44000',
      trustScore: 93.0,
      completedRides: 26,
      isDemoAccount: true,
    );

    final rohan = await _ensureUser(
      session,
      email: demoAdminEmail,
      fullName: 'Rohan Nair',
      phone: '+91-99000-77889',
      role: UserRole.admin,
      commuterType: CommuterType.office,
      organization: 'RideSure Reliability Ops',
      homeLabel: 'Koramangala 4th Block',
      homeLat: 12.9352,
      homeLng: 77.6245,
      destLabel: 'MG Road Hub',
      destLat: 12.9756,
      destLng: 77.6066,
      preferredDepartureTime: '09:00',
      trustScore: 96.0,
      completedRides: 31,
      isDemoAccount: true,
      grantAdminScope: true,
    );

    final kavya = await _ensureUser(
      session,
      email: 'kavya.backup@ridesure.demo',
      fullName: 'Kavya Menon',
      phone: '+91-98451-33445',
      role: UserRole.driver,
      commuterType: CommuterType.college,
      organization: 'BMS Institute of Technology',
      homeLabel: 'Domlur Flyover',
      homeLat: 12.9609,
      homeLng: 77.6387,
      destLabel: 'BMSIT Campus',
      destLat: 13.1338,
      destLng: 77.5678,
      preferredDepartureTime: '08:20',
      trustScore: 91.5,
      completedRides: 19,
      isDemoAccount: true,
    );

    final karthik = await _ensureUser(
      session,
      email: 'karthik.ev@ridesure.demo',
      fullName: 'Karthik Reddy',
      phone: '+91-97400-55667',
      role: UserRole.driver,
      commuterType: CommuterType.college,
      organization: 'BMS Institute of Technology',
      homeLabel: 'Ulsoor Lake',
      homeLat: 12.9817,
      homeLng: 77.6203,
      destLabel: 'BMSIT Campus',
      destLat: 13.1338,
      destLng: 77.5678,
      preferredDepartureTime: '08:25',
      trustScore: 94.5,
      completedRides: 22,
      isDemoAccount: true,
    );

    final meera = await _ensureUser(
      session,
      email: 'meera.p@ridesure.demo',
      fullName: 'Meera Iyer',
      role: UserRole.passenger,
      commuterType: CommuterType.college,
      organization: 'BMS Institute of Technology',
      homeLabel: 'CMH Road',
      homeLat: 12.9781,
      homeLng: 77.6371,
      destLabel: 'BMSIT Campus',
      destLat: 13.1338,
      destLng: 77.5678,
      trustScore: 86.0,
      completedRides: 9,
      isDemoAccount: true,
    );

    final dev = await _ensureUser(
      session,
      email: 'dev.p@ridesure.demo',
      fullName: 'Dev Patel',
      role: UserRole.passenger,
      commuterType: CommuterType.college,
      organization: 'BMS Institute of Technology',
      homeLabel: 'Halasuru Metro',
      homeLat: 12.9759,
      homeLng: 77.6269,
      destLabel: 'BMSIT Campus',
      destLat: 13.1338,
      destLng: 77.5678,
      trustScore: 82.0,
      completedRides: 6,
      isDemoAccount: true,
    );

    final ananya = await _ensureUser(
      session,
      email: 'ananya.office@ridesure.demo',
      fullName: 'Ananya Rao',
      role: UserRole.driver,
      commuterType: CommuterType.office,
      organization: 'Manyata Tech Park',
      homeLabel: 'Koramangala Sony Signal',
      homeLat: 12.9369,
      homeLng: 77.6267,
      destLabel: 'Manyata Tech Park',
      destLat: 13.0458,
      destLng: 77.6203,
      trustScore: 90.0,
      completedRides: 16,
      isDemoAccount: true,
    );

    // 2. Seed Vehicles.
    final priyaCar = await _ensureVehicle(
      session,
      ownerId: priya.id!,
      make: 'Hyundai',
      model: 'i20 Asta',
      color: 'Slate Blue',
      plateNumber: 'KA-03-RS-2041',
      seatCapacity: 4,
      fuelType: 'petrol',
      co2: 142.0,
    );
    final kavyaCar = await _ensureVehicle(
      session,
      ownerId: kavya.id!,
      make: 'Tata',
      model: 'Nexon EV',
      color: 'Teal Mist',
      plateNumber: 'KA-01-EV-8820',
      seatCapacity: 3,
      fuelType: 'ev',
      co2: 42.0,
    );
    final karthikCar = await _ensureVehicle(
      session,
      ownerId: karthik.id!,
      make: 'Honda',
      model: 'City Hybrid',
      color: 'Pearl White',
      plateNumber: 'KA-04-RS-5512',
      seatCapacity: 3,
      fuelType: 'hybrid',
      co2: 96.0,
    );
    final ananyaCar = await _ensureVehicle(
      session,
      ownerId: ananya.id!,
      make: 'Maruti',
      model: 'Baleno Zeta',
      color: 'Silver',
      plateNumber: 'KA-05-RS-7741',
      seatCapacity: 3,
      fuelType: 'cng',
      co2: 108.0,
    );

    // 3. Seed Corridors / Commute Routes.
    final collegeRoute = await CommuteRoute.db.insertRow(
      session,
      CommuteRoute(
        name: 'Indiranagar -> BMSIT Campus',
        corridorCode: 'UNI-IND-BMS',
        originLabel: 'Indiranagar Metro',
        originLat: 12.9784,
        originLng: 77.6408,
        destinationLabel: 'BMSIT Campus',
        destinationLat: 13.1338,
        destinationLng: 77.5678,
        distanceKm: 23.4,
        estimatedMinutes: 46,
        isActive: true,
        createdAt: now,
      ),
    );
    final officeRoute = await CommuteRoute.db.insertRow(
      session,
      CommuteRoute(
        name: 'Koramangala -> Manyata Tech Park',
        corridorCode: 'OFF-KOR-MAN',
        originLabel: 'Koramangala Sony Signal',
        originLat: 12.9369,
        originLng: 77.6267,
        destinationLabel: 'Manyata Tech Park',
        destinationLat: 13.0458,
        destinationLng: 77.6203,
        distanceKm: 15.8,
        estimatedMinutes: 38,
        isActive: true,
        createdAt: now,
      ),
    );

    // 4. Seed Rescue Network Commute Backup Groups.
    final primaryGroup = await CommuteBackupGroup.db.insertRow(
      session,
      CommuteBackupGroup(
        name: 'Indiranagar Morning College Pod',
        corridorCode: 'UNI-IND-BMS',
        commuterType: CommuterType.college,
        originLabel: 'Indiranagar Metro',
        destinationLabel: 'BMSIT Campus',
        departureWindow: '08:00 – 08:30',
        isPrimary: true,
        maxMembers: 12,
        activeSeatsAvailable: 4,
        createdByUserId: priya.id,
        isActive: true,
        createdAt: now,
      ),
    );
    final backupGroup = await CommuteBackupGroup.db.insertRow(
      session,
      CommuteBackupGroup(
        name: 'North Corridor Rescue Network',
        corridorCode: 'UNI-IND-BMS',
        commuterType: CommuterType.college,
        originLabel: 'Domlur / Ulsoor / Indiranagar',
        destinationLabel: 'BMSIT Campus',
        departureWindow: '08:15 – 08:45',
        isPrimary: false,
        maxMembers: 18,
        activeSeatsAvailable: 6,
        createdByUserId: kavya.id,
        isActive: true,
        createdAt: now,
      ),
    );
    final officeGroup = await CommuteBackupGroup.db.insertRow(
      session,
      CommuteBackupGroup(
        name: 'Manyata Tech Park Express Backup',
        corridorCode: 'OFF-KOR-MAN',
        commuterType: CommuterType.office,
        originLabel: 'Koramangala',
        destinationLabel: 'Manyata Tech Park',
        departureWindow: '08:45 – 09:15',
        isPrimary: false,
        maxMembers: 16,
        activeSeatsAvailable: 5,
        createdByUserId: ananya.id,
        isActive: true,
        createdAt: now,
      ),
    );

    await CommuteBackupGroupMember.db.insert(session, [
      CommuteBackupGroupMember(
        groupId: primaryGroup.id!,
        userId: priya.id!,
        memberRole: 'leader',
        hasBackupVehicle: true,
        backupSeatCapacity: 4,
        joinedAt: now,
      ),
      CommuteBackupGroupMember(
        groupId: primaryGroup.id!,
        userId: aarav.id!,
        memberRole: 'member',
        joinedAt: now,
      ),
      CommuteBackupGroupMember(
        groupId: primaryGroup.id!,
        userId: meera.id!,
        memberRole: 'member',
        joinedAt: now,
      ),
      CommuteBackupGroupMember(
        groupId: backupGroup.id!,
        userId: kavya.id!,
        memberRole: 'leader',
        hasBackupVehicle: true,
        backupSeatCapacity: 3,
        joinedAt: now,
      ),
      CommuteBackupGroupMember(
        groupId: backupGroup.id!,
        userId: karthik.id!,
        memberRole: 'driver',
        hasBackupVehicle: true,
        backupSeatCapacity: 3,
        joinedAt: now,
      ),
      CommuteBackupGroupMember(
        groupId: backupGroup.id!,
        userId: aarav.id!,
        memberRole: 'member',
        joinedAt: now,
      ),
      CommuteBackupGroupMember(
        groupId: officeGroup.id!,
        userId: ananya.id!,
        memberRole: 'leader',
        hasBackupVehicle: true,
        backupSeatCapacity: 3,
        joinedAt: now,
      ),
      CommuteBackupGroupMember(
        groupId: officeGroup.id!,
        userId: rohan.id!,
        memberRole: 'member',
        joinedAt: now,
      ),
    ]);

    // 5. Seed Active Confirmed College Ride (Priya driving, 3 confirmed passengers)
    final primaryRide = await Ride.db.insertRow(
      session,
      Ride(
        driverId: priya.id!,
        vehicleId: priyaCar.id,
        routeId: collegeRoute.id,
        title: 'Morning College Express',
        corridorCode: 'UNI-IND-BMS',
        originLabel: 'Indiranagar 100ft Rd',
        originLat: 12.9719,
        originLng: 77.6412,
        destinationLabel: 'BMSIT Campus',
        destinationLat: 13.1338,
        destinationLng: 77.5678,
        distanceKm: 23.4,
        departureTime: morningBase,
        estimatedArrivalTime: morningBase.add(const Duration(minutes: 46)),
        isRecurring: true,
        recurrenceDays: 'MON,TUE,WED,THU,FRI',
        totalSeats: 3,
        availableSeats: 0,
        maxDetourKm: 4.0,
        status: RideStatus.confirmed,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await RideParticipant.db.insert(session, [
      RideParticipant(
        rideId: primaryRide.id!,
        passengerId: aarav.id!,
        pickupLabel: 'Indiranagar Metro',
        pickupLat: 12.9784,
        pickupLng: 77.6408,
        dropLabel: 'BMSIT Campus',
        dropLat: 13.1338,
        dropLng: 77.5678,
        status: ParticipantStatus.confirmed,
        detourKm: 0.9,
        requestedAt: now.subtract(const Duration(hours: 6)),
        confirmedAt: now.subtract(const Duration(hours: 5)),
      ),
      RideParticipant(
        rideId: primaryRide.id!,
        passengerId: meera.id!,
        pickupLabel: 'CMH Road',
        pickupLat: 12.9781,
        pickupLng: 77.6371,
        dropLabel: 'BMSIT Campus',
        dropLat: 13.1338,
        dropLng: 77.5678,
        status: ParticipantStatus.confirmed,
        detourKm: 0.7,
        requestedAt: now.subtract(const Duration(hours: 5)),
        confirmedAt: now.subtract(const Duration(hours: 4)),
      ),
      RideParticipant(
        rideId: primaryRide.id!,
        passengerId: dev.id!,
        pickupLabel: 'Halasuru Metro',
        pickupLat: 12.9759,
        pickupLng: 77.6269,
        dropLabel: 'BMSIT Campus',
        dropLat: 13.1338,
        dropLng: 77.5678,
        status: ParticipantStatus.confirmed,
        detourKm: 1.4,
        requestedAt: now.subtract(const Duration(hours: 4)),
        confirmedAt: now.subtract(const Duration(hours: 3)),
      ),
    ]);

    // 6. Seed Backup Candidate Rides on the same corridor.
    await Ride.db.insert(session, [
      Ride(
        driverId: kavya.id!,
        vehicleId: kavyaCar.id,
        routeId: collegeRoute.id,
        title: 'EV Campus Shuttle (Domlur -> BMSIT)',
        corridorCode: 'UNI-IND-BMS',
        originLabel: 'Domlur Flyover',
        originLat: 12.9609,
        originLng: 77.6387,
        destinationLabel: 'BMSIT Campus',
        destinationLat: 13.1338,
        destinationLng: 77.5678,
        distanceKm: 24.1,
        departureTime: morningBase.add(const Duration(minutes: 10)),
        estimatedArrivalTime: morningBase.add(const Duration(minutes: 58)),
        isRecurring: true,
        recurrenceDays: 'MON,TUE,WED,THU,FRI',
        totalSeats: 3,
        availableSeats: 2,
        maxDetourKm: 5.0,
        status: RideStatus.confirmed,
        createdAt: now,
        updatedAt: now,
      ),
      Ride(
        driverId: karthik.id!,
        vehicleId: karthikCar.id,
        routeId: collegeRoute.id,
        title: 'Hybrid Campus Backup (Ulsoor -> BMSIT)',
        corridorCode: 'UNI-IND-BMS',
        originLabel: 'Ulsoor Lake',
        originLat: 12.9817,
        originLng: 77.6203,
        destinationLabel: 'BMSIT Campus',
        destinationLat: 13.1338,
        destinationLng: 77.5678,
        distanceKm: 22.8,
        departureTime: morningBase.add(const Duration(minutes: 18)),
        estimatedArrivalTime: morningBase.add(const Duration(minutes: 62)),
        isRecurring: true,
        recurrenceDays: 'MON,TUE,WED,THU,FRI',
        totalSeats: 3,
        availableSeats: 3,
        maxDetourKm: 5.5,
        status: RideStatus.confirmed,
        createdAt: now,
        updatedAt: now,
      ),
      Ride(
        driverId: ananya.id!,
        vehicleId: ananyaCar.id,
        routeId: officeRoute.id,
        title: 'Office Express (Koramangala -> Manyata)',
        corridorCode: 'OFF-KOR-MAN',
        originLabel: 'Koramangala Sony Signal',
        originLat: 12.9369,
        originLng: 77.6267,
        destinationLabel: 'Manyata Tech Park',
        destinationLat: 13.0458,
        destinationLng: 77.6203,
        distanceKm: 15.8,
        departureTime: morningBase.add(const Duration(minutes: 45)),
        estimatedArrivalTime: morningBase.add(const Duration(minutes: 83)),
        isRecurring: true,
        recurrenceDays: 'MON,TUE,WED,THU,FRI',
        totalSeats: 3,
        availableSeats: 2,
        maxDetourKm: 4.0,
        status: RideStatus.confirmed,
        createdAt: now,
        updatedAt: now,
      ),
    ]);

    // 7. Seed Historical Completed Ride + SDG 11 Impact + Trust History
    final completedRide = await Ride.db.insertRow(
      session,
      Ride(
        driverId: priya.id!,
        vehicleId: priyaCar.id,
        routeId: collegeRoute.id,
        title: 'Yesterday College Commute',
        corridorCode: 'UNI-IND-BMS',
        originLabel: 'Indiranagar 100ft Rd',
        originLat: 12.9719,
        originLng: 77.6412,
        destinationLabel: 'BMSIT Campus',
        destinationLat: 13.1338,
        destinationLng: 77.5678,
        distanceKm: 23.4,
        departureTime: now.subtract(const Duration(days: 1, hours: 3)),
        estimatedArrivalTime: now.subtract(const Duration(days: 1, hours: 2)),
        totalSeats: 3,
        availableSeats: 0,
        status: RideStatus.completed,
        createdAt: now.subtract(const Duration(days: 2)),
        updatedAt: now.subtract(const Duration(days: 1)),
      ),
    );

    final completedParts = await RideParticipant.db.insert(session, [
      RideParticipant(
        rideId: completedRide.id!,
        passengerId: aarav.id!,
        pickupLabel: 'Indiranagar Metro',
        pickupLat: 12.9784,
        pickupLng: 77.6408,
        dropLabel: 'BMSIT Campus',
        dropLat: 13.1338,
        dropLng: 77.5678,
        status: ParticipantStatus.completed,
        detourKm: 0.8,
        completedAt: now.subtract(const Duration(days: 1)),
      ),
      RideParticipant(
        rideId: completedRide.id!,
        passengerId: meera.id!,
        pickupLabel: 'CMH Road',
        pickupLat: 12.9781,
        pickupLng: 77.6371,
        dropLabel: 'BMSIT Campus',
        dropLat: 13.1338,
        dropLng: 77.5678,
        status: ParticipantStatus.completed,
        detourKm: 0.6,
        completedAt: now.subtract(const Duration(days: 1)),
      ),
      RideParticipant(
        rideId: completedRide.id!,
        passengerId: dev.id!,
        pickupLabel: 'Halasuru Metro',
        pickupLat: 12.9759,
        pickupLng: 77.6269,
        dropLabel: 'BMSIT Campus',
        dropLat: 13.1338,
        dropLng: 77.5678,
        status: ParticipantStatus.completed,
        detourKm: 1.2,
        completedAt: now.subtract(const Duration(days: 1)),
      ),
    ]);

    await const SdgAnalyticsService().recordCompletedRideImpact(
      session,
      ride: completedRide,
      completedParticipants: completedParts,
    );

    await TrustScoreHistory.db.insert(session, [
      TrustScoreHistory(
        userId: aarav.id!,
        rideId: completedRide.id,
        previousScore: 87.5,
        newScore: 89.5,
        delta: 2.0,
        eventType: 'ride_completed',
        reason: 'Completed shared ride "Yesterday College Commute"',
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      TrustScoreHistory(
        userId: priya.id!,
        rideId: completedRide.id,
        previousScore: 90.5,
        newScore: 93.0,
        delta: 2.5,
        eventType: 'ride_completed',
        reason: 'Completed driving shared ride "Yesterday College Commute"',
        createdAt: now.subtract(const Duration(days: 1)),
      ),
    ]);

    await ReliabilityEvent.db.insert(session, [
      ReliabilityEvent(
        userId: aarav.id!,
        rideId: completedRide.id,
        eventType: 'punctual_checkin',
        impactWeight: 1.0,
        verified: true,
        excludedAsEmergency: false,
        note: 'On-time pickup check-in at Indiranagar Metro',
        occurredAt: now.subtract(const Duration(days: 1)),
      ),
      ReliabilityEvent(
        userId: priya.id!,
        rideId: completedRide.id,
        eventType: 'punctual_checkin',
        impactWeight: 1.0,
        verified: true,
        excludedAsEmergency: false,
        note: 'Arrived 4 minutes early at Indiranagar 100ft Rd',
        occurredAt: now.subtract(const Duration(days: 1)),
      ),
    ]);

    await AppNotification.db.insert(session, [
      AppNotification(
        userId: aarav.id!,
        rideId: primaryRide.id,
        type: NotificationType.rideConfirmed,
        title: 'Seat confirmed on Morning College Express',
        body: 'Priya Sharma is driving from Indiranagar 100ft Rd. Backup group active.',
        isRead: false,
        deliveryStatus: 'delivered_in_app',
        createdAt: now.subtract(const Duration(hours: 2)),
      ),
      AppNotification(
        userId: priya.id!,
        rideId: primaryRide.id,
        type: NotificationType.passengerAccepted,
        title: '3 passengers confirmed',
        body: 'Aarav, Meera, and Dev are confirmed on Morning College Express.',
        isRead: false,
        deliveryStatus: 'delivered_in_app',
        createdAt: now.subtract(const Duration(hours: 2)),
      ),
    ]);

    return {
      'status': 'seeded',
      'primaryRideId': '${primaryRide.id}',
      'message':
          'Loaded RideSure demo dataset: 8 commuters, 4 vehicles, 2 corridors, 3 backup groups, and Morning College Express with 3 confirmed passengers.',
    };
  }

  /// Runs the flagship hackathon demonstration scenario:
  /// cancels "Morning College Express" with 3 confirmed passengers so the
  /// Zero-Stranding Engine ranks backup rides and notifies everyone live.
  Future<RecoverySnapshot> runCancellationDemo(
    Session session, {
    required UserProfile actor,
    bool emergencyBreakdown = false,
  }) async {
    await ensureSeeded(session);

    final target = await Ride.db.findFirstRow(
      session,
      where: (t) =>
          t.title.equals('Morning College Express') &
          (t.status.equals(RideStatus.confirmed) |
              t.status.equals(RideStatus.scheduled) |
              t.status.equals(RideStatus.delayed)),
      orderBy: (t) => t.id.desc(),
    );

    if (target == null) {
      // If already cancelled, return the existing recovery snapshot idempotently.
      final lastReq = await RecoveryRequest.db.findFirstRow(
        session,
        orderBy: (t) => t.id.desc(),
      );
      if (lastReq != null) {
        return const ZeroStrandingEngine().getRecoverySnapshot(
          session,
          lastReq.id!,
        );
      }
      throw RideSureException(
        code: 'DEMO_RIDE_NOT_FOUND',
        message: 'No active Morning College Express demo ride found.',
      );
    }

    final driver = await UserProfile.db.findById(session, target.driverId);
    return const ZeroStrandingEngine().triggerDisruptionAndRecover(
      session,
      actor: driver ?? actor,
      rideId: target.id!,
      disruptionType: emergencyBreakdown
          ? DisruptionType.vehicleBreakdown
          : DisruptionType.driverCancelled,
      reason: emergencyBreakdown
          ? 'Front-left tyre puncture near Hebbal flyover (Demo Scenario)'
          : 'Unexpected family commitment — unable to drive today (Demo Scenario)',
      isEmergency: emergencyBreakdown,
    );
  }

  Future<UserProfile> _ensureUser(
    Session session, {
    required String email,
    required String fullName,
    String? phone,
    required UserRole role,
    required CommuterType commuterType,
    String? organization,
    String? homeLabel,
    double? homeLat,
    double? homeLng,
    String? destLabel,
    double? destLat,
    double? destLng,
    String? preferredDepartureTime,
    String? emergencyContactName,
    String? emergencyContactPhone,
    required double trustScore,
    required int completedRides,
    bool isDemoAccount = false,
    bool grantAdminScope = false,
  }) async {
    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.email.equals(email),
    );
    if (existing != null) return existing;

    UuidValue authUserId;
    try {
      final authUser = await AuthServices.instance.authUsers.create(
        session,
        scopes: grantAdminScope ? {Scope.admin} : const {},
      );
      authUserId = authUser.id;
    } on StateError {
      // Isolated test sessions do not run server.dart's AuthServices.set().
      authUserId = const Uuid().v4obj();
    }

    return UserProfile.db.insertRow(
      session,
      UserProfile(
        authUserId: authUserId,
        email: email,
        fullName: fullName,
        phone: phone,
        role: role,
        commuterType: commuterType,
        organization: organization,
        homeLabel: homeLabel,
        homeLat: homeLat,
        homeLng: homeLng,
        destinationLabel: destLabel,
        destinationLat: destLat,
        destinationLng: destLng,
        preferredDepartureTime: preferredDepartureTime,
        maxDetourKm: 4.0,
        emergencyContactName: emergencyContactName,
        emergencyContactPhone: emergencyContactPhone,
        notificationsEnabled: true,
        trustScore: trustScore,
        completedRidesCount: completedRides,
        isDemoAccount: isDemoAccount,
      ),
    );
  }

  Future<Vehicle> _ensureVehicle(
    Session session, {
    required int ownerId,
    required String make,
    required String model,
    required String color,
    required String plateNumber,
    required int seatCapacity,
    required String fuelType,
    required double co2,
  }) async {
    final existing = await Vehicle.db.findFirstRow(
      session,
      where: (t) => t.plateNumber.equals(plateNumber),
    );
    if (existing != null) return existing;
    return Vehicle.db.insertRow(
      session,
      Vehicle(
        ownerId: ownerId,
        make: make,
        model: model,
        color: color,
        plateNumber: plateNumber,
        seatCapacity: seatCapacity,
        fuelType: fuelType,
        co2GramsPerKm: co2,
        isActive: true,
      ),
    );
  }
}

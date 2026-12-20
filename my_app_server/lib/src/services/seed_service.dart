import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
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
  static const String localAdminEmail = 'admin@gosteady.local';

  /// Idempotently seeds realistic Hyderabad college/office commuters, vehicles,
  /// routes, backup groups, confirmed rides, SDG impact, and reliability history.
  Future<Map<String, String>> ensureSeeded(Session session) async {
    // Always ensure local development admin (`admin@gosteady.local`) exists idempotently.
    await ensureLocalDevAdmin(session);

    final existingCount = await UserProfile.db.count(session);
    if (existingCount >= 6) {
      final aaravExisting = await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.email.equals(demoPassengerEmail),
      );
      if (aaravExisting != null &&
          aaravExisting.homeLabel == 'Indiranagar Metro') {
        await _resetDemoDataset(session);
      } else {
        await _ensureThirdBackupAndMlDemo(session);
        return {
          'status': 'already_seeded',
          'message': 'GoSteady Hyderabad demo dataset is already loaded.',
        };
      }
    }

    final now = DateTime.now().toUtc();
    final morningBase = DateTime.utc(
      now.year,
      now.month,
      now.day,
      now.hour + 1,
      15,
    );

    // Ensure SystemConfig exists
    if (await SystemConfig.db.count(session) == 0) {
      await SystemConfig.db.insertRow(
        session,
        SystemConfig(updatedAt: now),
      );
    }

    // 1. Seed Hyderabad commuter profiles (creating real AuthUser rows when needed).
    final aarav = await _ensureUser(
      session,
      email: demoPassengerEmail,
      fullName: 'Aarav Kulkarni',
      phone: '+91-98490-11223',
      role: UserRole.passenger,
      commuterType: CommuterType.college,
      organization: 'IIIT Hyderabad',
      homeLabel: 'Madhapur Metro',
      homeLat: 17.4483,
      homeLng: 78.3915,
      destLabel: 'IIIT Hyderabad',
      destLat: 17.4449,
      destLng: 78.3498,
      preferredDepartureTime: '08:15',
      emergencyContactName: 'Sunita Kulkarni',
      emergencyContactPhone: '+91-98490-11000',
      trustScore: 89.5,
      completedRides: 14,
      isDemoAccount: true,
    );

    final priya = await _ensureUser(
      session,
      email: demoDriverEmail,
      fullName: 'Priya Sharma',
      phone: '+91-98491-44556',
      role: UserRole.driver,
      commuterType: CommuterType.college,
      organization: 'IIIT Hyderabad',
      homeLabel: 'Jubilee Hills Checkpost',
      homeLat: 17.4286,
      homeLng: 78.4126,
      destLabel: 'IIIT Hyderabad',
      destLat: 17.4449,
      destLng: 78.3498,
      preferredDepartureTime: '08:10',
      emergencyContactName: 'Vikram Sharma',
      emergencyContactPhone: '+91-98491-44000',
      trustScore: 93.0,
      completedRides: 26,
      isDemoAccount: true,
    );

    final rohan = await _ensureUser(
      session,
      email: demoAdminEmail,
      fullName: 'Rohan Nair',
      phone: '+91-99490-77889',
      role: UserRole.admin,
      commuterType: CommuterType.office,
      organization: 'GoSteady Reliability Ops',
      homeLabel: 'Ameerpet Metro',
      homeLat: 17.4375,
      homeLng: 78.4482,
      destLabel: 'Financial District',
      destLat: 17.4165,
      destLng: 78.3424,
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
      phone: '+91-98492-33445',
      role: UserRole.driver,
      commuterType: CommuterType.college,
      organization: 'IIIT Hyderabad',
      homeLabel: 'Kondapur Junction',
      homeLat: 17.4622,
      homeLng: 78.3568,
      destLabel: 'IIIT Hyderabad',
      destLat: 17.4449,
      destLng: 78.3498,
      preferredDepartureTime: '08:20',
      trustScore: 91.5,
      completedRides: 19,
      isDemoAccount: true,
    );

    final karthik = await _ensureUser(
      session,
      email: 'karthik.ev@ridesure.demo',
      fullName: 'Karthik Reddy',
      phone: '+91-97010-55667',
      role: UserRole.driver,
      commuterType: CommuterType.college,
      organization: 'IIIT Hyderabad',
      homeLabel: 'Raidurg Metro',
      homeLat: 17.4422,
      homeLng: 78.3772,
      destLabel: 'IIIT Hyderabad',
      destLat: 17.4449,
      destLng: 78.3498,
      preferredDepartureTime: '08:25',
      trustScore: 94.5,
      completedRides: 22,
      isDemoAccount: true,
    );

    final vikram = await _ensureUser(
      session,
      email: 'vikram.backup@ridesure.demo',
      fullName: 'Vikram Joshi',
      phone: '+91-98480-77889',
      role: UserRole.driver,
      commuterType: CommuterType.college,
      organization: 'IIIT Hyderabad',
      homeLabel: 'Madhapur Cyber Pearl',
      homeLat: 17.4465,
      homeLng: 78.3826,
      destLabel: 'IIIT Hyderabad',
      destLat: 17.4449,
      destLng: 78.3498,
      preferredDepartureTime: '08:22',
      trustScore: 88.5,
      completedRides: 15,
      isDemoAccount: true,
    );

    final meera = await _ensureUser(
      session,
      email: 'meera.p@ridesure.demo',
      fullName: 'Meera Iyer',
      role: UserRole.passenger,
      commuterType: CommuterType.college,
      organization: 'IIIT Hyderabad',
      homeLabel: 'Durgam Cheruvu',
      homeLat: 17.4426,
      homeLng: 78.3872,
      destLabel: 'IIIT Hyderabad',
      destLat: 17.4449,
      destLng: 78.3498,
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
      organization: 'IIIT Hyderabad',
      homeLabel: 'Cyber Towers HITEC',
      homeLat: 17.4504,
      homeLng: 78.3810,
      destLabel: 'IIIT Hyderabad',
      destLat: 17.4449,
      destLng: 78.3498,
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
      organization: 'HITEC City Mindspace',
      homeLabel: 'Banjara Hills Rd 12',
      homeLat: 17.4126,
      homeLng: 78.4400,
      destLabel: 'HITEC City Mindspace',
      destLat: 17.4435,
      destLng: 78.3772,
      trustScore: 90.0,
      completedRides: 16,
      isDemoAccount: true,
    );

    // 2. Seed Vehicles (Telangana / Hyderabad plates).
    final priyaCar = await _ensureVehicle(
      session,
      ownerId: priya.id!,
      make: 'Hyundai',
      model: 'i20 Asta',
      color: 'Slate Blue',
      plateNumber: 'TS-09-GS-2041',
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
      plateNumber: 'TS-07-EV-8820',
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
      plateNumber: 'TS-08-GS-5512',
      seatCapacity: 3,
      fuelType: 'hybrid',
      co2: 96.0,
    );
    final vikramCar = await _ensureVehicle(
      session,
      ownerId: vikram.id!,
      make: 'Toyota',
      model: 'Glanza G',
      color: 'Silver',
      plateNumber: 'TS-09-GS-3190',
      seatCapacity: 3,
      fuelType: 'petrol',
      co2: 128.0,
    );
    final ananyaCar = await _ensureVehicle(
      session,
      ownerId: ananya.id!,
      make: 'Maruti',
      model: 'Baleno Zeta',
      color: 'Silver',
      plateNumber: 'TS-09-GS-7741',
      seatCapacity: 3,
      fuelType: 'cng',
      co2: 108.0,
    );

    // 3. Seed Hyderabad Corridors / Commute Routes.
    final collegeRoute = await CommuteRoute.db.insertRow(
      session,
      CommuteRoute(
        name: 'Jubilee Hills -> IIIT Hyderabad',
        corridorCode: 'HYD-JUB-IIIT',
        originLabel: 'Jubilee Hills Checkpost',
        originLat: 17.4286,
        originLng: 78.4126,
        destinationLabel: 'IIIT Hyderabad',
        destinationLat: 17.4449,
        destinationLng: 78.3498,
        distanceKm: 9.4,
        estimatedMinutes: 26,
        isActive: true,
        createdAt: now,
      ),
    );
    final officeRoute = await CommuteRoute.db.insertRow(
      session,
      CommuteRoute(
        name: 'Banjara Hills -> HITEC Mindspace',
        corridorCode: 'HYD-BAN-HITEC',
        originLabel: 'Banjara Hills Rd 12',
        originLat: 17.4126,
        originLng: 78.4400,
        destinationLabel: 'HITEC City Mindspace',
        destinationLat: 17.4435,
        destinationLng: 78.3772,
        distanceKm: 10.6,
        estimatedMinutes: 29,
        isActive: true,
        createdAt: now,
      ),
    );

    // 4. Seed Rescue Network Commute Backup Groups.
    final primaryGroup = await CommuteBackupGroup.db.insertRow(
      session,
      CommuteBackupGroup(
        name: 'Jubilee–Madhapur College Pod',
        corridorCode: 'HYD-JUB-IIIT',
        commuterType: CommuterType.college,
        originLabel: 'Jubilee Hills / Madhapur',
        destinationLabel: 'IIIT Hyderabad',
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
        name: 'HITEC–Gachibowli Rescue Network',
        corridorCode: 'HYD-JUB-IIIT',
        commuterType: CommuterType.college,
        originLabel: 'Kondapur / Raidurg / Madhapur',
        destinationLabel: 'IIIT Hyderabad',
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
        name: 'Mindspace Tech Corridor Backup',
        corridorCode: 'HYD-BAN-HITEC',
        commuterType: CommuterType.office,
        originLabel: 'Banjara Hills',
        destinationLabel: 'HITEC City Mindspace',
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
        corridorCode: 'HYD-JUB-IIIT',
        originLabel: 'Jubilee Hills Checkpost',
        originLat: 17.4286,
        originLng: 78.4126,
        destinationLabel: 'IIIT Hyderabad',
        destinationLat: 17.4449,
        destinationLng: 78.3498,
        distanceKm: 9.4,
        departureTime: morningBase,
        estimatedArrivalTime: morningBase.add(const Duration(minutes: 26)),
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
        pickupLabel: 'Madhapur Metro',
        pickupLat: 17.4483,
        pickupLng: 78.3915,
        dropLabel: 'IIIT Hyderabad',
        dropLat: 17.4449,
        dropLng: 78.3498,
        status: ParticipantStatus.confirmed,
        detourKm: 0.7,
        requestedAt: now.subtract(const Duration(hours: 6)),
        confirmedAt: now.subtract(const Duration(hours: 5)),
      ),
      RideParticipant(
        rideId: primaryRide.id!,
        passengerId: meera.id!,
        pickupLabel: 'Durgam Cheruvu',
        pickupLat: 17.4426,
        pickupLng: 78.3872,
        dropLabel: 'IIIT Hyderabad',
        dropLat: 17.4449,
        dropLng: 78.3498,
        status: ParticipantStatus.confirmed,
        detourKm: 0.5,
        requestedAt: now.subtract(const Duration(hours: 5)),
        confirmedAt: now.subtract(const Duration(hours: 4)),
      ),
      RideParticipant(
        rideId: primaryRide.id!,
        passengerId: dev.id!,
        pickupLabel: 'Cyber Towers HITEC',
        pickupLat: 17.4504,
        pickupLng: 78.3810,
        dropLabel: 'IIIT Hyderabad',
        dropLat: 17.4449,
        dropLng: 78.3498,
        status: ParticipantStatus.confirmed,
        detourKm: 0.9,
        requestedAt: now.subtract(const Duration(hours: 4)),
        confirmedAt: now.subtract(const Duration(hours: 3)),
      ),
    ]);

    // 6. Seed Backup Candidate Rides on the same Hyderabad corridor.
    await Ride.db.insert(session, [
      Ride(
        driverId: kavya.id!,
        vehicleId: kavyaCar.id,
        routeId: collegeRoute.id,
        title: 'EV Campus Shuttle (Kondapur -> IIIT)',
        corridorCode: 'HYD-JUB-IIIT',
        originLabel: 'Kondapur Junction',
        originLat: 17.4622,
        originLng: 78.3568,
        destinationLabel: 'IIIT Hyderabad',
        destinationLat: 17.4449,
        destinationLng: 78.3498,
        distanceKm: 6.2,
        departureTime: morningBase.add(const Duration(minutes: 10)),
        estimatedArrivalTime: morningBase.add(const Duration(minutes: 28)),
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
        title: 'Hybrid Campus Backup (Raidurg -> IIIT)',
        corridorCode: 'HYD-JUB-IIIT',
        originLabel: 'Raidurg Metro',
        originLat: 17.4422,
        originLng: 78.3772,
        destinationLabel: 'IIIT Hyderabad',
        destinationLat: 17.4449,
        destinationLng: 78.3498,
        distanceKm: 5.1,
        departureTime: morningBase.add(const Duration(minutes: 18)),
        estimatedArrivalTime: morningBase.add(const Duration(minutes: 34)),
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
        driverId: vikram.id!,
        vehicleId: vikramCar.id,
        routeId: collegeRoute.id,
        title: 'Madhapur Express Backup (Cyber Pearl -> IIIT)',
        corridorCode: 'HYD-JUB-IIIT',
        originLabel: 'Madhapur Cyber Pearl',
        originLat: 17.4465,
        originLng: 78.3826,
        destinationLabel: 'IIIT Hyderabad',
        destinationLat: 17.4449,
        destinationLng: 78.3498,
        distanceKm: 5.6,
        departureTime: morningBase.add(const Duration(minutes: 14)),
        estimatedArrivalTime: morningBase.add(const Duration(minutes: 30)),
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
        driverId: ananya.id!,
        vehicleId: ananyaCar.id,
        routeId: officeRoute.id,
        title: 'Office Express (Banjara Hills -> Mindspace)',
        corridorCode: 'HYD-BAN-HITEC',
        originLabel: 'Banjara Hills Rd 12',
        originLat: 17.4126,
        originLng: 78.4400,
        destinationLabel: 'HITEC City Mindspace',
        destinationLat: 17.4435,
        destinationLng: 78.3772,
        distanceKm: 10.6,
        departureTime: morningBase.add(const Duration(minutes: 45)),
        estimatedArrivalTime: morningBase.add(const Duration(minutes: 74)),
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
        corridorCode: 'HYD-JUB-IIIT',
        originLabel: 'Jubilee Hills Checkpost',
        originLat: 17.4286,
        originLng: 78.4126,
        destinationLabel: 'IIIT Hyderabad',
        destinationLat: 17.4449,
        destinationLng: 78.3498,
        distanceKm: 9.4,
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
        pickupLabel: 'Madhapur Metro',
        pickupLat: 17.4483,
        pickupLng: 78.3915,
        dropLabel: 'IIIT Hyderabad',
        dropLat: 17.4449,
        dropLng: 78.3498,
        status: ParticipantStatus.completed,
        detourKm: 0.6,
        completedAt: now.subtract(const Duration(days: 1)),
      ),
      RideParticipant(
        rideId: completedRide.id!,
        passengerId: meera.id!,
        pickupLabel: 'Durgam Cheruvu',
        pickupLat: 17.4426,
        pickupLng: 78.3872,
        dropLabel: 'IIIT Hyderabad',
        dropLat: 17.4449,
        dropLng: 78.3498,
        status: ParticipantStatus.completed,
        detourKm: 0.5,
        completedAt: now.subtract(const Duration(days: 1)),
      ),
      RideParticipant(
        rideId: completedRide.id!,
        passengerId: dev.id!,
        pickupLabel: 'Cyber Towers HITEC',
        pickupLat: 17.4504,
        pickupLng: 78.3810,
        dropLabel: 'IIIT Hyderabad',
        dropLat: 17.4449,
        dropLng: 78.3498,
        status: ParticipantStatus.completed,
        detourKm: 0.8,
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
        note: 'On-time pickup check-in at Madhapur Metro',
        occurredAt: now.subtract(const Duration(days: 1)),
      ),
      ReliabilityEvent(
        userId: priya.id!,
        rideId: completedRide.id,
        eventType: 'punctual_checkin',
        impactWeight: 1.0,
        verified: true,
        excludedAsEmergency: false,
        note: 'Arrived 4 minutes early at Jubilee Hills Checkpost',
        occurredAt: now.subtract(const Duration(days: 1)),
      ),
    ]);

    await AppNotification.db.insert(session, [
      AppNotification(
        userId: aarav.id!,
        rideId: primaryRide.id,
        type: NotificationType.rideConfirmed,
        title: 'Seat confirmed on Morning College Express',
        body: 'Priya Sharma is driving from Jubilee Hills Checkpost. Backup group active.',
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

    // 8. Seed ML Model Metadata & Initial Simulation No-Show Predictions.
    if (await NoShowModelMetadata.db.count(session) == 0) {
      await NoShowModelMetadata.db.insertRow(
        session,
        NoShowModelMetadata(
          modelVersion: 'extratrees-v2',
          modelName: 'ExtraTreesClassifier (no_show_prediction)',
          trainedAt: now.subtract(const Duration(hours: 1)),
          evaluationMetricsJson: jsonEncode({
            'accuracy': 0.8725,
            'balanced_accuracy': 0.4958,
            'macro_f1': 0.4847,
            'roc_auc': 0.5179,
            'test_rows': 400,
          }),
          active: true,
          artifactReference: 'ml_service/trained_models_v2/no_show_model.joblib',
        ),
      );
    }

    if (await NoShowPrediction.db.count(session) == 0) {
      await NoShowPrediction.db.insert(session, [
        NoShowPrediction(
          rideId: primaryRide.id!,
          driverId: priya.id!,
          prediction: 0,
          riskProbability: 0.14,
          riskCategory: 'LOW',
          modelVersion: 'extratrees-v2',
          predictionSource: 'fastapi_ml_service',
          predictionTimestamp: now.subtract(const Duration(minutes: 10)),
          featureSnapshotJson: jsonEncode({
            'booking_lead_time_hours': 6.0,
            'departure_hour': morningBase.hour,
            'driver_completed_rides': priya.completedRidesCount,
            'historical_driver_no_show_rate': 0.03,
            'traffic_level': 'medium',
          }),
          explanation:
              'Low advisory no-show risk (14%). Driver has 26 completed rides and 93.0 TrustScore.',
          status: 'advisory',
        ),
      ]);
    }

    return {
      'status': 'seeded',
      'primaryRideId': '${primaryRide.id}',
      'message':
          'Loaded GoSteady Hyderabad demo dataset: 9 commuters, 5 vehicles, 2 corridors, 3 backup groups, 3 backup drivers on HYD-JUB-IIIT, and ML no-show simulation metadata.',
    };
  }

  Future<void> _ensureThirdBackupAndMlDemo(Session session) async {
    final now = DateTime.now().toUtc();
    final morningBase = DateTime.utc(
      now.year,
      now.month,
      now.day,
      now.hour + 1,
      15,
    );

    final vikram = await _ensureUser(
      session,
      email: 'vikram.backup@ridesure.demo',
      fullName: 'Vikram Joshi',
      phone: '+91-98480-77889',
      role: UserRole.driver,
      commuterType: CommuterType.college,
      organization: 'IIIT Hyderabad',
      homeLabel: 'Madhapur Cyber Pearl',
      homeLat: 17.4465,
      homeLng: 78.3826,
      destLabel: 'IIIT Hyderabad',
      destLat: 17.4449,
      destLng: 78.3498,
      preferredDepartureTime: '08:22',
      trustScore: 88.5,
      completedRides: 15,
      isDemoAccount: true,
    );
    final vikramCar = await _ensureVehicle(
      session,
      ownerId: vikram.id!,
      make: 'Toyota',
      model: 'Glanza G',
      color: 'Silver',
      plateNumber: 'TS-09-GS-3190',
      seatCapacity: 3,
      fuelType: 'petrol',
      co2: 128.0,
    );

    final existingBackup = await Ride.db.findFirstRow(
      session,
      where: (t) =>
          t.driverId.equals(vikram.id!) &
          t.corridorCode.equals('HYD-JUB-IIIT'),
    );
    if (existingBackup == null) {
      final collegeRoute = await CommuteRoute.db.findFirstRow(
        session,
        where: (t) => t.corridorCode.equals('HYD-JUB-IIIT'),
      );
      await Ride.db.insertRow(
        session,
        Ride(
          driverId: vikram.id!,
          vehicleId: vikramCar.id,
          routeId: collegeRoute?.id,
          title: 'Madhapur Express Backup (Cyber Pearl -> IIIT)',
          corridorCode: 'HYD-JUB-IIIT',
          originLabel: 'Madhapur Cyber Pearl',
          originLat: 17.4465,
          originLng: 78.3826,
          destinationLabel: 'IIIT Hyderabad',
          destinationLat: 17.4449,
          destinationLng: 78.3498,
          distanceKm: 5.6,
          departureTime: morningBase.add(const Duration(minutes: 14)),
          estimatedArrivalTime: morningBase.add(const Duration(minutes: 30)),
          isRecurring: true,
          recurrenceDays: 'MON,TUE,WED,THU,FRI',
          totalSeats: 3,
          availableSeats: 2,
          maxDetourKm: 5.0,
          status: RideStatus.confirmed,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    if (await NoShowModelMetadata.db.count(session) == 0) {
      await NoShowModelMetadata.db.insertRow(
        session,
        NoShowModelMetadata(
          modelVersion: 'extratrees-v2',
          modelName: 'ExtraTreesClassifier (no_show_prediction)',
          trainedAt: now.subtract(const Duration(hours: 1)),
          evaluationMetricsJson: jsonEncode({
            'accuracy': 0.8725,
            'balanced_accuracy': 0.4958,
            'macro_f1': 0.4847,
            'roc_auc': 0.5179,
            'test_rows': 400,
          }),
          active: true,
          artifactReference: 'ml_service/trained_models_v2/no_show_model.joblib',
        ),
      );
    }

    if (await NoShowPrediction.db.count(session) == 0) {
      final primaryRide = await Ride.db.findFirstRow(
        session,
        where: (t) => t.title.equals('Morning College Express'),
        orderBy: (t) => t.id.desc(),
      );
      if (primaryRide != null) {
        await NoShowPrediction.db.insertRow(
          session,
          NoShowPrediction(
            rideId: primaryRide.id!,
            driverId: primaryRide.driverId,
            prediction: 0,
            riskProbability: 0.14,
            riskCategory: 'LOW',
            modelVersion: 'extratrees-v2',
            predictionSource: 'fastapi_ml_service',
            predictionTimestamp: now.subtract(const Duration(minutes: 10)),
            featureSnapshotJson: jsonEncode({
              'booking_lead_time_hours': 6.0,
              'departure_hour': primaryRide.departureTime.hour,
              'traffic_level': 'medium',
            }),
            explanation:
                'Low advisory no-show risk (14%). Verified corridor partner.',
            status: 'advisory',
          ),
        );
      }
    }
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
          ? 'Front-left tyre puncture near Durgam Cheruvu Cable Bridge (Demo Scenario)'
          : 'Unexpected family commitment — unable to drive today (Demo Scenario)',
      isEmergency: emergencyBreakdown,
    );
  }

  Future<void> _resetDemoDataset(Session session) async {
    await AppNotification.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await ReliabilityEvent.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await TrustScoreHistory.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await ImpactRecord.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await BackupRideRecommendation.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await RecoveryRequest.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await RideDisruption.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await RideEvent.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await RideCheckIn.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await RideParticipant.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await Ride.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await CommuteBackupGroupMember.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await CommuteBackupGroup.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await CommuteRoute.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await Vehicle.db.deleteWhere(session, where: (t) => t.id.notEquals(0));
    await UserProfile.db.deleteWhere(
      session,
      where: (t) => t.isDemoAccount.equals(true),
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
        isVerified: true,
        reliabilityPoints: (completedRides * 45) + 120,
        rewardPoints: (completedRides * 40) + 100,
        tierBadge: trustScore >= 92
            ? 'Gold ${role == UserRole.driver ? "Driver" : "Commuter"}'
            : trustScore >= 85
            ? 'Silver ${role == UserRole.driver ? "Driver" : "Commuter"}'
            : 'Reliable',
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

  /// Idempotently provisions the local development administrator account:
  /// `admin@gosteady.local` / `GoSteady@Admin2026!` (development/test only).
  Future<UserProfile?> ensureLocalDevAdmin(Session session) async {
    if (session.serverpod.runMode == 'production') return null;

    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.email.equals(localAdminEmail),
    );
    if (existing != null) return existing;

    UuidValue authUserId;
    try {
      final authUser = await AuthServices.instance.authUsers.create(
        session,
        scopes: {Scope.admin},
      );
      authUserId = authUser.id;
    } on StateError {
      authUserId = const Uuid().v4obj();
    }

    final rng = Random.secure();
    final salt = base64UrlEncode(List<int>.generate(16, (_) => rng.nextInt(256)));
    final digest = sha256
        .convert(utf8.encode('$salt:GoSteady@Admin2026!'))
        .toString();

    return UserProfile.db.insertRow(
      session,
      UserProfile(
        authUserId: authUserId,
        email: localAdminEmail,
        username: 'gosteady_admin',
        passwordHash: '$salt:$digest',
        fullName: 'GoSteady Local Admin',
        phone: '+91-90000-00001',
        role: UserRole.admin,
        commuterType: CommuterType.office,
        organization: 'GoSteady Operations',
        homeLabel: 'HITEC City Command Hub',
        homeLat: 17.4435,
        homeLng: 78.3772,
        destinationLabel: 'HITEC City Command Hub',
        destinationLat: 17.4435,
        destinationLng: 78.3772,
        preferredDepartureTime: '08:00',
        trustScore: 99.0,
        completedRidesCount: 0,
        isVerified: true,
        reliabilityPoints: 500,
        rewardPoints: 500,
        tierBadge: 'Operations Admin',
        isDemoAccount: true,
      ),
    );
  }
}

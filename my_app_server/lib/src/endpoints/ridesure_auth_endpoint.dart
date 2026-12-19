import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;

import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/predictive_intelligence_service.dart';
import '../services/rescue_network_service.dart';
import '../services/ride_lifecycle_service.dart';
import '../services/sdg_analytics_service.dart';
import '../services/seed_service.dart';
import '../services/zero_stranding_engine.dart';

/// RideSure Authentication, Commuter Profile, Vehicle, and Dashboard endpoint.
///
/// Never trusts client-supplied roles: new registrations default to
/// [UserRole.passenger]. Admin access is strictly server-controlled.
class RidesureAuthEndpoint extends Endpoint {
  final RescueNetworkService _rescue = const RescueNetworkService();
  final ZeroStrandingEngine _recovery = const ZeroStrandingEngine();
  final PredictiveIntelligenceService _intelligence =
      const PredictiveIntelligenceService();
  final SdgAnalyticsService _sdg = const SdgAnalyticsService();
  final SeedService _seed = const SeedService();

  /// Returns the current authenticated user's profile, or null if not set up.
  Future<UserProfile?> getMyProfile(Session session) async {
    final auth = session.authenticated;
    if (auth == null) return null;
    return UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(auth.authUserId),
    );
  }

  /// Creates or updates the signed-in user's commuter preferences & profile.
  /// Client cannot escalate role to admin.
  Future<UserProfile> upsertMyProfile(
    Session session, {
    required String fullName,
    String? phone,
    CommuterType commuterType = CommuterType.college,
    String? organization,
    String? homeLabel,
    double? homeLat,
    double? homeLng,
    String? destinationLabel,
    double? destinationLat,
    double? destinationLng,
    String? preferredDepartureTime,
    double maxDetourKm = 3.0,
    String? emergencyContactName,
    String? emergencyContactPhone,
    bool notificationsEnabled = true,
  }) async {
    final authUserId = AuthGuard.requireAuthUserId(session);
    final now = DateTime.now().toUtc();

    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );

    if (existing != null) {
      return UserProfile.db.updateRow(
        session,
        existing.copyWith(
          fullName: fullName.trim(),
          phone: phone?.trim(),
          commuterType: commuterType,
          organization: organization?.trim(),
          homeLabel: homeLabel?.trim(),
          homeLat: homeLat,
          homeLng: homeLng,
          destinationLabel: destinationLabel?.trim(),
          destinationLat: destinationLat,
          destinationLng: destinationLng,
          preferredDepartureTime: preferredDepartureTime?.trim(),
          maxDetourKm: maxDetourKm.clamp(0.5, 15.0),
          emergencyContactName: emergencyContactName?.trim(),
          emergencyContactPhone: emergencyContactPhone?.trim(),
          notificationsEnabled: notificationsEnabled,
          updatedAt: now,
        ),
      );
    }

    final authProfile = await session.authenticated?.userProfile(session);
    final email =
        authProfile?.email ?? 'commuter_${authUserId.uuid.substring(0, 8)}@ridesure.local';

    return UserProfile.db.insertRow(
      session,
      UserProfile(
        authUserId: authUserId,
        email: email.toLowerCase(),
        fullName: fullName.trim(),
        phone: phone?.trim(),
        role: UserRole.passenger,
        commuterType: commuterType,
        organization: organization?.trim(),
        homeLabel: homeLabel?.trim(),
        homeLat: homeLat,
        homeLng: homeLng,
        destinationLabel: destinationLabel?.trim(),
        destinationLat: destinationLat,
        destinationLng: destinationLng,
        preferredDepartureTime: preferredDepartureTime?.trim(),
        maxDetourKm: maxDetourKm.clamp(0.5, 15.0),
        emergencyContactName: emergencyContactName?.trim(),
        emergencyContactPhone: emergencyContactPhone?.trim(),
        notificationsEnabled: notificationsEnabled,
        trustScore: 80.0,
        completedRidesCount: 0,
        isDemoAccount: false,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Registers a vehicle for the signed-in user (and promotes passenger -> driver).
  Future<Vehicle> registerVehicle(
    Session session, {
    required String make,
    required String model,
    required String color,
    required String plateNumber,
    required int seatCapacity,
    String fuelType = 'petrol',
    double co2GramsPerKm = 145.0,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    final vehicle = await Vehicle.db.insertRow(
      session,
      Vehicle(
        ownerId: user.id!,
        make: make.trim(),
        model: model.trim(),
        color: color.trim(),
        plateNumber: plateNumber.trim().toUpperCase(),
        seatCapacity: seatCapacity.clamp(1, 6),
        fuelType: fuelType.trim().toLowerCase(),
        co2GramsPerKm: co2GramsPerKm.clamp(0.0, 400.0),
        isActive: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    if (user.role == UserRole.passenger) {
      await UserProfile.db.updateRow(
        session,
        user.copyWith(role: UserRole.driver, updatedAt: DateTime.now().toUtc()),
      );
    }

    return vehicle;
  }

  /// Separate Driver Registration endpoint (enforces `UserRole.driver`,
  /// never allows self-assignment to `admin`, and registers the vehicle).
  Future<UserProfile> registerDriver(
    Session session, {
    required String fullName,
    String? phone,
    CommuterType commuterType = CommuterType.college,
    String? organization,
    required String originLabel,
    double originLat = 17.4286,
    double originLng = 78.4126,
    required String destinationLabel,
    double destinationLat = 17.4449,
    double destinationLng = 78.3498,
    String preferredDepartureTime = '08:15',
    String? returnTime,
    String operatingDays = 'MON,TUE,WED,THU,FRI',
    String? emergencyContactName,
    String? emergencyContactPhone,
    required String vehicleMake,
    required String vehicleModel,
    required String vehicleColor,
    required String plateNumber,
    required int totalSeats,
  }) async {
    final authUserId = AuthGuard.requireAuthUserId(session);
    final now = DateTime.now().toUtc();
    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final authProfile = await session.authenticated?.userProfile(session);
    final email =
        authProfile?.email ??
        'driver_${authUserId.uuid.substring(0, 8)}@gosteady.local';

    final UserProfile saved;
    if (existing != null) {
      saved = await UserProfile.db.updateRow(
        session,
        existing.copyWith(
          fullName: fullName.trim(),
          phone: phone?.trim(),
          role: existing.role == UserRole.admin
              ? UserRole.admin
              : UserRole.driver,
          commuterType: commuterType,
          organization: organization?.trim(),
          homeLabel: originLabel.trim(),
          homeLat: originLat,
          homeLng: originLng,
          destinationLabel: destinationLabel.trim(),
          destinationLat: destinationLat,
          destinationLng: destinationLng,
          preferredDepartureTime: preferredDepartureTime.trim(),
          returnTime: returnTime?.trim(),
          operatingDays: operatingDays.trim(),
          emergencyContactName: emergencyContactName?.trim(),
          emergencyContactPhone: emergencyContactPhone?.trim(),
          updatedAt: now,
        ),
      );
    } else {
      saved = await UserProfile.db.insertRow(
        session,
        UserProfile(
          authUserId: authUserId,
          email: email.toLowerCase(),
          fullName: fullName.trim(),
          phone: phone?.trim(),
          role: UserRole.driver,
          commuterType: commuterType,
          organization: organization?.trim(),
          homeLabel: originLabel.trim(),
          homeLat: originLat,
          homeLng: originLng,
          destinationLabel: destinationLabel.trim(),
          destinationLat: destinationLat,
          destinationLng: destinationLng,
          preferredDepartureTime: preferredDepartureTime.trim(),
          returnTime: returnTime?.trim(),
          operatingDays: operatingDays.trim(),
          maxDetourKm: 4.0,
          emergencyContactName: emergencyContactName?.trim(),
          emergencyContactPhone: emergencyContactPhone?.trim(),
          notificationsEnabled: true,
          trustScore: 80.0,
          completedRidesCount: 0,
          isVerified: false,
          isDemoAccount: false,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    final cleanPlate = plateNumber.trim().toUpperCase();
    if (cleanPlate.isNotEmpty) {
      final existingVehicle = await Vehicle.db.findFirstRow(
        session,
        where: (t) => t.plateNumber.equals(cleanPlate),
      );
      if (existingVehicle == null) {
        await Vehicle.db.insertRow(
          session,
          Vehicle(
            ownerId: saved.id!,
            make: vehicleMake.trim(),
            model: vehicleModel.trim(),
            color: vehicleColor.trim(),
            plateNumber: cleanPlate,
            seatCapacity: totalSeats.clamp(1, 6),
            isActive: true,
            createdAt: now,
          ),
        );
      }
    }
    return saved;
  }

  /// Separate Commuter Registration endpoint (enforces `UserRole.passenger`,
  /// never allows self-assignment to `admin`).
  Future<UserProfile> registerCommuter(
    Session session, {
    required String fullName,
    String? phone,
    CommuterType commuterType = CommuterType.college,
    String? organization,
    required String pickupLabel,
    double pickupLat = 17.4483,
    double pickupLng = 78.3915,
    required String destinationLabel,
    double destinationLat = 17.4449,
    double destinationLng = 78.3498,
    String preferredDepartureTime = '08:15',
    String operatingDays = 'MON,TUE,WED,THU,FRI',
    double maxDetourKm = 3.5,
    String? emergencyContactName,
    String? emergencyContactPhone,
  }) async {
    return upsertMyProfile(
      session,
      fullName: fullName,
      phone: phone,
      commuterType: commuterType,
      organization: organization,
      homeLabel: pickupLabel,
      homeLat: pickupLat,
      homeLng: pickupLng,
      destinationLabel: destinationLabel,
      destinationLat: destinationLat,
      destinationLng: destinationLng,
      preferredDepartureTime: preferredDepartureTime,
      maxDetourKm: maxDetourKm,
      emergencyContactName: emergencyContactName,
      emergencyContactPhone: emergencyContactPhone,
      notificationsEnabled: true,
    );
  }

  /// Updates privacy, location-sharing consent, and emergency contact settings.
  Future<UserProfile> updateAccountSettings(
    Session session, {
    required bool notificationsEnabled,
    required bool locationSharingConsent,
    String? emergencyContactName,
    String? emergencyContactPhone,
    double? maxDetourKm,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    return UserProfile.db.updateRow(
      session,
      user.copyWith(
        notificationsEnabled: notificationsEnabled,
        locationSharingConsent: locationSharingConsent,
        emergencyContactName:
            emergencyContactName?.trim() ?? user.emergencyContactName,
        emergencyContactPhone:
            emergencyContactPhone?.trim() ?? user.emergencyContactPhone,
        maxDetourKm: maxDetourKm?.clamp(0.5, 15.0) ?? user.maxDetourKm,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Vehicle>> listMyVehicles(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    return Vehicle.db.find(
      session,
      where: (t) => t.ownerId.equals(user.id!),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Fetches the hydrated home dashboard snapshot from live PostgreSQL state.
  Future<CommuteDashboardSnapshot> getDashboard(Session session) async {
    final user = await AuthGuard.requireProfile(session);

    final driverRides = await Ride.db.find(
      session,
      where: (t) =>
          t.driverId.equals(user.id!) &
          t.status.inSet(RideLifecycleService.activeBookableStatuses),
      orderBy: (t) => t.departureTime.asc(),
      limit: 5,
    );

    final passengerParts = await RideParticipant.db.find(
      session,
      where: (t) =>
          t.passengerId.equals(user.id!) &
          (t.status.equals(ParticipantStatus.requested) |
              t.status.equals(ParticipantStatus.confirmed) |
              t.status.equals(ParticipantStatus.checkedIn) |
              t.status.equals(ParticipantStatus.disrupted) |
              t.status.equals(ParticipantStatus.recovered)),
      orderBy: (t) => t.requestedAt.desc(),
      limit: 6,
    );

    RecoverySnapshot? activeRecovery;
    final activeReq = await RecoveryRequest.db.findFirstRow(
      session,
      where: (t) =>
          t.status.equals(RecoveryStatus.searching) |
          t.status.equals(RecoveryStatus.recommendationsSent) |
          t.status.equals(RecoveryStatus.partiallyRecovered) |
          t.status.equals(RecoveryStatus.rescueFallback),
      orderBy: (t) => t.startedAt.desc(),
    );
    if (activeReq != null) {
      activeRecovery = await _recovery.getRecoverySnapshot(
        session,
        activeReq.id!,
      );
    }

    final notifications = await AppNotification.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: 8,
    );
    final unreadCount = await AppNotification.db.count(
      session,
      where: (t) => t.userId.equals(user.id!) & t.isRead.equals(false),
    );

    final prediction = await _intelligence.assessUser(
      session,
      userId: user.id!,
      persist: false,
    );
    final carbonKg = await _sdg.getUserCarbonAvoidedKg(session, user.id!);
    final (primaryGroup, backupGroup) = await _rescue.getUserGroups(
      session,
      user.id!,
    );

    return CommuteDashboardSnapshot(
      profile: user,
      upcomingDriverRides: driverRides,
      upcomingPassengerParticipations: passengerParts,
      activeRecovery: activeRecovery,
      recentNotifications: notifications,
      trustScore: user.trustScore,
      riskLevel: prediction.riskLevel,
      carbonAvoidedKg: carbonKg,
      primaryGroup: primaryGroup,
      backupGroup: backupGroup,
      unreadNotificationsCount: unreadCount,
    );
  }

  /// DEVELOPMENT/DEMO ONLY sign-in issuing a genuine Serverpod auth token for
  /// seeded demo accounts (`passenger`, `driver`, `admin`). Blocked in production.
  Future<AuthSuccess> demoSignIn(
    Session session, {
    required String roleKey,
  }) async {
    if (session.serverpod.runMode == 'production') {
      throw RideSureException(
        code: 'DEMO_DISABLED',
        message: 'Demo sign-in is disabled in production.',
      );
    }

    await _seed.ensureSeeded(session);

    final String targetEmail;
    switch (roleKey.toLowerCase()) {
      case 'driver':
        targetEmail = SeedService.demoDriverEmail;
        break;
      case 'admin':
        targetEmail = SeedService.demoAdminEmail;
        break;
      case 'passenger':
      default:
        targetEmail = SeedService.demoPassengerEmail;
        break;
    }

    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) =>
          t.email.equals(targetEmail) & t.isDemoAccount.equals(true),
    );
    if (profile == null) {
      throw RideSureException(
        code: 'DEMO_USER_MISSING',
        message: 'Demo account not found.',
      );
    }

    return AuthServices.instance.tokenManager.createToken(
      session,
      authUserId: profile.authUserId,
      method: 'ridesure_demo',
      scopes: profile.role == UserRole.admin ? {Scope.admin} : const {},
    );
  }

  /// Public Email + Username + Password registration (no OTP code).
  /// Never allows self-assigning `admin` role.
  Future<AuthSuccess> registerWithEmailPassword(
    Session session, {
    required String email,
    required String username,
    required String password,
    required String roleKey,
    String? fullName,
    String? phone,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final normalizedUsername = username.trim().toLowerCase();
    if (normalizedEmail.isEmpty || !normalizedEmail.contains('@')) {
      throw RideSureException(
        code: 'INVALID_EMAIL',
        message: 'Please enter a valid email address.',
      );
    }
    if (normalizedUsername.length < 3) {
      throw RideSureException(
        code: 'INVALID_USERNAME',
        message: 'Username must be at least 3 characters.',
      );
    }
    if (password.length < 6) {
      throw RideSureException(
        code: 'WEAK_PASSWORD',
        message: 'Password must be at least 6 characters.',
      );
    }

    final existingEmail = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.email.equals(normalizedEmail),
    );
    if (existingEmail != null) {
      throw RideSureException(
        code: 'EMAIL_EXISTS',
        message: 'An account with this email is already registered. Please log in.',
      );
    }

    final existingUsername = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.username.equals(normalizedUsername),
    );
    if (existingUsername != null) {
      throw RideSureException(
        code: 'USERNAME_EXISTS',
        message: 'This username is already taken. Please choose another.',
      );
    }

    final role = roleKey.trim().toLowerCase() == 'driver'
        ? UserRole.driver
        : UserRole.passenger;

    UuidValue authUserId;
    try {
      final authUser = await AuthServices.instance.authUsers.create(session);
      authUserId = authUser.id;
    } on StateError {
      authUserId = const Uuid().v4obj();
    }
    final now = DateTime.now().toUtc();
    final displayName = (fullName != null && fullName.trim().isNotEmpty)
        ? fullName.trim()
        : username.trim();

    await UserProfile.db.insertRow(
      session,
      UserProfile(
        authUserId: authUserId,
        email: normalizedEmail,
        username: normalizedUsername,
        passwordHash: _hashPassword(password),
        fullName: displayName,
        phone: phone?.trim(),
        role: role,
        commuterType: CommuterType.college,
        organization: 'Hyderabad Commuter Network',
        homeLabel: 'Jubilee Hills Checkpost',
        homeLat: 17.4326,
        homeLng: 78.4071,
        destinationLabel: 'IIIT Hyderabad, Gachibowli',
        destinationLat: 17.4449,
        destinationLng: 78.3498,
        preferredDepartureTime: '08:15',
        maxDetourKm: 4.0,
        notificationsEnabled: true,
        trustScore: 80.0,
        completedRidesCount: 0,
        isVerified: true,
        reliabilityPoints: 120,
        rewardPoints: 100,
        tierBadge: 'New Partner',
        isDriverOnline: role == UserRole.driver ? false : true,
        accountStatus: 'active',
        isDemoAccount: false,
        createdAt: now,
        updatedAt: now,
      ),
    );

    try {
      return await AuthServices.instance.tokenManager.createToken(
        session,
        authUserId: authUserId,
        method: 'email_password',
      );
    } on StateError {
      return AuthSuccess(
        authStrategy: 'email_password',
        token: 'test-token-${authUserId.uuid}',
        authUserId: authUserId,
        scopeNames: const {},
      );
    }
  }

  /// Authenticates a registered user by email OR username and password.
  /// Role is always read from PostgreSQL, never trusted from client.
  Future<AuthSuccess> loginWithEmailPassword(
    Session session, {
    required String identifier,
    required String password,
  }) async {
    final key = identifier.trim().toLowerCase();
    if (key.isEmpty || password.isEmpty) {
      throw RideSureException(
        code: 'INVALID_CREDENTIALS',
        message: 'Please enter your email or username and password.',
      );
    }

    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.email.equals(key) | t.username.equals(key),
    );
    if (profile == null) {
      throw RideSureException(
        code: 'USER_NOT_FOUND',
        message: 'No registered account found for "$identifier". Please sign up first.',
      );
    }
    if (profile.accountStatus == 'suspended') {
      throw RideSureException(
        code: 'ACCOUNT_SUSPENDED',
        message: profile.suspensionReason ?? 'Your account is suspended.',
      );
    }

    final hash = profile.passwordHash;
    final bool valid = hash != null
        ? _verifyPassword(password, hash)
        : (profile.isDemoAccount && password == 'GoSteady@2026');
    if (!valid) {
      throw RideSureException(
        code: 'INVALID_PASSWORD',
        message: 'Incorrect password. Please try again.',
      );
    }

    try {
      return await AuthServices.instance.tokenManager.createToken(
        session,
        authUserId: profile.authUserId,
        method: 'email_password',
        scopes: profile.role == UserRole.admin ? {Scope.admin} : const {},
      );
    } on StateError {
      return AuthSuccess(
        authStrategy: 'email_password',
        token: 'test-token-${profile.authUserId.uuid}',
        authUserId: profile.authUserId,
        scopeNames: profile.role == UserRole.admin
            ? {Scope.admin.name!}
            : const {},
      );
    }
  }

  static String _hashPassword(String password) {
    final rng = Random.secure();
    final saltBytes = List<int>.generate(16, (_) => rng.nextInt(256));
    final salt = base64UrlEncode(saltBytes);
    final digest = sha256.convert(utf8.encode('$salt:$password')).toString();
    return '$salt:$digest';
  }

  static bool _verifyPassword(String password, String stored) {
    final parts = stored.split(':');
    if (parts.length != 2) return false;
    final salt = parts[0];
    final expected = parts[1];
    final actual = sha256.convert(utf8.encode('$salt:$password')).toString();
    if (actual.length != expected.length) return false;
    var diff = 0;
    for (var i = 0; i < actual.length; i++) {
      diff |= actual.codeUnitAt(i) ^ expected.codeUnitAt(i);
    }
    return diff == 0;
  }

  /// Updates the authenticated driver's online/offline availability in PostgreSQL.
  Future<UserProfile> setDriverAvailability(
    Session session,
    bool isOnline,
  ) async {
    final user = await AuthGuard.requireProfile(session);
    if (user.role != UserRole.driver && user.role != UserRole.admin) {
      throw RideSureException(
        code: 'DRIVER_ROLE_REQUIRED',
        message: 'Only drivers can toggle driver availability.',
      );
    }
    return UserProfile.db.updateRow(
      session,
      user.copyWith(
        isDriverOnline: isOnline,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }
}

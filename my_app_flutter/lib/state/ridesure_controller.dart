import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:my_app_client/my_app_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

import '../client.dart';

/// Reactive state controller connecting Flutter UI screens to typed Serverpod
/// endpoints and the authenticated real-time `notification.events()` stream.
class RideSureController extends ChangeNotifier {
  bool isBusy = false;
  bool isStreamConnected = false;
  bool preferredDriverRoleOnSignUp = false;
  String? errorMessage;

  UserProfile? profile;
  CommuteDashboardSnapshot? dashboard;
  List<CommuteRoute> routes = [];
  List<Ride> activeRides = [];
  List<Ride> myDriverRides = [];
  List<RideParticipant> myParticipations = [];
  List<RideMatchResult> matchResults = [];
  List<RecoverySnapshot> activeRecoveries = [];
  List<BackupRideRecommendation> pendingRecommendations = [];
  List<CommuteBackupGroup> backupGroups = [];
  List<AppNotification> notifications = [];
  TrustSummary? trustSummary;
  List<ReliabilityPointLedger> reliabilityLedger = [];
  List<NoShowPrediction> driverNoShowPredictions = [];
  DriverDashboardSummary? driverDashboardSummary;
  DriverPerformanceSummary? driverPerformance;
  RewardsSummary? rewardsSummary;
  List<RideDispute> myDisputes = [];
  List<VoiceInteraction> voiceHistory = [];
  VoiceCommandResponse? lastVoiceResponse;
  AdminAnalyticsSnapshot? adminDashboard;
  List<RideDispute> adminDisputes = [];
  List<UserProfile> adminUsers = [];
  List<Ride> adminAllRides = [];
  SystemConfig? systemConfig;
  Map<String, String> integrationStatuses = {};
  Map<String, String> adminMlOverview = {};
  List<RideEvent> adminAuditEvents = [];
  MapConfigDto? mapConfig;
  CalculatedRoute? activeMapRoute;
  DriverSimulationState? driverSimulation;
  Timer? _simTimer;

  RealtimeEvent? latestLiveEvent;
  StreamSubscription<RealtimeEvent>? _eventSub;
  Timer? _reconnectTimer;
  bool _disposed = false;

  bool get isAuthenticated => client.auth.isAuthenticated;
  bool get isAdmin => profile?.role == UserRole.admin;

  RideSureController() {
    client.auth.authInfoListenable.addListener(_onAuthChanged);
  }

  Future<void> initialize() async {
    await _ensureDemoSeededQuietly();
    if (isAuthenticated) {
      await loadAll();
      if (profile != null) {
        _connectEventStream();
      }
    }
  }

  void _onAuthChanged() {
    if (_disposed) return;
    if (isAuthenticated) {
      loadAll().then((_) {
        if (!_disposed && isAuthenticated && profile != null) {
          _connectEventStream();
        }
      });
    } else {
      _disconnectEventStream();
      profile = null;
      dashboard = null;
      adminDashboard = null;
      notifyListeners();
    }
  }

  Future<void> _ensureDemoSeededQuietly() async {
    try {
      await client.demo.ensureSeeded();
    } catch (_) {
      // Ignore quietly in production or transient startup.
    }
  }

  /// Dev/Demo-only role sign-in issuing a genuine Serverpod auth token.
  Future<void> demoSignIn(String roleKey) async {
    await _run(() async {
      if (isAuthenticated) {
        await client.auth.signOutDevice();
      }
      final authSuccess = await client.ridesureAuth.demoSignIn(
        roleKey: roleKey,
      );
      await client.auth.updateSignedInUser(authSuccess);
      await loadAll();
      _connectEventStream();
    });
  }

  Future<bool> registerWithEmailPassword({
    required String email,
    required String username,
    required String password,
    required String roleKey,
    String? fullName,
    String? phone,
  }) async {
    var ok = false;
    await _run(() async {
      if (isAuthenticated) {
        await client.auth.signOutDevice();
      }
      final authSuccess = await client.ridesureAuth.registerWithEmailPassword(
        email: email,
        username: username,
        password: password,
        roleKey: roleKey,
        fullName: fullName,
        phone: phone,
      );
      await client.auth.updateSignedInUser(authSuccess);
      await loadAll();
      _connectEventStream();
      ok = true;
    });
    return ok;
  }

  Future<bool> loginWithEmailPassword({
    required String identifier,
    required String password,
  }) async {
    var ok = false;
    await _run(() async {
      if (isAuthenticated) {
        await client.auth.signOutDevice();
      }
      final authSuccess = await client.ridesureAuth.loginWithEmailPassword(
        identifier: identifier,
        password: password,
      );
      await client.auth.updateSignedInUser(authSuccess);
      await loadAll();
      _connectEventStream();
      ok = true;
    });
    return ok;
  }

  Future<void> signOut() async {
    _disconnectEventStream();
    await client.auth.signOutDevice();
    profile = null;
    dashboard = null;
    adminDashboard = null;
    notifyListeners();
  }

  Future<void> upsertProfile({
    required String fullName,
    String? phone,
    CommuterType commuterType = CommuterType.college,
    String? organization,
    String? homeLabel,
    String? destinationLabel,
    String? preferredDepartureTime,
    double maxDetourKm = 3.0,
    String? emergencyContactName,
    String? emergencyContactPhone,
  }) async {
    await _run(() async {
      profile = await client.ridesureAuth.upsertMyProfile(
        fullName: fullName,
        phone: phone,
        commuterType: commuterType,
        organization: organization,
        homeLabel: homeLabel,
        homeLat: 17.4483,
        homeLng: 78.3915,
        destinationLabel: destinationLabel,
        destinationLat: 17.4449,
        destinationLng: 78.3498,
        preferredDepartureTime: preferredDepartureTime,
        maxDetourKm: maxDetourKm,
        emergencyContactName: emergencyContactName,
        emergencyContactPhone: emergencyContactPhone,
        notificationsEnabled: true,
      );
      await loadAll();
    });
  }

  Future<bool> registerDriver({
    required String fullName,
    String? phone,
    CommuterType commuterType = CommuterType.college,
    String? organization,
    required String originLabel,
    required String destinationLabel,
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
    var ok = false;
    await _run(() async {
      profile = await client.ridesureAuth.registerDriver(
        fullName: fullName,
        phone: phone,
        commuterType: commuterType,
        organization: organization,
        originLabel: originLabel,
        originLat: 17.4286,
        originLng: 78.4126,
        destinationLabel: destinationLabel,
        destinationLat: 17.4449,
        destinationLng: 78.3498,
        preferredDepartureTime: preferredDepartureTime,
        returnTime: returnTime,
        operatingDays: operatingDays,
        emergencyContactName: emergencyContactName,
        emergencyContactPhone: emergencyContactPhone,
        vehicleMake: vehicleMake,
        vehicleModel: vehicleModel,
        vehicleColor: vehicleColor,
        plateNumber: plateNumber,
        totalSeats: totalSeats,
      );
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<bool> registerCommuter({
    required String fullName,
    String? phone,
    CommuterType commuterType = CommuterType.college,
    String? organization,
    required String pickupLabel,
    required String destinationLabel,
    String preferredDepartureTime = '08:15',
    String operatingDays = 'MON,TUE,WED,THU,FRI',
    double maxDetourKm = 3.5,
    String? emergencyContactName,
    String? emergencyContactPhone,
  }) async {
    var ok = false;
    await _run(() async {
      profile = await client.ridesureAuth.registerCommuter(
        fullName: fullName,
        phone: phone,
        commuterType: commuterType,
        organization: organization,
        pickupLabel: pickupLabel,
        pickupLat: 17.4483,
        pickupLng: 78.3915,
        destinationLabel: destinationLabel,
        destinationLat: 17.4449,
        destinationLng: 78.3498,
        preferredDepartureTime: preferredDepartureTime,
        operatingDays: operatingDays,
        maxDetourKm: maxDetourKm,
        emergencyContactName: emergencyContactName,
        emergencyContactPhone: emergencyContactPhone,
      );
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<bool> updateAccountSettings({
    required bool notificationsEnabled,
    required bool locationSharingConsent,
    String? emergencyContactName,
    String? emergencyContactPhone,
    double? maxDetourKm,
  }) async {
    var ok = false;
    await _run(() async {
      profile = await client.ridesureAuth.updateAccountSettings(
        notificationsEnabled: notificationsEnabled,
        locationSharingConsent: locationSharingConsent,
        emergencyContactName: emergencyContactName,
        emergencyContactPhone: emergencyContactPhone,
        maxDetourKm: maxDetourKm,
      );
      ok = true;
    });
    return ok;
  }

  Future<bool> verifyDriver(int userId, bool verified) async {
    var ok = false;
    await _run(() async {
      await client.admin.verifyDriver(userId: userId, verified: verified);
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<bool> setUserStatus(int userId, String status, {String? reason}) async {
    var ok = false;
    await _run(() async {
      await client.admin.setUserStatus(
        userId: userId,
        status: status,
        reason: reason,
      );
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<NoShowPrediction?> refreshRideNoShowPrediction(
    int rideId, {
    bool forceRefresh = false,
  }) async {
    NoShowPrediction? out;
    await _run(() async {
      out = await client.trust.predictRideNoShow(
        rideId,
        forceRefresh: forceRefresh,
      );
      driverNoShowPredictions = await client.trust.listDriverNoShowPredictions();
    });
    return out;
  }

  Future<bool> setDriverAvailability(bool isOnline) async {
    var ok = false;
    await _run(() async {
      profile = await client.ridesureAuth.setDriverAvailability(isOnline);
      if (profile?.role == UserRole.driver || profile?.role == UserRole.admin) {
        driverDashboardSummary = await client.trust.getDriverDashboardSummary();
      }
      ok = true;
    });
    return ok;
  }

  Future<bool> respondToPassengerRequest({
    required int participantId,
    required bool approve,
  }) async {
    var ok = false;
    await _run(() async {
      await client.ride.respondToRequest(
        participantId: participantId,
        approve: approve,
      );
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<bool> updateSystemConfig({
    required int cancellationGraceMinutes,
    required double maxDetourKm,
    required int recoveryWindowMinutes,
    required String routingProviderMode,
    required bool autoRescueFallback,
  }) async {
    var ok = false;
    await _run(() async {
      systemConfig = await client.admin.updateSystemConfig(
        cancellationGraceMinutes: cancellationGraceMinutes,
        maxDetourKm: maxDetourKm,
        recoveryWindowMinutes: recoveryWindowMinutes,
        routingProviderMode: routingProviderMode,
        autoRescueFallback: autoRescueFallback,
      );
      ok = true;
    });
    return ok;
  }

  Future<void> loadAll() async {
    if (!isAuthenticated) return;
    await _run(() async {
      profile = await client.ridesureAuth.getMyProfile();
      if (profile == null) return;

      final results = await Future.wait<dynamic>([
        client.ridesureAuth.getDashboard(),
        client.ride.listRoutes(),
        client.ride.listActiveRides(),
        client.ride.myDriverRides(),
        client.ride.myParticipations(),
        client.recovery.listActiveRecoveries(),
        client.recovery.myPendingRecommendations(),
        client.rescueNetwork.listGroups(),
        client.notification.listMyNotifications(limit: 40),
        client.trust.getMyTrustSummary(),
        client.dispute.myDisputes(),
        client.voice.recentHistory(),
        client.eta.getMapConfig(),
        client.trust.getDriverPerformance(),
        client.trust.getRewardsSummary(),
      ]);

      dashboard = results[0] as CommuteDashboardSnapshot;
      routes = results[1] as List<CommuteRoute>;
      activeRides = results[2] as List<Ride>;
      myDriverRides = results[3] as List<Ride>;
      myParticipations = results[4] as List<RideParticipant>;
      activeRecoveries = results[5] as List<RecoverySnapshot>;
      pendingRecommendations = results[6] as List<BackupRideRecommendation>;
      backupGroups = results[7] as List<CommuteBackupGroup>;
      notifications = results[8] as List<AppNotification>;
      trustSummary = results[9] as TrustSummary;
      myDisputes = results[10] as List<RideDispute>;
      voiceHistory = results[11] as List<VoiceInteraction>;
      mapConfig = results[12] as MapConfigDto;
      driverPerformance = results[13] as DriverPerformanceSummary;
      rewardsSummary = results[14] as RewardsSummary;

      try {
        reliabilityLedger = await client.trust.getMyReliabilityLedger();
      } catch (_) {}

      try {
        if (profile?.role == UserRole.driver || profile?.role == UserRole.admin) {
          driverDashboardSummary = await client.trust.getDriverDashboardSummary();
          driverNoShowPredictions =
              await client.trust.listDriverNoShowPredictions();
        }
      } catch (_) {}

      // Preload live Hyderabad corridor polyline for Home map.
      try {
        activeMapRoute = await client.eta.calculateRoute(
          originLat: profile?.homeLat ?? 17.4483,
          originLng: profile?.homeLng ?? 78.3915,
          destinationLat: profile?.destinationLat ?? 17.4449,
          destinationLng: profile?.destinationLng ?? 78.3498,
        );
      } catch (_) {}

      if (profile?.role == UserRole.admin) {
        final adminResults = await Future.wait<dynamic>([
          client.admin.getDashboard(),
          client.admin.listAllDisputes(),
          client.admin.listUsers(),
          client.admin.listAllRides(),
          client.admin.getSystemConfig(),
          client.admin.getIntegrationStatuses(),
          client.admin.listRecentAuditEvents(),
          client.admin.getMlOverview(),
        ]);
        adminDashboard = adminResults[0] as AdminAnalyticsSnapshot;
        adminDisputes = adminResults[1] as List<RideDispute>;
        adminUsers = adminResults[2] as List<UserProfile>;
        adminAllRides = adminResults[3] as List<Ride>;
        systemConfig = adminResults[4] as SystemConfig;
        integrationStatuses = adminResults[5] as Map<String, String>;
        adminAuditEvents = adminResults[6] as List<RideEvent>;
        adminMlOverview = adminResults[7] as Map<String, String>;
      }
    }, showBusy: dashboard == null);
  }

  Future<void> refreshDashboardAndRecovery() async {
    if (!isAuthenticated || profile == null) return;
    try {
      dashboard = await client.ridesureAuth.getDashboard();
      activeRides = await client.ride.listActiveRides();
      myDriverRides = await client.ride.myDriverRides();
      myParticipations = await client.ride.myParticipations();
      activeRecoveries = await client.recovery.listActiveRecoveries();
      pendingRecommendations = await client.recovery.myPendingRecommendations();
      notifications = await client.notification.listMyNotifications(limit: 40);
      if (profile?.role == UserRole.admin) {
        adminDashboard = await client.admin.getDashboard();
        adminDisputes = await client.admin.listAllDisputes();
      }
      notifyListeners();
    } catch (_) {
      // Keep UI responsive on background refresh.
    }
  }

  Future<void> searchRides({
    String? corridorCode,
    double? pickupLat,
    double? pickupLng,
    double? dropLat,
    double? dropLng,
    double maxDetourKm = 8.0,
  }) async {
    await _run(() async {
      matchResults = await client.ride.searchRides(
        pickupLat: pickupLat ?? profile?.homeLat ?? 17.4483,
        pickupLng: pickupLng ?? profile?.homeLng ?? 78.3915,
        dropLat: dropLat ?? profile?.destinationLat ?? 17.4449,
        dropLng: dropLng ?? profile?.destinationLng ?? 78.3498,
        corridorCode: corridorCode,
        maxDetourKm: maxDetourKm,
      );
    });
  }

  Future<Ride?> createRide({
    required String title,
    required String corridorCode,
    required String originLabel,
    required double originLat,
    required double originLng,
    required String destinationLabel,
    required double destinationLat,
    required double destinationLng,
    required DateTime departureTime,
    required int totalSeats,
    bool isRecurring = true,
    double maxDetourKm = 3.5,
  }) async {
    Ride? created;
    await _run(() async {
      created = await client.ride.createRide(
        title: title,
        corridorCode: corridorCode,
        originLabel: originLabel,
        originLat: originLat,
        originLng: originLng,
        destinationLabel: destinationLabel,
        destinationLat: destinationLat,
        destinationLng: destinationLng,
        departureTime: departureTime,
        totalSeats: totalSeats,
        isRecurring: isRecurring,
        recurrenceDays: isRecurring ? 'MON,TUE,WED,THU,FRI' : null,
        maxDetourKm: maxDetourKm,
      );
      await loadAll();
    });
    return created;
  }

  Future<bool> joinRide(Ride ride) async {
    var ok = false;
    await _run(() async {
      await client.ride.joinRide(
        rideId: ride.id!,
        pickupLabel: profile?.homeLabel ?? ride.originLabel,
        pickupLat: profile?.homeLat ?? ride.originLat,
        pickupLng: profile?.homeLng ?? ride.originLng,
        dropLabel: profile?.destinationLabel ?? ride.destinationLabel,
        dropLat: profile?.destinationLat ?? ride.destinationLat,
        dropLng: profile?.destinationLng ?? ride.destinationLng,
        autoConfirm: true,
      );
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<bool> checkIn(int rideId, CheckInType type, {String? note}) async {
    var ok = false;
    await _run(() async {
      await client.ride.checkIn(rideId: rideId, checkInType: type, note: note);
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<bool> completeRide(int rideId) async {
    var ok = false;
    await _run(() async {
      await client.ride.completeRide(rideId);
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<RecoverySnapshot?> cancelRide(int rideId, String reason) async {
    RecoverySnapshot? snap;
    await _run(() async {
      snap = await client.ride.cancelRide(rideId: rideId, reason: reason);
      await loadAll();
    });
    return snap;
  }

  Future<RecoverySnapshot?> reportEmergency({
    required int rideId,
    required DisruptionType type,
    required String description,
  }) async {
    RecoverySnapshot? snap;
    await _run(() async {
      snap = await client.recovery.reportEmergency(
        rideId: rideId,
        disruptionType: type,
        description: description,
      );
      await loadAll();
    });
    return snap;
  }

  Future<bool> cancelMySeat(int rideId) async {
    var ok = false;
    await _run(() async {
      await client.ride.cancelMySeat(rideId);
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<RecoverySnapshot?> runCancellationDemo({
    bool emergencyBreakdown = false,
  }) async {
    RecoverySnapshot? snap;
    await _run(() async {
      snap = await client.demo.runCancellationDemo(
        emergencyBreakdown: emergencyBreakdown,
      );
      await loadAll();
    });
    return snap;
  }

  Future<bool> respondToRecommendation({
    required int recommendationId,
    required bool accept,
  }) async {
    var ok = false;
    await _run(() async {
      await client.recovery.respondToRecommendation(
        recommendationId: recommendationId,
        accept: accept,
      );
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<bool> createGroup({
    required String name,
    required String corridorCode,
    required CommuterType commuterType,
    required String originLabel,
    required String destinationLabel,
    required String departureWindow,
    bool isPrimary = false,
    bool hasBackupVehicle = false,
    int seatCapacity = 0,
  }) async {
    var ok = false;
    await _run(() async {
      await client.rescueNetwork.createGroup(
        name: name,
        corridorCode: corridorCode,
        commuterType: commuterType,
        originLabel: originLabel,
        destinationLabel: destinationLabel,
        departureWindow: departureWindow,
        isPrimary: isPrimary,
        hasBackupVehicle: hasBackupVehicle,
        backupSeatCapacity: seatCapacity,
      );
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<bool> joinGroup(
    int groupId, {
    bool hasBackupVehicle = false,
    int seatCapacity = 0,
  }) async {
    var ok = false;
    await _run(() async {
      await client.rescueNetwork.joinGroup(
        groupId: groupId,
        hasBackupVehicle: hasBackupVehicle,
        backupSeatCapacity: seatCapacity,
      );
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<bool> leaveGroup(int groupId) async {
    var ok = false;
    await _run(() async {
      await client.rescueNetwork.leaveGroup(groupId);
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<BackupGroupDetail?> loadGroupDetail(int groupId) async {
    try {
      return await client.rescueNetwork.getGroupDetail(groupId);
    } catch (e) {
      errorMessage = _formatError(e);
      notifyListeners();
      return null;
    }
  }

  Future<bool> fileDispute({
    required int rideId,
    required DisputeCategory category,
    required String description,
    String? evidenceSummary,
  }) async {
    var ok = false;
    await _run(() async {
      await client.dispute.fileDispute(
        rideId: rideId,
        category: category,
        description: description,
        evidenceSummary: evidenceSummary,
      );
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<bool> resolveDispute({
    required int disputeId,
    required bool upheld,
    required String note,
    double trustDelta = 0.0,
  }) async {
    var ok = false;
    await _run(() async {
      await client.dispute.resolveDispute(
        disputeId: disputeId,
        upheld: upheld,
        resolutionNote: note,
        trustDelta: trustDelta,
      );
      await loadAll();
      ok = true;
    });
    return ok;
  }

  Future<VoiceCommandResponse?> sendVoiceCommand(
    String transcript, {
    String locale = 'en-IN',
    bool confirmed = false,
  }) async {
    VoiceCommandResponse? response;
    await _run(() async {
      response = await client.voice.sendCommand(
        transcript: transcript,
        locale: locale,
        confirmed: confirmed,
      );
      lastVoiceResponse = response;
      voiceHistory = await client.voice.recentHistory();
      if (confirmed) {
        await refreshDashboardAndRecovery();
      }
    });
    return response;
  }

  Future<CalculatedRoute?> calculateRoute({
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
  }) async {
    try {
      final route = await client.eta.calculateRoute(
        originLat: originLat,
        originLng: originLng,
        destinationLat: destLat,
        destinationLng: destLng,
      );
      activeMapRoute = route;
      notifyListeners();
      return route;
    } catch (_) {
      return null;
    }
  }

  Future<List<PlaceSuggestion>> searchPlaces(String query) async {
    try {
      return await client.eta.searchPlaces(query);
    } catch (_) {
      return [];
    }
  }

  Future<void> markAllNotificationsRead() async {
    await client.notification.markAllAsRead();
    await refreshDashboardAndRecovery();
  }

  Future<RouteEtaInfo?> reportDelay(int rideId, int minutes) async {
    RouteEtaInfo? info;
    await _run(() async {
      info = await client.eta.reportDelay(
        rideId: rideId,
        delayMinutes: minutes,
        reason: 'Reported from RideSure app',
      );
      await loadAll();
    });
    return info;
  }

  void _connectEventStream() {
    _disconnectEventStream();
    if (!isAuthenticated) return;

    try {
      final stream = client.notification.events();
      _eventSub = stream.listen(
        (event) {
          isStreamConnected = true;
          latestLiveEvent = event;
          if (event.eventType != 'stream_connected') {
            refreshDashboardAndRecovery();
          } else {
            notifyListeners();
          }
        },
        onError: (_) {
          isStreamConnected = false;
          notifyListeners();
          _scheduleReconnect();
        },
        onDone: () {
          isStreamConnected = false;
          notifyListeners();
          _scheduleReconnect();
        },
      );
    } catch (_) {
      isStreamConnected = false;
      _scheduleReconnect();
    }
  }

  void _scheduleReconnect() {
    _reconnectTimer?.cancel();
    if (_disposed || !isAuthenticated) return;
    _reconnectTimer = Timer(const Duration(seconds: 5), () {
      if (!_disposed && isAuthenticated) {
        _connectEventStream();
      }
    });
  }

  void _disconnectEventStream() {
    _simTimer?.cancel();
    _reconnectTimer?.cancel();
    _eventSub?.cancel();
    _eventSub = null;
    isStreamConnected = false;
  }

  Future<void> startDriverApproachSimulation(int rideId) async {
    _simTimer?.cancel();
    await _run(() async {
      driverSimulation = await client.eta.startLocationSimulation(rideId);
    }, showBusy: false);
    if (driverSimulation != null && !driverSimulation!.isArrived) {
      _simTimer = Timer.periodic(const Duration(seconds: 2), (t) async {
        if (_disposed || !isAuthenticated) {
          t.cancel();
          return;
        }
        try {
          final next = await client.eta.advanceLocationSimulation(
            rideId,
            stepIncrement: 2,
          );
          if (next == null || next.isArrived) {
            t.cancel();
          }
          driverSimulation = next;
          notifyListeners();
        } catch (_) {
          t.cancel();
        }
      });
    }
  }

  Future<void> stopDriverApproachSimulation(int rideId) async {
    _simTimer?.cancel();
    await client.eta.stopLocationSimulation(rideId);
    driverSimulation = null;
    notifyListeners();
  }

  Future<void> _run(
    Future<void> Function() action, {
    bool showBusy = true,
  }) async {
    errorMessage = null;
    if (showBusy) {
      isBusy = true;
      notifyListeners();
    }
    try {
      await action();
    } catch (e) {
      errorMessage = _formatError(e);
    } finally {
      if (showBusy) {
        isBusy = false;
      }
      if (!_disposed) {
        notifyListeners();
      }
    }
  }

  String _formatError(Object e) {
    if (e is RideSureException) return e.message;
    return e.toString().replaceFirst('Exception: ', '');
  }

  @override
  void dispose() {
    _disposed = true;
    client.auth.authInfoListenable.removeListener(_onAuthChanged);
    _disconnectEventStream();
    super.dispose();
  }
}

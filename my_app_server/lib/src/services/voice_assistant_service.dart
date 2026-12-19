import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../adapters/gnani_voice_provider.dart';
import '../generated/protocol.dart';
import 'emergency_service.dart';
import 'rescue_network_service.dart';
import 'ride_lifecycle_service.dart';
import 'sdg_analytics_service.dart';
import 'smart_eta_service.dart';
import 'trust_score_service.dart';
import 'zero_stranding_engine.dart';

/// Voice Assistant Orchestration Service.
///
/// Interprets voice commands via [IGnaniVoiceProvider] (dev fallback when live
/// Gnani credentials are unavailable), enforces Serverpod authentication, and
/// routes intents exclusively to existing domain services.
class VoiceAssistantService {
  final IGnaniVoiceProvider provider;
  final RideLifecycleService lifecycle;
  final ZeroStrandingEngine recovery;
  final RescueNetworkService rescueNetwork;
  final SmartEtaService eta;
  final EmergencyService emergency;
  final TrustScoreService trustScores;
  final SdgAnalyticsService sdg;

  const VoiceAssistantService({
    this.provider = const MockGnaniVoiceProvider(),
    this.lifecycle = const RideLifecycleService(),
    this.recovery = const ZeroStrandingEngine(),
    this.rescueNetwork = const RescueNetworkService(),
    this.eta = const SmartEtaService(),
    this.emergency = const EmergencyService(),
    this.trustScores = const TrustScoreService(),
    this.sdg = const SdgAnalyticsService(),
  });

  Future<VoiceCommandResponse> processCommand(
    Session session, {
    required UserProfile user,
    required String transcript,
    String locale = 'en-IN',
    bool confirmed = false,
  }) async {
    final interpretation = await provider.interpretTranscript(
      transcript: transcript,
      locale: locale,
    );

    final now = DateTime.now().toUtc();
    String responseText;
    String? payloadJson;
    bool requiresConfirmation = interpretation.requiresConfirmation && !confirmed;
    String? confirmationAction = requiresConfirmation
        ? interpretation.confirmationAction
        : null;

    switch (interpretation.intent) {
      case VoiceIntent.findRide:
        final rides = await lifecycle.searchCompatibleRides(
          session,
          pickupLat: user.homeLat ?? 17.4483,
          pickupLng: user.homeLng ?? 78.3915,
          dropLat: user.destinationLat ?? 17.4449,
          dropLng: user.destinationLng ?? 78.3498,
          excludeDriverId: user.id,
        );
        if (rides.isEmpty) {
          responseText =
              'No matching rides are open right now. You can create a ride or check your backup commute group.';
        } else {
          final top = rides.first;
          responseText =
              'Found ${rides.length} compatible ride(s). Best match: "${top.ride.title}" with ${top.driverName} (${top.routeOverlapPct.toStringAsFixed(0)}% overlap, ${top.ride.availableSeats} seat(s) free).';
          payloadJson = jsonEncode({
            'topRideId': top.ride.id,
            'count': rides.length,
          });
        }
        break;

      case VoiceIntent.checkUpcoming:
        final parts = await RideParticipant.db.find(
          session,
          where: (t) =>
              t.passengerId.equals(user.id!) &
              (t.status.equals(ParticipantStatus.confirmed) |
                  t.status.equals(ParticipantStatus.checkedIn)),
        );
        final driving = await Ride.db.find(
          session,
          where: (t) =>
              t.driverId.equals(user.id!) &
              t.status.inSet(RideLifecycleService.activeBookableStatuses),
        );
        responseText =
            'You have ${parts.length} upcoming passenger ride(s) and ${driving.length} active driver ride(s).';
        break;

      case VoiceIntent.checkDriverEta:
        final part = await RideParticipant.db.findFirstRow(
          session,
          where: (t) =>
              t.passengerId.equals(user.id!) &
              (t.status.equals(ParticipantStatus.confirmed) |
                  t.status.equals(ParticipantStatus.checkedIn)),
          orderBy: (t) => t.requestedAt.desc(),
        );
        if (part == null) {
          responseText = 'You do not have an active confirmed ride right now.';
        } else {
          final info = await eta.getRideEta(session, part.rideId);
          responseText = info.message;
        }
        break;

      case VoiceIntent.requestBackup:
        final recs = await BackupRideRecommendation.db.find(
          session,
          where: (t) =>
              t.passengerId.equals(user.id!) &
              t.status.equals(RecommendationStatus.pending),
          orderBy: (t) => t.rank.asc(),
        );
        if (recs.isNotEmpty) {
          final top = recs.first;
          responseText =
              'RideSure already prepared ${recs.length} backup option(s). Top choice: ${top.driverName} (${top.compatibilityScore.toStringAsFixed(0)}% match, +${top.additionalDetourKm.toStringAsFixed(1)} km detour). Open Zero-Stranding to accept.';
        } else {
          final active = await recovery.listActiveRecoveries(session);
          responseText = active.isEmpty
              ? 'No disrupted ride found for you. Say "find me a ride" to browse compatible commuters.'
              : 'Latest recovery status: ${active.first.request.summaryMessage}';
        }
        break;

      case VoiceIntent.checkRecoveryStatus:
        final active = await recovery.listActiveRecoveries(session);
        responseText = active.isEmpty
            ? 'No active Zero-Stranding recovery requests.'
            : 'Recovery status: ${active.first.request.status.name} — ${active.first.request.summaryMessage}';
        break;

      case VoiceIntent.showBackupGroup:
        final (primary, backup) = await rescueNetwork.getUserGroups(
          session,
          user.id!,
        );
        if (backup != null) {
          responseText =
              'Your backup commute group is "${backup.name}" (${backup.activeSeatsAvailable} backup seat(s) available on corridor ${backup.corridorCode}).';
        } else if (primary != null) {
          responseText =
              'You are in "${primary.name}". Join a backup group on corridor ${primary.corridorCode} for extra protection.';
        } else {
          responseText =
              'You have not joined a commute backup group yet. Open Rescue Network to join one.';
        }
        break;

      case VoiceIntent.reportBreakdown:
        if (!confirmed) {
          responseText =
              'Reporting a vehicle breakdown triggers Emergency Recovery and notifies admins and passengers. Please confirm to proceed.';
          requiresConfirmation = true;
          confirmationAction = 'report_breakdown';
        } else {
          final activeRide = await Ride.db.findFirstRow(
            session,
            where: (t) =>
                t.driverId.equals(user.id!) &
                t.status.inSet(RideLifecycleService.activeBookableStatuses),
          );
          if (activeRide == null) {
            responseText = 'No active ride found to report a breakdown for.';
          } else {
            final snap = await emergency.reportEmergency(
              session,
              reporter: user,
              rideId: activeRide.id!,
              disruptionType: DisruptionType.vehicleBreakdown,
              description: 'Vehicle breakdown reported via voice assistant',
            );
            responseText =
                'Emergency breakdown logged for "${activeRide.title}". Zero-Stranding Engine notified ${snap.request.affectedPassengers} passenger(s). No TrustScore penalty applied.';
          }
        }
        break;

      case VoiceIntent.cancelRide:
        if (!confirmed) {
          responseText =
              'Cancelling your ride alerts affected passengers and starts Zero-Stranding Recovery. Please confirm to cancel.';
          requiresConfirmation = true;
          confirmationAction = 'cancel_ride';
        } else {
          final activeRide = await Ride.db.findFirstRow(
            session,
            where: (t) =>
                t.driverId.equals(user.id!) &
                t.status.inSet(RideLifecycleService.activeBookableStatuses),
          );
          if (activeRide == null) {
            responseText = 'No active driver ride found to cancel.';
          } else {
            final snap = await recovery.triggerDisruptionAndRecover(
              session,
              actor: user,
              rideId: activeRide.id!,
              disruptionType: DisruptionType.driverCancelled,
              reason: 'Cancelled via voice assistant',
            );
            responseText =
                'Ride "${activeRide.title}" cancelled. ${snap.request.summaryMessage}';
          }
        }
        break;

      case VoiceIntent.checkTrustScore:
        final summary = await trustScores.buildSummary(
          session,
          userId: user.id!,
        );
        responseText =
            'Your current TrustScore is ${summary.currentScore.toStringAsFixed(1)} out of 100 across ${summary.completedRides} completed ride(s).';
        break;

      case VoiceIntent.checkCarbonImpact:
        final co2 = await sdg.getUserCarbonAvoidedKg(session, user.id!);
        responseText =
            'You have helped avoid an estimated ${co2.toStringAsFixed(2)} kg of CO2 emissions through shared commuting (estimate based on 0.171 kg CO2/km).';
        break;

      case VoiceIntent.listNotifications:
        final list = await AppNotification.db.find(
          session,
          where: (t) => t.userId.equals(user.id!),
          orderBy: (t) => t.createdAt.desc(),
          limit: 3,
        );
        responseText = list.isEmpty
            ? 'You have no notifications right now.'
            : 'Latest alert: ${list.first.title} — ${list.first.body}';
        break;

      case VoiceIntent.unknown:
        responseText =
            'I did not catch a RideSure action. Try asking: "Find me a ride to college", "What is my TrustScore?", or "My driver cancelled, find another ride."';
        break;
    }

    // Metadata-only persistence (never stores raw audio).
    await VoiceInteraction.db.insertRow(
      session,
      VoiceInteraction(
        userId: user.id!,
        providerName: interpretation.providerName,
        isMockProvider: interpretation.isMockProvider,
        transcript: interpretation.normalizedTranscript,
        detectedIntent: interpretation.intent,
        responseText: responseText,
        requiresConfirmation: requiresConfirmation,
        wasConfirmed: confirmed,
        createdAt: now,
      ),
    );

    return VoiceCommandResponse(
      providerName: interpretation.providerName,
      isMockProvider: interpretation.isMockProvider,
      transcript: interpretation.normalizedTranscript,
      intent: interpretation.intent,
      responseText: responseText,
      requiresConfirmation: requiresConfirmation,
      confirmationAction: confirmationAction,
      payloadJson: payloadJson,
      timestamp: now,
    );
  }
}

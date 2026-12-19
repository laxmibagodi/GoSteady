// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/gosteady_map.dart';

class HomeScreen extends StatelessWidget {
  final RideSureController controller;
  final void Function(int tabIndex) onNavigateTab;
  final VoidCallback onOpenVoice;
  final VoidCallback onOpenNetwork;
  final VoidCallback onOpenAdmin;

  const HomeScreen({
    super.key,
    required this.controller,
    required this.onNavigateTab,
    required this.onOpenVoice,
    required this.onOpenNetwork,
    required this.onOpenAdmin,
  });

  @override
  Widget build(BuildContext context) {
    final dash = controller.dashboard;
    final profile = controller.profile;
    if (dash == null || profile == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final activeRec = dash.activeRecovery;
    final hasActiveDisruption =
        activeRec != null &&
        activeRec.request.status != RecoveryStatus.recovered;

    return RefreshIndicator(
      onRefresh: controller.loadAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 120),
        children: [
          // Header greeting & live stream status
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good day, ${profile.fullName.split(' ').first}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: RideSureColors.navy,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${profile.role.name.toUpperCase()} • ${profile.organization ?? "Daily Commuter"}',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 11,
                        color: RideSureColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              StatusPill(
                label: controller.isStreamConnected ? 'LIVE' : 'SYNC',
                color: controller.isStreamConnected
                    ? RideSureColors.emerald
                    : RideSureColors.amber,
                backgroundColor: controller.isStreamConnected
                    ? RideSureColors.emeraldSoft
                    : RideSureColors.amberSoft,
                icon: Icons.circle,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Flagship Zero-Stranding Disruption Alert Banner
          if (hasActiveDisruption) ...[
            InkWell(
              onTap: () => onNavigateTab(2),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: RideSureColors.emergency,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Zero-Stranding Recovery Active',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Your ride has been disrupted. GoSteady is finding your alternative commute (${activeRec.request.recoveredPassengers}/${activeRec.request.affectedPassengers} recovered).',
                      style: const TextStyle(
                        color: Color(0xFFFEE2E2),
                        fontSize: 12.5,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Key Metrics Grid
          Row(
            children: [
              Expanded(
                child: MetricCard(
                  label: 'TrustScore',
                  value: dash.trustScore.toStringAsFixed(1),
                  subtitle: 'Risk: ${dash.riskLevel.name}',
                  icon: Icons.verified_user_rounded,
                  accent: RideSureColors.emerald,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MetricCard(
                  label: 'CO2 Avoided',
                  value: '${dash.carbonAvoidedKg.toStringAsFixed(1)} kg',
                  subtitle: 'Estimated impact',
                  icon: Icons.eco_rounded,
                  accent: RideSureColors.cyan,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Quick Actions Grid
          const SectionHeader(title: 'Quick Actions'),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.05,
            children: [
              _QuickActionTile(
                icon: Icons.search_rounded,
                label: 'Find Ride',
                color: RideSureColors.mobility,
                onTap: () => onNavigateTab(1),
              ),
              _QuickActionTile(
                icon: Icons.bolt_rounded,
                label: 'Recovery',
                color: RideSureColors.emergency,
                onTap: () => onNavigateTab(2),
              ),
              _QuickActionTile(
                icon: Icons.mic_rounded,
                label: 'Voice AI',
                color: RideSureColors.aiViolet,
                onTap: onOpenVoice,
              ),
              _QuickActionTile(
                icon: Icons.groups_rounded,
                label: 'Rescue Net',
                color: RideSureColors.emerald,
                onTap: onOpenNetwork,
              ),
              _QuickActionTile(
                icon: Icons.analytics_rounded,
                label: 'Trust',
                color: RideSureColors.navySoft,
                onTap: () => onNavigateTab(3),
              ),
              _QuickActionTile(
                icon: Icons.admin_panel_settings_rounded,
                label: controller.isAdmin ? 'Admin' : 'SDG 11',
                color: RideSureColors.cyan,
                onTap: controller.isAdmin
                    ? onOpenAdmin
                    : () => onNavigateTab(3),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Today's Upcoming Commute
          SectionHeader(
            title: "Today's Commute",
            actionLabel: 'View all',
            onAction: () => onNavigateTab(1),
          ),
          const SizedBox(height: 10),
          GoSteadyMap(
            mapConfig: controller.mapConfig,
            height: 190,
            pickup: LatLng(
              profile.homeLat ?? 12.9784,
              profile.homeLng ?? 77.6408,
            ),
            destination: LatLng(
              profile.destinationLat ?? 13.1338,
              profile.destinationLng ?? 77.5678,
            ),
            routePoints: controller.activeMapRoute?.polyline ?? const [],
            nearbyRidePins: controller.activeRides
                .map((r) => LatLng(r.originLat, r.originLng))
                .toList(),
            isDisrupted: hasActiveDisruption,
            badgeLabel: hasActiveDisruption
                ? 'DISRUPTED CORRIDOR'
                : (controller.mapConfig?.isGeoapify == true
                      ? 'GEOAPIFY • ${controller.activeRides.length} RIDES'
                      : 'OSM • ${controller.activeRides.length} RIDES'),
          ),
          const SizedBox(height: 12),
          if (dash.upcomingDriverRides.isNotEmpty)
            ...dash.upcomingDriverRides.take(1).map(
                  (r) => _CommuteRideCard(
                    title: r.title,
                    subtitle: 'Driving • ${formatShortDate(r.departureTime)}',
                    origin: r.originLabel,
                    destination: r.destinationLabel,
                    corridorCode: r.corridorCode,
                    seatsLabel: '${r.availableSeats}/${r.totalSeats} free',
                    delayMinutes: r.currentDelayMinutes,
                    onOpen: () => onNavigateTab(1),
                  ),
                )
          else if (dash.upcomingPassengerParticipations.isNotEmpty)
            _ParticipationStatusCard(
              participation: dash.upcomingPassengerParticipations.first,
              onOpenRecovery: () => onNavigateTab(2),
            )
          else
            EmptyStateCard(
              icon: Icons.commute_rounded,
              title: 'No upcoming commute scheduled',
              message:
                  'Search compatible rides along your corridor or create a shared commute.',
              actionLabel: 'Find a Ride',
              onAction: () => onNavigateTab(1),
            ),
          const SizedBox(height: 18),

          // Backup Commute Group Status
          SectionHeader(
            title: 'Commute Protection',
            actionLabel: 'Manage',
            onAction: onOpenNetwork,
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: RideSureColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: RideSureColors.border),
            ),
            child: Column(
              children: [
                _ProtectionRow(
                  label: 'Primary Group',
                  value: dash.primaryGroup?.name ?? 'Not joined yet',
                  icon: Icons.people_rounded,
                  color: RideSureColors.mobility,
                ),
                const Divider(height: 18),
                _ProtectionRow(
                  label: 'Backup Rescue Group',
                  value: dash.backupGroup != null
                      ? '${dash.backupGroup!.name} (${dash.backupGroup!.activeSeatsAvailable} backup seats)'
                      : 'Join a corridor backup group',
                  icon: Icons.shield_rounded,
                  color: RideSureColors.emerald,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Interactive Hackathon Demo Trigger Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: RideSureColors.aiVioletSoft,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: RideSureColors.aiViolet.withValues(alpha: 0.25),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.science_rounded,
                      color: RideSureColors.aiViolet,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    const Expanded(
                      child: Text(
                        'Live Zero-Stranding Demo',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: RideSureColors.navy,
                        ),
                      ),
                    ),
                    StatusPill(
                      label: 'DEMO',
                      color: RideSureColors.aiViolet,
                      backgroundColor: Colors.white,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'Cancel "Morning College Express" (3 confirmed passengers) and watch GoSteady generate ranked backup options in real time.',
                  style: TextStyle(
                    fontSize: 12,
                    color: RideSureColors.textSecondary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: RideSureColors.navy,
                        ),
                        onPressed: controller.isBusy
                            ? null
                            : () async {
                                final snap = await controller
                                    .runCancellationDemo();
                                if (context.mounted && snap != null) {
                                  showRideSureToast(
                                    context,
                                    'Recovery triggered for ${snap.request.affectedPassengers} passenger(s)!',
                                    isSuccess: true,
                                  );
                                  onNavigateTab(2);
                                }
                              },
                        icon: const Icon(Icons.bolt_rounded, size: 16),
                        label: const Text('Driver Cancels'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: RideSureColors.emergency,
                          side: BorderSide(
                            color: RideSureColors.emergency.withValues(
                              alpha: 0.4,
                            ),
                          ),
                        ),
                        onPressed: controller.isBusy
                            ? null
                            : () async {
                                final snap = await controller
                                    .runCancellationDemo(
                                      emergencyBreakdown: true,
                                    );
                                if (context.mounted && snap != null) {
                                  showRideSureToast(
                                    context,
                                    'Breakdown emergency logged — penalty waived.',
                                    isSuccess: true,
                                  );
                                  onNavigateTab(2);
                                }
                              },
                        icon: const Icon(Icons.car_crash_rounded, size: 16),
                        label: const Text('Breakdown'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          if (dash.recentNotifications.isNotEmpty) ...[
            const SizedBox(height: 18),
            const SectionHeader(title: 'Recent Alerts'),
            const SizedBox(height: 10),
            ...dash.recentNotifications.take(3).map(
                  (n) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: RideSureColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: RideSureColors.border),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          n.type == NotificationType.emergencyAlert ||
                                  n.type == NotificationType.rideCancelled
                              ? Icons.warning_amber_rounded
                              : Icons.notifications_active_rounded,
                          size: 18,
                          color: n.type == NotificationType.emergencyAlert
                              ? RideSureColors.emergency
                              : n.type == NotificationType.replacementConfirmed
                              ? RideSureColors.emerald
                              : RideSureColors.mobility,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                n.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                  color: RideSureColors.navy,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                n.body,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: RideSureColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
          ],
        ],
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: RideSureColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: RideSureColors.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 20, color: color),
            ),
            const SizedBox(height: 7),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: RideSureColors.navy,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CommuteRideCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String origin;
  final String destination;
  final String corridorCode;
  final String seatsLabel;
  final int delayMinutes;
  final VoidCallback onOpen;

  const _CommuteRideCard({
    required this.title,
    required this.subtitle,
    required this.origin,
    required this.destination,
    required this.corridorCode,
    required this.seatsLabel,
    required this.delayMinutes,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onOpen,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: RideSureColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: RideSureColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: RideSureColors.navy,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          color: RideSureColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                StatusPill(
                  label: delayMinutes > 0 ? '+${delayMinutes}m' : seatsLabel,
                  color: delayMinutes > 0
                      ? RideSureColors.amber
                      : RideSureColors.emerald,
                  backgroundColor: delayMinutes > 0
                      ? RideSureColors.amberSoft
                      : RideSureColors.emeraldSoft,
                ),
              ],
            ),
            const SizedBox(height: 12),
            RouteCorridorVisual(
              origin: origin,
              destination: destination,
              corridorCode: corridorCode,
            ),
          ],
        ),
      ),
    );
  }
}

class _ParticipationStatusCard extends StatelessWidget {
  final RideParticipant participation;
  final VoidCallback onOpenRecovery;

  const _ParticipationStatusCard({
    required this.participation,
    required this.onOpenRecovery,
  });

  @override
  Widget build(BuildContext context) {
    final disrupted = participation.status == ParticipantStatus.disrupted;
    final recovered = participation.status == ParticipantStatus.recovered;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: disrupted
            ? RideSureColors.emergencySoft
            : RideSureColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: disrupted
              ? RideSureColors.emergency.withValues(alpha: 0.35)
              : RideSureColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${participation.pickupLabel} → ${participation.dropLabel}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: RideSureColors.navy,
                  ),
                ),
              ),
              StatusPill(
                label: participation.status.name.toUpperCase(),
                color: disrupted
                    ? RideSureColors.emergency
                    : recovered
                    ? RideSureColors.emerald
                    : RideSureColors.mobility,
                backgroundColor: Colors.white,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            participation.isBackupReplacement
                ? 'Recovered via Zero-Stranding backup replacement.'
                : 'Ride #${participation.rideId} • Detour +${participation.detourKm.toStringAsFixed(1)} km',
            style: const TextStyle(
              fontSize: 12,
              color: RideSureColors.textSecondary,
            ),
          ),
          if (disrupted) ...[
            const SizedBox(height: 10),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: RideSureColors.emergency,
              ),
              onPressed: onOpenRecovery,
              icon: const Icon(Icons.bolt_rounded, size: 16),
              label: const Text('View Backup Options'),
            ),
          ],
        ],
      ),
    );
  }
}

class _ProtectionRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _ProtectionRow({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: RideSureColors.textSecondary,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: RideSureColors.navy,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

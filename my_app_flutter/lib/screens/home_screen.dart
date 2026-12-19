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
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
        children: [
          // Sleek Header: Greeting + Live Corridor Badge
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi, ${profile.fullName.split(' ').first}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                        color: RideSureColors.navy,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Hyderabad • ${profile.organization ?? "Daily Commuter"}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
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
                child: Row(
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Zero-Stranding Recovery Active',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 14.5,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Your ride has been disrupted. GoSteady is finding your alternative commute (${activeRec.request.recoveredPassengers}/${activeRec.request.affectedPassengers} recovered).',
                            style: const TextStyle(
                              color: Color(0xFFFEE2E2),
                              fontSize: 12,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Sleek Horizontal Quick Action Pills
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _ActionChipButton(
                  icon: Icons.search_rounded,
                  label: 'Find Ride',
                  color: RideSureColors.mobility,
                  onTap: () => onNavigateTab(1),
                ),
                const SizedBox(width: 8),
                _ActionChipButton(
                  icon: Icons.bolt_rounded,
                  label: 'Recovery',
                  color: RideSureColors.emergency,
                  onTap: () => onNavigateTab(2),
                ),
                const SizedBox(width: 8),
                _ActionChipButton(
                  icon: Icons.groups_rounded,
                  label: 'Rescue Net',
                  color: RideSureColors.emerald,
                  onTap: onOpenNetwork,
                ),
                const SizedBox(width: 8),
                _ActionChipButton(
                  icon: Icons.mic_rounded,
                  label: 'Voice AI',
                  color: RideSureColors.aiViolet,
                  onTap: onOpenVoice,
                ),
                if (controller.isAdmin) ...[
                  const SizedBox(width: 8),
                  _ActionChipButton(
                    icon: Icons.admin_panel_settings_rounded,
                    label: 'Admin',
                    color: RideSureColors.navy,
                    onTap: onOpenAdmin,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Sleek Unified Hyderabad Corridor Map + Today's Commute Card
          Container(
            decoration: BoxDecoration(
              color: RideSureColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: RideSureColors.border),
              boxShadow: [
                BoxShadow(
                  color: RideSureColors.navy.withValues(alpha: 0.04),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                  child: Row(
                    children: [
                      const Text(
                        'Hyderabad Corridor',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: RideSureColors.navy,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () => onNavigateTab(1),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          'Browse rides →',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: RideSureColors.mobility,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: GoSteadyMap(
                    mapConfig: controller.mapConfig,
                    height: 195,
                    pickup: LatLng(
                      profile.homeLat ?? 17.4483,
                      profile.homeLng ?? 78.3915,
                    ),
                    destination: LatLng(
                      profile.destinationLat ?? 17.4449,
                      profile.destinationLng ?? 78.3498,
                    ),
                    routePoints:
                        controller.activeMapRoute?.polyline ?? const [],
                    nearbyRidePins: controller.activeRides
                        .map((r) => LatLng(r.originLat, r.originLng))
                        .toList(),
                    isDisrupted: hasActiveDisruption,
                    badgeLabel: hasActiveDisruption
                        ? 'DISRUPTED CORRIDOR'
                        : '${controller.activeRides.length} ACTIVE RIDES • HYD',
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: dash.upcomingDriverRides.isNotEmpty
                      ? _CompactRideSummary(
                          title: dash.upcomingDriverRides.first.title,
                          meta:
                              'Driving • ${formatShortDate(dash.upcomingDriverRides.first.departureTime)} • ${dash.upcomingDriverRides.first.availableSeats}/${dash.upcomingDriverRides.first.totalSeats} seats open',
                          onTap: () => onNavigateTab(1),
                        )
                      : dash.upcomingPassengerParticipations.isNotEmpty
                      ? _CompactRideSummary(
                          title:
                              '${dash.upcomingPassengerParticipations.first.pickupLabel} → ${dash.upcomingPassengerParticipations.first.dropLabel}',
                          meta:
                              'Status: ${dash.upcomingPassengerParticipations.first.status.name.toUpperCase()} • ${dash.backupGroup?.name ?? "Protected"}',
                          onTap: () => onNavigateTab(
                            dash.upcomingPassengerParticipations.first.status ==
                                    ParticipantStatus.disrupted
                                ? 2
                                : 1,
                          ),
                        )
                      : _CompactRideSummary(
                          title:
                              '${profile.homeLabel ?? "Madhapur Metro"} → ${profile.destinationLabel ?? "IIIT Hyderabad"}',
                          meta: 'Tap to find compatible Hyderabad rides',
                          onTap: () => onNavigateTab(1),
                        ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Compact TrustScore & Carbon Impact Row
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
              const SizedBox(width: 10),
              Expanded(
                child: MetricCard(
                  label: 'CO2 Avoided',
                  value: '${dash.carbonAvoidedKg.toStringAsFixed(1)} kg',
                  subtitle: 'SDG 11 estimate',
                  icon: Icons.eco_rounded,
                  accent: RideSureColors.cyan,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Commute Protection Card
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: RideSureColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: RideSureColors.border),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Text(
                      'Commute Protection',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: RideSureColors.navy,
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: onOpenNetwork,
                      child: const Text(
                        'Manage',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: RideSureColors.mobility,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _ProtectionRow(
                  label: 'Primary Pod',
                  value: dash.primaryGroup?.name ?? 'Not joined yet',
                  icon: Icons.people_rounded,
                  color: RideSureColors.mobility,
                ),
                const Divider(height: 16),
                _ProtectionRow(
                  label: 'Backup Rescue Network',
                  value: dash.backupGroup != null
                      ? '${dash.backupGroup!.name} (${dash.backupGroup!.activeSeatsAvailable} seats)'
                      : 'Join a corridor backup group',
                  icon: Icons.shield_rounded,
                  color: RideSureColors.emerald,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Interactive Hackathon Zero-Stranding Demo Card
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
                      label: 'HYD DEMO',
                      color: RideSureColors.aiViolet,
                      backgroundColor: Colors.white,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'Disrupt "Morning College Express" (Jubilee Hills → IIIT Hyderabad, 3 passengers) and watch GoSteady rank live alternatives.',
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
                                    'Breakdown logged — penalty waived.',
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
        ],
      ),
    );
  }
}

class _ActionChipButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionChipButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: RideSureColors.surface,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: RideSureColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: RideSureColors.navy,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CompactRideSummary extends StatelessWidget {
  final String title;
  final String meta;
  final VoidCallback onTap;

  const _CompactRideSummary({
    required this.title,
    required this.meta,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: RideSureColors.background,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: RideSureColors.emeraldSoft,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.commute_rounded,
                size: 18,
                color: RideSureColors.emerald,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                      color: RideSureColors.navy,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    meta,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: RideSureColors.textSecondary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: RideSureColors.textSecondary,
            ),
          ],
        ),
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
          child: Icon(icon, size: 17, color: color),
        ),
        const SizedBox(width: 10),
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

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:my_app_client/my_app_client.dart';

import '../client.dart';
import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/gosteady_map.dart';
import '../widgets/gosteady_widgets.dart';
import 'ride_detail_screen.dart';
import 'rides_screen.dart';
import 'voice_screen.dart';

/// Complete 5-tab Driver Experience:
/// Home | My Rides | Performance | Rewards | Profile
class DriverShell extends StatefulWidget {
  final RideSureController controller;
  final VoidCallback? onReplayIntro;

  const DriverShell({
    super.key,
    required this.controller,
    this.onReplayIntro,
  });

  @override
  State<DriverShell> createState() => _DriverShellState();
}

class _DriverShellState extends State<DriverShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final unread = c.dashboard?.unreadNotificationsCount ?? 0;

    final pages = [
      _DriverDashboardTab(
        controller: c,
        onOpenMyRides: () => setState(() => _index = 1),
        onOpenPerformance: () => setState(() => _index = 2),
      ),
      RidesScreen(
        controller: c,
        onJumpToRecovery: () => setState(() => _index = 1),
      ),
      _DriverPerformanceTab(controller: c),
      _DriverRewardsTab(controller: c),
      _DriverProfileTab(controller: c, onReplayIntro: widget.onReplayIntro),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const GoSteadyLogo(height: 32),
            const SizedBox(width: 8),
            StatusPill(
              label: 'DRIVER',
              color: RideSureColors.emerald,
              backgroundColor: RideSureColors.emeraldSoft,
            ),
          ],
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: RideSureColors.border),
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => _openNotifications(context, c),
            icon: Badge(
              isLabelVisible: unread > 0,
              label: Text('$unread'),
              backgroundColor: RideSureColors.emergency,
              child: const Icon(Icons.notifications_rounded),
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.swap_horiz_rounded),
            tooltip: 'Switch Role / Account',
            onSelected: (v) async {
              if (v == 'sign_out') {
                await c.signOut();
              } else {
                await c.demoSignIn(v);
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: 'passenger',
                child: Text('Switch to Commuter (Aarav)'),
              ),
              PopupMenuItem(
                value: 'admin',
                child: Text('Switch to Admin (Rohan)'),
              ),
              PopupMenuDivider(),
              PopupMenuItem(value: 'sign_out', child: Text('Sign out')),
            ],
          ),
        ],
      ),
      body: IndexedStack(index: _index, children: pages),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: RideSureColors.aiViolet,
        foregroundColor: Colors.white,
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => VoiceScreen(controller: c)),
        ),
        icon: const Icon(Icons.mic_rounded),
        label: const Text('Voice AI'),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: RideSureColors.emerald),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.directions_car_outlined),
            selectedIcon: Icon(
              Icons.directions_car_rounded,
              color: RideSureColors.emerald,
            ),
            label: 'My Rides',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics_outlined),
            selectedIcon: Icon(
              Icons.analytics_rounded,
              color: RideSureColors.emerald,
            ),
            label: 'Performance',
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_events_outlined),
            selectedIcon: Icon(
              Icons.emoji_events_rounded,
              color: RideSureColors.emerald,
            ),
            label: 'Rewards',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(
              Icons.person_rounded,
              color: RideSureColors.emerald,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  void _openNotifications(BuildContext context, RideSureController c) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: RideSureColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Text(
                  'Driver Notifications',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () async {
                    await c.markAllNotificationsRead();
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                  child: const Text('Mark all read'),
                ),
              ],
            ),
            if (c.notifications.isEmpty)
              const Padding(
                padding: EdgeInsets.all(20),
                child: Text('No alerts yet.'),
              )
            else
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: c.notifications.length,
                  itemBuilder: (_, i) {
                    final n = c.notifications[i];
                    return ListTile(
                      dense: true,
                      leading: const Icon(
                        Icons.notifications_active_rounded,
                        color: RideSureColors.emerald,
                      ),
                      title: Text(n.title),
                      subtitle: Text(n.body),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DriverDashboardTab extends StatelessWidget {
  final RideSureController controller;
  final VoidCallback onOpenMyRides;
  final VoidCallback onOpenPerformance;

  const _DriverDashboardTab({
    required this.controller,
    required this.onOpenMyRides,
    required this.onOpenPerformance,
  });

  @override
  Widget build(BuildContext context) {
    final profile = controller.profile;
    final perf = controller.driverPerformance;
    if (profile == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final upcoming = controller.myDriverRides
        .where(
          (r) =>
              r.status == RideStatus.scheduled ||
              r.status == RideStatus.confirmed ||
              r.status == RideStatus.inProgress ||
              r.status == RideStatus.delayed,
        )
        .toList();
    final todayRide = upcoming.isNotEmpty ? upcoming.first : null;

    return RefreshIndicator(
      onRefresh: controller.loadAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
        children: [
          GoSteadyHeader(
            title: 'Good day, ${profile.fullName.split(' ').first}',
            subtitle:
                '${profile.organization ?? "Hyderabad"} • ${profile.isVerified ? "Verified Driver" : "Pending Verification"}',
            roleLabel: 'DRIVER',
            roleColor: RideSureColors.emerald,
            isLive: controller.isStreamConnected,
          ),
          const SizedBox(height: 14),

          TrustScoreCard(
            score: profile.trustScore,
            reliabilityPoints: profile.reliabilityPoints,
            badgeTier: profile.tierBadge,
            completedRides: perf?.completedRides ?? profile.completedRidesCount,
            onTap: onOpenPerformance,
          ),
          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: AnalyticsCard(
                  label: 'On-Time %',
                  value: '${(perf?.onTimePct ?? 100).toStringAsFixed(0)}%',
                  icon: Icons.schedule_rounded,
                  accent: RideSureColors.emerald,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AnalyticsCard(
                  label: 'Cancel Rate',
                  value:
                      '${(perf?.cancellationRatePct ?? 0).toStringAsFixed(0)}%',
                  icon: Icons.cancel_outlined,
                  accent: RideSureColors.amber,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Live Driver Route Map
          GoSteadyMap(
            mapConfig: controller.mapConfig,
            height: 195,
            pickup: LatLng(
              todayRide?.originLat ?? profile.homeLat ?? 17.4286,
              todayRide?.originLng ?? profile.homeLng ?? 78.4126,
            ),
            destination: LatLng(
              todayRide?.destinationLat ?? profile.destinationLat ?? 17.4449,
              todayRide?.destinationLng ?? profile.destinationLng ?? 78.3498,
            ),
            routePoints: controller.activeMapRoute?.polyline ?? const [],
            badgeLabel: todayRide != null
                ? 'NEXT: ${todayRide.title}'
                : 'HYDERABAD DRIVER CORRIDOR',
          ),
          const SizedBox(height: 14),

          if (todayRide != null) ...[
            SectionHeader(
              title: "Today's Scheduled Ride",
              actionLabel: 'Manage',
              onAction: onOpenMyRides,
            ),
            const SizedBox(height: 8),
            RideCard(
              ride: todayRide,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => RideDetailScreen(
                    controller: controller,
                    ride: todayRide,
                  ),
                ),
              ),
              trailingAction: FilledButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => RideDetailScreen(
                      controller: controller,
                      ride: todayRide,
                    ),
                  ),
                ),
                child: const Text('View Ride'),
              ),
            ),
          ] else
            EmptyStateCard(
              icon: Icons.add_road_rounded,
              title: 'No active ride scheduled',
              message: 'Publish a Hyderabad commute to pick up passengers.',
              actionLabel: 'Create Ride',
              onAction: onOpenMyRides,
            ),

          const SizedBox(height: 8),
          // Demo Zero-Stranding Driver Cancellation Trigger
          Container(
            padding: const EdgeInsets.all(14),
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
                const Text(
                  'Demo: Test Zero-Stranding Recovery',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                    color: RideSureColors.navy,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Trigger a cancellation or breakdown on Morning College Express to notify all 3 confirmed passengers.',
                  style: TextStyle(
                    fontSize: 12,
                    color: RideSureColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 10),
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
                                    'Recovery active for ${snap.request.affectedPassengers} passenger(s).',
                                    isSuccess: true,
                                  );
                                }
                              },
                        icon: const Icon(Icons.bolt_rounded, size: 16),
                        label: const Text('Cancel Demo'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: RideSureColors.emergency,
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
                                    'Emergency breakdown waived — zero TrustScore penalty.',
                                    isSuccess: true,
                                  );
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

class _DriverPerformanceTab extends StatelessWidget {
  final RideSureController controller;
  const _DriverPerformanceTab({required this.controller});

  @override
  Widget build(BuildContext context) {
    final perf = controller.driverPerformance;
    if (perf == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      onRefresh: controller.loadAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
        children: [
          const SectionHeader(title: 'Punctuality & Ride Analytics'),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.5,
            children: [
              AnalyticsCard(
                label: 'On-Time Arrival',
                value: '${perf.onTimePct.toStringAsFixed(0)}%',
                icon: Icons.check_circle_rounded,
                accent: RideSureColors.emerald,
              ),
              AnalyticsCard(
                label: 'Avg Delay',
                value: '${perf.avgDelayMinutes.toStringAsFixed(1)} min',
                icon: Icons.schedule_rounded,
                accent: RideSureColors.mobility,
              ),
              AnalyticsCard(
                label: 'Seat Utilization',
                value: '${perf.seatUtilizationPct.toStringAsFixed(0)}%',
                icon: Icons.event_seat_rounded,
                accent: RideSureColors.cyan,
              ),
              AnalyticsCard(
                label: 'CO2 Avoided (est.)',
                value: '${perf.estimatedCo2Kg.toStringAsFixed(1)} kg',
                icon: Icons.eco_rounded,
                accent: RideSureColors.emerald,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: RideSureColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: RideSureColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Weekly Completed Trend',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: RideSureColors.navy,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: List.generate(perf.weeklyCompleted.length, (i) {
                    final val = perf.weeklyCompleted[i];
                    final maxVal = perf.weeklyCompleted.reduce(
                      (a, b) => a > b ? a : b,
                    );
                    final h = maxVal == 0 ? 18.0 : (val / maxVal) * 76.0 + 14.0;
                    return Expanded(
                      child: Column(
                        children: [
                          Text(
                            '$val',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            height: h,
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              color: RideSureColors.emerald,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'W${i + 1}',
                            style: const TextStyle(
                              fontSize: 11,
                              color: RideSureColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const SectionHeader(title: 'Improvement Insights'),
          const SizedBox(height: 8),
          ...perf.recommendations.map(
            (tip) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: RideSureColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: RideSureColors.border),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.lightbulb_outline_rounded,
                    color: RideSureColors.amber,
                    size: 18,
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(tip, style: const TextStyle(fontSize: 12.5))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DriverRewardsTab extends StatelessWidget {
  final RideSureController controller;
  const _DriverRewardsTab({required this.controller});

  static const _allBadges = [
    ('first_journey', 'First Journey', 'Complete your first shared commute'),
    ('punctual_pro', 'Punctual Pro', 'Maintain TrustScore 85+'),
    ('reliable_partner', 'Reliable Partner', 'Complete 10+ shared rides'),
    (
      'zero_cancel_hero',
      'Zero Cancellation Hero',
      'TrustScore 90+ with zero no-shows',
    ),
    ('community_champion', 'Community Champion', '20+ shared commutes'),
    ('rescue_hero', 'Rescue Hero', 'Provide backup corridor capacity'),
  ];

  @override
  Widget build(BuildContext context) {
    final rewards = controller.rewardsSummary;
    if (rewards == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final unlockedCodes = rewards.achievements.map((a) => a.badgeCode).toSet();

    return RefreshIndicator(
      onRefresh: controller.loadAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: RideSureColors.navy,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.emoji_events_rounded,
                  color: Color(0xFFFBBF24),
                  size: 38,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${rewards.rewardPoints} Reward Points',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${rewards.tierBadge} • ${rewards.achievements.length}/6 badges unlocked',
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const SectionHeader(title: 'Achievement Badges'),
          const SizedBox(height: 8),
          ..._allBadges.map(
            (b) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: RewardBadge(
                title: b.$2,
                description: b.$3,
                unlocked: unlockedCodes.contains(b.$1),
                points: 100,
              ),
            ),
          ),
          const SizedBox(height: 14),
          const SectionHeader(title: 'Hyderabad Leaderboard'),
          const SizedBox(height: 8),
          ...rewards.leaderboard.take(5).toList().asMap().entries.map(
                (entry) => ListTile(
                  tileColor: RideSureColors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: RideSureColors.border),
                  ),
                  leading: CircleAvatar(
                    backgroundColor: entry.key == 0
                        ? const Color(0xFFFBBF24)
                        : RideSureColors.surfaceMuted,
                    child: Text(
                      '#${entry.key + 1}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                        color: RideSureColors.navy,
                      ),
                    ),
                  ),
                  title: Text(entry.value.fullName),
                  subtitle: Text(entry.value.tierBadge),
                  trailing: Text(
                    '${entry.value.rewardPoints} pts',
                    style: GoogleFonts.jetBrainsMono(
                      fontWeight: FontWeight.w700,
                      color: RideSureColors.emerald,
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class _DriverProfileTab extends StatefulWidget {
  final RideSureController controller;
  final VoidCallback? onReplayIntro;

  const _DriverProfileTab({
    required this.controller,
    this.onReplayIntro,
  });

  @override
  State<_DriverProfileTab> createState() => _DriverProfileTabState();
}

class _DriverProfileTabState extends State<_DriverProfileTab> {
  List<Vehicle> _vehicles = [];

  @override
  void initState() {
    super.initState();
    _loadVehicles();
  }

  Future<void> _loadVehicles() async {
    try {
      final list = await client.ridesureAuth.listMyVehicles();
      if (mounted) setState(() => _vehicles = list);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final p = c.profile;
    if (p == null) return const SizedBox.shrink();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: RideSureColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: RideSureColors.border),
          ),
          child: Row(
            children: [
              ProfileAvatar(
                name: p.fullName,
                radius: 28,
                isVerified: p.isVerified,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.fullName,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: RideSureColors.navy,
                      ),
                    ),
                    Text(
                      '${p.email} • ${p.phone ?? "No phone"}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: RideSureColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    ReliabilityBadge(tier: p.tierBadge),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        const SectionHeader(title: 'Registered Vehicles'),
        const SizedBox(height: 8),
        if (_vehicles.isEmpty)
          const EmptyStateCard(
            icon: Icons.directions_car_outlined,
            title: 'No vehicle registered',
            message: 'Register your vehicle to share rides on Hyderabad corridors.',
          )
        else
          ..._vehicles.map(
            (v) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: RideSureColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: RideSureColors.border),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.directions_car_rounded,
                    color: RideSureColors.emerald,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${v.make} ${v.model} (${v.color})',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        Text(
                          '${v.plateNumber} • ${v.seatCapacity} seats • ${v.fuelType.toUpperCase()}',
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

        const SizedBox(height: 16),
        const SectionHeader(title: 'Regular Commute'),
        const SizedBox(height: 8),
        RouteCard(
          origin: p.homeLabel ?? 'Jubilee Hills Checkpost',
          destination: p.destinationLabel ?? 'IIIT Hyderabad',
          corridorCode: 'HYD-JUB-IIIT',
          scheduleLabel:
              '${p.operatingDays} • Depart ${p.preferredDepartureTime ?? "08:15"} • Max detour ${p.maxDetourKm} km',
        ),
        const SizedBox(height: 16),

        const SectionHeader(title: 'Cancellation & Trust History'),
        const SizedBox(height: 8),
        CancellationTimeline(events: c.trustSummary?.scoreHistory ?? const []),

        const SizedBox(height: 16),
        const SectionHeader(title: 'Settings & Privacy'),
        const SizedBox(height: 8),
        SwitchListTile(
          value: p.notificationsEnabled,
          onChanged: (v) => c.updateAccountSettings(
            notificationsEnabled: v,
            locationSharingConsent: p.locationSharingConsent,
          ),
          title: const Text('Push & Stream Notifications'),
        ),
        SwitchListTile(
          value: p.locationSharingConsent,
          onChanged: (v) => c.updateAccountSettings(
            notificationsEnabled: p.notificationsEnabled,
            locationSharingConsent: v,
          ),
          title: const Text('Share Live Location During Active Rides'),
        ),
        ListTile(
          leading: const Icon(Icons.play_circle_outline_rounded),
          title: const Text('Replay GoSteady Intro Video'),
          onTap: widget.onReplayIntro,
        ),
        ListTile(
          leading: const Icon(Icons.logout_rounded, color: RideSureColors.emergency),
          title: const Text('Sign Out'),
          onTap: c.signOut,
        ),
      ],
    );
  }
}

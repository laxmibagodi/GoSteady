// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';

import '../client.dart';
import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/driver_layout.dart';
import '../widgets/gosteady_widgets.dart';
import 'driver_dashboard_page.dart';
import 'rides_screen.dart';
import 'trust_screen.dart';

/// Driver Portal Shell using the persistent [DriverSidebar] & [DriverLayout].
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
  DriverNavItem _selected = DriverNavItem.dashboard;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;

    return AnimatedBuilder(
      animation: c,
      builder: (context, _) {
        final Widget content = switch (_selected) {
          DriverNavItem.dashboard => DriverDashboardPage(
            controller: c,
            onNavigate: (item) => setState(() => _selected = item),
          ),
          DriverNavItem.myRides => RidesScreen(
            controller: c,
            onJumpToRecovery: () =>
                setState(() => _selected = DriverNavItem.dashboard),
          ),
          DriverNavItem.trustReliability => TrustScreen(controller: c),
          DriverNavItem.rewardsBadges => _DriverRewardsTab(controller: c),
          DriverNavItem.profileSettings => _DriverProfileTab(
            controller: c,
            onReplayIntro: widget.onReplayIntro,
          ),
          DriverNavItem.notifications => _DriverNotificationsView(controller: c),
          _ => _DriverPhasePlaceholder(
            item: _selected,
            onBackToDashboard: () =>
                setState(() => _selected = DriverNavItem.dashboard),
          ),
        };

        return DriverLayout(
          controller: c,
          selected: _selected,
          onSelect: (item) => setState(() => _selected = item),
          onOpenNotifications: () =>
              setState(() => _selected = DriverNavItem.notifications),
          child: content,
        );
      },
    );
  }
}

class _DriverNotificationsView extends StatelessWidget {
  final RideSureController controller;
  const _DriverNotificationsView({required this.controller});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            const Expanded(child: SectionHeader(title: 'Notifications')),
            if (c.notifications.any((n) => !n.isRead))
              TextButton(
                onPressed: c.markAllNotificationsRead,
                child: const Text('Mark all read'),
              ),
          ],
        ),
        const SizedBox(height: 10),
        if (c.notifications.isEmpty)
          const EmptyStateCard(
            icon: Icons.notifications_none_rounded,
            title: 'No notifications yet',
            message: 'Seat requests, arrival alerts and badge updates appear here.',
          )
        else
          ...c.notifications.map(
            (n) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: RideSureColors.border),
              ),
              child: ListTile(
                leading: Icon(
                  n.isRead
                      ? Icons.notifications_none_rounded
                      : Icons.notifications_active_rounded,
                  color: n.isRead
                      ? RideSureColors.textSecondary
                      : RideSureColors.emerald,
                ),
                title: Text(n.title),
                subtitle: Text(n.body),
              ),
            ),
          ),
      ],
    );
  }
}

class _DriverPhasePlaceholder extends StatelessWidget {
  final DriverNavItem item;
  final VoidCallback onBackToDashboard;

  const _DriverPhasePlaceholder({
    required this.item,
    required this.onBackToDashboard,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: EmptyStateCard(
            icon: item.icon,
            title: '${item.label} — Coming Next',
            message:
                'This Driver Portal page will be implemented in the next phase using the same persistent DriverSidebar & DriverLayout.',
            actionLabel: 'Back to Dashboard',
            onAction: onBackToDashboard,
          ),
        ),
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

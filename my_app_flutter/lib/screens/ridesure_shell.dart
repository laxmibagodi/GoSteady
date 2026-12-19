// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';
import 'admin_screen.dart';
import 'home_screen.dart';
import 'rescue_network_screen.dart';
import 'ride_history_screen.dart';
import 'rides_screen.dart';
import 'trust_screen.dart';
import 'voice_screen.dart';
import 'zero_stranding_screen.dart';

/// Main authenticated navigation shell with GoSteady logo branding, live
/// notifications drawer, Ride History, Replay Intro, role switcher, and Voice FAB.
class RideSureShell extends StatefulWidget {
  final RideSureController controller;
  final VoidCallback? onReplayIntro;

  const RideSureShell({
    super.key,
    required this.controller,
    this.onReplayIntro,
  });

  @override
  State<RideSureShell> createState() => _RideSureShellState();
}

class _RideSureShellState extends State<RideSureShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final unread = c.dashboard?.unreadNotificationsCount ?? 0;

    final pages = [
      HomeScreen(
        controller: c,
        onNavigateTab: (i) => setState(() => _index = i),
        onOpenVoice: () => _push(VoiceScreen(controller: c)),
        onOpenNetwork: () => _push(RescueNetworkScreen(controller: c)),
        onOpenAdmin: () => _push(AdminScreen(controller: c)),
      ),
      RidesScreen(
        controller: c,
        onJumpToRecovery: () => setState(() => _index = 2),
      ),
      ZeroStrandingScreen(controller: c),
      TrustScreen(controller: c),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const GoSteadyLogo(height: 34),
            const SizedBox(width: 8),
            if (c.profile != null)
              StatusPill(
                label: c.profile!.role.name.toUpperCase(),
                color: c.isAdmin
                    ? RideSureColors.aiViolet
                    : RideSureColors.emerald,
                backgroundColor: c.isAdmin
                    ? RideSureColors.aiVioletSoft
                    : RideSureColors.emeraldSoft,
              ),
          ],
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: RideSureColors.border),
        ),
        actions: [
          IconButton(
            tooltip: 'Rescue Network',
            onPressed: () => _push(RescueNetworkScreen(controller: c)),
            icon: const Icon(Icons.groups_rounded),
          ),
          if (c.isAdmin)
            IconButton(
              tooltip: 'Admin & SDG 11',
              onPressed: () => _push(AdminScreen(controller: c)),
              icon: const Icon(Icons.admin_panel_settings_rounded),
            ),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => _openNotificationsSheet(context, c),
            icon: Badge(
              isLabelVisible: unread > 0,
              label: Text('$unread'),
              backgroundColor: RideSureColors.emergency,
              child: const Icon(Icons.notifications_rounded),
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.account_circle_rounded),
            onSelected: (value) async {
              if (value == 'sign_out') {
                await c.signOut();
              } else if (value == 'history') {
                _push(RideHistoryScreen(controller: c));
              } else if (value == 'replay_intro') {
                widget.onReplayIntro?.call();
              } else {
                await c.demoSignIn(value);
                if (context.mounted) {
                  showRideSureToast(
                    context,
                    'Switched to demo $value view.',
                    isSuccess: true,
                  );
                }
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: 'history',
                child: Text('Ride History'),
              ),
              PopupMenuItem(
                value: 'replay_intro',
                child: Text('Replay Intro Video'),
              ),
              PopupMenuDivider(),
              PopupMenuItem(
                value: 'passenger',
                child: Text('Switch: Passenger (Aarav)'),
              ),
              PopupMenuItem(
                value: 'driver',
                child: Text('Switch: Driver (Priya)'),
              ),
              PopupMenuItem(
                value: 'admin',
                child: Text('Switch: Admin (Rohan)'),
              ),
              PopupMenuDivider(),
              PopupMenuItem(
                value: 'sign_out',
                child: Text('Sign out'),
              ),
            ],
          ),
        ],
      ),
      body: IndexedStack(index: _index, children: pages),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: RideSureColors.aiViolet,
        foregroundColor: Colors.white,
        onPressed: () => _push(VoiceScreen(controller: c)),
        icon: const Icon(Icons.mic_rounded),
        label: const Text('Voice AI'),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        backgroundColor: RideSureColors.surface,
        indicatorColor: RideSureColors.mobilitySoft,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: RideSureColors.navy),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.directions_car_outlined),
            selectedIcon: Icon(
              Icons.directions_car_rounded,
              color: RideSureColors.navy,
            ),
            label: 'Rides',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: c.pendingRecommendations.isNotEmpty,
              label: Text('${c.pendingRecommendations.length}'),
              backgroundColor: RideSureColors.emergency,
              child: const Icon(Icons.bolt_outlined),
            ),
            selectedIcon: const Icon(
              Icons.bolt_rounded,
              color: RideSureColors.navy,
            ),
            label: 'Recovery',
          ),
          const NavigationDestination(
            icon: Icon(Icons.verified_user_outlined),
            selectedIcon: Icon(
              Icons.verified_user_rounded,
              color: RideSureColors.navy,
            ),
            label: 'Trust',
          ),
        ],
      ),
    );
  }

  void _push(Widget page) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }

  void _openNotificationsSheet(BuildContext context, RideSureController c) {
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
                  'Notifications',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: RideSureColors.navy,
                  ),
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
            const SizedBox(height: 8),
            if (c.notifications.isEmpty)
              const Padding(
                padding: EdgeInsets.all(20),
                child: Text('No notifications yet.'),
              )
            else
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: c.notifications.length,
                  itemBuilder: (_, i) {
                    final n = c.notifications[i];
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(vertical: 2),
                      leading: Icon(
                        n.type == NotificationType.emergencyAlert
                            ? Icons.sos_rounded
                            : n.type == NotificationType.rideCancelled
                            ? Icons.warning_amber_rounded
                            : Icons.notifications_rounded,
                        color: n.isRead
                            ? RideSureColors.textSecondary
                            : RideSureColors.mobility,
                      ),
                      title: Text(
                        n.title,
                        style: TextStyle(
                          fontWeight: n.isRead
                              ? FontWeight.w500
                              : FontWeight.w700,
                          fontSize: 13.5,
                        ),
                      ),
                      subtitle: Text(
                        n.body,
                        style: const TextStyle(fontSize: 12),
                      ),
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

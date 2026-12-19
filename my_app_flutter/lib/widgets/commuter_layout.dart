// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/gosteady_widgets.dart';

enum CommuterNavItem {
  dashboard('Dashboard', Icons.dashboard_rounded),
  findRide('Find a Ride', Icons.map_rounded),
  smartMatching('Smart Ride Matching', Icons.auto_awesome_rounded),
  myBookings('My Bookings', Icons.confirmation_number_rounded),
  liveTracking('Live Ride Tracking', Icons.my_location_rounded),
  zeroStranding('Zero-Stranding Recovery', Icons.bolt_rounded),
  backupNetwork('Backup Ride Network', Icons.groups_rounded),
  etaAlerts('ETA & Delay Alerts', Icons.schedule_rounded),
  notifications('Notifications', Icons.notifications_rounded),
  trustReliability('TrustScore & Reliability', Icons.verified_user_rounded),
  rewardsBadges('Rewards & Badges', Icons.emoji_events_rounded),
  rideHistory('Ride History', Icons.history_rounded),
  emergencySos('Emergency / SOS', Icons.sos_rounded),
  disputesSupport('Disputes & Support', Icons.gavel_rounded),
  profileSettings('My Profile & Settings', Icons.settings_rounded);

  final String label;
  final IconData icon;
  const CommuterNavItem(this.label, this.icon);
}

/// Persistent dark-navy Commuter Portal sidebar shared across all 15 commuter pages.
class CommuterSidebar extends StatelessWidget {
  final CommuterNavItem selected;
  final ValueChanged<CommuterNavItem> onSelect;
  final UserProfile? profile;
  final int unreadNotifications;
  final int pendingRecoveries;
  final bool collapsed;
  final VoidCallback? onToggleCollapse;
  final VoidCallback onVoiceAssistant;
  final VoidCallback onHelpSupport;
  final VoidCallback onLogout;

  const CommuterSidebar({
    super.key,
    required this.selected,
    required this.onSelect,
    required this.profile,
    required this.unreadNotifications,
    required this.pendingRecoveries,
    this.collapsed = false,
    this.onToggleCollapse,
    required this.onVoiceAssistant,
    required this.onHelpSupport,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final name = profile?.fullName ?? 'GoSteady Commuter';
    final badge = profile?.tierBadge ?? 'Reliable Commuter';
    final trust = (profile?.trustScore ?? 85).toStringAsFixed(0);
    final rewards = profile?.rewardPoints ?? 0;

    return Container(
      width: collapsed ? 80 : 276,
      decoration: const BoxDecoration(
        color: Color(0xFF060D1E),
        border: Border(right: BorderSide(color: Color(0xFF162447))),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Top Branding
            Padding(
              padding: EdgeInsets.fromLTRB(
                collapsed ? 12 : 16,
                14,
                collapsed ? 12 : 12,
                12,
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const GoSteadyLogo(height: 28),
                  ),
                  if (!collapsed) ...[
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'GoSteady',
                            style: GoogleFonts.plusJakartaSans(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                          ),
                          const Text(
                            'Hyderabad Commuter',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 10.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (onToggleCollapse != null)
                      IconButton(
                        tooltip: 'Collapse sidebar',
                        onPressed: onToggleCollapse,
                        icon: const Icon(
                          Icons.chevron_left_rounded,
                          color: Color(0xFF94A3B8),
                        ),
                      ),
                  ],
                ],
              ),
            ),

            if (collapsed && onToggleCollapse != null)
              IconButton(
                tooltip: 'Expand sidebar',
                onPressed: onToggleCollapse,
                icon: const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFF94A3B8),
                ),
              ),

            // Commuter Profile Section
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: collapsed ? 10 : 14,
                vertical: 6,
              ),
              child: Container(
                padding: EdgeInsets.all(collapsed ? 8 : 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0C1832),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFF38BDF8).withValues(alpha: 0.25),
                  ),
                ),
                child: collapsed
                    ? ProfileAvatar(
                        name: name,
                        radius: 18,
                        isVerified: profile?.isVerified ?? false,
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              ProfileAvatar(
                                name: name,
                                radius: 20,
                                isVerified: profile?.isVerified ?? false,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      name,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13.5,
                                      ),
                                    ),
                                    Text(
                                      badge,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Color(0xFF38BDF8),
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              StatusPill(
                                label: 'Trust $trust',
                                color: const Color(0xFF22D3EE),
                                backgroundColor: const Color(0xFF08203E),
                              ),
                              const Spacer(),
                              StatusPill(
                                label: '$rewards pts',
                                color: const Color(0xFFFBBF24),
                                backgroundColor: const Color(0xFF1F1B0E),
                              ),
                            ],
                          ),
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 6),

            // 15 Commuter Navigation Items
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(
                  horizontal: collapsed ? 8 : 10,
                  vertical: 4,
                ),
                itemCount: CommuterNavItem.values.length,
                itemBuilder: (context, index) {
                  final item = CommuterNavItem.values[index];
                  final isSelected = item == selected;
                  final badgeCount = item == CommuterNavItem.notifications
                      ? unreadNotifications
                      : item == CommuterNavItem.zeroStranding
                      ? pendingRecoveries
                      : 0;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Material(
                      color: isSelected
                          ? const Color(0xFF0284C7).withValues(alpha: 0.22)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(11),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(11),
                        onTap: () => onSelect(item),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: collapsed ? 0 : 12,
                            vertical: 9.5,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(11),
                            border: isSelected
                                ? Border.all(
                                    color: const Color(
                                      0xFF38BDF8,
                                    ).withValues(alpha: 0.4),
                                  )
                                : null,
                          ),
                          child: collapsed
                              ? Tooltip(
                                  message: item.label,
                                  child: Center(
                                    child: Badge(
                                      isLabelVisible: badgeCount > 0,
                                      label: Text('$badgeCount'),
                                      child: Icon(
                                        item.icon,
                                        size: 20,
                                        color: isSelected
                                            ? const Color(0xFF38BDF8)
                                            : const Color(0xFF94A3B8),
                                      ),
                                    ),
                                  ),
                                )
                              : Row(
                                  children: [
                                    Icon(
                                      item.icon,
                                      size: 19,
                                      color: isSelected
                                          ? const Color(0xFF38BDF8)
                                          : const Color(0xFF94A3B8),
                                    ),
                                    const SizedBox(width: 11),
                                    Expanded(
                                      child: Text(
                                        item.label,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: isSelected
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                          color: isSelected
                                              ? Colors.white
                                              : const Color(0xFFCBD5E1),
                                        ),
                                      ),
                                    ),
                                    if (badgeCount > 0)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: RideSureColors.emergency,
                                          borderRadius: BorderRadius.circular(
                                            99,
                                          ),
                                        ),
                                        child: Text(
                                          '$badgeCount',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Bottom section: Voice AI, Help & Logout
            const Divider(height: 1, color: Color(0xFF162447)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: collapsed ? 8 : 10,
                vertical: 8,
              ),
              child: Column(
                children: [
                  ListTile(
                    dense: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    leading: const Icon(
                      Icons.mic_rounded,
                      color: Color(0xFFA78BFA),
                      size: 19,
                    ),
                    title: collapsed
                        ? null
                        : const Text(
                            'Voice Assistant',
                            style: TextStyle(
                              color: Color(0xFFDDD6FE),
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                    onTap: onVoiceAssistant,
                  ),
                  ListTile(
                    dense: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    leading: const Icon(
                      Icons.help_outline_rounded,
                      color: Color(0xFF94A3B8),
                      size: 19,
                    ),
                    title: collapsed
                        ? null
                        : const Text(
                            'Help & Support',
                            style: TextStyle(
                              color: Color(0xFFCBD5E1),
                              fontSize: 12.5,
                            ),
                          ),
                    onTap: onHelpSupport,
                  ),
                  ListTile(
                    dense: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    leading: const Icon(
                      Icons.logout_rounded,
                      color: Color(0xFFF87171),
                      size: 19,
                    ),
                    title: collapsed
                        ? null
                        : const Text(
                            'Logout',
                            style: TextStyle(
                              color: Color(0xFFF87171),
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                    onTap: onLogout,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable Commuter Portal layout wrapping every commuter page with [CommuterSidebar].
class CommuterLayout extends StatefulWidget {
  final RideSureController controller;
  final CommuterNavItem selected;
  final ValueChanged<CommuterNavItem> onSelect;
  final Widget child;
  final VoidCallback onVoiceAssistant;

  const CommuterLayout({
    super.key,
    required this.controller,
    required this.selected,
    required this.onSelect,
    required this.child,
    required this.onVoiceAssistant,
  });

  @override
  State<CommuterLayout> createState() => _CommuterLayoutState();
}

class _CommuterLayoutState extends State<CommuterLayout> {
  bool _collapsed = false;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final isDesktop = MediaQuery.of(context).size.width >= 960;
    final unread = c.dashboard?.unreadNotificationsCount ?? 0;
    final pendingRecs = c.pendingRecommendations.length;

    void showHelp() {
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('GoSteady Commuter Support'),
          content: const Text(
            'If your confirmed ride is cancelled, Zero-Stranding Recovery automatically finds your Top 3 reliability-ranked alternatives. '
            'Use Emergency / SOS for urgent breakdowns or Disputes & Support for appeals.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    }

    final sidebar = CommuterSidebar(
      selected: widget.selected,
      onSelect: (item) {
        widget.onSelect(item);
        if (!isDesktop && _scaffoldKey.currentState?.isDrawerOpen == true) {
          Navigator.of(context).pop();
        }
      },
      profile: c.profile,
      unreadNotifications: unread,
      pendingRecoveries: pendingRecs,
      collapsed: isDesktop ? _collapsed : false,
      onToggleCollapse: isDesktop
          ? () => setState(() => _collapsed = !_collapsed)
          : null,
      onVoiceAssistant: widget.onVoiceAssistant,
      onHelpSupport: showHelp,
      onLogout: c.signOut,
    );

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFF6F9FC),
      drawer: isDesktop ? null : Drawer(width: 284, child: sidebar),
      appBar: isDesktop
          ? null
          : AppBar(
              backgroundColor: Colors.white,
              foregroundColor: RideSureColors.navy,
              elevation: 0,
              title: Text(
                widget.selected.label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: RideSureColors.navy,
                ),
              ),
              actions: [
                IconButton(
                  tooltip: 'Voice Assistant',
                  onPressed: widget.onVoiceAssistant,
                  icon: const Icon(
                    Icons.mic_rounded,
                    color: RideSureColors.aiViolet,
                  ),
                ),
                IconButton(
                  tooltip: 'Notifications',
                  onPressed: () => widget.onSelect(CommuterNavItem.notifications),
                  icon: Badge(
                    isLabelVisible: unread > 0,
                    label: Text('$unread'),
                    backgroundColor: RideSureColors.emergency,
                    child: const Icon(Icons.notifications_none_rounded),
                  ),
                ),
              ],
            ),
      body: isDesktop
          ? Row(
              children: [
                sidebar,
                Expanded(child: widget.child),
              ],
            )
          : widget.child,
    );
  }
}

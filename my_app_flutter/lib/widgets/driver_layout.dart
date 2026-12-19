// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/gosteady_widgets.dart';

enum DriverNavItem {
  dashboard('Dashboard', Icons.dashboard_rounded),
  publishRide('Publish a Ride', Icons.add_road_rounded),
  myRides('My Rides', Icons.directions_car_rounded),
  passengerRequests('Passenger Requests', Icons.person_add_alt_1_rounded),
  confirmedPassengers('Confirmed Passengers', Icons.groups_rounded),
  liveTracking('Live Tracking', Icons.my_location_rounded),
  etaDelays('ETA & Delays', Icons.schedule_rounded),
  emergencySos('Emergency / SOS', Icons.sos_rounded),
  trustReliability('TrustScore & Reliability', Icons.verified_user_rounded),
  rewardsBadges('Rewards & Badges', Icons.emoji_events_rounded),
  notifications('Notifications', Icons.notifications_rounded),
  rideHistory('Ride History', Icons.history_rounded),
  profileSettings('Profile & Settings', Icons.settings_rounded);

  final String label;
  final IconData icon;
  const DriverNavItem(this.label, this.icon);
}

/// Persistent dark-navy Driver Portal sidebar shared across all driver pages.
class DriverSidebar extends StatelessWidget {
  final DriverNavItem selected;
  final ValueChanged<DriverNavItem> onSelect;
  final UserProfile? profile;
  final int unreadNotifications;
  final bool collapsed;
  final VoidCallback? onToggleCollapse;
  final VoidCallback onHelpSupport;
  final VoidCallback onLogout;

  const DriverSidebar({
    super.key,
    required this.selected,
    required this.onSelect,
    required this.profile,
    required this.unreadNotifications,
    this.collapsed = false,
    this.onToggleCollapse,
    required this.onHelpSupport,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final isOnline = profile?.isDriverOnline ?? true;
    final name = profile?.fullName ?? 'GoSteady Driver';
    final badge = profile?.tierBadge ?? 'New Partner';
    final trust = (profile?.trustScore ?? 80).toStringAsFixed(0);

    return Container(
      width: collapsed ? 80 : 272,
      decoration: const BoxDecoration(
        color: Color(0xFF060D1E),
        border: Border(
          right: BorderSide(color: Color(0xFF162447)),
        ),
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
                            'Reliable shared commuting',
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

            // Driver Profile Section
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
                    color: const Color(0xFF22D3EE).withValues(alpha: 0.2),
                  ),
                ),
                child: collapsed
                    ? Column(
                        children: [
                          ProfileAvatar(
                            name: name,
                            radius: 18,
                            isVerified: profile?.isVerified ?? false,
                          ),
                          const SizedBox(height: 6),
                          Icon(
                            Icons.circle,
                            size: 9,
                            color: isOnline
                                ? const Color(0xFF10B981)
                                : const Color(0xFF64748B),
                          ),
                        ],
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
                                        color: Color(0xFF22D3EE),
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
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.circle,
                                    size: 8,
                                    color: isOnline
                                        ? const Color(0xFF10B981)
                                        : const Color(0xFF64748B),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    isOnline ? 'Online' : 'Offline',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: isOnline
                                          ? const Color(0xFF10B981)
                                          : const Color(0xFF94A3B8),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 6),

            // 13 Navigation Items
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(
                  horizontal: collapsed ? 8 : 10,
                  vertical: 4,
                ),
                itemCount: DriverNavItem.values.length,
                itemBuilder: (context, index) {
                  final item = DriverNavItem.values[index];
                  final isSelected = item == selected;
                  final showBadge =
                      item == DriverNavItem.notifications &&
                      unreadNotifications > 0;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Material(
                      color: isSelected
                          ? const Color(0xFF10B981).withValues(alpha: 0.16)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(11),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(11),
                        onTap: () => onSelect(item),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: collapsed ? 0 : 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(11),
                            border: isSelected
                                ? Border.all(
                                    color: const Color(
                                      0xFF22D3EE,
                                    ).withValues(alpha: 0.35),
                                  )
                                : null,
                          ),
                          child: collapsed
                              ? Tooltip(
                                  message: item.label,
                                  child: Center(
                                    child: Badge(
                                      isLabelVisible: showBadge,
                                      label: Text('$unreadNotifications'),
                                      child: Icon(
                                        item.icon,
                                        size: 20,
                                        color: isSelected
                                            ? const Color(0xFF22D3EE)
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
                                          ? const Color(0xFF22D3EE)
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
                                    if (showBadge)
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
                                          '$unreadNotifications',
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

            // Bottom section: Help & Support + Logout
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

/// Reusable Driver Portal layout wrapping every driver page with [DriverSidebar].
class DriverLayout extends StatefulWidget {
  final RideSureController controller;
  final DriverNavItem selected;
  final ValueChanged<DriverNavItem> onSelect;
  final Widget child;
  final VoidCallback? onOpenNotifications;

  const DriverLayout({
    super.key,
    required this.controller,
    required this.selected,
    required this.onSelect,
    required this.child,
    this.onOpenNotifications,
  });

  @override
  State<DriverLayout> createState() => _DriverLayoutState();
}

class _DriverLayoutState extends State<DriverLayout> {
  bool _collapsed = false;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final isDesktop = MediaQuery.of(context).size.width >= 960;
    final unread = c.dashboard?.unreadNotificationsCount ?? 0;

    void showHelp() {
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('GoSteady Driver Support'),
          content: const Text(
            'For urgent breakdown or safety support, use Emergency / SOS in the sidebar. '
            'TrustScore changes and penalty ledger entries can be disputed anytime.',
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

    final sidebar = DriverSidebar(
      selected: widget.selected,
      onSelect: (item) {
        widget.onSelect(item);
        if (!isDesktop && _scaffoldKey.currentState?.isDrawerOpen == true) {
          Navigator.of(context).pop();
        }
      },
      profile: c.profile,
      unreadNotifications: unread,
      collapsed: isDesktop ? _collapsed : false,
      onToggleCollapse: isDesktop
          ? () => setState(() => _collapsed = !_collapsed)
          : null,
      onHelpSupport: showHelp,
      onLogout: c.signOut,
    );

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFF6F9FC),
      drawer: isDesktop ? null : Drawer(width: 280, child: sidebar),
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
                  tooltip: 'Notifications',
                  onPressed:
                      widget.onOpenNotifications ??
                      () => widget.onSelect(DriverNavItem.notifications),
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

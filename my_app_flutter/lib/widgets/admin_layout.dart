// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/gosteady_themes.dart';
import '../widgets/common_widgets.dart';
import '../widgets/gosteady_widgets.dart';

enum AdminNavItem {
  commandCenter('Command Center', Icons.dashboard_rounded),
  userManagement('User Management', Icons.people_alt_rounded),
  driverManagement('Driver Management', Icons.directions_car_rounded),
  commuterManagement('Commuter Management', Icons.commute_rounded),
  rideOperations('Ride Operations', Icons.route_rounded),
  bookingManagement('Booking Management', Icons.confirmation_number_rounded),
  liveMobilityMap('Live Mobility Map', Icons.map_rounded),
  disruptionMonitoring('Disruption Monitoring', Icons.warning_amber_rounded),
  zeroStranding('Zero-Stranding Recovery', Icons.bolt_rounded),
  rescueNetwork('Rescue Network', Icons.groups_rounded),
  predictiveIntelligence('Predictive Intelligence', Icons.psychology_alt_rounded),
  trustMonitoring('TrustScore Monitoring', Icons.verified_user_rounded),
  penaltiesRewards('Penalties & Rewards', Icons.emoji_events_rounded),
  emergencySos('Emergency / SOS Center', Icons.sos_rounded),
  disputeResolution('Dispute Resolution', Icons.gavel_rounded),
  notifications('Notifications', Icons.notifications_rounded),
  analyticsReports('Analytics & Reports', Icons.bar_chart_rounded),
  sdgImpact('SDG 11 Impact', Icons.eco_rounded),
  systemIntegrations('System Integrations', Icons.hub_rounded),
  auditLogs('Audit Logs', Icons.receipt_long_rounded),
  adminSettings('Admin Settings', Icons.tune_rounded);

  final String label;
  final IconData icon;
  const AdminNavItem(this.label, this.icon);
}

/// Persistent Dark Navy Admin Command Center Sidebar across all 21 admin pages.
class AdminSidebar extends StatelessWidget {
  final AdminNavItem selected;
  final ValueChanged<AdminNavItem> onSelect;
  final UserProfile? profile;
  final bool isStreamConnected;
  final bool collapsed;
  final VoidCallback? onToggleCollapse;
  final VoidCallback onLogout;

  const AdminSidebar({
    super.key,
    required this.selected,
    required this.onSelect,
    required this.profile,
    required this.isStreamConnected,
    this.collapsed = false,
    this.onToggleCollapse,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final name = profile?.fullName ?? 'GoSteady Admin';

    return Container(
      width: collapsed ? 80 : 276,
      decoration: const BoxDecoration(
        color: GoSteadyThemes.adminSurface,
        border: Border(right: BorderSide(color: GoSteadyThemes.adminBorder)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Branding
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
                            'GoSteady Admin',
                            style: GoogleFonts.plusJakartaSans(
                              color: GoSteadyThemes.adminTextPrimary,
                              fontWeight: FontWeight.w800,
                              fontSize: 15.5,
                            ),
                          ),
                          const Text(
                            'Mobility Command Center',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: GoSteadyThemes.adminTextSecondary,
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
                          color: GoSteadyThemes.adminTextSecondary,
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
                  color: GoSteadyThemes.adminTextSecondary,
                ),
              ),

            // Admin Identity & System Status
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: collapsed ? 10 : 14,
                vertical: 6,
              ),
              child: Container(
                padding: EdgeInsets.all(collapsed ? 8 : 12),
                decoration: BoxDecoration(
                  color: GoSteadyThemes.adminBg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: GoSteadyThemes.adminCyan.withValues(alpha: 0.25),
                  ),
                ),
                child: collapsed
                    ? ProfileAvatar(name: name, radius: 18, isVerified: true)
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              ProfileAvatar(
                                name: name,
                                radius: 18,
                                isVerified: true,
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
                                        color: GoSteadyThemes.adminTextPrimary,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const Text(
                                      'RBAC: ADMIN',
                                      style: TextStyle(
                                        color: GoSteadyThemes.adminCyan,
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          StatusPill(
                            label: isStreamConnected
                                ? 'SYSTEM ONLINE • LIVE'
                                : 'SYSTEM ONLINE • SYNCED',
                            color: GoSteadyThemes.adminGreen,
                            backgroundColor: GoSteadyThemes.adminGreen
                                .withValues(alpha: 0.14),
                            icon: Icons.circle,
                          ),
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 6),

            // 21 Admin Navigation Items
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(
                  horizontal: collapsed ? 8 : 10,
                  vertical: 4,
                ),
                itemCount: AdminNavItem.values.length,
                itemBuilder: (context, index) {
                  final item = AdminNavItem.values[index];
                  final isSelected = item == selected;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Material(
                      color: isSelected
                          ? GoSteadyThemes.adminCyan.withValues(alpha: 0.16)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () => onSelect(item),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: collapsed ? 0 : 12,
                            vertical: 9,
                          ),
                          child: collapsed
                              ? Tooltip(
                                  message: item.label,
                                  child: Icon(
                                    item.icon,
                                    size: 19,
                                    color: isSelected
                                        ? GoSteadyThemes.adminCyan
                                        : GoSteadyThemes.adminTextSecondary,
                                  ),
                                )
                              : Row(
                                  children: [
                                    Icon(
                                      item.icon,
                                      size: 18,
                                      color: isSelected
                                          ? GoSteadyThemes.adminCyan
                                          : GoSteadyThemes.adminTextSecondary,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        item.label,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: isSelected
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                          color: isSelected
                                              ? GoSteadyThemes.adminTextPrimary
                                              : GoSteadyThemes.adminTextSecondary,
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

            const Divider(height: 1, color: GoSteadyThemes.adminBorder),
            ListTile(
              dense: true,
              leading: const Icon(
                Icons.logout_rounded,
                color: GoSteadyThemes.adminRed,
                size: 19,
              ),
              title: collapsed
                  ? null
                  : const Text(
                      'Logout',
                      style: TextStyle(
                        color: GoSteadyThemes.adminRed,
                        fontWeight: FontWeight.w600,
                        fontSize: 12.5,
                      ),
                    ),
              onTap: onLogout,
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable Admin Command Center layout wrapping all 21 admin pages.
class AdminLayout extends StatefulWidget {
  final RideSureController controller;
  final AdminNavItem selected;
  final ValueChanged<AdminNavItem> onSelect;
  final Widget child;

  const AdminLayout({
    super.key,
    required this.controller,
    required this.selected,
    required this.onSelect,
    required this.child,
  });

  @override
  State<AdminLayout> createState() => _AdminLayoutState();
}

class _AdminLayoutState extends State<AdminLayout> {
  bool _collapsed = false;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final isDesktop = MediaQuery.of(context).size.width >= 960;

    final sidebar = AdminSidebar(
      selected: widget.selected,
      onSelect: (item) {
        widget.onSelect(item);
        if (!isDesktop && _scaffoldKey.currentState?.isDrawerOpen == true) {
          Navigator.of(context).pop();
        }
      },
      profile: c.profile,
      isStreamConnected: c.isStreamConnected,
      collapsed: isDesktop ? _collapsed : false,
      onToggleCollapse: isDesktop
          ? () => setState(() => _collapsed = !_collapsed)
          : null,
      onLogout: c.signOut,
    );

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: GoSteadyThemes.adminBg,
      drawer: isDesktop ? null : Drawer(width: 284, child: sidebar),
      appBar: isDesktop
          ? null
          : AppBar(
              backgroundColor: GoSteadyThemes.adminSurface,
              foregroundColor: GoSteadyThemes.adminTextPrimary,
              title: Text(
                widget.selected.label,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                  color: GoSteadyThemes.adminTextPrimary,
                ),
              ),
              actions: [
                IconButton(
                  tooltip: 'Refresh DB',
                  onPressed: c.loadAll,
                  icon: const Icon(Icons.refresh_rounded),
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

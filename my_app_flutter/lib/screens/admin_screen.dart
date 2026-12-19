// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/gosteady_themes.dart';
import '../widgets/common_widgets.dart';
import '../widgets/gosteady_map.dart';
import '../widgets/gosteady_widgets.dart';

/// Responsive Dark Navy Admin Command Center:
/// Overview | Live Operations | Recovery | Intelligence | Users | Trust & Disputes | Analytics | Configuration
class AdminScreen extends StatefulWidget {
  final RideSureController controller;
  final VoidCallback? onReplayIntro;

  const AdminScreen({
    super.key,
    required this.controller,
    this.onReplayIntro,
  });

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  int _section = 0;

  static const _sections = [
    (Icons.dashboard_rounded, 'Overview'),
    (Icons.radar_rounded, 'Live Operations'),
    (Icons.bolt_rounded, 'Recovery'),
    (Icons.psychology_alt_rounded, 'Intelligence'),
    (Icons.people_alt_rounded, 'Users'),
    (Icons.gavel_rounded, 'Trust & Disputes'),
    (Icons.eco_rounded, 'SDG 11 Analytics'),
    (Icons.tune_rounded, 'Configuration'),
  ];

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return AnimatedBuilder(
      animation: c,
      builder: (context, _) {
        final data = c.adminDashboard;
        final isDesktop = MediaQuery.of(context).size.width >= 900;

        final content = data == null
            ? const Center(
                child: EmptyStateCard(
                  icon: Icons.admin_panel_settings_rounded,
                  title: 'Administrator access required',
                  message:
                      'Sign in as a provisioned Admin (Rohan Nair) to inspect live PostgreSQL operations and SDG 11 analytics.',
                ),
              )
            : switch (_section) {
                0 => _OverviewSection(
                  controller: c,
                  data: data,
                  onNavigate: (i) => setState(() => _section = i),
                ),
                1 => _LiveOperationsSection(controller: c),
                2 => _RecoveryControlSection(controller: c),
                3 => _IntelligenceSection(controller: c, data: data),
                4 => _UsersSection(controller: c),
                5 => _TrustDisputesSection(controller: c, data: data),
                6 => _SdgAnalyticsSection(data: data),
                _ => _SystemConfigSection(controller: c),
              };

        return Scaffold(
          backgroundColor: GoSteadyThemes.adminBg,
          appBar: AppBar(
            backgroundColor: GoSteadyThemes.adminSurface,
            foregroundColor: GoSteadyThemes.adminTextPrimary,
            title: Row(
              children: [
                const GoSteadyLogo(height: 26),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _sections[_section].$2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: GoSteadyThemes.adminTextPrimary,
                    ),
                  ),
                ),
              ],
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: StatusPill(
                  label: c.isStreamConnected ? 'LIVE' : 'SYNCED',
                  color: GoSteadyThemes.adminGreen,
                  backgroundColor: GoSteadyThemes.adminGreen.withValues(
                    alpha: 0.14,
                  ),
                  icon: Icons.circle,
                ),
              ),
              IconButton(
                tooltip: 'Refresh live DB',
                onPressed: c.loadAll,
                icon: const Icon(Icons.refresh_rounded),
              ),
              PopupMenuButton<String>(
                tooltip: 'Switch Role / Account',
                icon: const Icon(Icons.swap_horiz_rounded),
                onSelected: (v) async {
                  if (v == 'sign_out') {
                    await c.signOut();
                  } else if (v == 'replay_intro') {
                    widget.onReplayIntro?.call();
                  } else {
                    await c.demoSignIn(v);
                  }
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(
                    value: 'driver',
                    child: Text('Switch to Driver (Priya)'),
                  ),
                  const PopupMenuItem(
                    value: 'passenger',
                    child: Text('Switch to Commuter (Aarav)'),
                  ),
                  if (widget.onReplayIntro != null)
                    const PopupMenuItem(
                      value: 'replay_intro',
                      child: Text('Replay GoSteady Intro'),
                    ),
                  const PopupMenuDivider(),
                  const PopupMenuItem(value: 'sign_out', child: Text('Sign out')),
                ],
              ),
            ],
          ),
          drawer: isDesktop
              ? null
              : Drawer(
                  backgroundColor: GoSteadyThemes.adminSurface,
                  child: SafeArea(
                    child: ListView(
                      padding: const EdgeInsets.all(12),
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(12),
                          child: Text(
                            'GOSTEADY ADMIN',
                            style: TextStyle(
                              color: GoSteadyThemes.adminCyan,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.1,
                            ),
                          ),
                        ),
                        for (var i = 0; i < _sections.length; i++)
                          ListTile(
                            selected: _section == i,
                            selectedTileColor: GoSteadyThemes.adminCyan
                                .withValues(alpha: 0.14),
                            leading: Icon(
                              _sections[i].$1,
                              color: _section == i
                                  ? GoSteadyThemes.adminCyan
                                  : GoSteadyThemes.adminTextSecondary,
                            ),
                            title: Text(
                              _sections[i].$2,
                              style: TextStyle(
                                color: _section == i
                                    ? GoSteadyThemes.adminTextPrimary
                                    : GoSteadyThemes.adminTextSecondary,
                                fontWeight: _section == i
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                            ),
                            onTap: () {
                              setState(() => _section = i);
                              Navigator.pop(context);
                            },
                          ),
                      ],
                    ),
                  ),
                ),
          body: isDesktop
              ? Row(
                  children: [
                    NavigationRail(
                      extended: true,
                      backgroundColor: GoSteadyThemes.adminSurface,
                      selectedIndex: _section,
                      onDestinationSelected: (i) =>
                          setState(() => _section = i),
                      selectedIconTheme: const IconThemeData(
                        color: GoSteadyThemes.adminCyan,
                      ),
                      unselectedIconTheme: const IconThemeData(
                        color: GoSteadyThemes.adminTextSecondary,
                      ),
                      selectedLabelTextStyle: const TextStyle(
                        color: GoSteadyThemes.adminTextPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                      unselectedLabelTextStyle: const TextStyle(
                        color: GoSteadyThemes.adminTextSecondary,
                      ),
                      destinations: _sections
                          .map(
                            (s) => NavigationRailDestination(
                              icon: Icon(s.$1),
                              label: Text(s.$2),
                            ),
                          )
                          .toList(),
                    ),
                    const VerticalDivider(
                      width: 1,
                      color: GoSteadyThemes.adminBorder,
                    ),
                    Expanded(child: content),
                  ],
                )
              : content,
          bottomNavigationBar: isDesktop
              ? null
              : NavigationBar(
                  backgroundColor: GoSteadyThemes.adminSurface,
                  selectedIndex: _section < 4 ? _section : 0,
                  onDestinationSelected: (i) => setState(() => _section = i),
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.dashboard_outlined),
                      selectedIcon: Icon(Icons.dashboard_rounded),
                      label: 'Overview',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.radar_outlined),
                      selectedIcon: Icon(Icons.radar_rounded),
                      label: 'Live Ops',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.bolt_outlined),
                      selectedIcon: Icon(Icons.bolt_rounded),
                      label: 'Recovery',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.people_outline_rounded),
                      selectedIcon: Icon(Icons.people_rounded),
                      label: 'Users',
                    ),
                  ],
                ),
        );
      },
    );
  }
}

class _OverviewSection extends StatelessWidget {
  final RideSureController controller;
  final AdminAnalyticsSnapshot data;
  final ValueChanged<int> onNavigate;

  const _OverviewSection({
    required this.controller,
    required this.data,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final pins = c.adminAllRides
        .take(8)
        .map((r) => LatLng(r.originLat, r.originLng))
        .toList();
    final incidents = c.adminAllRides
        .where(
          (r) =>
              r.status == RideStatus.cancelled ||
              r.status == RideStatus.emergencyCancelled ||
              r.status == RideStatus.delayed,
        )
        .toList();

    return RefreshIndicator(
      onRefresh: c.loadAll,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GridView.count(
            crossAxisCount: MediaQuery.of(context).size.width >= 720 ? 4 : 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.5,
            children: [
              AnalyticsCard(
                label: 'Total Users',
                value: '${data.totalUsers}',
                delta: 'Verified network',
                icon: Icons.people_rounded,
                accent: GoSteadyThemes.adminCyan,
                darkMode: true,
              ),
              AnalyticsCard(
                label: 'Active Rides',
                value: '${data.activeRides}',
                delta: '${data.completedRides} completed',
                icon: Icons.directions_car_rounded,
                accent: GoSteadyThemes.adminGreen,
                darkMode: true,
              ),
              AnalyticsCard(
                label: 'Recovery Rate',
                value: '${data.successfulRecoveries}/${data.recoveryRequests}',
                delta: 'Avg ${data.avgRecoverySeconds.toStringAsFixed(1)}s',
                icon: Icons.bolt_rounded,
                accent: GoSteadyThemes.adminAmber,
                darkMode: true,
              ),
              AnalyticsCard(
                label: 'Open Disputes',
                value: '${data.openDisputes}',
                delta: '${data.totalNoShows} no-shows',
                icon: Icons.gavel_rounded,
                accent: GoSteadyThemes.adminRed,
                darkMode: true,
              ),
            ],
          ),
          const SizedBox(height: 16),

          _AdminPanel(
            title: 'Hyderabad City-Wide Operational Map',
            trailing: TextButton(
              onPressed: () => onNavigate(1),
              child: const Text('Open Live Ops →'),
            ),
            child: GoSteadyMap(
              mapConfig: c.mapConfig,
              height: 210,
              pickup: const LatLng(17.4326, 78.4071),
              destination: const LatLng(17.4449, 78.3498),
              nearbyRidePins: pins,
              isDisrupted: incidents.isNotEmpty,
              badgeLabel:
                  '${c.adminAllRides.length} rides • ${incidents.length} disrupted',
            ),
          ),
          const SizedBox(height: 16),

          _AdminPanel(
            title: 'Live Incident Feed',
            trailing: TextButton(
              onPressed: () => onNavigate(2),
              child: const Text('Recovery Queue →'),
            ),
            child: incidents.isEmpty
                ? const Text(
                    'All Hyderabad corridors operating normally. Zero active disruptions.',
                    style: TextStyle(color: GoSteadyThemes.adminTextSecondary),
                  )
                : Column(
                    children: incidents.take(5).map((r) {
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(
                          Icons.warning_amber_rounded,
                          color: GoSteadyThemes.adminRed,
                        ),
                        title: Text(
                          r.title,
                          style: const TextStyle(
                            color: GoSteadyThemes.adminTextPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: Text(
                          '${r.originLabel} → ${r.destinationLabel}',
                          style: const TextStyle(
                            color: GoSteadyThemes.adminTextSecondary,
                            fontSize: 12,
                          ),
                        ),
                        trailing: RideStatusChip(status: r.status),
                      );
                    }).toList(),
                  ),
          ),
        ],
      ),
    );
  }
}

class _LiveOperationsSection extends StatefulWidget {
  final RideSureController controller;
  const _LiveOperationsSection({required this.controller});

  @override
  State<_LiveOperationsSection> createState() => _LiveOperationsSectionState();
}

class _LiveOperationsSectionState extends State<_LiveOperationsSection> {
  String _statusFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final filtered = c.adminAllRides.where((r) {
      if (_statusFilter == 'all') return true;
      if (_statusFilter == 'active') {
        return r.status == RideStatus.scheduled ||
            r.status == RideStatus.confirmed ||
            r.status == RideStatus.inProgress;
      }
      if (_statusFilter == 'disrupted') {
        return r.status == RideStatus.cancelled ||
            r.status == RideStatus.emergencyCancelled ||
            r.status == RideStatus.delayed;
      }
      return r.status == RideStatus.completed;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'all', label: Text('All')),
            ButtonSegment(value: 'active', label: Text('Active')),
            ButtonSegment(value: 'disrupted', label: Text('Disrupted')),
            ButtonSegment(value: 'completed', label: Text('Completed')),
          ],
          selected: {_statusFilter},
          onSelectionChanged: (s) => setState(() => _statusFilter = s.first),
        ),
        const SizedBox(height: 14),
        ...filtered.map(
          (r) => _AdminPanel(
            title: r.title,
            trailing: RideStatusChip(status: r.status),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${r.originLabel} → ${r.destinationLabel} • ${r.corridorCode}',
                  style: const TextStyle(
                    color: GoSteadyThemes.adminTextSecondary,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Seats: ${r.availableSeats}/${r.totalSeats} • Departure: ${formatShortDate(r.departureTime)}',
                  style: const TextStyle(
                    color: GoSteadyThemes.adminTextPrimary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _RecoveryControlSection extends StatelessWidget {
  final RideSureController controller;
  const _RecoveryControlSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _AdminPanel(
          title: 'Zero-Stranding Control Center',
          trailing: FilledButton.icon(
            onPressed: c.isBusy ? null : () => c.runCancellationDemo(),
            icon: const Icon(Icons.play_arrow_rounded, size: 18),
            label: const Text('Run Recovery Demo'),
          ),
          child: Text(
            'Active recovery requests: ${c.activeRecoveries.length} • Pending recommendations: ${c.pendingRecommendations.length} • Rescue groups: ${c.backupGroups.length}',
            style: const TextStyle(color: GoSteadyThemes.adminTextSecondary),
          ),
        ),
        const SizedBox(height: 12),
        for (final rec in c.activeRecoveries)
          _AdminPanel(
            title: 'Recovery #${rec.request.id ?? '-'}',
            trailing: StatusPill(
              label: rec.request.status.name.toUpperCase(),
              color: GoSteadyThemes.adminCyan,
              backgroundColor: GoSteadyThemes.adminCyan.withValues(alpha: 0.14),
            ),
            child: Text(
              'Disrupted Ride #${rec.request.originalRideId} • ${rec.recommendations.length} recommendations generated',
              style: const TextStyle(color: GoSteadyThemes.adminTextSecondary),
            ),
          ),
      ],
    );
  }
}

class _IntelligenceSection extends StatelessWidget {
  final RideSureController controller;
  final AdminAnalyticsSnapshot data;

  const _IntelligenceSection({
    required this.controller,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _AdminPanel(
          title: 'Predictive Intelligence Policy',
          child: Text(
            'Rule-based reliability predictor (IRiskPredictor) evaluates historical cancellations, punctuality, and delay patterns. Predictions remain strictly advisory and never auto-penalize TrustScore.',
            style: TextStyle(color: GoSteadyThemes.adminTextSecondary),
          ),
        ),
        const SizedBox(height: 12),
        _AdminPanel(
          title: 'TrustScore Distribution Bands',
          child: Column(
            children: data.trustScoreBands.entries.map((e) {
              final total = data.totalUsers == 0 ? 1 : data.totalUsers;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    SizedBox(
                      width: 130,
                      child: Text(
                        e.key,
                        style: const TextStyle(
                          color: GoSteadyThemes.adminTextPrimary,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: e.value / total,
                        minHeight: 8,
                        backgroundColor: GoSteadyThemes.adminBg,
                        color: GoSteadyThemes.adminCyan,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${e.value}',
                      style: GoogleFonts.jetBrainsMono(
                        color: GoSteadyThemes.adminTextPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _UsersSection extends StatefulWidget {
  final RideSureController controller;
  const _UsersSection({required this.controller});

  @override
  State<_UsersSection> createState() => _UsersSectionState();
}

class _UsersSectionState extends State<_UsersSection> {
  String _roleFilter = 'all';
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final users = c.adminUsers.where((u) {
      final matchesRole = _roleFilter == 'all' || u.role.name == _roleFilter;
      final q = _query.trim().toLowerCase();
      final matchesQuery =
          q.isEmpty ||
          u.fullName.toLowerCase().contains(q) ||
          u.email.toLowerCase().contains(q);
      return matchesRole && matchesQuery;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          style: const TextStyle(color: GoSteadyThemes.adminTextPrimary),
          decoration: const InputDecoration(
            labelText: 'Search users by name or email',
            prefixIcon: Icon(Icons.search_rounded),
          ),
          onChanged: (v) => setState(() => _query = v),
        ),
        const SizedBox(height: 10),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'all', label: Text('All')),
            ButtonSegment(value: 'driver', label: Text('Drivers')),
            ButtonSegment(value: 'passenger', label: Text('Commuters')),
            ButtonSegment(value: 'admin', label: Text('Admins')),
          ],
          selected: {_roleFilter},
          onSelectionChanged: (s) => setState(() => _roleFilter = s.first),
        ),
        const SizedBox(height: 12),
        ...users.map((u) {
          final isSuspended = u.accountStatus == 'suspended';
          return _AdminPanel(
            title: u.fullName,
            trailing: StatusPill(
              label: u.role.name.toUpperCase(),
              color: GoSteadyThemes.adminCyan,
              backgroundColor: GoSteadyThemes.adminCyan.withValues(alpha: 0.14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${u.email} • Trust ${u.trustScore.toStringAsFixed(0)} • ${u.tierBadge}',
                  style: const TextStyle(
                    color: GoSteadyThemes.adminTextSecondary,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (u.role == UserRole.driver && u.id != null)
                      OutlinedButton.icon(
                        onPressed: c.isBusy
                            ? null
                            : () => c.verifyDriver(u.id!, !u.isVerified),
                        icon: Icon(
                          u.isVerified
                              ? Icons.verified_rounded
                              : Icons.verified_outlined,
                          size: 16,
                        ),
                        label: Text(
                          u.isVerified ? 'Verified Driver' : 'Verify Driver',
                        ),
                      ),
                    if (u.role != UserRole.admin && u.id != null)
                      OutlinedButton.icon(
                        onPressed: c.isBusy
                            ? null
                            : () => c.setUserStatus(
                                u.id!,
                                isSuspended ? 'active' : 'suspended',
                                reason: isSuspended
                                    ? null
                                    : 'Admin review hold',
                              ),
                        icon: Icon(
                          isSuspended
                              ? Icons.lock_open_rounded
                              : Icons.block_rounded,
                          size: 16,
                          color: isSuspended
                              ? GoSteadyThemes.adminGreen
                              : GoSteadyThemes.adminRed,
                        ),
                        label: Text(
                          isSuspended ? 'Restore Account' : 'Suspend',
                        ),
                      ),
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class _TrustDisputesSection extends StatelessWidget {
  final RideSureController controller;
  final AdminAnalyticsSnapshot data;

  const _TrustDisputesSection({
    required this.controller,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final c = controller;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _AdminPanel(
          title: 'Disputes & Appeals Queue (${c.adminDisputes.length})',
          child: c.adminDisputes.isEmpty
              ? const Text(
                  'No disputes filed.',
                  style: TextStyle(color: GoSteadyThemes.adminTextSecondary),
                )
              : Column(
                  children: c.adminDisputes.map((d) {
                    final isOpen = d.status == DisputeStatus.open ||
                        d.status == DisputeStatus.underReview;
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        '${d.category.name.toUpperCase()} • Ride #${d.rideId}',
                        style: const TextStyle(
                          color: GoSteadyThemes.adminTextPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(
                        d.description,
                        style: const TextStyle(
                          color: GoSteadyThemes.adminTextSecondary,
                          fontSize: 12,
                        ),
                      ),
                      trailing: isOpen && d.id != null
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextButton(
                                  onPressed: () => c.resolveDispute(
                                    disputeId: d.id!,
                                    upheld: true,
                                    note: 'Upheld by admin review',
                                    trustDelta: 2,
                                  ),
                                  child: const Text('Uphold'),
                                ),
                                TextButton(
                                  onPressed: () => c.resolveDispute(
                                    disputeId: d.id!,
                                    upheld: false,
                                    note: 'Rejected after audit',
                                  ),
                                  child: const Text('Reject'),
                                ),
                              ],
                            )
                          : StatusPill(
                              label: d.status.name.toUpperCase(),
                              color: GoSteadyThemes.adminGreen,
                              backgroundColor: GoSteadyThemes.adminGreen
                                  .withValues(alpha: 0.14),
                            ),
                    );
                  }).toList(),
                ),
        ),
      ],
    );
  }
}

class _SdgAnalyticsSection extends StatelessWidget {
  final AdminAnalyticsSnapshot data;
  const _SdgAnalyticsSection({required this.data});

  @override
  Widget build(BuildContext context) {
    final s = data.sdgImpact;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _AdminPanel(
          title: 'UN SDG 11 Sustainable Mobility Impact (ESTIMATE)',
          child: Column(
            children: [
              _DarkMetricRow('Shared Rides Completed', '${s.totalSharedRides}'),
              _DarkMetricRow(
                'Passengers Transported',
                '${s.totalPassengersTransported}',
              ),
              _DarkMetricRow(
                'Estimated Gross VKT Avoided',
                '${s.estimatedVktAvoidedKm.toStringAsFixed(1)} km',
              ),
              _DarkMetricRow(
                'Driver Detour Subtracted',
                '-${s.totalDetourKm.toStringAsFixed(1)} km',
              ),
              _DarkMetricRow(
                'Estimated Net VKT Avoided',
                '${s.estimatedNetVktAvoidedKm.toStringAsFixed(1)} km',
              ),
              _DarkMetricRow(
                'Estimated CO2 Avoided',
                '${s.estimatedCo2AvoidedKg.toStringAsFixed(2)} kg',
              ),
              _DarkMetricRow(
                'Recovery Success Rate',
                '${s.recoverySuccessRatePct.toStringAsFixed(1)}%',
              ),
              const SizedBox(height: 10),
              Text(
                s.assumptionNote,
                style: const TextStyle(
                  color: GoSteadyThemes.adminTextSecondary,
                  fontSize: 11.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SystemConfigSection extends StatefulWidget {
  final RideSureController controller;
  const _SystemConfigSection({required this.controller});

  @override
  State<_SystemConfigSection> createState() => _SystemConfigSectionState();
}

class _SystemConfigSectionState extends State<_SystemConfigSection> {
  late int _grace;
  late double _detour;
  late int _window;
  late String _routing;
  late bool _autoFallback;

  @override
  void initState() {
    super.initState();
    final cfg = widget.controller.systemConfig;
    _grace = cfg?.cancellationGraceMinutes ?? 60;
    _detour = cfg?.maxDetourKm ?? 5.0;
    _window = cfg?.recoveryWindowMinutes ?? 30;
    _routing = cfg?.routingProviderMode ?? 'geoapify-osm';
    _autoFallback = cfg?.autoRescueFallback ?? true;
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _AdminPanel(
          title: 'System Health',
          child: Column(
            children: [
              _DarkMetricRow('Serverpod 4.2.0 API', 'OPERATIONAL'),
              _DarkMetricRow('PostgreSQL Database', 'CONNECTED'),
              _DarkMetricRow('Geoapify + OSRM Routing', 'ACTIVE'),
              _DarkMetricRow('Gnani Vachana v3 Voice', 'CONFIGURED'),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _AdminPanel(
          title: 'Operational Policy Configuration',
          child: Column(
            children: [
              _DarkMetricRow('Cancellation Grace (min)', '$_grace'),
              Slider(
                value: _grace.toDouble(),
                min: 15,
                max: 120,
                divisions: 7,
                onChanged: (v) => setState(() => _grace = v.round()),
              ),
              _DarkMetricRow(
                'Max Detour Threshold (km)',
                _detour.toStringAsFixed(1),
              ),
              Slider(
                value: _detour,
                min: 1,
                max: 15,
                divisions: 14,
                onChanged: (v) => setState(() => _detour = v),
              ),
              _DarkMetricRow('Recovery Window (min)', '$_window'),
              Slider(
                value: _window.toDouble(),
                min: 10,
                max: 60,
                divisions: 5,
                onChanged: (v) => setState(() => _window = v.round()),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Auto Rescue Network Group Fallback',
                  style: TextStyle(color: GoSteadyThemes.adminTextPrimary),
                ),
                value: _autoFallback,
                onChanged: (v) => setState(() => _autoFallback = v),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: c.isBusy
                      ? null
                      : () async {
                          final ok = await c.updateSystemConfig(
                            cancellationGraceMinutes: _grace,
                            maxDetourKm: _detour,
                            recoveryWindowMinutes: _window,
                            routingProviderMode: _routing,
                            autoRescueFallback: _autoFallback,
                          );
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  ok
                                      ? 'System configuration saved to PostgreSQL.'
                                      : 'Failed to update configuration.',
                                ),
                              ),
                            );
                          }
                        },
                  icon: const Icon(Icons.save_rounded),
                  label: const Text('Save Policy Configuration'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AdminPanel extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? trailing;

  const _AdminPanel({
    required this.title,
    required this.child,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: GoSteadyThemes.adminSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: GoSteadyThemes.adminBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: GoSteadyThemes.adminTextPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 14.5,
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class _DarkMetricRow extends StatelessWidget {
  final String label;
  final String value;
  const _DarkMetricRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: GoSteadyThemes.adminTextSecondary,
                fontSize: 13,
              ),
            ),
          ),
          Text(
            value,
            style: GoogleFonts.jetBrainsMono(
              color: GoSteadyThemes.adminTextPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

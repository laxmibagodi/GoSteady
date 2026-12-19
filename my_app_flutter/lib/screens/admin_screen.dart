// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/gosteady_themes.dart';
import '../widgets/admin_layout.dart';
import '../widgets/common_widgets.dart';
import '../widgets/gosteady_map.dart';
import '../widgets/gosteady_widgets.dart';

/// Complete 21-Page Dark Navy Admin Command Center using persistent
/// [AdminSidebar] & [AdminLayout].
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
  AdminNavItem _selected = AdminNavItem.commandCenter;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return AnimatedBuilder(
      animation: c,
      builder: (context, _) {
        final data = c.adminDashboard;
        final Widget content = data == null
            ? const Center(
                child: EmptyStateCard(
                  icon: Icons.admin_panel_settings_rounded,
                  title: 'Administrator access required',
                  message:
                      'Sign in as a provisioned Admin to inspect live PostgreSQL operations and SDG 11 analytics.',
                ),
              )
            : switch (_selected) {
                AdminNavItem.commandCenter => _OverviewSection(
                  controller: c,
                  data: data,
                  onNavigate: (item) => setState(() => _selected = item),
                ),
                AdminNavItem.userManagement => _UsersSection(
                  controller: c,
                  initialRole: 'all',
                ),
                AdminNavItem.driverManagement => _UsersSection(
                  controller: c,
                  initialRole: 'driver',
                ),
                AdminNavItem.commuterManagement => _UsersSection(
                  controller: c,
                  initialRole: 'passenger',
                ),
                AdminNavItem.rideOperations => _LiveOperationsSection(
                  controller: c,
                ),
                AdminNavItem.bookingManagement => _BookingsSection(
                  controller: c,
                ),
                AdminNavItem.liveMobilityMap => _MobilityMapSection(
                  controller: c,
                ),
                AdminNavItem.disruptionMonitoring => _LiveOperationsSection(
                  controller: c,
                  initialFilter: 'disrupted',
                ),
                AdminNavItem.zeroStranding => _RecoveryControlSection(
                  controller: c,
                ),
                AdminNavItem.rescueNetwork => _RescueNetworkAdminSection(
                  controller: c,
                ),
                AdminNavItem.predictiveIntelligence => _IntelligenceSection(
                  controller: c,
                  data: data,
                ),
                AdminNavItem.trustMonitoring => _IntelligenceSection(
                  controller: c,
                  data: data,
                ),
                AdminNavItem.penaltiesRewards => _RewardsAdminSection(
                  controller: c,
                ),
                AdminNavItem.emergencySos => _EmergencyAdminSection(
                  controller: c,
                ),
                AdminNavItem.disputeResolution => _TrustDisputesSection(
                  controller: c,
                  data: data,
                ),
                AdminNavItem.notifications => _NotificationsAdminSection(
                  controller: c,
                ),
                AdminNavItem.analyticsReports => _SdgAnalyticsSection(
                  data: data,
                ),
                AdminNavItem.sdgImpact => _SdgAnalyticsSection(data: data),
                AdminNavItem.systemIntegrations => _IntegrationsSection(
                  controller: c,
                ),
                AdminNavItem.auditLogs => _AuditLogsSection(controller: c),
                AdminNavItem.adminSettings => _SystemConfigSection(
                  controller: c,
                ),
              };

        return AdminLayout(
          controller: c,
          selected: _selected,
          onSelect: (item) => setState(() => _selected = item),
          child: content,
        );
      },
    );
  }
}

class _OverviewSection extends StatelessWidget {
  final RideSureController controller;
  final AdminAnalyticsSnapshot data;
  final ValueChanged<AdminNavItem> onNavigate;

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
        padding: const EdgeInsets.all(18),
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
              onPressed: () => onNavigate(AdminNavItem.liveMobilityMap),
              child: const Text('Full Map →'),
            ),
            child: GoSteadyMap(
              mapConfig: c.mapConfig,
              height: 220,
              pickup: const LatLng(17.4326, 78.4071),
              destination: const LatLng(17.4449, 78.3498),
              nearbyRidePins: pins,
              isDisrupted: incidents.isNotEmpty,
              badgeLabel:
                  '${c.adminAllRides.length} rides • ${incidents.length} disrupted',
            ),
          ),
          const SizedBox(height: 12),
          _AdminPanel(
            title: 'Live Incident Feed',
            trailing: TextButton(
              onPressed: () => onNavigate(AdminNavItem.zeroStranding),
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

class _MobilityMapSection extends StatefulWidget {
  final RideSureController controller;
  const _MobilityMapSection({required this.controller});

  @override
  State<_MobilityMapSection> createState() => _MobilityMapSectionState();
}

class _MobilityMapSectionState extends State<_MobilityMapSection> {
  String _layer = 'all';

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final filtered = c.adminAllRides.where((r) {
      if (_layer == 'active') {
        return r.status == RideStatus.scheduled ||
            r.status == RideStatus.confirmed ||
            r.status == RideStatus.inProgress;
      }
      if (_layer == 'disrupted') {
        return r.status == RideStatus.cancelled ||
            r.status == RideStatus.emergencyCancelled ||
            r.status == RideStatus.delayed;
      }
      return true;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'all', label: Text('All Corridors')),
            ButtonSegment(value: 'active', label: Text('Active Rides')),
            ButtonSegment(value: 'disrupted', label: Text('Disruptions')),
          ],
          selected: {_layer},
          onSelectionChanged: (s) => setState(() => _layer = s.first),
        ),
        const SizedBox(height: 12),
        GoSteadyMap(
          mapConfig: c.mapConfig,
          height: 360,
          pickup: const LatLng(17.4326, 78.4071),
          destination: const LatLng(17.4449, 78.3498),
          nearbyRidePins: filtered
              .map((r) => LatLng(r.originLat, r.originLng))
              .toList(),
          isDisrupted: _layer == 'disrupted',
          badgeLabel: 'Hyderabad Operations • ${filtered.length} rides shown',
        ),
      ],
    );
  }
}

class _LiveOperationsSection extends StatefulWidget {
  final RideSureController controller;
  final String initialFilter;
  const _LiveOperationsSection({
    required this.controller,
    this.initialFilter = 'all',
  });

  @override
  State<_LiveOperationsSection> createState() => _LiveOperationsSectionState();
}

class _LiveOperationsSectionState extends State<_LiveOperationsSection> {
  late String _statusFilter;

  @override
  void initState() {
    super.initState();
    _statusFilter = widget.initialFilter;
  }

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
      padding: const EdgeInsets.all(18),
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

class _BookingsSection extends StatelessWidget {
  final RideSureController controller;
  const _BookingsSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final rides = controller.adminAllRides;
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        _AdminPanel(
          title: 'Seat Capacity & Bookings Overview (${rides.length} rides)',
          child: Column(
            children: rides
                .map(
                  (r) => _DarkMetricRow(
                    '${r.title} (${r.status.name})',
                    '${r.totalSeats - r.availableSeats}/${r.totalSeats} booked',
                  ),
                )
                .toList(),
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
      padding: const EdgeInsets.all(18),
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

class _RescueNetworkAdminSection extends StatelessWidget {
  final RideSureController controller;
  const _RescueNetworkAdminSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final groups = controller.backupGroups;
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        for (final g in groups)
          _AdminPanel(
            title: g.name,
            trailing: StatusPill(
              label: g.corridorCode,
              color: GoSteadyThemes.adminGreen,
              backgroundColor: GoSteadyThemes.adminGreen.withValues(alpha: 0.14),
            ),
            child: Text(
              '${g.originLabel} → ${g.destinationLabel} • ${g.departureWindow} • Capacity ${g.maxMembers}',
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
    final ml = controller.adminMlOverview;
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        _AdminPanel(
          title: 'ML No-Show Service Monitoring (FastAPI + scikit-learn)',
          child: ml.isEmpty
              ? const Text(
                  'Refresh to query FastAPI ML service health & model metrics.',
                  style: TextStyle(color: GoSteadyThemes.adminTextSecondary),
                )
              : Column(
                  children: [
                    _DarkMetricRow(
                      'Service Status',
                      ml['mlServiceStatus'] ?? 'Unknown',
                    ),
                    _DarkMetricRow('Model Name', ml['modelName'] ?? '-'),
                    _DarkMetricRow('Model Version', ml['modelVersion'] ?? '-'),
                    _DarkMetricRow('Measured Accuracy', ml['accuracy'] ?? '-'),
                    _DarkMetricRow('Measured ROC-AUC', ml['rocAuc'] ?? '-'),
                    _DarkMetricRow(
                      'Persisted Predictions',
                      ml['totalPredictions'] ?? '0',
                    ),
                    _DarkMetricRow(
                      'Risk Distribution',
                      ml['riskDistribution'] ?? '-',
                    ),
                    _DarkMetricRow(
                      'Verified Ride Outcomes',
                      ml['verifiedOutcomes'] ?? '0',
                    ),
                  ],
                ),
        ),
        const _AdminPanel(
          title: 'Predictive Intelligence Policy',
          child: Text(
            'ExtraTreesClassifier (no_show_model) + RuleBasedRiskPredictor fallback evaluate historical cancellations, punctuality, and delay patterns. Predictions remain strictly advisory and never auto-penalize TrustScore.',
            style: TextStyle(color: GoSteadyThemes.adminTextSecondary),
          ),
        ),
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

class _RewardsAdminSection extends StatelessWidget {
  final RideSureController controller;
  const _RewardsAdminSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final users = controller.adminUsers;
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        _AdminPanel(
          title: 'Reliability & Reward Points Leaderboard',
          child: Column(
            children: users
                .map(
                  (u) => _DarkMetricRow(
                    '${u.fullName} (${u.tierBadge})',
                    '${u.reliabilityPoints} rel • ${u.rewardPoints} rew',
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _EmergencyAdminSection extends StatelessWidget {
  final RideSureController controller;
  const _EmergencyAdminSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final emergencies = controller.adminAllRides
        .where((r) => r.isEmergency || r.status == RideStatus.emergencyCancelled)
        .toList();
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        _AdminPanel(
          title: 'Emergency / SOS Incidents (${emergencies.length})',
          child: emergencies.isEmpty
              ? const Text(
                  'No active emergency breakdowns or SOS events.',
                  style: TextStyle(color: GoSteadyThemes.adminTextSecondary),
                )
              : Column(
                  children: emergencies
                      .map(
                        (e) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(
                            Icons.sos_rounded,
                            color: GoSteadyThemes.adminRed,
                          ),
                          title: Text(
                            e.title,
                            style: const TextStyle(
                              color: GoSteadyThemes.adminTextPrimary,
                            ),
                          ),
                          subtitle: Text(
                            e.cancellationReason ?? 'Emergency exemption logged',
                            style: const TextStyle(
                              color: GoSteadyThemes.adminTextSecondary,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
        ),
      ],
    );
  }
}

class _UsersSection extends StatefulWidget {
  final RideSureController controller;
  final String initialRole;
  const _UsersSection({required this.controller, this.initialRole = 'all'});

  @override
  State<_UsersSection> createState() => _UsersSectionState();
}

class _UsersSectionState extends State<_UsersSection> {
  late String _roleFilter;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _roleFilter = widget.initialRole;
  }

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
      padding: const EdgeInsets.all(18),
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
      padding: const EdgeInsets.all(18),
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

class _NotificationsAdminSection extends StatelessWidget {
  final RideSureController controller;
  const _NotificationsAdminSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final list = controller.notifications;
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        _AdminPanel(
          title: 'Notification Delivery Log (${list.length})',
          child: list.isEmpty
              ? const Text(
                  'No notifications recorded.',
                  style: TextStyle(color: GoSteadyThemes.adminTextSecondary),
                )
              : Column(
                  children: list
                      .map(
                        (n) => _DarkMetricRow(
                          n.title,
                          n.isRead ? 'READ' : 'DELIVERED',
                        ),
                      )
                      .toList(),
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
      padding: const EdgeInsets.all(18),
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

class _IntegrationsSection extends StatelessWidget {
  final RideSureController controller;
  const _IntegrationsSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final entries = controller.integrationStatuses.entries.toList();
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        _AdminPanel(
          title: 'Truthful System & External Integration Status',
          child: entries.isEmpty
              ? const Text(
                  'Refresh to load integration status checks.',
                  style: TextStyle(color: GoSteadyThemes.adminTextSecondary),
                )
              : Column(
                  children: entries
                      .map((e) => _DarkMetricRow(e.key, e.value))
                      .toList(),
                ),
        ),
      ],
    );
  }
}

class _AuditLogsSection extends StatelessWidget {
  final RideSureController controller;
  const _AuditLogsSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final events = controller.adminAuditEvents;
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        _AdminPanel(
          title: 'PostgreSQL Audit Trail (${events.length})',
          child: events.isEmpty
              ? const Text(
                  'No audit events logged yet.',
                  style: TextStyle(color: GoSteadyThemes.adminTextSecondary),
                )
              : Column(
                  children: events
                      .map(
                        (e) => _DarkMetricRow(
                          '${e.eventType}: ${e.summary}',
                          formatShortDate(e.createdAt),
                        ),
                      )
                      .toList(),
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
      padding: const EdgeInsets.all(18),
      children: [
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

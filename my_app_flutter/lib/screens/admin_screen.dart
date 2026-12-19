// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';

/// Admin & SDG 11 Sustainable Mobility Analytics Dashboard (real DB aggregates).
class AdminScreen extends StatelessWidget {
  final RideSureController controller;

  const AdminScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final data = c.adminDashboard;

    return Scaffold(
      appBar: AppBar(title: const Text('Admin & SDG 11 Analytics')),
      body: data == null
          ? const EmptyStateCard(
              icon: Icons.admin_panel_settings_rounded,
              title: 'Administrator access required',
              message:
                  'Sign in as Admin (Rohan Nair) to inspect live PostgreSQL operations and SDG 11 analytics.',
            )
          : RefreshIndicator(
              onRefresh: c.loadAll,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const SectionHeader(title: 'Network Operations (Live DB)'),
                  const SizedBox(height: 10),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.5,
                    children: [
                      MetricCard(
                        label: 'Total Users',
                        value: '${data.totalUsers}',
                        icon: Icons.people_rounded,
                        accent: RideSureColors.navy,
                      ),
                      MetricCard(
                        label: 'Active Rides',
                        value: '${data.activeRides}',
                        subtitle: '${data.completedRides} done • ${data.cancelledRides} cancelled',
                        icon: Icons.directions_car_rounded,
                        accent: RideSureColors.mobility,
                      ),
                      MetricCard(
                        label: 'Recoveries',
                        value: '${data.successfulRecoveries}/${data.recoveryRequests}',
                        subtitle: 'Avg ${data.avgRecoverySeconds.toStringAsFixed(1)}s',
                        icon: Icons.bolt_rounded,
                        accent: RideSureColors.emerald,
                      ),
                      MetricCard(
                        label: 'Disputes / No-Shows',
                        value: '${data.openDisputes} / ${data.totalNoShows}',
                        subtitle: '${data.resolvedDisputes} resolved',
                        icon: Icons.gavel_rounded,
                        accent: RideSureColors.amber,
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // SDG 11 Analytics Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: RideSureColors.emeraldSoft,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: RideSureColors.emerald.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.eco_rounded, color: RideSureColors.emerald),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'UN SDG 11 Mobility Impact',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                  color: RideSureColors.navy,
                                ),
                              ),
                            ),
                            StatusPill(
                              label: 'ESTIMATE',
                              color: RideSureColors.emerald,
                              backgroundColor: Colors.white,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _ImpactRow(
                          label: 'Shared Rides Completed',
                          value: '${data.sdgImpact.totalSharedRides}',
                        ),
                        _ImpactRow(
                          label: 'Passengers Transported',
                          value: '${data.sdgImpact.totalPassengersTransported}',
                        ),
                        _ImpactRow(
                          label: 'Estimated VKT Avoided (Gross)',
                          value:
                              '${data.sdgImpact.estimatedVktAvoidedKm.toStringAsFixed(1)} km',
                        ),
                        _ImpactRow(
                          label: 'Driver Detour Subtracted',
                          value:
                              '-${data.sdgImpact.totalDetourKm.toStringAsFixed(1)} km',
                        ),
                        _ImpactRow(
                          label: 'Estimated Net VKT Avoided',
                          value:
                              '${data.sdgImpact.estimatedNetVktAvoidedKm.toStringAsFixed(1)} km',
                        ),
                        _ImpactRow(
                          label: 'Estimated CO2 Avoided',
                          value:
                              '${data.sdgImpact.estimatedCo2AvoidedKg.toStringAsFixed(2)} kg',
                        ),
                        _ImpactRow(
                          label: 'Recovery Success Rate',
                          value:
                              '${data.sdgImpact.recoverySuccessRatePct.toStringAsFixed(1)}%',
                        ),
                        const SizedBox(height: 8),
                        Text(
                          data.sdgImpact.assumptionNote,
                          style: const TextStyle(
                            fontSize: 11,
                            color: RideSureColors.textSecondary,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // TrustScore Distribution
                  const SectionHeader(title: 'TrustScore Distribution'),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: RideSureColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: RideSureColors.border),
                    ),
                    child: Column(
                      children: data.trustScoreBands.entries.map((entry) {
                        final total = data.totalUsers == 0 ? 1 : data.totalUsers;
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 136,
                                child: Text(
                                  entry.key,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: LinearProgressIndicator(
                                  value: entry.value / total,
                                  minHeight: 8,
                                  borderRadius: BorderRadius.circular(99),
                                  backgroundColor: RideSureColors.surfaceMuted,
                                  color: RideSureColors.mobility,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${entry.value}',
                                style: GoogleFonts.jetBrainsMono(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Admin Dispute Review Queue
                  const SectionHeader(title: 'Dispute Review Queue'),
                  const SizedBox(height: 8),
                  if (c.adminDisputes.isEmpty)
                    const EmptyStateCard(
                      icon: Icons.verified_user_rounded,
                      title: 'Queue clear',
                      message: 'No commuter disputes awaiting review.',
                    )
                  else
                    ...c.adminDisputes.map(
                      (d) => Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: RideSureColors.surface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: RideSureColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Dispute #${d.id} • ${d.category.name}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                StatusPill(
                                  label: d.status.name.toUpperCase(),
                                  color: RideSureColors.amber,
                                  backgroundColor: RideSureColors.amberSoft,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              d.description,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: RideSureColors.textSecondary,
                              ),
                            ),
                            if (d.status == DisputeStatus.open ||
                                d.status == DisputeStatus.appealed) ...[
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  FilledButton(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: RideSureColors.emerald,
                                    ),
                                    onPressed: () => c.resolveDispute(
                                      disputeId: d.id!,
                                      upheld: true,
                                      note: 'Verified and upheld by admin ops',
                                      trustDelta: -4.0,
                                    ),
                                    child: const Text('Uphold'),
                                  ),
                                  const SizedBox(width: 8),
                                  OutlinedButton(
                                    onPressed: () => c.resolveDispute(
                                      disputeId: d.id!,
                                      upheld: false,
                                      note: 'Insufficient evidence — dismissed',
                                    ),
                                    child: const Text('Dismiss'),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}

class _ImpactRow extends StatelessWidget {
  final String label;
  final String value;
  const _ImpactRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12.5,
              color: RideSureColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: RideSureColors.navy,
            ),
          ),
        ],
      ),
    );
  }
}

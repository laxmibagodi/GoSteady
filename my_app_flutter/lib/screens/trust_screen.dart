// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';

/// Reliability Dashboard: Verified TrustScore (M6), Advisory Predictive Risk
/// (M1), Score History, and Dispute Management (M8).
class TrustScreen extends StatelessWidget {
  final RideSureController controller;

  const TrustScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final trust = c.trustSummary;
    if (trust == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final pred = trust.latestPrediction;

    return RefreshIndicator(
      onRefresh: c.loadAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 96),
        children: [
          // Verified TrustScore Hero
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: RideSureColors.navy,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 82,
                  height: 82,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: (trust.currentScore / 100.0).clamp(0.0, 1.0),
                        strokeWidth: 8,
                        backgroundColor: Colors.white.withValues(alpha: 0.16),
                        color: trust.currentScore >= 80
                            ? const Color(0xFF34D399)
                            : trust.currentScore >= 60
                            ? const Color(0xFFFBBF24)
                            : const Color(0xFFF87171),
                      ),
                      Center(
                        child: Text(
                          trust.currentScore.toStringAsFixed(0),
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Verified TrustScore',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Computed strictly from verified rides, check-ins, and resolved disputes. Genuine emergencies are waived.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withValues(alpha: 0.78),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Breakdown metrics
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.55,
            children: [
              MetricCard(
                label: 'Completed',
                value: '${trust.completedRides}',
                icon: Icons.check_circle_rounded,
                accent: RideSureColors.emerald,
              ),
              MetricCard(
                label: 'On-time Check-in',
                value: '${trust.onTimeCheckIns}',
                icon: Icons.schedule_rounded,
                accent: RideSureColors.mobility,
              ),
              MetricCard(
                label: 'Late Cancels',
                value: '${trust.validatedCancellations}',
                icon: Icons.cancel_outlined,
                accent: RideSureColors.amber,
              ),
              MetricCard(
                label: 'Emergency Waived',
                value: '${trust.emergencyWaivers}',
                icon: Icons.shield_outlined,
                accent: RideSureColors.cyan,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Independent Predictive Intelligence Card (clearly separate from TrustScore)
          if (pred != null) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: RideSureColors.aiVioletSoft,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: RideSureColors.aiViolet.withValues(alpha: 0.28),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.psychology_rounded,
                        color: RideSureColors.aiViolet,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      const Expanded(
                        child: Text(
                          'Predictive Risk Advisory',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: RideSureColors.navy,
                          ),
                        ),
                      ),
                      StatusPill(
                        label: '${pred.riskLevel.name.toUpperCase()} • ${pred.predictorName}',
                        color: RideSureColors.aiViolet,
                        backgroundColor: Colors.white,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    pred.explanation,
                    style: const TextStyle(
                      fontSize: 12,
                      color: RideSureColors.navy,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Recommended: ${pred.recommendedAction}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: RideSureColors.aiViolet,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Improvement tips
          const SectionHeader(title: 'Reliability Tips'),
          const SizedBox(height: 8),
          ...trust.recommendations.map(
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
                  Expanded(
                    child: Text(tip, style: const TextStyle(fontSize: 12.5)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Auditable score history
          const SectionHeader(title: 'TrustScore Audit History'),
          const SizedBox(height: 8),
          if (trust.scoreHistory.isEmpty)
            const EmptyStateCard(
              icon: Icons.history_rounded,
              title: 'No score events yet',
              message: 'Complete shared rides to build your verified ledger.',
            )
          else
            ...trust.scoreHistory.map(
              (h) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: RideSureColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: RideSureColors.border),
                ),
                child: Row(
                  children: [
                    StatusPill(
                      label: '${h.delta >= 0 ? "+" : ""}${h.delta.toStringAsFixed(1)}',
                      color: h.delta > 0
                          ? RideSureColors.emerald
                          : h.delta < 0
                          ? RideSureColors.emergency
                          : RideSureColors.cyan,
                      backgroundColor: h.delta > 0
                          ? RideSureColors.emeraldSoft
                          : h.delta < 0
                          ? RideSureColors.emergencySoft
                          : RideSureColors.mobilitySoft,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            h.reason,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: RideSureColors.navy,
                            ),
                          ),
                          Text(
                            '${h.previousScore.toStringAsFixed(1)} → ${h.newScore.toStringAsFixed(1)} • ${formatShortDate(h.createdAt)}',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 10.5,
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

          // Disputes & Appeals
          SectionHeader(
            title: 'Disputes & Appeals',
            actionLabel: 'File Dispute',
            onAction: () => _openDisputeSheet(context, c),
          ),
          const SizedBox(height: 8),
          if (c.myDisputes.isEmpty)
            EmptyStateCard(
              icon: Icons.gavel_rounded,
              title: 'No disputes filed',
              message:
                  'Disagree with a cancellation or no-show? File a dispute with evidence for admin review.',
              actionLabel: 'Raise Dispute',
              onAction: () => _openDisputeSheet(context, c),
            )
          else
            ...c.myDisputes.map(
              (d) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: RideSureColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: RideSureColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '#${d.id} • ${d.category.name}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: RideSureColors.navy,
                            ),
                          ),
                        ),
                        StatusPill(
                          label: d.status.name.toUpperCase(),
                          color: d.status == DisputeStatus.resolvedValid
                              ? RideSureColors.emerald
                              : RideSureColors.amber,
                          backgroundColor: RideSureColors.background,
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
                    if (d.resolutionNote != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        'Resolution: ${d.resolutionNote}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: RideSureColors.emerald,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _openDisputeSheet(BuildContext context, RideSureController c) {
    final rides = c.activeRides.isNotEmpty ? c.activeRides : c.myDriverRides;
    int? rideId = rides.isNotEmpty ? rides.first.id : null;
    DisputeCategory category = DisputeCategory.lateCancellation;
    final descCtrl = TextEditingController();
    final evidenceCtrl = TextEditingController();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: RideSureColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Raise a Ride Dispute',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: RideSureColors.navy,
                ),
              ),
              const SizedBox(height: 12),
              if (rides.isNotEmpty)
                DropdownButtonFormField<int>(
                  initialValue: rideId,
                  decoration: const InputDecoration(labelText: 'Ride'),
                  items: rides
                      .map(
                        (r) => DropdownMenuItem(
                          value: r.id,
                          child: Text(r.title, overflow: TextOverflow.ellipsis),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setSheetState(() => rideId = v),
                ),
              const SizedBox(height: 10),
              DropdownButtonFormField<DisputeCategory>(
                initialValue: category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: DisputeCategory.values
                    .map(
                      (cat) => DropdownMenuItem(
                        value: cat,
                        child: Text(cat.name),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setSheetState(() => category = v);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Explain what happened with timestamps...',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: evidenceCtrl,
                decoration: const InputDecoration(
                  labelText: 'Evidence Reference (optional)',
                  hintText: 'Screenshot note, check-in timestamp, etc.',
                ),
              ),
              const SizedBox(height: 14),
              FilledButton(
                onPressed: rideId == null
                    ? null
                    : () async {
                        if (descCtrl.text.trim().isEmpty) return;
                        final ok = await c.fileDispute(
                          rideId: rideId!,
                          category: category,
                          description: descCtrl.text,
                          evidenceSummary: evidenceCtrl.text.trim().isEmpty
                              ? null
                              : evidenceCtrl.text,
                        );
                        if (!context.mounted) return;
                        Navigator.pop(ctx);
                        showRideSureToast(
                          context,
                          ok
                              ? 'Dispute submitted for admin review.'
                              : (c.errorMessage ?? 'Could not submit dispute.'),
                          isSuccess: ok,
                          isError: !ok,
                        );
                      },
                child: const Text('Submit Dispute'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

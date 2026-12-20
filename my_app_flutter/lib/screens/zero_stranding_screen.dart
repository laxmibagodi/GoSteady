// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/gosteady_map.dart';

/// Flagship Zero-Stranding Recovery Dashboard (M2 + M7 Emergency SOS).
class ZeroStrandingScreen extends StatelessWidget {
  final RideSureController controller;

  const ZeroStrandingScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final recoveries = c.activeRecoveries;
    final userId = c.profile?.id;

    return RefreshIndicator(
      onRefresh: c.loadAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 96),
        children: [
          // Header banner
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: RideSureColors.navy,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: RideSureColors.emerald.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: const Icon(
                        Icons.bolt_rounded,
                        color: Color(0xFF6EE7B7),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Zero-Stranding Engine',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    StatusPill(
                      label: '${recoveries.length} EVENTS',
                      color: Colors.white,
                      backgroundColor: Colors.white.withValues(alpha: 0.14),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Monitors disruptions, ranks compatible backup rides, collects explicit consent, and reserves seats atomically.',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFFCBD5E1),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: RideSureColors.emergency,
                        ),
                        onPressed: () => _openEmergencySheet(context, c),
                        icon: const Icon(Icons.sos_rounded, size: 18),
                        label: const Text('Emergency SOS'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Color(0xFF475569)),
                        ),
                        onPressed: c.isBusy
                            ? null
                            : () async {
                                final snap = await c.runCancellationDemo();
                                if (context.mounted && snap != null) {
                                  showRideSureToast(
                                    context,
                                    'Demo recovery active: ${snap.request.affectedPassengers} passenger(s) affected.',
                                    isSuccess: true,
                                  );
                                }
                              },
                        icon: const Icon(Icons.play_arrow_rounded, size: 18),
                        label: const Text('Run Demo'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          if (recoveries.isEmpty)
            EmptyStateCard(
              icon: Icons.verified_rounded,
              title: 'All commutes running smoothly',
              message:
                  'No active disruptions right now. Tap "Run Demo" above to simulate a confirmed driver cancelling with 3 passengers.',
              actionLabel: 'Simulate Driver Cancellation',
              onAction: () => c.runCancellationDemo(),
            )
          else ...[
            GoSteadyMap(
              mapConfig: c.mapConfig,
              height: 185,
              pickup: LatLng(
                recoveries.first.originalRide.originLat,
                recoveries.first.originalRide.originLng,
              ),
              destination: LatLng(
                recoveries.first.originalRide.destinationLat,
                recoveries.first.originalRide.destinationLng,
              ),
              nearbyRidePins: recoveries.first.recommendations
                  .take(3)
                  .map(
                    (r) => LatLng(
                      recoveries.first.originalRide.originLat + (r.rank * 0.008),
                      recoveries.first.originalRide.originLng - (r.rank * 0.005),
                    ),
                  )
                  .toList(),
              isDisrupted:
                  recoveries.first.request.status != RecoveryStatus.recovered,
              badgeLabel:
                  'ZERO-STRANDING • ${recoveries.first.recommendations.length} BACKUP OPTIONS',
            ),
            const SizedBox(height: 14),
            ...recoveries.map(
              (snap) => _RecoveryEventCard(
                snapshot: snap,
                currentUserId: userId,
                isBusy: c.isBusy,
                onRespond: (recId, accept) async {
                  final ok = await c.respondToRecommendation(
                    recommendationId: recId,
                    accept: accept,
                  );
                  if (!context.mounted) return;
                  showRideSureToast(
                    context,
                    ok
                        ? (accept
                              ? 'Backup ride confirmed atomically!'
                              : 'Recommendation declined.')
                        : (c.errorMessage ?? 'Action failed.'),
                    isSuccess: ok,
                    isError: !ok,
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _openEmergencySheet(BuildContext context, RideSureController c) {
    final activeRides = c.activeRides;
    int? rideId = activeRides.isNotEmpty ? activeRides.first.id : null;
    DisruptionType type = DisruptionType.vehicleBreakdown;
    final noteCtrl = TextEditingController(
      text: 'Vehicle breakdown near main junction — requesting immediate backup',
    );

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
              const Row(
                children: [
                  Icon(Icons.sos_rounded, color: RideSureColors.emergency),
                  SizedBox(width: 8),
                  Text(
                    'Emergency Ride Assistance',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: RideSureColors.navy,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'Genuine emergencies never incur automatic TrustScore penalties. Admins & passengers are alerted instantly.',
                style: TextStyle(
                  fontSize: 12,
                  color: RideSureColors.textSecondary,
                ),
              ),
              const SizedBox(height: 14),
              if (activeRides.isNotEmpty)
                DropdownButtonFormField<int>(
                  initialValue: rideId,
                  decoration: const InputDecoration(labelText: 'Affected Ride'),
                  items: activeRides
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
              DropdownButtonFormField<DisruptionType>(
                initialValue: type,
                decoration: const InputDecoration(labelText: 'Emergency Type'),
                items: const [
                  DropdownMenuItem(
                    value: DisruptionType.vehicleBreakdown,
                    child: Text('Vehicle Breakdown'),
                  ),
                  DropdownMenuItem(
                    value: DisruptionType.emergencySos,
                    child: Text('Safety / Medical SOS'),
                  ),
                ],
                onChanged: (v) {
                  if (v != null) setSheetState(() => type = v);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: noteCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Details'),
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: RideSureColors.emergency,
                ),
                onPressed: rideId == null
                    ? null
                    : () async {
                        final snap = await c.reportEmergency(
                          rideId: rideId!,
                          type: type,
                          description: noteCtrl.text,
                        );
                        if (!context.mounted) return;
                        Navigator.pop(ctx);
                        if (snap != null) {
                          showRideSureToast(
                            context,
                            'Emergency logged & Zero-Stranding recovery started.',
                            isSuccess: true,
                          );
                        }
                      },
                icon: const Icon(Icons.warning_amber_rounded, size: 18),
                label: const Text('Trigger Emergency Recovery'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecoveryEventCard extends StatelessWidget {
  final RecoverySnapshot snapshot;
  final int? currentUserId;
  final bool isBusy;
  final void Function(int recId, bool accept) onRespond;

  const _RecoveryEventCard({
    required this.snapshot,
    required this.currentUserId,
    required this.isBusy,
    required this.onRespond,
  });

  @override
  Widget build(BuildContext context) {
    final req = snapshot.request;
    final recovered = req.status == RecoveryStatus.recovered;
    final statusColor = recovered
        ? RideSureColors.emerald
        : req.status == RecoveryStatus.failed
        ? RideSureColors.emergency
        : RideSureColors.amber;
    final statusBg = recovered
        ? RideSureColors.emeraldSoft
        : req.status == RecoveryStatus.failed
        ? RideSureColors.emergencySoft
        : RideSureColors.amberSoft;

    final userRecs = snapshot.recommendations
        .where((r) => r.passengerId == currentUserId)
        .toList();
    final visibleRecs = userRecs.isNotEmpty
        ? userRecs
        : snapshot.recommendations.take(4).toList();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: RideSureColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: recovered
              ? RideSureColors.emerald.withValues(alpha: 0.35)
              : RideSureColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      snapshot.originalRide.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: RideSureColors.navy,
                      ),
                    ),
                    Text(
                      snapshot.disruption.isEmergency
                          ? 'EMERGENCY: ${snapshot.disruption.reason}'
                          : 'DISRUPTION: ${snapshot.disruption.reason}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: RideSureColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              StatusPill(
                label: req.status.name.toUpperCase(),
                color: statusColor,
                backgroundColor: statusBg,
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Progress banner message required by product vision
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: statusBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              recovered
                  ? req.summaryMessage
                  : 'Your ride has been disrupted. GoSteady is finding your alternative commute.\n${req.summaryMessage}',
              style: TextStyle(
                fontSize: 12.5,
                height: 1.4,
                fontWeight: FontWeight.w600,
                color: recovered
                    ? const Color(0xFF065F46)
                    : RideSureColors.navy,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Recovery pipeline stepper
          _RecoveryStepper(status: req.status),
          const SizedBox(height: 12),

          // Recovery metrics strip
          Row(
            children: [
              _MiniStat(
                label: 'Affected',
                value: '${req.affectedPassengers}',
              ),
              _MiniStat(
                label: 'Recovered',
                value: '${req.recoveredPassengers}',
              ),
              _MiniStat(
                label: 'Avg Time',
                value: req.avgRecoverySeconds != null
                    ? '${req.avgRecoverySeconds!.toStringAsFixed(1)}s'
                    : 'Active',
              ),
            ],
          ),

          if (snapshot.fallbackGroup != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: RideSureColors.mobilitySoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.groups_rounded,
                    color: RideSureColors.mobility,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Rescue Network Fallback: "${snapshot.fallbackGroup!.name}" (${snapshot.fallbackGroup!.activeSeatsAvailable} backup seats)',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: RideSureColors.navy,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          if (visibleRecs.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(
              userRecs.isNotEmpty
                  ? 'Your Backup Options (Explicit Consent Required)'
                  : 'Generated Backup Recommendations (${snapshot.recommendations.length} total)',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: RideSureColors.navy,
              ),
            ),
            const SizedBox(height: 8),
            ...visibleRecs.map(
              (rec) => _RecommendationCard(
                rec: rec,
                canRespond:
                    rec.status == RecommendationStatus.pending &&
                    rec.passengerId == currentUserId,
                isBusy: isBusy,
                onAccept: () => onRespond(rec.id!, true),
                onReject: () => onRespond(rec.id!, false),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _RecoveryStepper extends StatelessWidget {
  final RecoveryStatus status;
  const _RecoveryStepper({required this.status});

  @override
  Widget build(BuildContext context) {
    final step = switch (status) {
      RecoveryStatus.pending => 1,
      RecoveryStatus.searching => 2,
      RecoveryStatus.recommendationsSent => 3,
      RecoveryStatus.rescueFallback => 3,
      RecoveryStatus.partiallyRecovered => 4,
      RecoveryStatus.recovered => 5,
      RecoveryStatus.failed => 2,
    };

    const labels = ['Disrupted', 'Matched', 'Options', 'Consent', 'Confirmed'];

    return Row(
      children: List.generate(labels.length, (i) {
        final done = i < step;
        return Expanded(
          child: Column(
            children: [
              Container(
                height: 5,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: done
                      ? (step == 5
                            ? RideSureColors.emerald
                            : RideSureColors.mobility)
                      : RideSureColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                labels[i],
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: done ? FontWeight.w700 : FontWeight.w500,
                  color: done
                      ? RideSureColors.navy
                      : RideSureColors.textSecondary,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  const _MiniStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: RideSureColors.background,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: GoogleFonts.jetBrainsMono(
                fontWeight: FontWeight.w700,
                fontSize: 15,
                color: RideSureColors.navy,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: RideSureColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  final BackupRideRecommendation rec;
  final bool canRespond;
  final bool isBusy;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const _RecommendationCard({
    required this.rec,
    required this.canRespond,
    required this.isBusy,
    required this.onAccept,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    final accepted = rec.status == RecommendationStatus.accepted;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: accepted
            ? RideSureColors.emeraldSoft
            : RideSureColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: accepted
              ? RideSureColors.emerald.withValues(alpha: 0.4)
              : RideSureColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: RideSureColors.navy,
                child: Text(
                  '#${rec.rank}',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      rec.driverName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                        color: RideSureColors.navy,
                      ),
                    ),
                    Text(
                      'Pickup: ${rec.pickupPoint} • ${formatRideTime(rec.departureTime)}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: RideSureColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              StatusPill(
                label: 'Trust ${rec.driverTrustScore.toStringAsFixed(0)}/100',
                color: RideSureColors.emerald,
                backgroundColor: RideSureColors.emeraldSoft,
              ),
              const SizedBox(width: 6),
              StatusPill(
                label: '${rec.compatibilityScore.toStringAsFixed(0)}% match',
                color: accepted
                    ? RideSureColors.emerald
                    : RideSureColors.mobility,
                backgroundColor: Colors.white,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            rec.explanation,
            style: const TextStyle(
              fontSize: 11.5,
              color: RideSureColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '${rec.status.name.toUpperCase()} • ${rec.availableSeatsSnapshot} seats at match',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 10.5,
                  color: RideSureColors.textSecondary,
                ),
              ),
              const Spacer(),
              if (canRespond) ...[
                TextButton(
                  onPressed: isBusy ? null : onReject,
                  style: TextButton.styleFrom(
                    foregroundColor: RideSureColors.textSecondary,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                  ),
                  child: const Text('Decline'),
                ),
                const SizedBox(width: 4),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: RideSureColors.emerald,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                  ),
                  onPressed: isBusy ? null : onAccept,
                  child: const Text('Accept'),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

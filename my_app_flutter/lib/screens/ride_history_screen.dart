// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';

/// Displays completed, cancelled, disrupted, and recovered ride history from
/// live PostgreSQL records.
class RideHistoryScreen extends StatelessWidget {
  final RideSureController controller;

  const RideHistoryScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final driven = controller.myDriverRides;
    final joined = controller.myParticipations;

    return Scaffold(
      appBar: AppBar(title: const Text('Ride History')),
      body: RefreshIndicator(
        onRefresh: controller.loadAll,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (driven.isEmpty && joined.isEmpty)
              const EmptyStateCard(
                icon: Icons.history_rounded,
                title: 'No commute history yet',
                message:
                    'Completed, recovered, and cancelled rides will appear here.',
              ),
            if (driven.isNotEmpty) ...[
              const SectionHeader(title: 'As Driver'),
              const SizedBox(height: 8),
              ...driven.map(
                (r) => Container(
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
                              r.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: RideSureColors.navy,
                              ),
                            ),
                          ),
                          StatusPill(
                            label: r.status.name.toUpperCase(),
                            color: r.status == RideStatus.completed
                                ? RideSureColors.emerald
                                : r.status == RideStatus.cancelled ||
                                      r.status == RideStatus.emergencyCancelled
                                ? RideSureColors.emergency
                                : RideSureColors.mobility,
                            backgroundColor: RideSureColors.background,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${r.originLabel} → ${r.destinationLabel}',
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: RideSureColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${formatShortDate(r.departureTime)} • ${r.distanceKm.toStringAsFixed(1)} km est.',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 10.5,
                          color: RideSureColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            if (joined.isNotEmpty) ...[
              const SectionHeader(title: 'As Passenger'),
              const SizedBox(height: 8),
              ...joined.map(
                (p) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: RideSureColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: RideSureColors.border),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${p.pickupLabel} → ${p.dropLabel}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13.5,
                                color: RideSureColors.navy,
                              ),
                            ),
                            Text(
                              'Ride #${p.rideId}${p.isBackupReplacement ? " • Recovered backup" : ""} • ${formatShortDate(p.requestedAt)}',
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: RideSureColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      StatusPill(
                        label: p.status.name.toUpperCase(),
                        color: p.status == ParticipantStatus.completed ||
                                p.status == ParticipantStatus.recovered
                            ? RideSureColors.emerald
                            : p.status == ParticipantStatus.disrupted
                            ? RideSureColors.emergency
                            : RideSureColors.mobility,
                        backgroundColor: RideSureColors.background,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:my_app_client/my_app_client.dart';

import '../client.dart';
import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/driver_layout.dart';
import '../widgets/gosteady_map.dart';
import '../widgets/gosteady_widgets.dart';

/// 1. Publish a Ride (Hyderabad interactive corridor + departure + seats)
class DriverPublishRidePage extends StatefulWidget {
  final RideSureController controller;
  final VoidCallback onPublished;

  const DriverPublishRidePage({
    super.key,
    required this.controller,
    required this.onPublished,
  });

  @override
  State<DriverPublishRidePage> createState() => _DriverPublishRidePageState();
}

class _DriverPublishRidePageState extends State<DriverPublishRidePage> {
  final _titleCtrl = TextEditingController(text: 'Morning Hyderabad Commute');
  final _originCtrl = TextEditingController(text: 'Jubilee Hills Checkpost');
  final _destCtrl = TextEditingController(text: 'IIIT Hyderabad, Gachibowli');
  String _corridor = 'HYD-JUB-IIIT';
  int _seats = 3;
  double _maxDetourKm = 3.5;
  bool _recurring = true;
  LatLng _pickup = const LatLng(17.4326, 78.4071);
  final LatLng _dest = const LatLng(17.4449, 78.3498);

  @override
  void dispose() {
    _titleCtrl.dispose();
    _originCtrl.dispose();
    _destCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        const SectionHeader(title: 'Publish a Ride (Hyderabad)'),
        const SizedBox(height: 8),
        GoSteadyMap(
          mapConfig: c.mapConfig,
          height: 210,
          pickup: _pickup,
          destination: _dest,
          routePoints: c.activeMapRoute?.polyline ?? const [],
          onTapLocation: (pt) {
            setState(() => _pickup = pt);
            _originCtrl.text =
                '${pt.latitude.toStringAsFixed(4)}, ${pt.longitude.toStringAsFixed(4)}';
          },
          badgeLabel: 'Tap map to adjust pickup • $_corridor',
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: RideSureColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Ride Title'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _originCtrl,
                decoration: const InputDecoration(
                  labelText: 'Pickup Location',
                  prefixIcon: Icon(Icons.my_location_rounded),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _destCtrl,
                decoration: const InputDecoration(
                  labelText: 'Destination',
                  prefixIcon: Icon(Icons.flag_rounded),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _corridor,
                      decoration: const InputDecoration(labelText: 'Corridor'),
                      items: const [
                        DropdownMenuItem(
                          value: 'HYD-JUB-IIIT',
                          child: Text('Jubilee Hills → IIIT'),
                        ),
                        DropdownMenuItem(
                          value: 'HYD-BAN-HITEC',
                          child: Text('Banjara Hills → HITEC'),
                        ),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _corridor = v);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 110,
                    child: DropdownButtonFormField<int>(
                      initialValue: _seats,
                      decoration: const InputDecoration(labelText: 'Seats'),
                      items: const [1, 2, 3, 4]
                          .map((n) => DropdownMenuItem(value: n, child: Text('$n')))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _seats = v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text('Max detour: ${_maxDetourKm.toStringAsFixed(1)} km'),
                  Expanded(
                    child: Slider(
                      value: _maxDetourKm,
                      min: 1,
                      max: 10,
                      divisions: 9,
                      onChanged: (v) => setState(() => _maxDetourKm = v),
                    ),
                  ),
                ],
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Recurring weekday commute (Mon–Fri)'),
                value: _recurring,
                onChanged: (v) => setState(() => _recurring = v),
              ),
              const SizedBox(height: 10),
              FilledButton.icon(
                onPressed: c.isBusy
                    ? null
                    : () async {
                        final created = await c.createRide(
                          title: _titleCtrl.text.trim(),
                          corridorCode: _corridor,
                          originLabel: _originCtrl.text.trim(),
                          originLat: _pickup.latitude,
                          originLng: _pickup.longitude,
                          destinationLabel: _destCtrl.text.trim(),
                          destinationLat: _dest.latitude,
                          destinationLng: _dest.longitude,
                          departureTime: DateTime.now()
                              .add(const Duration(hours: 2))
                              .toUtc(),
                          totalSeats: _seats,
                          isRecurring: _recurring,
                          maxDetourKm: _maxDetourKm,
                        );
                        if (created != null && context.mounted) {
                          showRideSureToast(
                            context,
                            'Ride "${created.title}" published!',
                            isSuccess: true,
                          );
                          widget.onPublished();
                        }
                      },
                icon: const Icon(Icons.publish_rounded),
                label: const Text('Publish Ride'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 2. Passenger Requests (Accept/Reject with atomic seat validation)
class DriverPassengerRequestsPage extends StatelessWidget {
  final RideSureController controller;
  const DriverPassengerRequestsPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final pending = c.driverDashboardSummary?.pendingRequests ?? const [];
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        const SectionHeader(title: 'Passenger Requests'),
        const SizedBox(height: 8),
        if (pending.isEmpty)
          const EmptyStateCard(
            icon: Icons.person_add_alt_1_outlined,
            title: 'No pending passenger requests',
            message: 'Commuter seat requests on your published rides appear here.',
          )
        else
          ...pending.map(
            (req) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: RideSureColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Commuter #${req.passengerId} • Ride #${req.rideId}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${req.pickupLabel} → ${req.dropLabel}',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: RideSureColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (req.id != null)
                    Row(
                      children: [
                        FilledButton.icon(
                          onPressed: c.isBusy
                              ? null
                              : () => c.respondToPassengerRequest(
                                  participantId: req.id!,
                                  approve: true,
                                ),
                          icon: const Icon(Icons.check_rounded, size: 16),
                          label: const Text('Accept'),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton.icon(
                          onPressed: c.isBusy
                              ? null
                              : () => c.respondToPassengerRequest(
                                  participantId: req.id!,
                                  approve: false,
                                ),
                          icon: const Icon(Icons.close_rounded, size: 16),
                          label: const Text('Reject'),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// 3. Confirmed Passengers
class DriverConfirmedPassengersPage extends StatelessWidget {
  final RideSureController controller;
  const DriverConfirmedPassengersPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final rides = controller.myDriverRides;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        const SectionHeader(title: 'Confirmed Passengers & Seat Roster'),
        const SizedBox(height: 8),
        if (rides.isEmpty)
          const EmptyStateCard(
            icon: Icons.groups_outlined,
            title: 'No published rides yet',
            message: 'Publish a ride to manage confirmed passengers.',
          )
        else
          ...rides.map(
            (r) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: RideSureColors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(r.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                        Text(
                          '${r.originLabel} → ${r.destinationLabel} • ${r.totalSeats - r.availableSeats}/${r.totalSeats} seats filled',
                          style: const TextStyle(
                            fontSize: 12,
                            color: RideSureColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  RideStatusChip(status: r.status),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// 4. Driver Live Tracking (clearly labelled SIMULATED LOCATION)
class DriverLiveTrackingPage extends StatelessWidget {
  final RideSureController controller;
  final ValueChanged<DriverNavItem> onNavigate;

  const DriverLiveTrackingPage({
    super.key,
    required this.controller,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final ride = c.myDriverRides.isNotEmpty ? c.myDriverRides.first : null;
    if (ride == null) {
      return Center(
        child: EmptyStateCard(
          icon: Icons.my_location_rounded,
          title: 'No active driver ride',
          message: 'Publish a ride first to track route progress.',
          actionLabel: 'Publish a Ride',
          onAction: () => onNavigate(DriverNavItem.publishRide),
        ),
      );
    }

    final sim = c.driverSimulation?.rideId == ride.id ? c.driverSimulation : null;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        const SectionHeader(title: 'Live Route Tracking'),
        const SizedBox(height: 8),
        GoSteadyMap(
          mapConfig: c.mapConfig,
          height: 270,
          pickup: LatLng(ride.originLat, ride.originLng),
          destination: LatLng(ride.destinationLat, ride.destinationLng),
          routePoints: c.activeMapRoute?.polyline ?? const [],
          nearbyRidePins: sim != null
              ? [LatLng(sim.currentLat, sim.currentLng)]
              : const [],
          badgeLabel: sim != null
              ? 'SIMULATED LOCATION • ${sim.statusLabel}'
              : '${ride.corridorCode} • ${ride.status.name.toUpperCase()}',
        ),
        const SizedBox(height: 12),
        if (ride.id != null)
          FilledButton.icon(
            onPressed: () {
              if (sim != null) {
                c.stopDriverApproachSimulation(ride.id!);
              } else {
                c.startDriverApproachSimulation(ride.id!);
              }
            },
            icon: Icon(sim != null ? Icons.stop_rounded : Icons.navigation_rounded),
            label: Text(
              sim != null
                  ? 'Stop Simulation'
                  : 'Start Route Simulation (SIMULATED LOCATION)',
            ),
          ),
      ],
    );
  }
}

/// 5. ETA & Delays
class DriverEtaDelaysPage extends StatefulWidget {
  final RideSureController controller;
  const DriverEtaDelaysPage({super.key, required this.controller});

  @override
  State<DriverEtaDelaysPage> createState() => _DriverEtaDelaysPageState();
}

class _DriverEtaDelaysPageState extends State<DriverEtaDelaysPage> {
  int _delayMin = 10;
  final _reasonCtrl = TextEditingController(text: 'HITEC City junction traffic');

  @override
  void dispose() {
    _reasonCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final ride = c.myDriverRides.isNotEmpty ? c.myDriverRides.first : null;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        const SectionHeader(title: 'ETA & Delay Reporting'),
        const SizedBox(height: 8),
        if (ride == null)
          const EmptyStateCard(
            icon: Icons.schedule_rounded,
            title: 'No driver rides found',
            message: 'Publish a ride to report delays or update ETA.',
          )
        else
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: RideSureColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(ride.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text('Delay: $_delayMin minutes'),
                Slider(
                  value: _delayMin.toDouble(),
                  min: 5,
                  max: 45,
                  divisions: 8,
                  onChanged: (v) => setState(() => _delayMin = v.round()),
                ),
                TextField(
                  controller: _reasonCtrl,
                  decoration: const InputDecoration(labelText: 'Delay Reason'),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: (ride.id == null || c.isBusy)
                      ? null
                      : () async {
                          await client.eta.reportDelay(
                            rideId: ride.id!,
                            delayMinutes: _delayMin,
                            reason: _reasonCtrl.text.trim(),
                          );
                          await c.loadAll();
                          if (context.mounted) {
                            showRideSureToast(
                              context,
                              'Delay reported & passengers notified.',
                              isSuccess: true,
                            );
                          }
                        },
                  icon: const Icon(Icons.send_rounded),
                  label: const Text('Report Delay & Notify Passengers'),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// 6. Emergency / SOS
class DriverEmergencySosPage extends StatelessWidget {
  final RideSureController controller;
  const DriverEmergencySosPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final ride = c.myDriverRides.isNotEmpty ? c.myDriverRides.first : null;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        const SectionHeader(title: 'Emergency / SOS & Breakdown Waiver'),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: RideSureColors.emergencySoft,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: RideSureColors.emergency.withValues(alpha: 0.35),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Verified Emergency & Breakdown Policy',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                  color: RideSureColors.emergency,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Reporting a verified vehicle breakdown triggers Zero-Stranding recovery for all confirmed passengers and waives cancellation penalties.',
                style: TextStyle(fontSize: 12.5, color: RideSureColors.navy),
              ),
              const SizedBox(height: 12),
              EmergencyActionButton(
                label: 'Report Vehicle Breakdown (Exempt)',
                onPressed: () async {
                  if (ride?.id == null) return;
                  await c.reportEmergency(
                    rideId: ride!.id!,
                    type: DisruptionType.vehicleBreakdown,
                    description: 'Driver reported vehicle breakdown',
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 7. TrustPass + "How Points, Penalties & Rewards Work" + Predictive Intelligence
class DriverTrustPassPage extends StatefulWidget {
  final RideSureController controller;
  const DriverTrustPassPage({super.key, required this.controller});

  @override
  State<DriverTrustPassPage> createState() => _DriverTrustPassPageState();
}

class _DriverTrustPassPageState extends State<DriverTrustPassPage> {
  String _filter = 'all';

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final p = c.profile;
    final trust = c.trustSummary;
    final pred = trust?.latestPrediction;
    final ledger = c.reliabilityLedger.where((entry) {
      return switch (_filter) {
        'earned' => entry.pointsDelta > 0 && !entry.eventType.contains('reversal'),
        'deducted' => entry.pointsDelta < 0,
        'bonuses' => entry.eventType.contains('streak_bonus'),
        'reversals' => entry.eventType.contains('reversal'),
        _ => true,
      };
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        const SectionHeader(title: 'TrustPass — Your Reliability Identity'),
        const SizedBox(height: 8),
        TrustScoreCard(
          score: p?.trustScore ?? 80,
          reliabilityPoints: p?.reliabilityPoints ?? 120,
          badgeTier: p?.tierBadge ?? 'New Partner',
          completedRides: p?.completedRidesCount ?? 0,
          subtitle:
              'Streak: ${p?.currentOnTimeStreak ?? 0} on-time • Reward pts: ${p?.rewardPoints ?? 0}',
        ),
        const SizedBox(height: 14),

        if (pred != null) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: RideSureColors.amberSoft,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: RideSureColors.amber.withValues(alpha: 0.35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Predictive No-Show Intelligence: ${pred.riskLevel.name.toUpperCase()} (${pred.predictorName})',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                    color: RideSureColors.navy,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  pred.explanation,
                  style: const TextStyle(fontSize: 12, color: RideSureColors.navy),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],

        // Per-ride FastAPI ML No-Show Predictions
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: RideSureColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'ML Ride No-Show Risk (Advisory)',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                        color: RideSureColors.navy,
                      ),
                    ),
                  ),
                  if (c.myDriverRides.isNotEmpty &&
                      c.myDriverRides.first.id != null)
                    TextButton.icon(
                      onPressed: c.isBusy
                          ? null
                          : () => c.refreshRideNoShowPrediction(
                              c.myDriverRides.first.id!,
                              forceRefresh: true,
                            ),
                      icon: const Icon(Icons.refresh_rounded, size: 16),
                      label: const Text('Run ML Check'),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              if (c.driverNoShowPredictions.isEmpty)
                const Text(
                  'No ride-level ML predictions generated yet. Tap "Run ML Check" on an upcoming ride.',
                  style: TextStyle(
                    fontSize: 12,
                    color: RideSureColors.textSecondary,
                  ),
                )
              else
                ...c.driverNoShowPredictions.take(3).map(
                  (mp) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ride #${mp.rideId} • ${mp.riskCategory} (${(mp.riskProbability * 100).toStringAsFixed(1)}%) • ${mp.modelVersion} [${mp.predictionSource}]',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 12.5,
                            color: RideSureColors.navy,
                          ),
                        ),
                        Text(
                          mp.explanation,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: RideSureColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        const SectionHeader(title: 'How Points, Penalties & Rewards Work'),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: RideSureColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Late Cancellation Policy (from Available Earned Reliability Points)',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5),
              ),
              const SizedBox(height: 8),
              _policyRow('At least 3 hours before departure', '0%'),
              _policyRow('2 hours to less than 3 hours', '10%'),
              _policyRow('1 hour to less than 2 hours', '25%'),
              _policyRow('Less than 1 hour before departure', '50%'),
              _policyRow('Verified no-show (with dispute safeguard)', '75%'),
              _policyRow('Verified emergency / breakdown', '0% (Exempt)'),
              const Divider(height: 20),
              const Text(
                'Punctuality Rewards & Streaks',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5),
              ),
              const SizedBox(height: 8),
              _policyRow('On-time completed ride', '+10 pts'),
              _policyRow('Minor delay (<= 10 min)', '+5 pts'),
              _policyRow('5 / 10 / 25 consecutive on-time rides', '+20 / +50 / +100'),
            ],
          ),
        ),
        const SizedBox(height: 16),

        const SectionHeader(title: 'TrustPass Transaction Ledger'),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'all', label: Text('All')),
              ButtonSegment(value: 'earned', label: Text('Earned')),
              ButtonSegment(value: 'deducted', label: Text('Deducted')),
              ButtonSegment(value: 'bonuses', label: Text('Bonuses')),
              ButtonSegment(value: 'reversals', label: Text('Corrections')),
            ],
            selected: {_filter},
            onSelectionChanged: (s) => setState(() => _filter = s.first),
          ),
        ),
        const SizedBox(height: 10),
        if (ledger.isEmpty)
          const EmptyStateCard(
            icon: Icons.receipt_long_rounded,
            title: 'No ledger transactions yet',
            message: 'Completed rides, bonuses, penalties and reversals appear here.',
          )
        else
          ...ledger.map(
            (e) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: RideSureColors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          e.eventType.toUpperCase(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 12.5,
                          ),
                        ),
                        Text(
                          e.calculationBreakdown,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: RideSureColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${e.pointsDelta >= 0 ? '+' : ''}${e.pointsDelta} pts',
                    style: GoogleFonts.jetBrainsMono(
                      fontWeight: FontWeight.w800,
                      color: e.pointsDelta >= 0
                          ? RideSureColors.emerald
                          : RideSureColors.emergency,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _policyRow(String left, String right) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            child: Text(
              left,
              style: const TextStyle(
                fontSize: 12,
                color: RideSureColors.textSecondary,
              ),
            ),
          ),
          Text(
            right,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: RideSureColors.navy,
            ),
          ),
        ],
      ),
    );
  }
}

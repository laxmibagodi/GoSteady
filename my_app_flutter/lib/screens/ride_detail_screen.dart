// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:my_app_client/my_app_client.dart';

import '../client.dart';
import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/gosteady_map.dart';

/// Full Ride Detail, live Smart ETA (M4), check-in timeline, participant roster,
/// and booking / completion / disruption actions.
class RideDetailScreen extends StatefulWidget {
  final RideSureController controller;
  final Ride ride;
  final VoidCallback? onJumpToRecovery;

  const RideDetailScreen({
    super.key,
    required this.controller,
    required this.ride,
    this.onJumpToRecovery,
  });

  @override
  State<RideDetailScreen> createState() => _RideDetailScreenState();
}

class _RideDetailScreenState extends State<RideDetailScreen> {
  RouteEtaInfo? _eta;
  CalculatedRoute? _route;
  List<RideParticipant> _participants = [];
  List<RideCheckIn> _checkIns = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final results = await Future.wait<dynamic>([
        client.eta.getRideEta(widget.ride.id!),
        client.ride.getRideParticipants(widget.ride.id!),
        client.ride.getRideCheckIns(widget.ride.id!),
        widget.controller.calculateRoute(
          originLat: widget.ride.originLat,
          originLng: widget.ride.originLng,
          destLat: widget.ride.destinationLat,
          destLng: widget.ride.destinationLng,
        ),
      ]);
      if (!mounted) return;
      setState(() {
        _eta = results[0] as RouteEtaInfo;
        _participants = results[1] as List<RideParticipant>;
        _checkIns = results[2] as List<RideCheckIn>;
        _route = results[3] as CalculatedRoute?;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final ride = widget.ride;
    final isDriver = c.profile?.id == ride.driverId;
    final active =
        ride.status == RideStatus.scheduled ||
        ride.status == RideStatus.confirmed ||
        ride.status == RideStatus.delayed ||
        ride.status == RideStatus.inProgress;

    return Scaffold(
      appBar: AppBar(title: Text(ride.title)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  GoSteadyMap(
                    mapConfig: c.mapConfig,
                    height: 230,
                    pickup: LatLng(ride.originLat, ride.originLng),
                    destination: LatLng(
                      ride.destinationLat,
                      ride.destinationLng,
                    ),
                    routePoints: _route?.polyline ?? const [],
                    isDisrupted:
                        ride.status == RideStatus.cancelled ||
                        ride.status == RideStatus.emergencyCancelled,
                    badgeLabel: _route != null
                        ? '${_route!.distanceKm.toStringAsFixed(1)} km • ${_route!.estimatedMinutes} min (${_route!.providerName})'
                        : ride.corridorCode,
                  ),
                  const SizedBox(height: 12),
                  RouteCorridorVisual(
                    origin: ride.originLabel,
                    destination: ride.destinationLabel,
                    corridorCode: ride.corridorCode,
                    distanceKm: ride.distanceKm,
                    isDisrupted:
                        ride.status == RideStatus.cancelled ||
                        ride.status == RideStatus.emergencyCancelled,
                  ),
                  const SizedBox(height: 14),

                  // Smart ETA Card
                  if (_eta != null)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _eta!.isDelayed
                            ? RideSureColors.amberSoft
                            : RideSureColors.mobilitySoft,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: (_eta!.isDelayed
                                  ? RideSureColors.amber
                                  : RideSureColors.mobility)
                              .withValues(alpha: 0.3),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                _eta!.isDelayed
                                    ? Icons.schedule_rounded
                                    : Icons.navigation_rounded,
                                color: _eta!.isDelayed
                                    ? RideSureColors.amber
                                    : RideSureColors.mobility,
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  'Smart ETA (Estimated)',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                    color: RideSureColors.navy,
                                  ),
                                ),
                              ),
                              StatusPill(
                                label: '${_eta!.estimatedMinutes} min',
                                color: _eta!.isDelayed
                                    ? RideSureColors.amber
                                    : RideSureColors.mobility,
                                backgroundColor: Colors.white,
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _eta!.message,
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: RideSureColors.navy,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Provider: ${_eta!.providerName} • Estimated arrival ${formatRideTime(_eta!.estimatedArrivalTime)}',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 10.5,
                              color: RideSureColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 14),

                  // Ride metadata
                  Row(
                    children: [
                      Expanded(
                        child: MetricCard(
                          label: 'Seats Left',
                          value: '${ride.availableSeats}/${ride.totalSeats}',
                          icon: Icons.event_seat_rounded,
                          accent: RideSureColors.emerald,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: MetricCard(
                          label: 'Status',
                          value: ride.status.name,
                          subtitle: 'Max detour ${ride.maxDetourKm.toStringAsFixed(1)} km',
                          icon: Icons.info_outline_rounded,
                          accent: RideSureColors.mobility,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Action buttons
                  if (active) ...[
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (!isDriver && ride.availableSeats > 0)
                          FilledButton.icon(
                            onPressed: () async {
                              final ok = await c.joinRide(ride);
                              if (!context.mounted) return;
                              showRideSureToast(
                                context,
                                ok
                                    ? 'Seat reserved atomically!'
                                    : (c.errorMessage ?? 'Could not reserve.'),
                                isSuccess: ok,
                                isError: !ok,
                              );
                              await _load();
                            },
                            icon: const Icon(Icons.check_rounded, size: 16),
                            label: const Text('Reserve Seat'),
                          ),
                        OutlinedButton.icon(
                          onPressed: () async {
                            final ok = await c.checkIn(
                              ride.id!,
                              isDriver
                                  ? CheckInType.pickupArrived
                                  : CheckInType.passengerConfirmed,
                              note: 'Verified from GoSteady Ride Details',
                            );
                            if (!context.mounted) return;
                            showRideSureToast(
                              context,
                              ok ? 'Check-in recorded!' : 'Check-in failed.',
                              isSuccess: ok,
                              isError: !ok,
                            );
                            await _load();
                          },
                          icon: const Icon(Icons.location_on_rounded, size: 16),
                          label: const Text('Check-in'),
                        ),
                        if (isDriver) ...[
                          OutlinedButton.icon(
                            onPressed: () async {
                              final info = await c.reportDelay(ride.id!, 15);
                              if (!context.mounted || info == null) return;
                              showRideSureToast(context, info.message);
                              await _load();
                            },
                            icon: const Icon(Icons.schedule_rounded, size: 16),
                            label: const Text('Report +15m'),
                          ),
                          FilledButton.icon(
                            onPressed: () async {
                              final ok = await c.completeRide(ride.id!);
                              if (!context.mounted) return;
                              showRideSureToast(
                                context,
                                ok ? 'Ride completed!' : 'Failed',
                                isSuccess: ok,
                              );
                              Navigator.pop(context);
                            },
                            icon: const Icon(Icons.flag_rounded, size: 16),
                            label: const Text('Complete'),
                          ),
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: RideSureColors.emergency,
                            ),
                            onPressed: () async {
                              final snap = await c.cancelRide(
                                ride.id!,
                                'Cancelled from Ride Details',
                              );
                              if (!context.mounted || snap == null) return;
                              Navigator.pop(context);
                              widget.onJumpToRecovery?.call();
                            },
                            icon: const Icon(Icons.cancel_rounded, size: 16),
                            label: const Text('Cancel Ride'),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 18),
                  ],

                  // Participants
                  SectionHeader(title: 'Passengers (${_participants.length})'),
                  const SizedBox(height: 8),
                  if (_participants.isEmpty)
                    const EmptyStateCard(
                      icon: Icons.people_outline_rounded,
                      title: 'No passengers yet',
                      message: 'Confirmed commuters will appear here.',
                    )
                  else
                    ..._participants.map(
                      (p) => Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: RideSureColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: RideSureColors.border),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${p.pickupLabel} → ${p.dropLabel}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            StatusPill(
                              label: p.status.name.toUpperCase(),
                              color: p.status == ParticipantStatus.disrupted
                                  ? RideSureColors.emergency
                                  : p.status == ParticipantStatus.recovered ||
                                        p.status == ParticipantStatus.confirmed
                                  ? RideSureColors.emerald
                                  : RideSureColors.mobility,
                              backgroundColor: RideSureColors.background,
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),

                  // Check-in Timeline
                  SectionHeader(title: 'Check-in Timeline (${_checkIns.length})'),
                  const SizedBox(height: 8),
                  if (_checkIns.isEmpty)
                    const Text(
                      'No check-in events recorded yet.',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: RideSureColors.textSecondary,
                      ),
                    )
                  else
                    ..._checkIns.map(
                      (ci) => ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          ci.checkInType == CheckInType.emergencyReport
                              ? Icons.sos_rounded
                              : Icons.verified_rounded,
                          color: ci.checkInType == CheckInType.emergencyReport
                              ? RideSureColors.emergency
                              : RideSureColors.emerald,
                          size: 18,
                        ),
                        title: Text(
                          ci.checkInType.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          '${ci.note ?? "Verified event"} • ${formatShortDate(ci.recordedAt)}',
                          style: const TextStyle(fontSize: 11.5),
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}

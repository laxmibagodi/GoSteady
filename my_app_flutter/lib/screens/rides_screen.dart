// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';
import 'ride_detail_screen.dart';

class RidesScreen extends StatefulWidget {
  final RideSureController controller;
  final VoidCallback onJumpToRecovery;

  const RidesScreen({
    super.key,
    required this.controller,
    required this.onJumpToRecovery,
  });

  @override
  State<RidesScreen> createState() => _RidesScreenState();
}

class _RidesScreenState extends State<RidesScreen> {
  String? _selectedCorridor;
  bool _showMyRides = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.controller.searchRides();
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: RideSureColors.surfaceMuted,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _TabPill(
                              label: 'Discover',
                              active: !_showMyRides,
                              onTap: () => setState(() => _showMyRides = false),
                            ),
                          ),
                          Expanded(
                            child: _TabPill(
                              label: 'My Rides',
                              active: _showMyRides,
                              onTap: () => setState(() => _showMyRides = true),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: () => _openCreateRideSheet(context),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Offer'),
                  ),
                ],
              ),
              if (!_showMyRides) ...[
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _CorridorChip(
                        label: 'All Corridors',
                        selected: _selectedCorridor == null,
                        onTap: () {
                          setState(() => _selectedCorridor = null);
                          c.searchRides();
                        },
                      ),
                      const SizedBox(width: 8),
                      _CorridorChip(
                        label: 'College • UNI-IND-BMS',
                        selected: _selectedCorridor == 'UNI-IND-BMS',
                        onTap: () {
                          setState(() => _selectedCorridor = 'UNI-IND-BMS');
                          c.searchRides(corridorCode: 'UNI-IND-BMS');
                        },
                      ),
                      const SizedBox(width: 8),
                      _CorridorChip(
                        label: 'Office • OFF-KOR-MAN',
                        selected: _selectedCorridor == 'OFF-KOR-MAN',
                        onTap: () {
                          setState(() => _selectedCorridor = 'OFF-KOR-MAN');
                          c.searchRides(corridorCode: 'OFF-KOR-MAN');
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        Expanded(
          child: _showMyRides ? _buildMyRidesList(c) : _buildDiscoverList(c),
        ),
      ],
    );
  }

  Widget _buildDiscoverList(RideSureController c) {
    if (c.isBusy && c.matchResults.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (c.matchResults.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          EmptyStateCard(
            icon: Icons.directions_car_outlined,
            title: 'No matching rides available',
            message:
                'Publish a shared ride or switch corridors to see available commuter matches.',
            actionLabel: 'Create a Ride',
            onAction: () => _openCreateRideSheet(context),
          ),
        ],
      );
    }

    return RefreshIndicator(
      onRefresh: () => c.searchRides(corridorCode: _selectedCorridor),
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 6, 16, 96),
        itemCount: c.matchResults.length,
        itemBuilder: (context, index) {
          final m = c.matchResults[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: RideSureColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: RideSureColors.border),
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
                            m.ride.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                              color: RideSureColors.navy,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${m.driverName} • Trust ${m.driverTrustScore.toStringAsFixed(0)} • ${formatShortDate(m.ride.departureTime)}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: RideSureColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    StatusPill(
                      label: '${m.compatibilityScore.toStringAsFixed(0)}% Match',
                      color: RideSureColors.emerald,
                      backgroundColor: RideSureColors.emeraldSoft,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                RouteCorridorVisual(
                  origin: m.ride.originLabel,
                  destination: m.ride.destinationLabel,
                  corridorCode: m.ride.corridorCode,
                  overlapPct: m.routeOverlapPct,
                  distanceKm: m.ride.distanceKm,
                ),
                const SizedBox(height: 10),
                Text(
                  m.explanation,
                  style: const TextStyle(
                    fontSize: 12,
                    color: RideSureColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    StatusPill(
                      label: '${m.ride.availableSeats} seat(s) free',
                      color: RideSureColors.mobility,
                      backgroundColor: RideSureColors.mobilitySoft,
                      icon: Icons.event_seat_rounded,
                    ),
                    const SizedBox(width: 8),
                    StatusPill(
                      label: '+${m.estimatedDetourKm.toStringAsFixed(1)} km detour',
                      color: RideSureColors.navySoft,
                      backgroundColor: RideSureColors.surfaceMuted,
                    ),
                    const Spacer(),
                    OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => RideDetailScreen(
                              controller: c,
                              ride: m.ride,
                              onJumpToRecovery: widget.onJumpToRecovery,
                            ),
                          ),
                        );
                      },
                      child: const Text('Details'),
                    ),
                    const SizedBox(width: 6),
                    FilledButton(
                      onPressed: c.isBusy
                          ? null
                          : () async {
                              final ok = await c.joinRide(m.ride);
                              if (!context.mounted) return;
                              showRideSureToast(
                                context,
                                ok
                                    ? 'Seat reserved atomically on "${m.ride.title}"!'
                                    : (c.errorMessage ?? 'Could not join ride.'),
                                isSuccess: ok,
                                isError: !ok,
                              );
                            },
                      child: const Text('Join Ride'),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMyRidesList(RideSureController c) {
    final hasAny =
        c.myDriverRides.isNotEmpty || c.myParticipations.isNotEmpty;
    if (!hasAny) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          EmptyStateCard(
            icon: Icons.commute_rounded,
            title: 'No rides yet',
            message: 'Join a ride from Discover or offer your own commute.',
            actionLabel: 'Offer a Ride',
            onAction: () => _openCreateRideSheet(context),
          ),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 96),
      children: [
        if (c.myDriverRides.isNotEmpty) ...[
          const SectionHeader(title: 'Rides You Drive'),
          const SizedBox(height: 8),
          ...c.myDriverRides.map(
            (r) {
              final active =
                  r.status == RideStatus.scheduled ||
                  r.status == RideStatus.confirmed ||
                  r.status == RideStatus.inProgress ||
                  r.status == RideStatus.delayed;
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: RideSureColors.surface,
                  borderRadius: BorderRadius.circular(16),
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
                              fontSize: 15,
                              color: RideSureColors.navy,
                            ),
                          ),
                        ),
                        StatusPill(
                          label: r.status.name.toUpperCase(),
                          color: r.status == RideStatus.cancelled ||
                                  r.status == RideStatus.emergencyCancelled
                              ? RideSureColors.emergency
                              : r.status == RideStatus.completed
                              ? RideSureColors.emerald
                              : RideSureColors.mobility,
                          backgroundColor: RideSureColors.background,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${formatShortDate(r.departureTime)} • ${r.availableSeats}/${r.totalSeats} seats open',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 11,
                        color: RideSureColors.textSecondary,
                      ),
                    ),
                    if (active) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () async {
                              final ok = await c.checkIn(
                                r.id!,
                                CheckInType.pickupArrived,
                                note: 'Arrived at pickup point',
                              );
                              if (!mounted) return;
                              showRideSureToast(
                                context,
                                ok
                                    ? 'Check-in recorded (+1.0 TrustScore)!'
                                    : (c.errorMessage ?? 'Check-in failed.'),
                                isSuccess: ok,
                                isError: !ok,
                              );
                            },
                            icon: const Icon(Icons.location_on_rounded, size: 15),
                            label: const Text('Check-in'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () async {
                              final info = await c.reportDelay(r.id!, 15);
                              if (!mounted || info == null) return;
                              showRideSureToast(context, info.message);
                            },
                            icon: const Icon(Icons.schedule_rounded, size: 15),
                            label: const Text('+15m Delay'),
                          ),
                          FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: RideSureColors.emerald,
                            ),
                            onPressed: () async {
                              final ok = await c.completeRide(r.id!);
                              if (!mounted) return;
                              showRideSureToast(
                                context,
                                ok
                                    ? 'Ride completed & SDG 11 impact logged!'
                                    : (c.errorMessage ?? 'Failed to complete.'),
                                isSuccess: ok,
                                isError: !ok,
                              );
                            },
                            icon: const Icon(Icons.check_rounded, size: 15),
                            label: const Text('Complete'),
                          ),
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: RideSureColors.emergency,
                            ),
                            onPressed: () async {
                              final snap = await c.cancelRide(
                                r.id!,
                                'Cancelled by driver from My Rides',
                              );
                              if (!mounted || snap == null) return;
                              showRideSureToast(
                                context,
                                'Ride cancelled — Zero-Stranding Recovery started!',
                              );
                              widget.onJumpToRecovery();
                            },
                            icon: const Icon(Icons.cancel_rounded, size: 15),
                            label: const Text('Cancel'),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
        ],
        if (c.myParticipations.isNotEmpty) ...[
          const SizedBox(height: 12),
          const SectionHeader(title: 'Rides You Joined'),
          const SizedBox(height: 8),
          ...c.myParticipations.map(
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
                          'Ride #${p.rideId}${p.isBackupReplacement ? " • Backup replacement" : ""}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: RideSureColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      StatusPill(
                        label: p.status.name.toUpperCase(),
                        color: p.status == ParticipantStatus.disrupted
                            ? RideSureColors.emergency
                            : p.status == ParticipantStatus.recovered ||
                                  p.status == ParticipantStatus.completed
                            ? RideSureColors.emerald
                            : RideSureColors.mobility,
                        backgroundColor: RideSureColors.background,
                      ),
                      if (p.status == ParticipantStatus.confirmed)
                        TextButton(
                          onPressed: () async {
                            final ok = await c.checkIn(
                              p.rideId,
                              CheckInType.passengerConfirmed,
                              note: 'Passenger ready at pickup',
                            );
                            if (!mounted) return;
                            showRideSureToast(
                              context,
                              ok ? 'Passenger check-in confirmed!' : 'Failed',
                              isSuccess: ok,
                            );
                          },
                          child: const Text('Check-in'),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  void _openCreateRideSheet(BuildContext context) {
    final titleCtrl = TextEditingController(text: 'Campus Morning Pool');
    final originCtrl = TextEditingController(text: 'Indiranagar Metro');
    final destCtrl = TextEditingController(text: 'BMSIT Campus');
    String corridor = 'UNI-IND-BMS';
    int seats = 3;
    bool recurring = true;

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
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Offer a Shared Ride',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: RideSureColors.navy,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Ride Title'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: corridor,
                  decoration: const InputDecoration(labelText: 'Corridor'),
                  items: const [
                    DropdownMenuItem(
                      value: 'UNI-IND-BMS',
                      child: Text('Indiranagar → BMSIT Campus (College)'),
                    ),
                    DropdownMenuItem(
                      value: 'OFF-KOR-MAN',
                      child: Text('Koramangala → Manyata Tech Park (Office)'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v == null) return;
                    setSheetState(() {
                      corridor = v;
                      if (v == 'OFF-KOR-MAN') {
                        originCtrl.text = 'Koramangala Sony Signal';
                        destCtrl.text = 'Manyata Tech Park';
                      } else {
                        originCtrl.text = 'Indiranagar Metro';
                        destCtrl.text = 'BMSIT Campus';
                      }
                    });
                  },
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: originCtrl,
                        decoration: const InputDecoration(labelText: 'Pickup'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: destCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Destination',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Text('Available seats:'),
                    const Spacer(),
                    IconButton(
                      onPressed: seats > 1
                          ? () => setSheetState(() => seats--)
                          : null,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text(
                      '$seats',
                      style: GoogleFonts.jetBrainsMono(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    IconButton(
                      onPressed: seats < 6
                          ? () => setSheetState(() => seats++)
                          : null,
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: recurring,
                  onChanged: (v) => setSheetState(() => recurring = v),
                  title: const Text('Recurring weekday commute'),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () async {
                    final isOffice = corridor == 'OFF-KOR-MAN';
                    final created = await widget.controller.createRide(
                      title: titleCtrl.text.trim().isEmpty
                          ? 'Shared Commute'
                          : titleCtrl.text.trim(),
                      corridorCode: corridor,
                      originLabel: originCtrl.text,
                      originLat: isOffice ? 12.9369 : 12.9784,
                      originLng: isOffice ? 77.6267 : 77.6408,
                      destinationLabel: destCtrl.text,
                      destinationLat: isOffice ? 13.0458 : 13.1338,
                      destinationLng: isOffice ? 77.6203 : 77.5678,
                      departureTime: DateTime.now().add(
                        const Duration(hours: 2),
                      ),
                      totalSeats: seats,
                      isRecurring: recurring,
                    );
                    if (!context.mounted) return;
                    Navigator.pop(ctx);
                    if (created != null) {
                      showRideSureToast(
                        context,
                        'Published "${created.title}"!',
                        isSuccess: true,
                      );
                      setState(() => _showMyRides = true);
                    }
                  },
                  child: const Text('Publish Ride'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _TabPill({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: active ? RideSureColors.navy : RideSureColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _CorridorChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CorridorChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: RideSureColors.navy,
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: selected ? Colors.white : RideSureColors.navy,
      ),
      backgroundColor: RideSureColors.surface,
      side: const BorderSide(color: RideSureColors.border),
    );
  }
}

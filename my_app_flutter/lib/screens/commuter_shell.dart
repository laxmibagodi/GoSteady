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
import '../widgets/commuter_layout.dart';
import '../widgets/gosteady_map.dart';
import '../widgets/gosteady_widgets.dart';
import 'rescue_network_screen.dart';
import 'ride_detail_screen.dart';
import 'ride_history_screen.dart';
import 'trust_screen.dart';
import 'voice_screen.dart';
import 'zero_stranding_screen.dart';

/// Complete 15-page Commuter Portal using persistent [CommuterSidebar] & [CommuterLayout].
class CommuterShell extends StatefulWidget {
  final RideSureController controller;
  final VoidCallback? onReplayIntro;

  const CommuterShell({
    super.key,
    required this.controller,
    this.onReplayIntro,
  });

  @override
  State<CommuterShell> createState() => _CommuterShellState();
}

class _CommuterShellState extends State<CommuterShell> {
  CommuterNavItem _selected = CommuterNavItem.dashboard;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return AnimatedBuilder(
      animation: c,
      builder: (context, _) {
        final Widget body = switch (_selected) {
          CommuterNavItem.dashboard => _CommuterDashboardPage(
            controller: c,
            onNavigate: (item) => setState(() => _selected = item),
          ),
          CommuterNavItem.findRide => _CommuterFindRidesPage(
            controller: c,
            showMapFirst: true,
            onOpenDetails: (ride) => _openRideDetail(context, c, ride),
          ),
          CommuterNavItem.smartMatching => _CommuterFindRidesPage(
            controller: c,
            showMapFirst: false,
            onOpenDetails: (ride) => _openRideDetail(context, c, ride),
          ),
          CommuterNavItem.myBookings => _CommuterMyBookingsPage(
            controller: c,
            onNavigate: (item) => setState(() => _selected = item),
            onOpenDetails: (ride) => _openRideDetail(context, c, ride),
          ),
          CommuterNavItem.liveTracking => _CommuterLiveTrackingPage(
            controller: c,
            onNavigate: (item) => setState(() => _selected = item),
          ),
          CommuterNavItem.zeroStranding => ZeroStrandingScreen(controller: c),
          CommuterNavItem.backupNetwork => RescueNetworkScreen(controller: c),
          CommuterNavItem.etaAlerts => _CommuterEtaAlertsPage(
            controller: c,
            onNavigate: (item) => setState(() => _selected = item),
          ),
          CommuterNavItem.notifications => _CommuterNotificationsPage(
            controller: c,
          ),
          CommuterNavItem.trustReliability => TrustScreen(controller: c),
          CommuterNavItem.rewardsBadges => _CommuterRewardsPage(controller: c),
          CommuterNavItem.rideHistory => RideHistoryScreen(controller: c),
          CommuterNavItem.emergencySos => _CommuterEmergencyPage(
            controller: c,
            onNavigate: (item) => setState(() => _selected = item),
          ),
          CommuterNavItem.disputesSupport => _CommuterDisputesPage(
            controller: c,
          ),
          CommuterNavItem.profileSettings => _CommuterProfilePage(
            controller: c,
            onReplayIntro: widget.onReplayIntro,
            onNavigate: (item) => setState(() => _selected = item),
          ),
        };

        return CommuterLayout(
          controller: c,
          selected: _selected,
          onSelect: (item) => setState(() => _selected = item),
          onVoiceAssistant: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => VoiceScreen(controller: c)),
          ),
          child: body,
        );
      },
    );
  }

  void _openRideDetail(BuildContext context, RideSureController c, Ride ride) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RideDetailScreen(
          controller: c,
          ride: ride,
          onJumpToRecovery: () {
            Navigator.of(context).pop();
            setState(() => _selected = CommuterNavItem.zeroStranding);
          },
        ),
      ),
    );
  }
}

class _CommuterDashboardPage extends StatelessWidget {
  final RideSureController controller;
  final ValueChanged<CommuterNavItem> onNavigate;

  const _CommuterDashboardPage({
    required this.controller,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final profile = c.profile;
    final trust = c.trustSummary;
    final firstName = (profile?.fullName ?? 'Commuter').split(' ').first;
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? 'Good morning'
        : hour < 17
        ? 'Good afternoon'
        : 'Good evening';

    final myRideIds = c.myParticipations
        .where((p) => p.status != ParticipantStatus.cancelled)
        .map((p) => p.rideId)
        .toSet();
    final upcomingRides = c.activeRides
        .where(
          (r) =>
              myRideIds.contains(r.id) &&
              r.status != RideStatus.completed &&
              r.status != RideStatus.cancelled &&
              r.status != RideStatus.emergencyCancelled,
        )
        .toList();
    final primaryRide = upcomingRides.isNotEmpty
        ? upcomingRides.first
        : (c.activeRides.isNotEmpty ? c.activeRides.first : null);
    final hasDisruption =
        c.activeRecoveries.isNotEmpty || c.pendingRecommendations.isNotEmpty;

    return RefreshIndicator(
      onRefresh: c.loadAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
        children: [
          GoSteadyHeader(
            title: '$greeting, $firstName',
            subtitle: 'Your daily commute, made more reliable.',
            roleLabel: 'COMMUTER',
            roleColor: RideSureColors.mobility,
            isLive: c.isStreamConnected,
          ),
          const SizedBox(height: 14),

          if (hasDisruption) ...[
            InkWell(
              onTap: () => onNavigate(CommuterNavItem.zeroStranding),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: RideSureColors.emergencySoft,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: RideSureColors.emergency.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      color: RideSureColors.emergency,
                      size: 26,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Zero-Stranding Recovery Active',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13.5,
                              color: RideSureColors.emergency,
                            ),
                          ),
                          Text(
                            '${c.pendingRecommendations.length} backup ride(s) ready for your confirmation.',
                            style: const TextStyle(
                              fontSize: 12,
                              color: RideSureColors.navy,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 16,
                      color: RideSureColors.emergency,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],

          if (c.pendingRecommendations.isNotEmpty) ...[
            _ImmediateTop3RecoveryCard(
              recommendations: c.pendingRecommendations.take(3).toList(),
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
              onViewAll: () => onNavigate(CommuterNavItem.zeroStranding),
            ),
            const SizedBox(height: 14),
          ],

          // Summary KPI Grid
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth >= 720 ? 4 : 2;
              return GridView.count(
                crossAxisCount: cols,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: constraints.maxWidth >= 720 ? 1.85 : 1.55,
                children: [
                  AnalyticsCard(
                    label: 'Upcoming Rides',
                    value: '${upcomingRides.length}',
                    icon: Icons.commute_rounded,
                    accent: RideSureColors.mobility,
                  ),
                  AnalyticsCard(
                    label: 'Backup Options',
                    value: '${c.pendingRecommendations.length}',
                    icon: Icons.bolt_rounded,
                    accent: RideSureColors.emerald,
                  ),
                  AnalyticsCard(
                    label: 'TrustScore',
                    value:
                        '${(trust?.currentScore ?? profile?.trustScore ?? 85).toStringAsFixed(0)}/100',
                    delta: profile?.tierBadge,
                    icon: Icons.verified_user_rounded,
                    accent: RideSureColors.cyan,
                  ),
                  AnalyticsCard(
                    label: 'Reward Points',
                    value: '${profile?.rewardPoints ?? 0}',
                    delta: '${trust?.completedRides ?? 0} completed',
                    icon: Icons.emoji_events_rounded,
                    accent: RideSureColors.amber,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 16),

          // Prominent Commute Card
          const SectionHeader(title: "Today's Commute"),
          const SizedBox(height: 8),
          if (primaryRide != null)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: RideSureColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          primaryRide.title,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: RideSureColors.navy,
                          ),
                        ),
                      ),
                      RideStatusChip(status: primaryRide.status),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${primaryRide.originLabel} → ${primaryRide.destinationLabel}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: RideSureColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      StatusPill(
                        label: 'Pickup ${formatShortDate(primaryRide.departureTime)}',
                        color: RideSureColors.mobility,
                        backgroundColor: RideSureColors.mobilitySoft,
                        icon: Icons.schedule_rounded,
                      ),
                      StatusPill(
                        label:
                            'ETA ${formatRideTime(primaryRide.estimatedArrivalTime)}',
                        color: RideSureColors.emerald,
                        backgroundColor: RideSureColors.emeraldSoft,
                        icon: Icons.timer_rounded,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  GoSteadyMap(
                    mapConfig: c.mapConfig,
                    height: 180,
                    pickup: LatLng(primaryRide.originLat, primaryRide.originLng),
                    destination: LatLng(
                      primaryRide.destinationLat,
                      primaryRide.destinationLng,
                    ),
                    routePoints: c.activeMapRoute?.polyline ?? const [],
                    isDisrupted:
                        primaryRide.status == RideStatus.cancelled ||
                        primaryRide.status == RideStatus.emergencyCancelled,
                    badgeLabel: '${primaryRide.corridorCode} • Hyderabad',
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton.icon(
                        onPressed: () =>
                            onNavigate(CommuterNavItem.liveTracking),
                        icon: const Icon(Icons.my_location_rounded, size: 17),
                        label: const Text('Track Driver'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () =>
                            onNavigate(CommuterNavItem.myBookings),
                        icon: const Icon(Icons.visibility_rounded, size: 17),
                        label: const Text('View Ride'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => onNavigate(CommuterNavItem.findRide),
                        icon: const Icon(Icons.search_rounded, size: 17),
                        label: const Text('Find Another Ride'),
                      ),
                      if (primaryRide.id != null &&
                          myRideIds.contains(primaryRide.id))
                        TextButton.icon(
                          onPressed: c.isBusy
                              ? null
                              : () => c.cancelMySeat(primaryRide.id!),
                          icon: const Icon(
                            Icons.cancel_outlined,
                            size: 16,
                            color: RideSureColors.emergency,
                          ),
                          label: const Text('Cancel Booking'),
                        ),
                    ],
                  ),
                ],
              ),
            )
          else
            EmptyStateCard(
              icon: Icons.commute_rounded,
              title: 'No upcoming commute booked',
              message:
                  'Explore verified Hyderabad corridors on the interactive map to book a seat.',
              actionLabel: 'Find a Ride',
              onAction: () => onNavigate(CommuterNavItem.findRide),
            ),

          const SizedBox(height: 16),
          const SectionHeader(title: 'Recent Notifications'),
          const SizedBox(height: 8),
          if (c.notifications.isEmpty)
            const EmptyStateCard(
              icon: Icons.notifications_none_rounded,
              title: 'All caught up',
              message: 'Ride confirmations, ETA alerts and recovery options appear here.',
            )
          else
            ...c.notifications.take(3).map(
              (n) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: RideSureColors.border),
                ),
                child: ListTile(
                  leading: Icon(
                    n.isRead
                        ? Icons.notifications_none_rounded
                        : Icons.notifications_active_rounded,
                    color: RideSureColors.mobility,
                  ),
                  title: Text(n.title),
                  subtitle: Text(n.body),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CommuterFindRidesPage extends StatefulWidget {
  final RideSureController controller;
  final bool showMapFirst;
  final ValueChanged<Ride> onOpenDetails;

  const _CommuterFindRidesPage({
    required this.controller,
    required this.showMapFirst,
    required this.onOpenDetails,
  });

  @override
  State<_CommuterFindRidesPage> createState() => _CommuterFindRidesPageState();
}

class _CommuterFindRidesPageState extends State<_CommuterFindRidesPage> {
  final _pickupCtrl = TextEditingController(text: 'Jubilee Hills Checkpost');
  final _destCtrl = TextEditingController(text: 'IIIT Hyderabad, Gachibowli');
  String _selectedCorridor = 'ALL';
  int _seatsNeeded = 1;
  double _maxDetourKm = 5.0;
  LatLng _pickupPoint = const LatLng(17.4326, 78.4071);
  final LatLng _destPoint = const LatLng(17.4449, 78.3498);
  List<PlaceSuggestion> _suggestions = const [];

  static const _hyderabadHubs = [
    ('Gachibowli', 17.4401, 78.3489),
    ('HITEC City', 17.4435, 78.3772),
    ('Madhapur', 17.4483, 78.3915),
    ('Kondapur', 17.4600, 78.3652),
    ('Jubilee Hills', 17.4326, 78.4071),
    ('Banjara Hills', 17.4156, 78.4347),
    ('Kukatpally', 17.4948, 78.3996),
    ('Miyapur', 17.4968, 78.3614),
    ('Secunderabad', 17.4399, 78.4983),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.controller.searchRides(
        pickupLat: _pickupPoint.latitude,
        pickupLng: _pickupPoint.longitude,
        dropLat: _destPoint.latitude,
        dropLng: _destPoint.longitude,
      );
    });
  }

  @override
  void dispose() {
    _pickupCtrl.dispose();
    _destCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final matches = c.matchResults;
    final route = c.activeMapRoute;
    final pins = matches
        .map((m) => LatLng(m.ride.originLat, m.ride.originLng))
        .toList();

    return RefreshIndicator(
      onRefresh: () => c.searchRides(
        corridorCode: _selectedCorridor == 'ALL' ? null : _selectedCorridor,
        pickupLat: _pickupPoint.latitude,
        pickupLng: _pickupPoint.longitude,
        dropLat: _destPoint.latitude,
        dropLng: _destPoint.longitude,
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
        children: [
          SectionHeader(
            title: widget.showMapFirst
                ? 'Find a Ride — Hyderabad Map'
                : 'Smart Ride Matching',
          ),
          const SizedBox(height: 8),

          if (widget.showMapFirst) ...[
            GoSteadyMap(
              mapConfig: c.mapConfig,
              height: 250,
              pickup: _pickupPoint,
              destination: _destPoint,
              routePoints: route?.polyline ?? const [],
              nearbyRidePins: pins,
              onTapLocation: (pt) {
                setState(() => _pickupPoint = pt);
                _pickupCtrl.text =
                    '${pt.latitude.toStringAsFixed(4)}, ${pt.longitude.toStringAsFixed(4)}';
              },
              badgeLabel: route != null
                  ? '${route.distanceKm.toStringAsFixed(1)} km • ${route.estimatedMinutes} min'
                  : 'Tap map to set pickup • ${matches.length} rides',
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _hyderabadHubs
                    .map(
                      (h) => Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: ActionChip(
                          label: Text(h.$1),
                          onPressed: () {
                            setState(() {
                              _pickupCtrl.text = h.$1;
                              _pickupPoint = LatLng(h.$2, h.$3);
                            });
                            c.calculateRoute(
                              originLat: h.$2,
                              originLng: h.$3,
                              destLat: _destPoint.latitude,
                              destLng: _destPoint.longitude,
                            );
                          },
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 10),
          ],

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: RideSureColors.border),
            ),
            child: Column(
              children: [
                TextField(
                  controller: _pickupCtrl,
                  decoration: InputDecoration(
                    labelText: 'Pickup locality (Hyderabad)',
                    prefixIcon: const Icon(Icons.my_location_rounded),
                    suffixIcon: IconButton(
                      tooltip: 'Autocomplete via Geoapify/Nominatim',
                      icon: const Icon(Icons.search_rounded),
                      onPressed: () async {
                        final res = await c.searchPlaces(_pickupCtrl.text);
                        if (mounted) setState(() => _suggestions = res);
                      },
                    ),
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
                if (_suggestions.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: _suggestions
                        .take(3)
                        .map(
                          (s) => ActionChip(
                            label: Text(
                              s.label,
                              overflow: TextOverflow.ellipsis,
                            ),
                            onPressed: () {
                              setState(() {
                                _pickupCtrl.text = s.label;
                                _pickupPoint = LatLng(s.lat, s.lng);
                                _suggestions = const [];
                              });
                            },
                          ),
                        )
                        .toList(),
                  ),
                ],
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedCorridor,
                        decoration: const InputDecoration(
                          labelText: 'Corridor',
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'ALL',
                            child: Text('All Hyderabad'),
                          ),
                          DropdownMenuItem(
                            value: 'HYD-JUB-IIIT',
                            child: Text('Jubilee → IIIT'),
                          ),
                          DropdownMenuItem(
                            value: 'HYD-BAN-HITEC',
                            child: Text('Banjara → HITEC'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => _selectedCorridor = v);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 100,
                      child: DropdownButtonFormField<int>(
                        initialValue: _seatsNeeded,
                        decoration: const InputDecoration(labelText: 'Seats'),
                        items: const [1, 2, 3]
                            .map(
                              (n) =>
                                  DropdownMenuItem(value: n, child: Text('$n')),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _seatsNeeded = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      'Max detour: ${_maxDetourKm.toStringAsFixed(0)} km',
                      style: const TextStyle(fontSize: 12),
                    ),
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
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => c.calculateRoute(
                          originLat: _pickupPoint.latitude,
                          originLng: _pickupPoint.longitude,
                          destLat: _destPoint.latitude,
                          destLng: _destPoint.longitude,
                        ),
                        icon: const Icon(Icons.alt_route_rounded, size: 18),
                        label: const Text('Calculate Route'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: c.isBusy
                            ? null
                            : () => c.searchRides(
                                corridorCode: _selectedCorridor == 'ALL'
                                    ? null
                                    : _selectedCorridor,
                                pickupLat: _pickupPoint.latitude,
                                pickupLng: _pickupPoint.longitude,
                                dropLat: _destPoint.latitude,
                                dropLng: _destPoint.longitude,
                              ),
                        icon: const Icon(Icons.search_rounded, size: 18),
                        label: const Text('Match Rides'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          if (matches.isEmpty)
            const EmptyStateCard(
              icon: Icons.directions_car_outlined,
              title: 'No matching rides found',
              message: 'Select All Hyderabad or adjust your detour tolerance.',
            )
          else
            ...matches.map((m) {
              final r = m.ride;
              final alreadyJoined = c.myParticipations.any(
                (p) =>
                    p.rideId == r.id && p.status != ParticipantStatus.cancelled,
              );
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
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
                        ProfileAvatar(
                          name: m.driverName,
                          radius: 20,
                          isVerified: true,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                m.driverName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14.5,
                                  color: RideSureColors.navy,
                                ),
                              ),
                              Text(
                                '${r.originLabel} → ${r.destinationLabel}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: RideSureColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        StatusPill(
                          label:
                              '${m.compatibilityScore.toStringAsFixed(0)}% match',
                          color: RideSureColors.emerald,
                          backgroundColor: RideSureColors.emeraldSoft,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      m.explanation,
                      style: const TextStyle(
                        fontSize: 12,
                        color: RideSureColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        StatusPill(
                          label:
                              'Trust ${m.driverTrustScore.toStringAsFixed(0)}',
                          color: RideSureColors.navy,
                          backgroundColor: RideSureColors.background,
                          icon: Icons.verified_user_rounded,
                        ),
                        StatusPill(
                          label: formatShortDate(r.departureTime),
                          color: RideSureColors.mobility,
                          backgroundColor: RideSureColors.mobilitySoft,
                          icon: Icons.schedule_rounded,
                        ),
                        StatusPill(
                          label: '${r.availableSeats} seats left',
                          color: RideSureColors.emerald,
                          backgroundColor: RideSureColors.emeraldSoft,
                          icon: Icons.event_seat_rounded,
                        ),
                        StatusPill(
                          label:
                              '+${m.estimatedDetourKm.toStringAsFixed(1)} km detour',
                          color: RideSureColors.amber,
                          backgroundColor: RideSureColors.amberSoft,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        OutlinedButton(
                          onPressed: () => widget.onOpenDetails(r),
                          child: const Text('View Details'),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FilledButton(
                            onPressed:
                                (alreadyJoined ||
                                    r.availableSeats < _seatsNeeded ||
                                    c.isBusy)
                                ? null
                                : () async {
                                    final ok = await c.joinRide(r);
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            ok
                                                ? 'Booking confirmed on ${r.title}!'
                                                : (c.errorMessage ??
                                                      'Unable to book seat'),
                                          ),
                                        ),
                                      );
                                    }
                                  },
                            child: Text(
                              alreadyJoined
                                  ? 'Already Booked'
                                  : (r.availableSeats < _seatsNeeded
                                        ? 'Full'
                                        : 'Request Seat'),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}

class _CommuterMyBookingsPage extends StatefulWidget {
  final RideSureController controller;
  final ValueChanged<CommuterNavItem> onNavigate;
  final ValueChanged<Ride> onOpenDetails;

  const _CommuterMyBookingsPage({
    required this.controller,
    required this.onNavigate,
    required this.onOpenDetails,
  });

  @override
  State<_CommuterMyBookingsPage> createState() =>
      _CommuterMyBookingsPageState();
}

class _CommuterMyBookingsPageState extends State<_CommuterMyBookingsPage> {
  String _filter = 'upcoming';

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final myRideIds = c.myParticipations.map((p) => p.rideId).toSet();
    final filtered = c.activeRides.where((r) => myRideIds.contains(r.id)).where(
      (r) {
        final part = c.myParticipations.firstWhere((p) => p.rideId == r.id);
        return switch (_filter) {
          'upcoming' =>
            r.status == RideStatus.scheduled || r.status == RideStatus.confirmed,
          'pending' => part.status == ParticipantStatus.requested,
          'active' =>
            r.status == RideStatus.inProgress || r.status == RideStatus.delayed,
          'completed' => r.status == RideStatus.completed,
          _ =>
            r.status == RideStatus.cancelled ||
                r.status == RideStatus.emergencyCancelled,
        };
      },
    ).toList();

    return RefreshIndicator(
      onRefresh: c.loadAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
        children: [
          const SectionHeader(title: 'My Bookings'),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'upcoming', label: Text('Upcoming')),
                ButtonSegment(value: 'pending', label: Text('Pending')),
                ButtonSegment(value: 'active', label: Text('Active')),
                ButtonSegment(value: 'completed', label: Text('Completed')),
                ButtonSegment(value: 'cancelled', label: Text('Cancelled')),
              ],
              selected: {_filter},
              onSelectionChanged: (s) => setState(() => _filter = s.first),
            ),
          ),
          const SizedBox(height: 14),
          if (filtered.isEmpty)
            EmptyStateCard(
              icon: Icons.confirmation_number_outlined,
              title: 'No $_filter bookings',
              message: 'Book a ride from Find a Ride or switch tabs above.',
              actionLabel: 'Find a Ride',
              onAction: () => widget.onNavigate(CommuterNavItem.findRide),
            )
          else
            ...filtered.map(
              (ride) => Container(
                margin: const EdgeInsets.only(bottom: 12),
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
                        Expanded(
                          child: Text(
                            ride.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                              color: RideSureColors.navy,
                            ),
                          ),
                        ),
                        RideStatusChip(status: ride.status),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${ride.originLabel} → ${ride.destinationLabel} • ${formatShortDate(ride.departureTime)}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: RideSureColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton(
                          onPressed: () => widget.onOpenDetails(ride),
                          child: const Text('View Details'),
                        ),
                        FilledButton.tonal(
                          onPressed: () =>
                              widget.onNavigate(CommuterNavItem.liveTracking),
                          child: const Text('Live Tracking'),
                        ),
                        if (ride.status == RideStatus.cancelled ||
                            ride.status == RideStatus.emergencyCancelled)
                          FilledButton(
                            onPressed: () => widget.onNavigate(
                              CommuterNavItem.zeroStranding,
                            ),
                            child: const Text('View Recovery'),
                          )
                        else if (ride.id != null &&
                            ride.status != RideStatus.completed)
                          TextButton(
                            onPressed: c.isBusy
                                ? null
                                : () => c.cancelMySeat(ride.id!),
                            child: const Text(
                              'Cancel',
                              style: TextStyle(color: RideSureColors.emergency),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CommuterLiveTrackingPage extends StatelessWidget {
  final RideSureController controller;
  final ValueChanged<CommuterNavItem> onNavigate;

  const _CommuterLiveTrackingPage({
    required this.controller,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final ride = c.activeRides.isNotEmpty ? c.activeRides.first : null;
    if (ride == null) {
      return Center(
        child: EmptyStateCard(
          icon: Icons.my_location_rounded,
          title: 'No active ride to track',
          message: 'Book a ride first to track the driver approach on the map.',
          actionLabel: 'Find a Ride',
          onAction: () => onNavigate(CommuterNavItem.findRide),
        ),
      );
    }

    final sim = c.driverSimulation?.rideId == ride.id ? c.driverSimulation : null;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        const SectionHeader(title: 'Live Ride Tracking (Hyderabad)'),
        const SizedBox(height: 8),
        GoSteadyMap(
          mapConfig: c.mapConfig,
          height: 280,
          pickup: LatLng(ride.originLat, ride.originLng),
          destination: LatLng(ride.destinationLat, ride.destinationLng),
          routePoints: c.activeMapRoute?.polyline ?? const [],
          nearbyRidePins: sim != null
              ? [LatLng(sim.currentLat, sim.currentLng)]
              : const [],
          isDisrupted:
              ride.status == RideStatus.cancelled ||
              ride.status == RideStatus.emergencyCancelled,
          badgeLabel: sim != null
              ? 'SIMULATED LOCATION • ${sim.statusLabel}'
              : '${ride.corridorCode} • ${ride.status.name.toUpperCase()}',
        ),
        const SizedBox(height: 12),
        if (sim != null)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: RideSureColors.mobilitySoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${sim.statusLabel} • ${sim.remainingDistanceKm} km remaining (~${sim.estimatedMinutes} min)',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: RideSureColors.navy,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  sim.disclaimer,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: RideSureColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            if (ride.id != null) ...[
              FilledButton.icon(
                onPressed: () {
                  if (sim != null) {
                    c.stopDriverApproachSimulation(ride.id!);
                  } else {
                    c.startDriverApproachSimulation(ride.id!);
                  }
                },
                icon: Icon(
                  sim != null ? Icons.stop_rounded : Icons.navigation_rounded,
                ),
                label: Text(
                  sim != null
                      ? 'Stop Simulation'
                      : 'Simulate Driver Approach (SIMULATED LOCATION)',
                ),
              ),
              OutlinedButton.icon(
                onPressed: c.isBusy
                    ? null
                    : () => c.checkIn(
                        ride.id!,
                        CheckInType.pickupArrived,
                        note: 'Commuter at pickup',
                      ),
                icon: const Icon(Icons.pin_drop_rounded),
                label: const Text('Pickup Check-In'),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _CommuterEtaAlertsPage extends StatefulWidget {
  final RideSureController controller;
  final ValueChanged<CommuterNavItem> onNavigate;

  const _CommuterEtaAlertsPage({
    required this.controller,
    required this.onNavigate,
  });

  @override
  State<_CommuterEtaAlertsPage> createState() => _CommuterEtaAlertsPageState();
}

class _CommuterEtaAlertsPageState extends State<_CommuterEtaAlertsPage> {
  RouteEtaInfo? _eta;

  @override
  void initState() {
    super.initState();
    _loadEta();
  }

  Future<void> _loadEta() async {
    final rides = widget.controller.activeRides;
    if (rides.isEmpty || rides.first.id == null) return;
    try {
      final info = await client.eta.getRideEta(rides.first.id!);
      if (mounted) setState(() => _eta = info);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final delayAlerts = widget.controller.notifications
        .where((n) => n.type == NotificationType.delayAlert)
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        const SectionHeader(title: 'ETA & Delay Alerts'),
        const SizedBox(height: 8),
        if (_eta != null)
          ETAWidget(eta: _eta!)
        else
          const EmptyStateCard(
            icon: Icons.schedule_rounded,
            title: 'No active ETA',
            message: 'Book or select an active commute to calculate route ETA.',
          ),
        const SizedBox(height: 16),
        const SectionHeader(title: 'Recent Delay Alerts'),
        const SizedBox(height: 8),
        if (delayAlerts.isEmpty)
          const EmptyStateCard(
            icon: Icons.check_circle_outline_rounded,
            title: 'No active delays reported',
            message: 'Driver-reported delays and severe delay recovery prompts appear here.',
          )
        else
          ...delayAlerts.map(
            (n) => ListTile(
              tileColor: Colors.white,
              leading: const Icon(Icons.warning_amber_rounded, color: RideSureColors.amber),
              title: Text(n.title),
              subtitle: Text(n.body),
              trailing: TextButton(
                onPressed: () => widget.onNavigate(CommuterNavItem.zeroStranding),
                child: const Text('Recovery'),
              ),
            ),
          ),
      ],
    );
  }
}

class _CommuterNotificationsPage extends StatelessWidget {
  final RideSureController controller;
  const _CommuterNotificationsPage({required this.controller});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        Row(
          children: [
            const Expanded(child: SectionHeader(title: 'Notifications')),
            if (c.notifications.any((n) => !n.isRead))
              TextButton(
                onPressed: c.markAllNotificationsRead,
                child: const Text('Mark all read'),
              ),
          ],
        ),
        const SizedBox(height: 8),
        if (c.notifications.isEmpty)
          const EmptyStateCard(
            icon: Icons.notifications_none_rounded,
            title: 'All caught up',
            message: 'Zero-Stranding, ETA and check-in alerts appear here.',
          )
        else
          ...c.notifications.map(
            (n) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: RideSureColors.border),
              ),
              child: ListTile(
                leading: Icon(
                  n.isRead
                      ? Icons.notifications_none_rounded
                      : Icons.notifications_active_rounded,
                  color: n.isRead
                      ? RideSureColors.textSecondary
                      : RideSureColors.mobility,
                ),
                title: Text(n.title),
                subtitle: Text(n.body),
              ),
            ),
          ),
      ],
    );
  }
}

class _CommuterRewardsPage extends StatelessWidget {
  final RideSureController controller;
  const _CommuterRewardsPage({required this.controller});

  @override
  Widget build(BuildContext context) {
    final rewards = controller.rewardsSummary;
    if (rewards == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: RideSureColors.navy,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              const Icon(Icons.emoji_events_rounded, color: Color(0xFFFBBF24), size: 36),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${rewards.rewardPoints} Reward Points',
                      style: GoogleFonts.jetBrainsMono(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '${rewards.tierBadge} • ${rewards.achievements.length} achievements unlocked',
                      style: const TextStyle(color: Colors.white70, fontSize: 12.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const SectionHeader(title: 'Earned Badges'),
        const SizedBox(height: 8),
        if (rewards.achievements.isEmpty)
          const EmptyStateCard(
            icon: Icons.emoji_events_outlined,
            title: 'No badges unlocked yet',
            message: 'Complete shared commutes on time to unlock verified badges.',
          )
        else
          ...rewards.achievements.map(
            (a) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: RewardBadge(
                title: a.title,
                description: a.description,
                unlocked: true,
                points: a.points,
              ),
            ),
          ),
      ],
    );
  }
}

class _CommuterEmergencyPage extends StatelessWidget {
  final RideSureController controller;
  final ValueChanged<CommuterNavItem> onNavigate;

  const _CommuterEmergencyPage({
    required this.controller,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final rideId = c.activeRides.isNotEmpty ? c.activeRides.first.id : null;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        const SectionHeader(title: 'Emergency / SOS & Breakdown Support'),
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
                'Immediate Commuter Safety & Recovery',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                  color: RideSureColors.emergency,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Triggering SOS or reporting a breakdown persists an emergency incident in PostgreSQL, notifies your emergency contact & admin, and launches Zero-Stranding recovery.',
                style: TextStyle(fontSize: 12.5, color: RideSureColors.navy),
              ),
              const SizedBox(height: 12),
              EmergencyActionButton(
                label: 'Trigger Emergency SOS',
                onPressed: () => _showSosDialog(context, c, rideId),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ListTile(
          tileColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: RideSureColors.border),
          ),
          leading: const Icon(Icons.bolt_rounded, color: RideSureColors.emerald),
          title: const Text('Open Zero-Stranding Recovery Center'),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => onNavigate(CommuterNavItem.zeroStranding),
        ),
      ],
    );
  }
}

class _CommuterDisputesPage extends StatefulWidget {
  final RideSureController controller;
  const _CommuterDisputesPage({required this.controller});

  @override
  State<_CommuterDisputesPage> createState() => _CommuterDisputesPageState();
}

class _CommuterDisputesPageState extends State<_CommuterDisputesPage> {
  DisputeCategory _category = DisputeCategory.lateCancellation;
  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final rideId = c.activeRides.isNotEmpty ? c.activeRides.first.id : null;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        const SectionHeader(title: 'Disputes & Support'),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: RideSureColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<DisputeCategory>(
                initialValue: _category,
                decoration: const InputDecoration(labelText: 'Dispute Category'),
                items: DisputeCategory.values
                    .map(
                      (cat) => DropdownMenuItem(
                        value: cat,
                        child: Text(cat.name),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _category = v);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Describe the issue or appeal',
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: (rideId == null || c.isBusy)
                    ? null
                    : () async {
                        if (_descCtrl.text.trim().isEmpty) return;
                        final ok = await c.fileDispute(
                          rideId: rideId,
                          category: _category,
                          description: _descCtrl.text.trim(),
                        );
                        if (ok) _descCtrl.clear();
                      },
                child: const Text('Submit Dispute'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const SectionHeader(title: 'My Disputes'),
        const SizedBox(height: 8),
        if (c.myDisputes.isEmpty)
          const EmptyStateCard(
            icon: Icons.gavel_rounded,
            title: 'No disputes filed',
            message: 'Submitted complaints and appeals appear here with live status.',
          )
        else
          ...c.myDisputes.map(
            (d) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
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
                          '${d.category.name.toUpperCase()} • Ride #${d.rideId}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      StatusPill(
                        label: d.status.name.toUpperCase(),
                        color: RideSureColors.mobility,
                        backgroundColor: RideSureColors.mobilitySoft,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(d.description, style: const TextStyle(fontSize: 12.5)),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _CommuterProfilePage extends StatelessWidget {
  final RideSureController controller;
  final VoidCallback? onReplayIntro;
  final ValueChanged<CommuterNavItem> onNavigate;

  const _CommuterProfilePage({
    required this.controller,
    this.onReplayIntro,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final p = c.profile;
    final trust = c.trustSummary;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: RideSureColors.border),
          ),
          child: Row(
            children: [
              ProfileAvatar(
                name: p?.fullName ?? 'Commuter',
                radius: 28,
                isVerified: p?.isVerified ?? false,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p?.fullName ?? 'Commuter',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        color: RideSureColors.navy,
                      ),
                    ),
                    Text(
                      '${p?.organization ?? 'IIIT Hyderabad'} • ${p?.homeLabel ?? 'Jubilee Hills'}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: RideSureColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    StatusPill(
                      label: p?.tierBadge ?? 'Reliable Commuter',
                      color: RideSureColors.mobility,
                      backgroundColor: RideSureColors.mobilitySoft,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        TrustScoreCard(
          score: trust?.currentScore ?? p?.trustScore ?? 88,
          reliabilityPoints: p?.reliabilityPoints ?? 120,
          badgeTier: p?.tierBadge ?? 'Reliable Commuter',
          completedRides: trust?.completedRides ?? 0,
          subtitle: 'Tap to inspect TrustScore & Reliability',
          onTap: () => onNavigate(CommuterNavItem.trustReliability),
        ),
        const SizedBox(height: 14),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: RideSureColors.border),
          ),
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Push & Stream Notifications'),
                value: p?.notificationsEnabled ?? true,
                onChanged: (v) => c.updateAccountSettings(
                  notificationsEnabled: v,
                  locationSharingConsent: p?.locationSharingConsent ?? false,
                ),
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Share live location during active rides'),
                value: p?.locationSharingConsent ?? false,
                onChanged: (v) => c.updateAccountSettings(
                  notificationsEnabled: p?.notificationsEnabled ?? true,
                  locationSharingConsent: v,
                ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.contact_phone_rounded),
                title: const Text('Emergency Contact'),
                subtitle: Text(
                  '${p?.emergencyContactName ?? 'Not set'} • ${p?.emergencyContactPhone ?? ''}',
                ),
              ),
              if (onReplayIntro != null) ...[
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.play_circle_outline_rounded),
                  title: const Text('Replay GoSteady Intro'),
                  onTap: onReplayIntro,
                ),
              ],
              const Divider(height: 1),
              ListTile(
                leading: const Icon(
                  Icons.logout_rounded,
                  color: RideSureColors.emergency,
                ),
                title: const Text(
                  'Sign Out',
                  style: TextStyle(color: RideSureColors.emergency),
                ),
                onTap: c.signOut,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

void _showSosDialog(
  BuildContext context,
  RideSureController c,
  int? rideId,
) {
  final targetRideId =
      rideId ?? (c.activeRides.isNotEmpty ? c.activeRides.first.id : null);
  final descCtrl = TextEditingController(
    text: 'Need urgent commuter assistance on Hyderabad corridor',
  );
  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Emergency SOS & Recovery'),
      content: TextField(
        controller: descCtrl,
        maxLines: 2,
        decoration: const InputDecoration(labelText: 'Describe the emergency'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: RideSureColors.emergency,
          ),
          onPressed: targetRideId == null
              ? null
              : () async {
                  Navigator.pop(ctx);
                  await c.reportEmergency(
                    rideId: targetRideId,
                    type: DisruptionType.emergencySos,
                    description: descCtrl.text.trim(),
                  );
                },
          child: const Text('Trigger SOS'),
        ),
      ],
    ),
  );
}

class _ImmediateTop3RecoveryCard extends StatelessWidget {
  final List<BackupRideRecommendation> recommendations;
  final bool isBusy;
  final Future<void> Function(int recId, bool accept) onRespond;
  final VoidCallback onViewAll;

  const _ImmediateTop3RecoveryCard({
    required this.recommendations,
    required this.isBusy,
    required this.onRespond,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: RideSureColors.emerald.withValues(alpha: 0.45),
        ),
        boxShadow: [
          BoxShadow(
            color: RideSureColors.navy.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.bolt_rounded,
                color: RideSureColors.emerald,
                size: 22,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Top ${recommendations.length} Backup Drivers Ready',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    color: RideSureColors.navy,
                  ),
                ),
              ),
              TextButton(
                onPressed: onViewAll,
                child: const Text('Recovery Center'),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Your driver cancelled. Choose one of the top-ranked replacement riders below:',
            style: TextStyle(
              fontSize: 12,
              color: RideSureColors.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          ...recommendations.map(
            (rec) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: RideSureColors.background,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: RideSureColors.border),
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
                          style: const TextStyle(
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
                              '${rec.pickupPoint} • ${formatRideTime(rec.departureTime)}',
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
                        label: '${rec.compatibilityScore.toStringAsFixed(0)}%',
                        color: RideSureColors.mobility,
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
                        '${rec.availableSeatsSnapshot} seat(s) • +${rec.additionalDetourKm.toStringAsFixed(1)} km detour',
                        style: const TextStyle(
                          fontSize: 11,
                          color: RideSureColors.textSecondary,
                        ),
                      ),
                      const Spacer(),
                      OutlinedButton(
                        onPressed: isBusy ? null : () => onRespond(rec.id!, false),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: RideSureColors.emergency,
                          side: const BorderSide(color: RideSureColors.emergency),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                        child: const Text('Reject'),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: isBusy ? null : () => onRespond(rec.id!, true),
                        style: FilledButton.styleFrom(
                          backgroundColor: RideSureColors.emerald,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                        ),
                        child: const Text('Accept'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

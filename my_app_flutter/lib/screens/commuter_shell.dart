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
import '../widgets/gosteady_widgets.dart';
import 'rescue_network_screen.dart';
import 'ride_detail_screen.dart';
import 'trust_screen.dart';
import 'voice_screen.dart';
import 'zero_stranding_screen.dart';

/// 5-Tab Commuter Experience:
/// Home | Find Rides | My Commute | Recovery | Profile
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
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return AnimatedBuilder(
      animation: c,
      builder: (context, _) {
        final unread = c.dashboard?.unreadNotificationsCount ?? 0;
        final pendingRecs = c.pendingRecommendations.length;

        final body = switch (_tabIndex) {
          0 => _CommuterHomeTab(
            controller: c,
            onGoToTab: (i) => setState(() => _tabIndex = i),
          ),
          1 => _CommuterFindRidesTab(controller: c),
          2 => _CommuterMyCommuteTab(controller: c),
          3 => ZeroStrandingScreen(controller: c),
          _ => _CommuterProfileTab(
            controller: c,
            onReplayIntro: widget.onReplayIntro,
          ),
        };

        return Scaffold(
          appBar: AppBar(
            titleSpacing: 14,
            title: Row(
              children: [
                const GoSteadyLogo(height: 30),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'GoSteady Commuter',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: RideSureColors.navy,
                      ),
                    ),
                    Text(
                      c.isStreamConnected
                          ? 'Hyderabad • Live Recovery'
                          : 'Hyderabad • Synced',
                      style: const TextStyle(
                        fontSize: 10.5,
                        color: RideSureColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              IconButton(
                tooltip: 'Voice Assistant',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => VoiceScreen(controller: c),
                  ),
                ),
                icon: const Icon(
                  Icons.mic_rounded,
                  color: RideSureColors.aiViolet,
                ),
              ),
              IconButton(
                tooltip: 'Notifications',
                onPressed: () => _openNotifications(context, c),
                icon: Badge(
                  isLabelVisible: unread > 0,
                  label: Text('$unread'),
                  backgroundColor: RideSureColors.emergency,
                  child: const Icon(Icons.notifications_none_rounded),
                ),
              ),
              PopupMenuButton<String>(
                icon: const Icon(Icons.swap_horiz_rounded),
                tooltip: 'Switch Role / Account',
                onSelected: (v) async {
                  if (v == 'sign_out') {
                    await c.signOut();
                  } else {
                    await c.demoSignIn(v);
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: 'driver',
                    child: Text('Switch to Driver (Priya)'),
                  ),
                  PopupMenuItem(
                    value: 'admin',
                    child: Text('Switch to Admin (Rohan)'),
                  ),
                  PopupMenuDivider(),
                  PopupMenuItem(value: 'sign_out', child: Text('Sign out')),
                ],
              ),
            ],
          ),
          body: body,
          bottomNavigationBar: NavigationBar(
            selectedIndex: _tabIndex,
            onDestinationSelected: (i) => setState(() => _tabIndex = i),
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              const NavigationDestination(
                icon: Icon(Icons.search_outlined),
                selectedIcon: Icon(Icons.search_rounded),
                label: 'Find Rides',
              ),
              const NavigationDestination(
                icon: Icon(Icons.commute_outlined),
                selectedIcon: Icon(Icons.commute_rounded),
                label: 'My Commute',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: pendingRecs > 0,
                  label: Text('$pendingRecs'),
                  child: const Icon(Icons.bolt_outlined),
                ),
                selectedIcon: const Icon(Icons.bolt_rounded),
                label: 'Recovery',
              ),
              const NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }

  void _openNotifications(BuildContext context, RideSureController c) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        builder: (ctx, scrollCtrl) => ListView(
          controller: scrollCtrl,
          padding: const EdgeInsets.all(16),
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
            const SizedBox(height: 10),
            if (c.notifications.isEmpty)
              const EmptyStateCard(
                icon: Icons.notifications_none_rounded,
                title: 'All caught up',
                message:
                    'Zero-Stranding, ETA and check-in alerts appear here.',
              )
            else
              ...c.notifications.map(
                (n) => ListTile(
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
          ],
        ),
      ),
    );
  }
}

class _CommuterHomeTab extends StatelessWidget {
  final RideSureController controller;
  final ValueChanged<int> onGoToTab;

  const _CommuterHomeTab({
    required this.controller,
    required this.onGoToTab,
  });

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final profile = c.profile;
    final trust = c.trustSummary;
    final prediction = trust?.latestPrediction;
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

    final nearbyPins = c.activeRides
        .where(
          (r) =>
              r.status == RideStatus.scheduled ||
              r.status == RideStatus.confirmed ||
              r.status == RideStatus.inProgress,
        )
        .take(5)
        .map((r) => LatLng(r.originLat, r.originLng))
        .toList();

    return RefreshIndicator(
      onRefresh: c.loadAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 96),
        children: [
          GoSteadyHeader(
            title: 'Hello, ${profile?.fullName.split(' ').first ?? 'Commuter'}',
            subtitle:
                '${profile?.homeLabel ?? 'Jubilee Hills'} → ${profile?.destinationLabel ?? 'IIIT Hyderabad'}',
            roleLabel: 'COMMUTER',
            roleColor: RideSureColors.mobility,
            isLive: c.isStreamConnected,
          ),
          const SizedBox(height: 14),

          if (hasDisruption) ...[
            InkWell(
              onTap: () => onGoToTab(3),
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

          GoSteadyMap(
            mapConfig: c.mapConfig,
            height: 205,
            pickup: primaryRide != null
                ? LatLng(primaryRide.originLat, primaryRide.originLng)
                : const LatLng(17.4326, 78.4071),
            destination: primaryRide != null
                ? LatLng(primaryRide.destinationLat, primaryRide.destinationLng)
                : const LatLng(17.4449, 78.3498),
            nearbyRidePins: nearbyPins,
            isDisrupted:
                primaryRide?.status == RideStatus.cancelled ||
                primaryRide?.status == RideStatus.emergencyCancelled,
            badgeLabel: primaryRide != null
                ? '${primaryRide.corridorCode} • ${primaryRide.availableSeats} seats'
                : 'Hyderabad Live Corridor Map',
          ),
          const SizedBox(height: 14),

          if (primaryRide != null) ...[
            const SectionHeader(title: "Today's Commute"),
            const SizedBox(height: 8),
            RideCard(
              ride: primaryRide,
              onTap: () => onGoToTab(2),
              trailingAction: TextButton(
                onPressed: () => onGoToTab(2),
                child: const Text('Track Ride →'),
              ),
            ),
          ] else
            EmptyStateCard(
              icon: Icons.commute_rounded,
              title: 'No upcoming commute booked',
              message:
                  'Search verified Hyderabad rides or open the Zero-Stranding Recovery Center.',
              actionLabel: 'Find a Ride',
              onAction: () => onGoToTab(1),
            ),

          if (prediction != null) ...[
            const SizedBox(height: 4),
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
                  Row(
                    children: [
                      const Icon(
                        Icons.psychology_alt_rounded,
                        color: RideSureColors.amber,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Predictive Advisory: ${prediction.riskLevel.name.toUpperCase()} risk',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                            color: RideSureColors.navy,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => onGoToTab(3),
                        child: const Text('Backup Options'),
                      ),
                    ],
                  ),
                  Text(
                    '${prediction.explanation} (Advisory only — does not affect TrustScore.)',
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: RideSureColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 16),
          const SectionHeader(title: 'Quick Actions'),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => onGoToTab(1),
                  icon: const Icon(Icons.search_rounded, size: 18),
                  label: const Text('Find Rides'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => onGoToTab(3),
                  icon: const Icon(Icons.bolt_rounded, size: 18),
                  label: const Text('Recovery'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          EmergencyActionButton(
            label: 'Emergency SOS / Breakdown',
            onPressed: () => _showSosDialog(context, c, primaryRide?.id),
          ),
          const SizedBox(height: 16),

          TrustScoreCard(
            score: trust?.currentScore ?? profile?.trustScore ?? 88,
            reliabilityPoints: profile?.reliabilityPoints ?? 120,
            badgeTier: profile?.tierBadge ?? 'Reliable Commuter',
            completedRides: trust?.completedRides ?? 0,
            subtitle: 'Tap to inspect score breakdown & disputes',
            onTap: () => onGoToTab(4),
          ),
        ],
      ),
    );
  }
}

class _CommuterFindRidesTab extends StatefulWidget {
  final RideSureController controller;
  const _CommuterFindRidesTab({required this.controller});

  @override
  State<_CommuterFindRidesTab> createState() => _CommuterFindRidesTabState();
}

class _CommuterFindRidesTabState extends State<_CommuterFindRidesTab> {
  final _pickupCtrl = TextEditingController(text: 'Jubilee Hills Checkpost');
  final _destCtrl = TextEditingController(text: 'IIIT Hyderabad, Gachibowli');
  String _selectedCorridor = 'ALL';
  int _seatsNeeded = 1;
  List<PlaceSuggestion> _suggestions = const [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.controller.searchRides();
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
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 96),
        children: [
          const SectionHeader(title: 'Find Compatible Rides'),
          const SizedBox(height: 8),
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
                    labelText: 'Pickup location',
                    prefixIcon: const Icon(Icons.my_location_rounded),
                    suffixIcon: IconButton(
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
                              _pickupCtrl.text = s.label;
                              setState(() => _suggestions = const []);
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
                      width: 110,
                      child: DropdownButtonFormField<int>(
                        initialValue: _seatsNeeded,
                        decoration: const InputDecoration(labelText: 'Seats'),
                        items: const [1, 2, 3]
                            .map(
                              (n) => DropdownMenuItem(
                                value: n,
                                child: Text('$n seat${n > 1 ? 's' : ''}'),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _seatsNeeded = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => c.calculateRoute(
                          originLat: 17.4326,
                          originLng: 78.4071,
                          destLat: 17.4449,
                          destLng: 78.3498,
                        ),
                        icon: const Icon(Icons.alt_route_rounded, size: 18),
                        label: const Text('Preview Route'),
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
                              ),
                        icon: const Icon(Icons.search_rounded, size: 18),
                        label: const Text('Search Rides'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          GoSteadyMap(
            mapConfig: c.mapConfig,
            height: 185,
            pickup: const LatLng(17.4326, 78.4071),
            destination: const LatLng(17.4449, 78.3498),
            routePoints: route?.polyline ?? const [],
            nearbyRidePins: pins,
            badgeLabel: route != null
                ? '${route.distanceKm.toStringAsFixed(1)} km • ${route.estimatedMinutes} min'
                : '${matches.length} rides found',
          ),
          const SizedBox(height: 14),

          if (matches.isEmpty)
            const EmptyStateCard(
              icon: Icons.directions_car_outlined,
              title: 'No matching rides yet',
              message:
                  'Try switching corridor to All Hyderabad or tap Search Rides.',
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
                    const SizedBox(height: 10),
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
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed:
                            (alreadyJoined ||
                                r.availableSeats < _seatsNeeded ||
                                c.isBusy)
                            ? null
                            : () async {
                                final ok = await c.joinRide(r);
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        ok
                                            ? 'Seat requested & confirmed on ${r.title}!'
                                            : (c.errorMessage ??
                                                  'Unable to join ride'),
                                      ),
                                    ),
                                  );
                                }
                              },
                        child: Text(
                          alreadyJoined
                              ? 'Already Joined'
                              : (r.availableSeats < _seatsNeeded
                                    ? 'Insufficient Seats'
                                    : 'Request Seat'),
                        ),
                      ),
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

class _CommuterMyCommuteTab extends StatefulWidget {
  final RideSureController controller;
  const _CommuterMyCommuteTab({required this.controller});

  @override
  State<_CommuterMyCommuteTab> createState() => _CommuterMyCommuteTabState();
}

class _CommuterMyCommuteTabState extends State<_CommuterMyCommuteTab> {
  String _filter = 'upcoming';

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final myRideIds = c.myParticipations.map((p) => p.rideId).toSet();
    final myRides = c.activeRides
        .where((r) => myRideIds.contains(r.id))
        .where((r) {
          return switch (_filter) {
            'upcoming' =>
              r.status == RideStatus.scheduled ||
                  r.status == RideStatus.confirmed,
            'active' =>
              r.status == RideStatus.inProgress ||
                  r.status == RideStatus.delayed,
            'completed' => r.status == RideStatus.completed,
            _ =>
              r.status == RideStatus.cancelled ||
                  r.status == RideStatus.emergencyCancelled,
          };
        })
        .toList();

    return RefreshIndicator(
      onRefresh: c.loadAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 96),
        children: [
          const SectionHeader(title: 'My Commute & Live ETA'),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'upcoming', label: Text('Upcoming')),
              ButtonSegment(value: 'active', label: Text('Active')),
              ButtonSegment(value: 'completed', label: Text('Done')),
              ButtonSegment(value: 'cancelled', label: Text('Cancelled')),
            ],
            selected: {_filter},
            onSelectionChanged: (s) => setState(() => _filter = s.first),
          ),
          const SizedBox(height: 14),
          if (myRides.isEmpty)
            EmptyStateCard(
              icon: Icons.directions_bus_outlined,
              title: 'No $_filter rides',
              message:
                  'Join a ride from Find Rides or switch filter tabs above.',
            )
          else
            ...myRides.map(
              (ride) => Container(
                margin: const EdgeInsets.only(bottom: 14),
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
                    Builder(
                      builder: (_) {
                        final sim =
                            c.driverSimulation?.rideId == ride.id
                            ? c.driverSimulation
                            : null;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GoSteadyMap(
                              mapConfig: c.mapConfig,
                              height: 155,
                              pickup: LatLng(ride.originLat, ride.originLng),
                              destination: LatLng(
                                ride.destinationLat,
                                ride.destinationLng,
                              ),
                              nearbyRidePins: sim != null
                                  ? [LatLng(sim.currentLat, sim.currentLng)]
                                  : const [],
                              isDisrupted:
                                  ride.status == RideStatus.cancelled ||
                                  ride.status == RideStatus.emergencyCancelled,
                              badgeLabel: sim != null
                                  ? 'DEMO SIM • ${sim.statusLabel} • ${sim.estimatedMinutes} min'
                                  : '${ride.corridorCode} • Live Route',
                            ),
                            if (sim != null) ...[
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: RideSureColors.mobilitySoft,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  '${sim.statusLabel}: ${sim.remainingDistanceKm} km away (~${sim.estimatedMinutes} min, ${sim.progressPct.toStringAsFixed(0)}%) — ${sim.disclaimer}',
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: RideSureColors.navy,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (ride.id != null)
                          OutlinedButton.icon(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => RideDetailScreen(
                                  controller: c,
                                  ride: ride,
                                ),
                              ),
                            ),
                            icon: const Icon(Icons.info_outline_rounded, size: 16),
                            label: const Text('View Details'),
                          ),
                        if (ride.id != null &&
                            (ride.status == RideStatus.confirmed ||
                                ride.status == RideStatus.inProgress ||
                                ride.status == RideStatus.scheduled)) ...[
                          FilledButton.tonalIcon(
                            onPressed: () {
                              if (c.driverSimulation?.rideId == ride.id) {
                                c.stopDriverApproachSimulation(ride.id!);
                              } else {
                                c.startDriverApproachSimulation(ride.id!);
                              }
                            },
                            icon: Icon(
                              c.driverSimulation?.rideId == ride.id
                                  ? Icons.stop_rounded
                                  : Icons.navigation_rounded,
                              size: 16,
                            ),
                            label: Text(
                              c.driverSimulation?.rideId == ride.id
                                  ? 'Stop Sim'
                                  : 'Simulate Approach (DEMO)',
                            ),
                          ),
                          FilledButton.tonalIcon(
                            onPressed: c.isBusy
                                ? null
                                : () => c.checkIn(
                                    ride.id!,
                                    CheckInType.pickupArrived,
                                    note: 'Commuter at pickup point',
                                  ),
                            icon: const Icon(
                              Icons.pin_drop_rounded,
                              size: 16,
                            ),
                            label: const Text('Pickup Check-In'),
                          ),
                          OutlinedButton.icon(
                            onPressed: c.isBusy
                                ? null
                                : () => _showSosDialog(context, c, ride.id),
                            icon: const Icon(
                              Icons.sos_rounded,
                              size: 16,
                              color: RideSureColors.emergency,
                            ),
                            label: const Text('Emergency'),
                          ),
                          TextButton.icon(
                            onPressed: c.isBusy
                                ? null
                                : () => c.cancelMySeat(ride.id!),
                            icon: const Icon(
                              Icons.cancel_outlined,
                              size: 16,
                              color: RideSureColors.emergency,
                            ),
                            label: const Text('Cancel Seat'),
                          ),
                        ],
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

class _CommuterProfileTab extends StatelessWidget {
  final RideSureController controller;
  final VoidCallback? onReplayIntro;

  const _CommuterProfileTab({
    required this.controller,
    this.onReplayIntro,
  });

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final p = c.profile;
    final trust = c.trustSummary;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 96),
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
          subtitle: 'Tap to open Reliability, Predictions & Disputes',
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => Scaffold(
                appBar: AppBar(title: const Text('Reliability & Disputes')),
                body: TrustScreen(controller: c),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        const SectionHeader(title: 'Settings & Privacy'),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: RideSureColors.border),
          ),
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.groups_rounded, color: RideSureColors.mobility),
                title: const Text('Dynamic Commute Rescue Groups'),
                subtitle: Text('${c.backupGroups.length} corridor group(s) available'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => Scaffold(
                      appBar: AppBar(title: const Text('Rescue Network Groups')),
                      body: RescueNetworkScreen(controller: c),
                    ),
                  ),
                ),
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Share live location during active rides'),
                subtitle: const Text(
                  'Only shared with confirmed driver during active trip',
                ),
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
        decoration: const InputDecoration(
          labelText: 'Describe the emergency',
        ),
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

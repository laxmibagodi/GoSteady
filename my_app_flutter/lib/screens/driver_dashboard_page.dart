// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/driver_layout.dart';
import '../widgets/gosteady_map.dart';
import '../widgets/gosteady_widgets.dart';
import 'ride_detail_screen.dart';

/// Phase 1 Driver Dashboard — 100% backed by Serverpod `getDriverDashboardSummary`
/// and PostgreSQL persistence.
class DriverDashboardPage extends StatelessWidget {
  final RideSureController controller;
  final ValueChanged<DriverNavItem> onNavigate;

  const DriverDashboardPage({
    super.key,
    required this.controller,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final profile = c.profile;
    final summary = c.driverDashboardSummary;
    final firstName = (profile?.fullName ?? 'Driver').split(' ').first;
    final isOnline = summary?.isOnline ?? profile?.isDriverOnline ?? true;
    final unread = c.dashboard?.unreadNotificationsCount ?? 0;

    if (c.isBusy && summary == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final now = DateTime.now();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final dateStr = '${months[now.month - 1]} ${now.day}, ${now.year}';
    final hour = now.hour;
    final greeting = hour < 12
        ? 'Good morning'
        : hour < 17
        ? 'Good afternoon'
        : 'Good evening';

    final nextRide = summary?.nextRide;
    final pendingRequests = summary?.pendingRequests ?? const [];
    final recentEvents = summary?.recentEvents ?? const [];

    return RefreshIndicator(
      onRefresh: c.loadAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 48),
        children: [
          // Dashboard Header
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: RideSureColors.border),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 12,
              spacing: 12,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$greeting, $firstName',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                        color: RideSureColors.navy,
                      ),
                    ),
                    const SizedBox(height: 3),
                    const Text(
                      "Here's your commute activity and driving overview.",
                      style: TextStyle(
                        fontSize: 13,
                        color: RideSureColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      dateStr,
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: RideSureColors.mobility,
                      ),
                    ),
                  ],
                ),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    // Persistent Backend Availability Toggle
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isOnline
                            ? RideSureColors.emeraldSoft
                            : RideSureColors.surfaceMuted,
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(
                          color: isOnline
                              ? RideSureColors.emerald.withValues(alpha: 0.35)
                              : RideSureColors.border,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.circle,
                            size: 9,
                            color: isOnline
                                ? RideSureColors.emerald
                                : RideSureColors.textSecondary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            isOnline ? 'Online' : 'Offline',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: isOnline
                                  ? RideSureColors.emerald
                                  : RideSureColors.textSecondary,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Switch.adaptive(
                            value: isOnline,
                            onChanged: c.isBusy
                                ? null
                                : (val) => c.setDriverAvailability(val),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Notifications',
                      onPressed: () => onNavigate(DriverNavItem.notifications),
                      icon: Badge(
                        isLabelVisible: unread > 0,
                        label: Text('$unread'),
                        backgroundColor: RideSureColors.emergency,
                        child: const Icon(Icons.notifications_none_rounded),
                      ),
                    ),
                    PopupMenuButton<String>(
                      tooltip: 'Profile Menu',
                      onSelected: (v) async {
                        if (v == 'profile') {
                          onNavigate(DriverNavItem.profileSettings);
                        } else if (v == 'logout') {
                          await c.signOut();
                        }
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: 'profile',
                          child: Text('Profile & Settings'),
                        ),
                        PopupMenuDivider(),
                        PopupMenuItem(value: 'logout', child: Text('Logout')),
                      ],
                      child: ProfileAvatar(
                        name: profile?.fullName ?? 'Driver',
                        radius: 19,
                        isVerified: profile?.isVerified ?? false,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // 6 Backend-Driven Summary Cards
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth >= 900
                  ? 3
                  : constraints.maxWidth >= 520
                  ? 2
                  : 2;
              return GridView.count(
                crossAxisCount: cols,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: constraints.maxWidth >= 700 ? 2.2 : 1.55,
                children: [
                  AnalyticsCard(
                    label: 'Active Rides',
                    value: '${summary?.activeRides ?? 0}',
                    icon: Icons.directions_car_rounded,
                    accent: RideSureColors.mobility,
                  ),
                  AnalyticsCard(
                    label: 'Completed Rides',
                    value: '${summary?.completedRides ?? 0}',
                    icon: Icons.task_alt_rounded,
                    accent: RideSureColors.emerald,
                  ),
                  AnalyticsCard(
                    label: 'Available Seats',
                    value: '${summary?.availableSeats ?? 0}',
                    icon: Icons.event_seat_rounded,
                    accent: RideSureColors.cyan,
                  ),
                  AnalyticsCard(
                    label: 'Upcoming Passengers',
                    value: '${summary?.upcomingPassengers ?? 0}',
                    icon: Icons.people_rounded,
                    accent: RideSureColors.navy,
                  ),
                  AnalyticsCard(
                    label: 'TrustScore',
                    value:
                        '${(summary?.trustScore ?? profile?.trustScore ?? 80).toStringAsFixed(0)}/100',
                    delta: summary?.tierBadge ?? profile?.tierBadge,
                    icon: Icons.verified_user_rounded,
                    accent: RideSureColors.emerald,
                  ),
                  AnalyticsCard(
                    label: 'Reward Points',
                    value:
                        '${summary?.rewardPoints ?? profile?.rewardPoints ?? 0}',
                    icon: Icons.emoji_events_rounded,
                    accent: RideSureColors.amber,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 18),

          // Today's Ride
          const SectionHeader(title: "Today's Ride"),
          const SizedBox(height: 8),
          if (nextRide == null)
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: RideSureColors.border),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.route_rounded,
                    size: 40,
                    color: RideSureColors.mobility,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'No commute scheduled yet.',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: RideSureColors.navy,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Publish your Hyderabad commute corridor so verified commuters can request seats.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: RideSureColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: () => onNavigate(DriverNavItem.publishRide),
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Publish Your First Ride'),
                  ),
                ],
              ),
            )
          else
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
                          nextRide.title,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: RideSureColors.navy,
                          ),
                        ),
                      ),
                      RideStatusChip(status: nextRide.status),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${nextRide.originLabel} → ${nextRide.destinationLabel}',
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
                        label: formatShortDate(nextRide.departureTime),
                        color: RideSureColors.mobility,
                        backgroundColor: RideSureColors.mobilitySoft,
                        icon: Icons.schedule_rounded,
                      ),
                      StatusPill(
                        label:
                            '${nextRide.totalSeats - nextRide.availableSeats}/${nextRide.totalSeats} booked • ${nextRide.availableSeats} open',
                        color: RideSureColors.emerald,
                        backgroundColor: RideSureColors.emeraldSoft,
                        icon: Icons.event_seat_rounded,
                      ),
                      StatusPill(
                        label:
                            '${nextRide.distanceKm.toStringAsFixed(1)} km • ${nextRide.estimatedArrivalTime.difference(nextRide.departureTime).inMinutes} min',
                        color: RideSureColors.navy,
                        backgroundColor: RideSureColors.background,
                        icon: Icons.alt_route_rounded,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  GoSteadyMap(
                    mapConfig: c.mapConfig,
                    height: 175,
                    pickup: LatLng(nextRide.originLat, nextRide.originLng),
                    destination: LatLng(
                      nextRide.destinationLat,
                      nextRide.destinationLng,
                    ),
                    routePoints: c.activeMapRoute?.polyline ?? const [],
                    badgeLabel: '${nextRide.corridorCode} • Route Preview',
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton.tonalIcon(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => RideDetailScreen(
                              controller: c,
                              ride: nextRide,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.visibility_rounded, size: 17),
                        label: const Text('View Ride Details'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () =>
                            onNavigate(DriverNavItem.confirmedPassengers),
                        icon: const Icon(Icons.groups_rounded, size: 17),
                        label: const Text('Manage Passengers'),
                      ),
                      if (nextRide.id != null &&
                          nextRide.status != RideStatus.completed &&
                          nextRide.status != RideStatus.cancelled)
                        OutlinedButton.icon(
                          onPressed: c.isBusy
                              ? null
                              : () => c.completeRide(nextRide.id!),
                          icon: const Icon(Icons.check_circle_outline_rounded, size: 17),
                          label: const Text('Complete Ride'),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          const SizedBox(height: 18),

          // Passenger Requests Preview
          const SectionHeader(title: 'Passenger Requests Preview'),
          const SizedBox(height: 8),
          if (pendingRequests.isEmpty)
            const EmptyStateCard(
              icon: Icons.inbox_rounded,
              title: 'No pending passenger requests',
              message:
                  'New commuter seat requests on your published rides will appear here.',
            )
          else
            ...pendingRequests.map(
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
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Commuter #${req.passengerId} • Ride #${req.rideId}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                              color: RideSureColors.navy,
                            ),
                          ),
                        ),
                        StatusPill(
                          label: req.status.name.toUpperCase(),
                          color: RideSureColors.amber,
                          backgroundColor: RideSureColors.amberSoft,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${req.pickupLabel} → ${req.dropLabel} • Requested ${formatShortDate(req.requestedAt)}',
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
                        if (req.id != null) ...[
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
                        TextButton(
                          onPressed: () =>
                              onNavigate(DriverNavItem.passengerRequests),
                          child: const Text('View Details'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 18),

          // TrustScore Preview
          const SectionHeader(title: 'TrustScore Preview'),
          const SizedBox(height: 8),
          TrustScoreCard(
            score: summary?.trustScore ?? profile?.trustScore ?? 80,
            reliabilityPoints:
                summary?.reliabilityPoints ?? profile?.reliabilityPoints ?? 120,
            badgeTier:
                summary?.tierBadge ?? profile?.tierBadge ?? 'New Partner',
            completedRides: summary?.completedRides ?? 0,
            subtitle:
                '${summary?.onTimeRidesCount ?? 0} on-time rides (${(summary?.onTimePct ?? 100).toStringAsFixed(0)}%)',
            onTap: () => onNavigate(DriverNavItem.trustReliability),
          ),
          if (recentEvents.isNotEmpty) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: RideSureColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Recent Verified Reliability Events',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: RideSureColors.navy,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...recentEvents.take(3).map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Icon(
                            e.delta >= 0
                                ? Icons.arrow_upward_rounded
                                : Icons.arrow_downward_rounded,
                            size: 15,
                            color: e.delta >= 0
                                ? RideSureColors.emerald
                                : RideSureColors.emergency,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              e.reason,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                color: RideSureColors.textSecondary,
                              ),
                            ),
                          ),
                          Text(
                            '${e.delta >= 0 ? '+' : ''}${e.delta.toStringAsFixed(1)}',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: e.delta >= 0
                                  ? RideSureColors.emerald
                                  : RideSureColors.emergency,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 18),

          // Weekly Activity
          const SectionHeader(title: 'Weekly Activity'),
          const SizedBox(height: 8),
          _WeeklyActivityCard(summary: summary),
          const SizedBox(height: 18),

          // Quick Actions
          const SectionHeader(title: 'Quick Actions'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              FilledButton.icon(
                onPressed: () => onNavigate(DriverNavItem.publishRide),
                icon: const Icon(Icons.add_road_rounded, size: 17),
                label: const Text('Publish a Ride'),
              ),
              OutlinedButton.icon(
                onPressed: () => onNavigate(DriverNavItem.myRides),
                icon: const Icon(Icons.directions_car_rounded, size: 17),
                label: const Text('View My Rides'),
              ),
              OutlinedButton.icon(
                onPressed: () => onNavigate(DriverNavItem.passengerRequests),
                icon: const Icon(Icons.person_add_alt_1_rounded, size: 17),
                label: const Text('Passenger Requests'),
              ),
              OutlinedButton.icon(
                onPressed: () => onNavigate(DriverNavItem.liveTracking),
                icon: const Icon(Icons.my_location_rounded, size: 17),
                label: const Text('View Live Tracking'),
              ),
              OutlinedButton.icon(
                onPressed: () => onNavigate(DriverNavItem.etaDelays),
                icon: const Icon(Icons.schedule_rounded, size: 17),
                label: const Text('Report Delay'),
              ),
              EmergencyActionButton(
                label: 'Emergency / SOS',
                onPressed: () => onNavigate(DriverNavItem.emergencySos),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WeeklyActivityCard extends StatelessWidget {
  final DriverDashboardSummary? summary;

  const _WeeklyActivityCard({required this.summary});

  @override
  Widget build(BuildContext context) {
    final completed = summary?.weeklyCompleted ?? List<int>.filled(7, 0);
    final cancelled = summary?.weeklyCancelled ?? List<int>.filled(7, 0);
    final bookings = summary?.weeklyBookings ?? List<int>.filled(7, 0);
    final hasAny =
        completed.any((v) => v > 0) ||
        cancelled.any((v) => v > 0) ||
        bookings.any((v) => v > 0);

    if (!hasAny) {
      return const EmptyStateCard(
        icon: Icons.bar_chart_rounded,
        title: 'Insufficient weekly data yet',
        message:
            'Complete or schedule rides this week to see your completed, cancelled, and booking trends.',
      );
    }

    int maxVal = 1;
    for (var i = 0; i < 7; i++) {
      final t = completed[i] + cancelled[i] + bookings[i];
      if (t > maxVal) maxVal = t;
    }

    const labels = ['D-6', 'D-5', 'D-4', 'D-3', 'D-2', 'Yest', 'Today'];

    return Container(
      padding: const EdgeInsets.all(16),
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
              const Text(
                '7-Day Ride & Booking Breakdown',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13.5,
                  color: RideSureColors.navy,
                ),
              ),
              const Spacer(),
              Text(
                '${(summary?.onTimePct ?? 100).toStringAsFixed(0)}% On-Time',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: RideSureColors.emerald,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 110,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 18,
                          height:
                              12 +
                              ((completed[i] + bookings[i]) / maxVal) * 68,
                          decoration: BoxDecoration(
                            color: cancelled[i] > 0
                                ? RideSureColors.amber
                                : RideSureColors.emerald,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          labels[i],
                          style: const TextStyle(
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
        ],
      ),
    );
  }
}

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';

import '../theme/gosteady_themes.dart';
import '../theme/ridesure_theme.dart';
import 'common_widgets.dart';

/// Top role-aware GoSteady header bar widget.
class GoSteadyHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String roleLabel;
  final Color roleColor;
  final bool isLive;

  const GoSteadyHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.roleLabel,
    required this.roleColor,
    this.isLive = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12.5,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? GoSteadyThemes.adminTextSecondary
                      : RideSureColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        StatusPill(
          label: isLive ? '$roleLabel • LIVE' : roleLabel,
          color: roleColor,
          backgroundColor: roleColor.withValues(alpha: 0.12),
          icon: Icons.circle,
        ),
      ],
    );
  }
}

/// Circular avatar with initials + optional verified check badge.
class ProfileAvatar extends StatelessWidget {
  final String name;
  final double radius;
  final bool isVerified;
  final Color? backgroundColor;

  const ProfileAvatar({
    super.key,
    required this.name,
    this.radius = 22,
    this.isVerified = false,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final initials = name
        .split(' ')
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0].toUpperCase())
        .join();
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: backgroundColor ?? RideSureColors.navy,
          child: Text(
            initials.isEmpty ? 'G' : initials,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: radius * 0.62,
            ),
          ),
        ),
        if (isVerified)
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.verified_rounded,
                size: 14,
                color: RideSureColors.emerald,
              ),
            ),
          ),
      ],
    );
  }
}

/// Circular TrustScore gauge card (0-100) with Reliability Badge & points.
class TrustScoreCard extends StatelessWidget {
  final double score;
  final int reliabilityPoints;
  final String badgeTier;
  final int completedRides;
  final String? subtitle;
  final VoidCallback? onTap;

  const TrustScoreCard({
    super.key,
    required this.score,
    required this.reliabilityPoints,
    required this.badgeTier,
    required this.completedRides,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = (score / 100.0).clamp(0.0, 1.0);
    final ringColor = score >= 85
        ? RideSureColors.emeraldBright
        : score >= 65
        ? RideSureColors.amber
        : RideSureColors.emergency;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: RideSureColors.navy,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 78,
              height: 78,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                    value: clamped,
                    strokeWidth: 7.5,
                    backgroundColor: Colors.white.withValues(alpha: 0.16),
                    color: ringColor,
                  ),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          score.toStringAsFixed(0),
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          '/100',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 10,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        'TrustScore',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      ReliabilityBadge(tier: badgeTier),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle ??
                        '$reliabilityPoints pts • $completedRides verified rides',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              const Icon(Icons.chevron_right_rounded, color: Colors.white70),
          ],
        ),
      ),
    );
  }
}

class ReliabilityBadge extends StatelessWidget {
  final String tier;
  const ReliabilityBadge({super.key, required this.tier});

  @override
  Widget build(BuildContext context) {
    final isGold = tier.toLowerCase().contains('gold');
    final isSilver = tier.toLowerCase().contains('silver');
    final color = isGold
        ? const Color(0xFFFBBF24)
        : isSilver
        ? const Color(0xFF93C5FD)
        : const Color(0xFF34D399);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.workspace_premium_rounded, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            tier,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class RewardBadge extends StatelessWidget {
  final String title;
  final String description;
  final bool unlocked;
  final int points;
  final IconData icon;

  const RewardBadge({
    super.key,
    required this.title,
    required this.description,
    required this.unlocked,
    required this.points,
    this.icon = Icons.emoji_events_rounded,
  });

  @override
  Widget build(BuildContext context) {
    final accent = unlocked
        ? RideSureColors.emerald
        : RideSureColors.textSecondary;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: unlocked ? RideSureColors.emeraldSoft : RideSureColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: unlocked
              ? RideSureColors.emerald.withValues(alpha: 0.35)
              : RideSureColors.border,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: unlocked
                  ? RideSureColors.emerald
                  : RideSureColors.surfaceMuted,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              size: 20,
              color: unlocked ? Colors.white : RideSureColors.textSecondary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                    color: RideSureColors.navy,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: RideSureColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          StatusPill(
            label: unlocked ? '+$points PTS' : 'LOCKED',
            color: accent,
            backgroundColor: Colors.white,
          ),
        ],
      ),
    );
  }
}

class RideStatusChip extends StatelessWidget {
  final RideStatus status;
  const RideStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final (color, bg, label) = switch (status) {
      RideStatus.scheduled => (
        RideSureColors.mobility,
        RideSureColors.mobilitySoft,
        'SCHEDULED',
      ),
      RideStatus.confirmed => (
        RideSureColors.emerald,
        RideSureColors.emeraldSoft,
        'CONFIRMED',
      ),
      RideStatus.inProgress => (
        RideSureColors.cyan,
        RideSureColors.mobilitySoft,
        'ON THE WAY',
      ),
      RideStatus.delayed => (
        RideSureColors.amber,
        RideSureColors.amberSoft,
        'DELAYED',
      ),
      RideStatus.completed => (
        RideSureColors.emerald,
        RideSureColors.emeraldSoft,
        'COMPLETED',
      ),
      RideStatus.cancelled => (
        RideSureColors.emergency,
        RideSureColors.emergencySoft,
        'CANCELLED',
      ),
      RideStatus.emergencyCancelled => (
        RideSureColors.emergency,
        RideSureColors.emergencySoft,
        'EMERGENCY',
      ),
    };
    return StatusPill(label: label, color: color, backgroundColor: bg);
  }
}

class ETAWidget extends StatelessWidget {
  final RouteEtaInfo eta;
  const ETAWidget({super.key, required this.eta});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: eta.isDelayed
            ? RideSureColors.amberSoft
            : RideSureColors.mobilitySoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: (eta.isDelayed ? RideSureColors.amber : RideSureColors.mobility)
              .withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            eta.isDelayed ? Icons.schedule_rounded : Icons.navigation_rounded,
            color: eta.isDelayed
                ? RideSureColors.amber
                : RideSureColors.mobility,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Arriving in ~${eta.estimatedMinutes} min (estimated)',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                    color: RideSureColors.navy,
                  ),
                ),
                Text(
                  '${eta.distanceKm.toStringAsFixed(1)} km • ${eta.providerName}',
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: RideSureColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          StatusPill(
            label: formatRideTime(eta.estimatedArrivalTime),
            color: eta.isDelayed
                ? RideSureColors.amber
                : RideSureColors.mobility,
            backgroundColor: Colors.white,
          ),
        ],
      ),
    );
  }
}

class RideCard extends StatelessWidget {
  final Ride ride;
  final String? subtitle;
  final Widget? trailingAction;
  final VoidCallback? onTap;

  const RideCard({
    super.key,
    required this.ride,
    this.subtitle,
    this.trailingAction,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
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
                        ride.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14.5,
                          color: RideSureColors.navy,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle ??
                            '${ride.originLabel} → ${ride.destinationLabel}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: RideSureColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                RideStatusChip(status: ride.status),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                StatusPill(
                  label: formatShortDate(ride.departureTime),
                  color: RideSureColors.navySoft,
                  backgroundColor: RideSureColors.background,
                  icon: Icons.schedule_rounded,
                ),
                StatusPill(
                  label: '${ride.availableSeats}/${ride.totalSeats} seats',
                  color: RideSureColors.emerald,
                  backgroundColor: RideSureColors.emeraldSoft,
                  icon: Icons.event_seat_rounded,
                ),
                ?trailingAction,
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class RouteCard extends StatelessWidget {
  final String origin;
  final String destination;
  final String corridorCode;
  final String scheduleLabel;

  const RouteCard({
    super.key,
    required this.origin,
    required this.destination,
    required this.corridorCode,
    required this.scheduleLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: RideSureColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: RideSureColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RouteCorridorVisual(
            origin: origin,
            destination: destination,
            corridorCode: corridorCode,
          ),
          const SizedBox(height: 8),
          Text(
            scheduleLabel,
            style: const TextStyle(
              fontSize: 12,
              color: RideSureColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class BackupRideCard extends StatelessWidget {
  final BackupRideRecommendation rec;
  final bool canRespond;
  final bool isBusy;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const BackupRideCard({
    super.key,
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
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: accepted
            ? RideSureColors.emeraldSoft
            : RideSureColors.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: accepted
              ? RideSureColors.emerald.withValues(alpha: 0.45)
              : RideSureColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ProfileAvatar(name: rec.driverName, radius: 18, isVerified: true),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      rec.driverName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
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
          const SizedBox(height: 10),
          Row(
            children: [
              StatusPill(
                label: '${rec.availableSeatsSnapshot} seats',
                color: RideSureColors.navySoft,
                backgroundColor: Colors.white,
              ),
              const SizedBox(width: 6),
              StatusPill(
                label: '+${rec.additionalDetourKm.toStringAsFixed(1)} km detour',
                color: RideSureColors.navySoft,
                backgroundColor: Colors.white,
              ),
              const Spacer(),
              if (canRespond) ...[
                TextButton(
                  onPressed: isBusy ? null : onReject,
                  child: const Text('Decline'),
                ),
                const SizedBox(width: 4),
                FilledButton(
                  onPressed: isBusy ? null : onAccept,
                  child: const Text('Accept Ride'),
                ),
              ] else
                StatusPill(
                  label: rec.status.name.toUpperCase(),
                  color: accepted
                      ? RideSureColors.emerald
                      : RideSureColors.textSecondary,
                  backgroundColor: Colors.white,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class CancellationTimeline extends StatelessWidget {
  final List<TrustScoreHistory> events;
  const CancellationTimeline({super.key, required this.events});

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return const EmptyStateCard(
        icon: Icons.event_available_rounded,
        title: 'Clean reliability record',
        message: 'No verified cancellations or disruptions on file.',
      );
    }
    return Column(
      children: events
          .map(
            (e) => Container(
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
                    label: e.delta == 0
                        ? 'WAIVED'
                        : '${e.delta > 0 ? "+" : ""}${e.delta.toStringAsFixed(1)}',
                    color: e.delta > 0
                        ? RideSureColors.emerald
                        : e.delta < 0
                        ? RideSureColors.emergency
                        : RideSureColors.cyan,
                    backgroundColor: e.delta > 0
                        ? RideSureColors.emeraldSoft
                        : e.delta < 0
                        ? RideSureColors.emergencySoft
                        : RideSureColors.mobilitySoft,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          e.reason,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: RideSureColors.navy,
                          ),
                        ),
                        Text(
                          formatShortDate(e.createdAt),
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
          )
          .toList(),
    );
  }
}

class AnalyticsCard extends StatelessWidget {
  final String label;
  final String value;
  final String? delta;
  final IconData icon;
  final Color accent;
  final bool darkMode;

  const AnalyticsCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.accent,
    this.delta,
    this.darkMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: darkMode ? GoSteadyThemes.adminSurface : RideSureColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: darkMode ? GoSteadyThemes.adminBorder : RideSureColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 17, color: accent),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: darkMode
                        ? GoSteadyThemes.adminTextSecondary
                        : RideSureColors.textSecondary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: darkMode
                  ? GoSteadyThemes.adminTextPrimary
                  : RideSureColors.navy,
            ),
          ),
          if (delta != null) ...[
            const SizedBox(height: 2),
            Text(
              delta!,
              style: TextStyle(fontSize: 11, color: accent),
            ),
          ],
        ],
      ),
    );
  }
}

class EmergencyActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const EmergencyActionButton({
    super.key,
    this.label = 'Emergency SOS / Breakdown',
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: RideSureColors.emergency,
        foregroundColor: Colors.white,
      ),
      onPressed: onPressed,
      icon: const Icon(Icons.sos_rounded, size: 18),
      label: Text(label),
    );
  }
}

class LoadingSkeleton extends StatelessWidget {
  final double height;
  const LoadingSkeleton({super.key, this.height = 84});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: RideSureColors.surfaceMuted,
        borderRadius: BorderRadius.circular(14),
      ),
    );
  }
}

class ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  const ErrorState({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return EmptyStateCard(
      icon: Icons.error_outline_rounded,
      title: 'Something went wrong',
      message: message,
      actionLabel: onRetry != null ? 'Retry' : null,
      onAction: onRetry,
    );
  }
}

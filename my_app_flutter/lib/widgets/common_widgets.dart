// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/ridesure_theme.dart';

/// Displays the official uploaded GoSteady logo preserving its original
/// proportions, colors, wordmark, and tagline.
class GoSteadyLogo extends StatelessWidget {
  final double height;
  final double? width;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const GoSteadyLogo({
    super.key,
    this.height = 120,
    this.width,
    this.fit = BoxFit.contain,
    this.borderRadius,
  });

  static const String assetPath = 'assets/images/gosteady_logo.jpg';

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      assetPath,
      height: height,
      width: width,
      fit: fit,
      errorBuilder: (_, _, _) => const Text(
        'GoSteady',
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: RideSureColors.navy,
        ),
      ),
    );
    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: image);
    }
    return image;
  }
}

class StatusPill extends StatelessWidget {
  final String label;
  final Color color;
  final Color backgroundColor;
  final IconData? icon;

  const StatusPill({
    super.key,
    required this.label,
    required this.color,
    required this.backgroundColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color accent;
  final String? subtitle;

  const MetricCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.accent,
    this.subtitle,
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, size: 16, color: accent),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: RideSureColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: RideSureColors.navy,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 3),
            Text(
              subtitle!,
              style: const TextStyle(
                fontSize: 11,
                color: RideSureColors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: RideSureColors.navy,
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              foregroundColor: RideSureColors.mobility,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              actionLabel!,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
      ],
    );
  }
}

/// Visual corridor mini-map card showing origin -> waypoints -> destination.
class RouteCorridorVisual extends StatelessWidget {
  final String origin;
  final String destination;
  final String corridorCode;
  final double? overlapPct;
  final double? distanceKm;
  final bool isDisrupted;

  const RouteCorridorVisual({
    super.key,
    required this.origin,
    required this.destination,
    required this.corridorCode,
    this.overlapPct,
    this.distanceKm,
    this.isDisrupted = false,
  });

  @override
  Widget build(BuildContext context) {
    final lineColor = isDisrupted
        ? RideSureColors.emergency
        : RideSureColors.mobility;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDisrupted
            ? RideSureColors.emergencySoft
            : RideSureColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDisrupted
              ? RideSureColors.emergency.withValues(alpha: 0.3)
              : RideSureColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatusPill(
                label: corridorCode,
                color: lineColor,
                backgroundColor: Colors.white,
                icon: Icons.route_rounded,
              ),
              const Spacer(),
              if (overlapPct != null)
                Text(
                  '${overlapPct!.toStringAsFixed(0)}% match',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: RideSureColors.emerald,
                  ),
                ),
              if (distanceKm != null) ...[
                if (overlapPct != null) const SizedBox(width: 8),
                Text(
                  '${distanceKm!.toStringAsFixed(1)} km est.',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 11,
                    color: RideSureColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 22,
            width: double.infinity,
            child: CustomPaint(
              painter: _CorridorPainter(color: lineColor),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  origin,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: RideSureColors.navy,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  destination,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: RideSureColors.navy,
                  ),
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CorridorPainter extends CustomPainter {
  final Color color;
  const _CorridorPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;
    final linePaint = Paint()
      ..color = color.withValues(alpha: 0.35)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final activePaint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(10, y), Offset(size.width - 10, y), linePaint);
    canvas.drawLine(Offset(10, y), Offset(size.width * 0.72, y), activePaint);

    // Mid-corridor backup nodes
    final nodePaint = Paint()..color = Colors.white;
    final nodeBorder = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (final frac in [0.35, 0.65]) {
      final p = Offset(size.width * frac, y);
      canvas.drawCircle(p, 4.5, nodePaint);
      canvas.drawCircle(p, 4.5, nodeBorder);
    }

    // Origin dot
    canvas.drawCircle(Offset(10, y), 6, Paint()..color = color);
    // Destination dot
    canvas.drawCircle(
      Offset(size.width - 10, y),
      6,
      Paint()..color = RideSureColors.emerald,
    );
  }

  @override
  bool shouldRepaint(covariant _CorridorPainter oldDelegate) =>
      oldDelegate.color != color;
}

class EmptyStateCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const EmptyStateCard({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: RideSureColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: RideSureColors.border),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: RideSureColors.surfaceMuted,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, size: 28, color: RideSureColors.navySoft),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: RideSureColors.navy,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            message,
            style: const TextStyle(
              fontSize: 13,
              color: RideSureColors.textSecondary,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 14),
            OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ),
    );
  }
}

String formatRideTime(DateTime dt) {
  final local = dt.toLocal();
  final h = local.hour;
  final m = local.minute.toString().padLeft(2, '0');
  final period = h >= 12 ? 'PM' : 'AM';
  final h12 = h == 0 ? 12 : (h > 12 ? h - 12 : h);
  return '$h12:$m $period';
}

String formatShortDate(DateTime dt) {
  final local = dt.toLocal();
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
  return '${months[local.month - 1]} ${local.day}, ${formatRideTime(local)}';
}

void showRideSureToast(
  BuildContext context,
  String message, {
  bool isError = false,
  bool isSuccess = false,
}) {
  final bg = isError
      ? RideSureColors.emergency
      : isSuccess
      ? RideSureColors.emerald
      : RideSureColors.navy;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: bg,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
}

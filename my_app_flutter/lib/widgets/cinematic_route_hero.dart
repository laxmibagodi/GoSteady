import 'dart:math' as math;
import 'dart:ui';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Lightweight, 60fps animated urban corridor visualization for the GoSteady
/// landing hero. Clearly labelled as an illustrative corridor preview.
class CinematicRouteHero extends StatefulWidget {
  final double height;

  const CinematicRouteHero({super.key, this.height = 240});

  @override
  State<CinematicRouteHero> createState() => _CinematicRouteHeroState();
}

class _CinematicRouteHeroState extends State<CinematicRouteHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0A162E),
            Color(0xFF0E2042),
            Color(0xFF081226),
          ],
        ),
        border: Border.all(
          color: const Color(0xFF22D3EE).withValues(alpha: 0.22),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF22D3EE).withValues(alpha: 0.12),
            blurRadius: 32,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Animated dark urban grid + glowing route + moving vehicle marker
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _ctrl,
                builder: (context, _) {
                  return CustomPaint(
                    painter: _UrbanRoutePainter(progress: _ctrl.value),
                  );
                },
              ),
            ),

            // Top-left live-style illustrative pill
            Positioned(
              left: 14,
              top: 14,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0B1730).withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(
                        color: const Color(0xFF22D3EE).withValues(alpha: 0.3),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.bolt_rounded,
                          size: 13,
                          color: Color(0xFF10B981),
                        ),
                        SizedBox(width: 5),
                        Text(
                          'ZERO-STRANDING CORRIDOR',
                          style: TextStyle(
                            color: Color(0xFFE2E8F0),
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Bottom route summary glass pill
            Positioned(
              left: 14,
              right: 14,
              bottom: 14,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF071125).withValues(alpha: 0.78),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFF22D3EE),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Jubilee Hills  →  IIIT / HITEC Corridor',
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.plusJakartaSans(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'ILLUSTRATIVE',
                          style: GoogleFonts.jetBrainsMono(
                            color: const Color(0xFF94A3B8),
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UrbanRoutePainter extends CustomPainter {
  final double progress;

  _UrbanRoutePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Subtle dark city street grid
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.045)
      ..strokeWidth = 1;
    for (double x = 24; x < w; x += 34) {
      canvas.drawLine(Offset(x, 0), Offset(x, h), gridPaint);
    }
    for (double y = 20; y < h; y += 30) {
      canvas.drawLine(Offset(0, y), Offset(w, y), gridPaint);
    }

    // Diagonal arterial road lines
    final roadPaint = Paint()
      ..color = const Color(0xFF38BDF8).withValues(alpha: 0.07)
      ..strokeWidth = 1.6;
    canvas.drawLine(Offset(0, h * 0.72), Offset(w * 0.68, 0), roadPaint);
    canvas.drawLine(Offset(w * 0.22, h), Offset(w, h * 0.28), roadPaint);

    // 2. Pickup & Destination coordinates
    final p0 = Offset(w * 0.16, h * 0.68);
    final p1 = Offset(w * 0.42, h * 0.34);
    final p2 = Offset(w * 0.64, h * 0.56);
    final p3 = Offset(w * 0.84, h * 0.28);

    final routePath = Path()
      ..moveTo(p0.dx, p0.dy)
      ..cubicTo(p1.dx, p1.dy, p2.dx, p2.dy, p3.dx, p3.dy);

    // Route outer glow
    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8)
      ..shader = const LinearGradient(
        colors: [Color(0xFF22D3EE), Color(0xFF10B981)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(routePath, glowPaint);

    // Crisp route line
    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round
      ..shader = const LinearGradient(
        colors: [Color(0xFF22D3EE), Color(0xFF10B981)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(routePath, linePaint);

    // 3. Subtle nearby commuter dots
    final peerPaint = Paint()
      ..color = const Color(0xFF38BDF8).withValues(alpha: 0.55);
    canvas.drawCircle(Offset(w * 0.32, h * 0.56), 3.2, peerPaint);
    canvas.drawCircle(Offset(w * 0.55, h * 0.36), 3.2, peerPaint);
    canvas.drawCircle(Offset(w * 0.72, h * 0.48), 3.0, peerPaint);

    // 4. Pickup marker (Cyan) & Destination marker (Emerald)
    _drawMarker(canvas, p0, const Color(0xFF22D3EE), progress);
    _drawMarker(canvas, p3, const Color(0xFF10B981), (progress + 0.5) % 1.0);

    // 5. Animated vehicle marker gliding along the Bezier route
    final metric = routePath.computeMetrics().first;
    final tangent = metric.getTangentForOffset(metric.length * progress);
    if (tangent != null) {
      final pos = tangent.position;
      canvas.drawCircle(
        pos,
        13,
        Paint()..color = const Color(0xFF22D3EE).withValues(alpha: 0.22),
      );
      canvas.drawCircle(pos, 7, Paint()..color = Colors.white);
      canvas.drawCircle(pos, 4.2, Paint()..color = const Color(0xFF0A162E));
    }
  }

  void _drawMarker(Canvas canvas, Offset pos, Color color, double pulse) {
    final radius = 8 + (math.sin(pulse * math.pi * 2) + 1) * 3.5;
    canvas.drawCircle(
      pos,
      radius,
      Paint()..color = color.withValues(alpha: 0.22),
    );
    canvas.drawCircle(pos, 5.5, Paint()..color = color);
    canvas.drawCircle(pos, 2.2, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant _UrbanRoutePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

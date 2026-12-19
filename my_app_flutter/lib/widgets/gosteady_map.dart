// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:my_app_client/my_app_client.dart';

import '../theme/ridesure_theme.dart';

/// Reusable interactive GoSteady map powered by `flutter_map`.
/// Uses server-provided Geoapify `osm-bright` tiles when configured (falling
/// back cleanly to OpenStreetMap tiles) and always displays required attribution.
class GoSteadyMap extends StatelessWidget {
  final MapConfigDto? mapConfig;
  final double height;
  final LatLng? pickup;
  final LatLng? destination;
  final List<GeoPointDto> routePoints;
  final List<GeoPointDto> backupRoutePoints;
  final List<LatLng> nearbyRidePins;
  final bool isDisrupted;
  final String? badgeLabel;
  final void Function(LatLng)? onTapLocation;

  const GoSteadyMap({
    super.key,
    this.mapConfig,
    this.height = 220,
    this.pickup,
    this.destination,
    this.routePoints = const [],
    this.backupRoutePoints = const [],
    this.nearbyRidePins = const [],
    this.isDisrupted = false,
    this.badgeLabel,
    this.onTapLocation,
  });

  static const LatLng _bengaluruCenter = LatLng(12.9716, 77.5946);
  static const String _fallbackTileUrl =
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  LatLng _computeCenter() {
    if (pickup != null && destination != null) {
      return LatLng(
        (pickup!.latitude + destination!.latitude) / 2,
        (pickup!.longitude + destination!.longitude) / 2,
      );
    }
    if (pickup != null) return pickup!;
    if (destination != null) return destination!;
    if (routePoints.isNotEmpty) {
      final mid = routePoints[routePoints.length ~/ 2];
      return LatLng(mid.lat, mid.lng);
    }
    return _bengaluruCenter;
  }

  @override
  Widget build(BuildContext context) {
    final tileUrl = mapConfig?.tileUrlTemplate ?? _fallbackTileUrl;
    final attribution =
        mapConfig?.attribution ?? '© OpenStreetMap contributors';

    final primaryPoly = routePoints.isNotEmpty
        ? routePoints.map((p) => LatLng(p.lat, p.lng)).toList()
        : (pickup != null && destination != null)
        ? [pickup!, destination!]
        : <LatLng>[];

    final backupPoly = backupRoutePoints
        .map((p) => LatLng(p.lat, p.lng))
        .toList();

    final markers = <Marker>[
      for (final pin in nearbyRidePins)
        Marker(
          point: pin,
          width: 28,
          height: 28,
          child: Container(
            decoration: BoxDecoration(
              color: RideSureColors.mobility.withValues(alpha: 0.9),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: const Icon(
              Icons.directions_car_rounded,
              size: 14,
              color: Colors.white,
            ),
          ),
        ),
      if (pickup != null)
        Marker(
          point: pickup!,
          width: 34,
          height: 34,
          child: _PinMarker(
            icon: Icons.trip_origin_rounded,
            color: isDisrupted
                ? RideSureColors.emergency
                : RideSureColors.mobility,
          ),
        ),
      if (destination != null)
        Marker(
          point: destination!,
          width: 34,
          height: 34,
          child: const _PinMarker(
            icon: Icons.location_on_rounded,
            color: RideSureColors.emerald,
          ),
        ),
    ];

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: height,
        decoration: BoxDecoration(
          border: Border.all(color: RideSureColors.border),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            FlutterMap(
              options: MapOptions(
                initialCenter: _computeCenter(),
                initialZoom: (pickup != null && destination != null) ? 11.4 : 11.0,
                interactionOptions: const InteractionOptions(
                  flags: InteractiveFlag.pinchZoom | InteractiveFlag.drag,
                ),
                onTap: onTapLocation == null
                    ? null
                    : (_, latLng) => onTapLocation!(latLng),
              ),
              children: [
                TileLayer(
                  urlTemplate: tileUrl,
                  userAgentPackageName: 'space.serverpod.gosteady',
                ),
                if (backupPoly.length >= 2)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: backupPoly,
                        color: RideSureColors.emerald,
                        strokeWidth: 4.5,
                        pattern: StrokePattern.dashed(segments: const [8, 6]),
                      ),
                    ],
                  ),
                if (primaryPoly.length >= 2)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: primaryPoly,
                        color: isDisrupted
                            ? RideSureColors.emergency
                            : RideSureColors.mobility,
                        strokeWidth: 4.5,
                      ),
                    ],
                  ),
                if (markers.isNotEmpty) MarkerLayer(markers: markers),
              ],
            ),

            // Top-left live provider / status pill
            if (badgeLabel != null)
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.94),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: RideSureColors.border),
                  ),
                  child: Text(
                    badgeLabel!,
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: isDisrupted
                          ? RideSureColors.emergency
                          : RideSureColors.navy,
                    ),
                  ),
                ),
              ),

            // Required Geoapify / OpenStreetMap attribution chip
            Positioned(
              right: 8,
              bottom: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.88),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  attribution,
                  style: const TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w500,
                    color: RideSureColors.navy,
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

class _PinMarker extends StatelessWidget {
  final IconData icon;
  final Color color;
  const _PinMarker({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.35),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Icon(icon, size: 18, color: Colors.white),
    );
  }
}

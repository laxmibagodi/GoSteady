// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';

import '../theme/ridesure_theme.dart';

/// Real interactive Hyderabad `FlutterMap` hero matching the light street-map
/// reference with floating "Pick up point" and "Destination" callout cards.
class CinematicRouteHero extends StatelessWidget {
  final double height;
  final String? tileUrlTemplate;

  const CinematicRouteHero({
    super.key,
    this.height = 240,
    this.tileUrlTemplate,
  });

  static const _pickup = LatLng(17.4326, 78.4071); // Jubilee Hills Checkpost
  static const _destination = LatLng(17.4449, 78.3498); // IIIT Hyderabad
  static const _corridorWaypoints = [
    LatLng(17.4326, 78.4071), // Jubilee Hills Checkpost
    LatLng(17.4412, 78.3948), // Madhapur / Road No 36
    LatLng(17.4474, 78.3762), // HITEC City / Mindspace
    LatLng(17.4438, 78.3620), // Gachibowli Flyover
    LatLng(17.4449, 78.3498), // IIIT Hyderabad
  ];

  @override
  Widget build(BuildContext context) {
    final url =
        tileUrlTemplate ?? 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: RideSureColors.surfaceMuted,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: RideSureColors.border),
        boxShadow: [
          BoxShadow(
            color: RideSureColors.navy.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            FlutterMap(
              options: const MapOptions(
                initialCenter: LatLng(17.4405, 78.3785),
                initialZoom: 12.6,
                interactionOptions: InteractionOptions(
                  flags: InteractiveFlag.pinchZoom | InteractiveFlag.drag,
                ),
              ),
              children: [
                TileLayer(
                  urlTemplate: url,
                  userAgentPackageName: 'com.gosteady.app',
                ),
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: _corridorWaypoints,
                      strokeWidth: 4.5,
                      color: RideSureColors.navy,
                    ),
                  ],
                ),
                MarkerLayer(
                  markers: [
                    // Destination marker + dark petrol-navy callout
                    Marker(
                      point: _destination,
                      width: 195,
                      height: 64,
                      alignment: Alignment.centerRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: RideSureColors.navy.withValues(alpha: 0.16),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Icon(
                                Icons.location_on_rounded,
                                color: RideSureColors.navySoft,
                                size: 22,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: RideSureColors.navy,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.18),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Destination',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  'IIIT Hyderabad',
                                  style: GoogleFonts.plusJakartaSans(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Pickup marker + white callout
                    Marker(
                      point: _pickup,
                      width: 210,
                      height: 66,
                      alignment: Alignment.centerRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: RideSureColors.navy.withValues(alpha: 0.18),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Container(
                                width: 26,
                                height: 26,
                                decoration: BoxDecoration(
                                  color: RideSureColors.navy,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.near_me_rounded,
                                  color: Colors.white,
                                  size: 13,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: RideSureColors.border),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Pick up point',
                                  style: TextStyle(
                                    color: RideSureColors.textSecondary,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  'Jubilee Hills',
                                  style: GoogleFonts.plusJakartaSans(
                                    color: RideSureColors.navy,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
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
              ],
            ),

            // OpenStreetMap attribution
            Positioned(
              right: 8,
              bottom: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.88),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  '© OpenStreetMap contributors',
                  style: TextStyle(
                    fontSize: 9.5,
                    color: RideSureColors.textSecondary,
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

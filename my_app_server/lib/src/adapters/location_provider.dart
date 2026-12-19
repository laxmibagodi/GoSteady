import 'dart:math' as math;

import '../generated/protocol.dart';

/// Replaceable driver location provider abstraction.
///
/// Allows [SimulatedLocationProvider] (hackathon/demo OSRM route simulation)
/// to be swapped with [LiveLocationProvider] when mobile GPS telemetry is
/// integrated, without changing core ride or Zero-Stranding logic.
abstract class ILocationProvider {
  String get providerName;
  bool get isSimulated;

  DriverSimulationState startSimulation({
    required int rideId,
    required List<GeoPointDto> routePolyline,
    required double targetLat,
    required double targetLng,
  });

  DriverSimulationState? advanceStep(int rideId, {int stepIncrement = 1});

  DriverSimulationState? getState(int rideId);

  void stopSimulation(int rideId);
}

class _SimTrack {
  final List<GeoPointDto> points;
  int currentIndex;
  final double targetLat;
  final double targetLng;

  _SimTrack({
    required this.points,
    required this.currentIndex,
    required this.targetLat,
    required this.targetLng,
  });
}

/// Deterministic OSRM/route-geometry driver approach simulator.
/// Clearly marks every emitted coordinate as DEMO / SIMULATED LOCATION.
class SimulatedLocationProvider implements ILocationProvider {
  static final Map<int, _SimTrack> _activeTracks = {};

  static const String demoDisclaimer =
      'DEMO / SIMULATED LOCATION along route geometry (not live GPS)';

  const SimulatedLocationProvider();

  @override
  String get providerName => 'simulated-route-v1';

  @override
  bool get isSimulated => true;

  @override
  DriverSimulationState startSimulation({
    required int rideId,
    required List<GeoPointDto> routePolyline,
    required double targetLat,
    required double targetLng,
  }) {
    // Prevent multiple concurrent simulations for the same ride.
    if (_activeTracks.containsKey(rideId)) {
      return getState(rideId)!;
    }

    final points = routePolyline.length >= 2
        ? _densifyRoute(routePolyline, minPoints: 10)
        : _densifyRoute([
            GeoPointDto(lat: targetLat + 0.02, lng: targetLng + 0.02),
            GeoPointDto(lat: targetLat, lng: targetLng),
          ], minPoints: 10);

    _activeTracks[rideId] = _SimTrack(
      points: points,
      currentIndex: 0,
      targetLat: targetLat,
      targetLng: targetLng,
    );

    return getState(rideId)!;
  }

  @override
  DriverSimulationState? advanceStep(int rideId, {int stepIncrement = 1}) {
    final track = _activeTracks[rideId];
    if (track == null) return null;

    final nextIdx = (track.currentIndex + stepIncrement).clamp(
      0,
      track.points.length - 1,
    );
    track.currentIndex = nextIdx;

    final state = getState(rideId);
    if (state != null && state.isArrived) {
      _activeTracks.remove(rideId);
    }
    return state;
  }

  @override
  DriverSimulationState? getState(int rideId) {
    final track = _activeTracks[rideId];
    if (track == null) return null;

    final pt = track.points[track.currentIndex];
    final lastIdx = track.points.length - 1;
    final progressPct = lastIdx <= 0
        ? 100.0
        : double.parse(
            ((track.currentIndex / lastIdx) * 100.0).toStringAsFixed(1),
          );
    final isArrived = track.currentIndex >= lastIdx;
    final remainingKm = isArrived
        ? 0.0
        : double.parse(
            _haversineKm(
              pt.lat,
              pt.lng,
              track.targetLat,
              track.targetLng,
            ).toStringAsFixed(2),
          );
    final estimatedMin = isArrived
        ? 0
        : math.max(1, (remainingKm / 0.45).round());

    return DriverSimulationState(
      rideId: rideId,
      currentLat: pt.lat,
      currentLng: pt.lng,
      progressPct: progressPct,
      remainingDistanceKm: remainingKm,
      estimatedMinutes: estimatedMin,
      statusLabel: isArrived ? 'DRIVER_ARRIVED' : 'DRIVER_EN_ROUTE',
      isSimulated: true,
      isArrived: isArrived,
      disclaimer: demoDisclaimer,
      updatedAt: DateTime.now().toUtc(),
    );
  }

  @override
  void stopSimulation(int rideId) {
    _activeTracks.remove(rideId);
  }

  static List<GeoPointDto> _densifyRoute(
    List<GeoPointDto> raw, {
    int minPoints = 10,
  }) {
    if (raw.length >= minPoints) return raw;
    final out = <GeoPointDto>[];
    final segments = raw.length - 1;
    final perSeg = math.max(2, (minPoints / segments).ceil());
    for (var i = 0; i < segments; i++) {
      final a = raw[i];
      final b = raw[i + 1];
      for (var s = 0; s < perSeg; s++) {
        final t = s / perSeg;
        out.add(
          GeoPointDto(
            lat: a.lat + (b.lat - a.lat) * t,
            lng: a.lng + (b.lng - a.lng) * t,
          ),
        );
      }
    }
    out.add(raw.last);
    return out;
  }

  static double _haversineKm(
    double lat1,
    double lng1,
    double lat2,
    double lng2,
  ) {
    const r = 6371.0;
    final dLat = (lat2 - lat1) * math.pi / 180.0;
    final dLng = (lng2 - lng1) * math.pi / 180.0;
    final a =
        math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(lat1 * math.pi / 180.0) *
            math.cos(lat2 * math.pi / 180.0) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);
    return r * 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  }
}

/// Future live mobile GPS telemetry provider placeholder.
class LiveLocationProvider implements ILocationProvider {
  const LiveLocationProvider();

  @override
  String get providerName => 'live-gps-unconfigured';

  @override
  bool get isSimulated => false;

  @override
  DriverSimulationState startSimulation({
    required int rideId,
    required List<GeoPointDto> routePolyline,
    required double targetLat,
    required double targetLng,
  }) => throw UnimplementedError('Live GPS provider is not configured.');

  @override
  DriverSimulationState? advanceStep(int rideId, {int stepIncrement = 1}) =>
      null;

  @override
  DriverSimulationState? getState(int rideId) => null;

  @override
  void stopSimulation(int rideId) {}
}

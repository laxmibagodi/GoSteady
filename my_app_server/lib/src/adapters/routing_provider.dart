import 'dart:math' as math;

/// Result of evaluating route distance, overlap, and pickup detour.
class RouteEstimate {
  final double distanceKm;
  final int estimatedMinutes;
  final String providerName;
  final bool isEstimated;

  const RouteEstimate({
    required this.distanceKm,
    required this.estimatedMinutes,
    required this.providerName,
    this.isEstimated = true,
  });
}

/// Result of comparing a candidate ride against a passenger's trip.
class CompatibilityMetrics {
  final double pickupDistanceKm;
  final double dropDistanceKm;
  final double additionalDetourKm;
  final double routeOverlapPct;
  final int estimatedMinutes;

  const CompatibilityMetrics({
    required this.pickupDistanceKm,
    required this.dropDistanceKm,
    required this.additionalDetourKm,
    required this.routeOverlapPct,
    required this.estimatedMinutes,
  });
}

/// Replaceable routing provider interface (Mock / OSRM / Google Maps).
abstract class IRoutingProvider {
  String get providerName;

  RouteEstimate estimateRoute({
    required double originLat,
    required double originLng,
    required double destinationLat,
    required double destinationLng,
  });

  CompatibilityMetrics evaluateCompatibility({
    required double rideOriginLat,
    required double rideOriginLng,
    required double rideDestLat,
    required double rideDestLng,
    required double rideDistanceKm,
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
  });
}

/// Development routing adapter using great-circle Haversine distance with a
/// 1.28 urban road factor. Never claims to provide live GPS or traffic data.
class MockRoutingProvider implements IRoutingProvider {
  const MockRoutingProvider();

  static const double _roadFactor = 1.28;
  static const double _avgUrbanSpeedKmPerHour = 26.0;

  @override
  String get providerName => 'mock-haversine-dev';

  @override
  RouteEstimate estimateRoute({
    required double originLat,
    required double originLng,
    required double destinationLat,
    required double destinationLng,
  }) {
    final straight = _haversineKm(
      originLat,
      originLng,
      destinationLat,
      destinationLng,
    );
    final roadKm = math.max(0.8, straight * _roadFactor);
    final minutes = math.max(
      4,
      ((roadKm / _avgUrbanSpeedKmPerHour) * 60).round(),
    );
    return RouteEstimate(
      distanceKm: _round2(roadKm),
      estimatedMinutes: minutes,
      providerName: providerName,
      isEstimated: true,
    );
  }

  @override
  CompatibilityMetrics evaluateCompatibility({
    required double rideOriginLat,
    required double rideOriginLng,
    required double rideDestLat,
    required double rideDestLng,
    required double rideDistanceKm,
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
  }) {
    final pickupDirect = _haversineKm(
      rideOriginLat,
      rideOriginLng,
      pickupLat,
      pickupLng,
    );
    final pickupToCorridor = _distanceToSegmentKm(
      pickupLat,
      pickupLng,
      rideOriginLat,
      rideOriginLng,
      rideDestLat,
      rideDestLng,
    );
    final dropToCorridor = _distanceToSegmentKm(
      dropLat,
      dropLng,
      rideOriginLat,
      rideOriginLng,
      rideDestLat,
      rideDestLng,
    );

    final pickupKm = math.min(pickupDirect, pickupToCorridor) * _roadFactor;
    final dropKm =
        math.min(
          _haversineKm(rideDestLat, rideDestLng, dropLat, dropLng),
          dropToCorridor,
        ) *
        _roadFactor;

    final detourKm = (pickupToCorridor + dropToCorridor) * _roadFactor * 0.85;
    final passengerLegKm = math.max(
      0.8,
      _haversineKm(pickupLat, pickupLng, dropLat, dropLng) * _roadFactor,
    );
    final baseDist = math.max(rideDistanceKm, passengerLegKm);

    final alignmentPenalty = math.min(1.0, (detourKm / baseDist) * 0.85);
    final overlapPct = ((1.0 - alignmentPenalty) * 100.0).clamp(10.0, 99.0);
    final estMin = math.max(
      4,
      ((passengerLegKm / _avgUrbanSpeedKmPerHour) * 60).round(),
    );

    return CompatibilityMetrics(
      pickupDistanceKm: _round2(pickupKm),
      dropDistanceKm: _round2(dropKm),
      additionalDetourKm: _round2(detourKm),
      routeOverlapPct: _round1(overlapPct),
      estimatedMinutes: estMin,
    );
  }

  static double _haversineKm(
    double lat1,
    double lng1,
    double lat2,
    double lng2,
  ) {
    const r = 6371.0;
    final dLat = _deg2Rad(lat2 - lat1);
    final dLng = _deg2Rad(lng2 - lng1);
    final a =
        math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_deg2Rad(lat1)) *
            math.cos(_deg2Rad(lat2)) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return r * c;
  }

  static double _distanceToSegmentKm(
    double pLat,
    double pLng,
    double aLat,
    double aLng,
    double bLat,
    double bLng,
  ) {
    final dx = bLng - aLng;
    final dy = bLat - aLat;
    if (dx == 0 && dy == 0) {
      return _haversineKm(pLat, pLng, aLat, aLng);
    }
    final t = (((pLng - aLng) * dx + (pLat - aLat) * dy) / (dx * dx + dy * dy))
        .clamp(0.0, 1.0);
    final projLat = aLat + t * dy;
    final projLng = aLng + t * dx;
    return _haversineKm(pLat, pLng, projLat, projLng);
  }

  static double _deg2Rad(double deg) => deg * (math.pi / 180.0);
  static double _round1(double v) => (v * 10).roundToDouble() / 10;
  static double _round2(double v) => (v * 100).roundToDouble() / 100;
}

import 'package:serverpod/serverpod.dart';

import '../adapters/provider_registry.dart';
import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/smart_eta_service.dart';

/// Smart ETA, Map Config, Geoapify/OSRM Routing & Geocoding endpoint (M4).
class EtaEndpoint extends Endpoint {
  final SmartEtaService _service = const SmartEtaService();

  @override
  bool get requireLogin => true;

  /// Returns active tile URL template & required attribution for `flutter_map`.
  Future<MapConfigDto> getMapConfig(Session session) async {
    await AuthGuard.requireProfile(session);
    return ProviderRegistry.routing(session).getMapConfig();
  }

  /// Calculates road polyline, distance, and duration via Geoapify → OSRM → Mock.
  Future<CalculatedRoute> calculateRoute(
    Session session, {
    required double originLat,
    required double originLng,
    required double destinationLat,
    required double destinationLng,
  }) async {
    await AuthGuard.requireProfile(session);
    return ProviderRegistry.routing(session).calculateRoute(
      originLat: originLat,
      originLng: originLng,
      destinationLat: destinationLat,
      destinationLng: destinationLng,
    );
  }

  /// Searches addresses via Geoapify Autocomplete → throttled Nominatim fallback.
  Future<List<PlaceSuggestion>> searchPlaces(
    Session session,
    String query,
  ) async {
    await AuthGuard.requireProfile(session);
    return ProviderRegistry.routing(session).searchPlaces(query);
  }

  Future<RouteEtaInfo> getRideEta(Session session, int rideId) async {
    await AuthGuard.requireProfile(session);
    return _service.getRideEta(session, rideId);
  }

  Future<Ride> updateDriverLocation(
    Session session, {
    required int rideId,
    required double lat,
    required double lng,
  }) async {
    final driver = await AuthGuard.requireProfile(session);
    return _service.updateDriverLocation(
      session,
      driver: driver,
      rideId: rideId,
      lat: lat,
      lng: lng,
    );
  }

  Future<RouteEtaInfo> reportDelay(
    Session session, {
    required int rideId,
    required int delayMinutes,
    String? reason,
  }) async {
    final driver = await AuthGuard.requireProfile(session);
    return _service.reportDelay(
      session,
      driver: driver,
      rideId: rideId,
      delayMinutes: delayMinutes,
      reason: reason,
    );
  }

  Future<DriverSimulationState> startLocationSimulation(
    Session session,
    int rideId,
  ) async {
    await AuthGuard.requireProfile(session);
    final ride = await Ride.db.findById(session, rideId);
    List<GeoPointDto>? polyline;
    if (ride != null) {
      final route = await ProviderRegistry.routing(session).calculateRoute(
        originLat: ride.originLat,
        originLng: ride.originLng,
        destinationLat: ride.destinationLat,
        destinationLng: ride.destinationLng,
      );
      polyline = route.polyline;
    }
    return _service.startApproachSimulation(
      session,
      rideId: rideId,
      routePolyline: polyline,
    );
  }

  Future<DriverSimulationState?> advanceLocationSimulation(
    Session session,
    int rideId, {
    int stepIncrement = 2,
  }) async {
    await AuthGuard.requireProfile(session);
    return _service.advanceApproachSimulation(
      session,
      rideId: rideId,
      stepIncrement: stepIncrement,
    );
  }

  Future<void> stopLocationSimulation(
    Session session,
    int rideId,
  ) async {
    await AuthGuard.requireProfile(session);
    _service.stopApproachSimulation(rideId);
  }
}

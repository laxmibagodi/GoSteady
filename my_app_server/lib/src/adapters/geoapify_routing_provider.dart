import 'dart:convert';

import 'package:http/http.dart' as http;

import '../generated/protocol.dart';
import 'routing_provider.dart';

class _CacheEntry<T> {
  final T value;
  final DateTime expiresAt;
  const _CacheEntry(this.value, this.expiresAt);
}

/// Live replaceable routing & geocoding provider powered by **Geoapify** +
/// **OpenStreetMap**, with **OSRM** routing fallback, explicit **Nominatim**
/// geocoding fallback, TTL caching, request throttling, and graceful
/// fallback to [MockRoutingProvider].
///
/// Never hardcodes API keys; credentials are injected from server config.
class GeoapifyRoutingProvider implements IRoutingProvider {
  final String? geoapifyApiKey;
  final String osrmBaseUrl;
  final String osmTileUrl;
  final String nominatimBaseUrl;
  final MockRoutingProvider fallback;

  static final Map<String, _CacheEntry<CalculatedRoute>> _routeCache = {};
  static final Map<String, _CacheEntry<List<PlaceSuggestion>>> _geoCache = {};
  static DateTime _lastExternalCall = DateTime.fromMillisecondsSinceEpoch(0);

  static const Duration _cacheTtl = Duration(minutes: 15);
  static const Duration _minThrottleGap = Duration(milliseconds: 250);
  static const Duration _httpTimeout = Duration(seconds: 7);

  const GeoapifyRoutingProvider({
    this.geoapifyApiKey,
    this.osrmBaseUrl = 'https://router.project-osrm.org',
    this.osmTileUrl = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
    this.nominatimBaseUrl = 'https://nominatim.openstreetmap.org',
    this.fallback = const MockRoutingProvider(),
  });

  bool get hasGeoapifyKey =>
      geoapifyApiKey != null && geoapifyApiKey!.trim().isNotEmpty;

  @override
  String get providerName => hasGeoapifyKey ? 'geoapify-osm' : 'osrm-osm';

  /// Returns tile URL template & attribution for the Flutter map client.
  /// Geoapify tiles are used when a server-configured key is available;
  /// otherwise OpenStreetMap standard tiles are returned.
  MapConfigDto getMapConfig() {
    if (hasGeoapifyKey) {
      return MapConfigDto(
        tileUrlTemplate:
            'https://maps.geoapify.com/v1/tile/osm-bright/{z}/{x}/{y}.png?apiKey=${geoapifyApiKey!.trim()}',
        attribution: 'Powered by Geoapify | © OpenStreetMap contributors',
        providerName: 'geoapify-osm-bright',
        isGeoapify: true,
      );
    }
    return MapConfigDto(
      tileUrlTemplate: osmTileUrl,
      attribution: '© OpenStreetMap contributors',
      providerName: 'openstreetmap-tiles',
      isGeoapify: false,
    );
  }

  @override
  RouteEstimate estimateRoute({
    required double originLat,
    required double originLng,
    required double destinationLat,
    required double destinationLng,
  }) => fallback.estimateRoute(
    originLat: originLat,
    originLng: originLng,
    destinationLat: destinationLat,
    destinationLng: destinationLng,
  );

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
  }) => fallback.evaluateCompatibility(
    rideOriginLat: rideOriginLat,
    rideOriginLng: rideOriginLng,
    rideDestLat: rideDestLat,
    rideDestLng: rideDestLng,
    rideDistanceKm: rideDistanceKm,
    pickupLat: pickupLat,
    pickupLng: pickupLng,
    dropLat: dropLat,
    dropLng: dropLng,
  );

  /// Calculates road route geometry, distance, and duration.
  /// Order: Cache → Geoapify Routing API → OSRM → Mock Haversine fallback.
  Future<CalculatedRoute> calculateRoute({
    required double originLat,
    required double originLng,
    required double destinationLat,
    required double destinationLng,
  }) async {
    final key =
        '${originLat.toStringAsFixed(4)},${originLng.toStringAsFixed(4)}->'
        '${destinationLat.toStringAsFixed(4)},${destinationLng.toStringAsFixed(4)}';
    final cached = _routeCache[key];
    if (cached != null && cached.expiresAt.isAfter(DateTime.now())) {
      return cached.value;
    }

    final mapCfg = getMapConfig();

    // 1. Try Geoapify Routing API if key is configured.
    if (hasGeoapifyKey) {
      await _throttle();
      try {
        final uri = Uri.parse(
          'https://api.geoapify.com/v1/routing'
          '?waypoints=$originLat,$originLng|$destinationLat,$destinationLng'
          '&mode=drive&apiKey=${geoapifyApiKey!.trim()}',
        );
        final res = await http.get(uri).timeout(_httpTimeout);
        if (res.statusCode == 200) {
          final parsed = jsonDecode(res.body) as Map<String, dynamic>;
          final features = parsed['features'] as List<dynamic>? ?? [];
          if (features.isNotEmpty) {
            final feat = features.first as Map<String, dynamic>;
            final props = feat['properties'] as Map<String, dynamic>? ?? {};
            final geom = feat['geometry'] as Map<String, dynamic>? ?? {};
            final distMeters = (props['distance'] as num?)?.toDouble() ?? 0;
            final timeSec = (props['time'] as num?)?.toDouble() ?? 0;
            final poly = _parseGeoJsonLineCoords(geom['coordinates']);

            if (distMeters > 0 && poly.length >= 2) {
              final result = CalculatedRoute(
                distanceKm: _round2(distMeters / 1000.0),
                estimatedMinutes: (timeSec / 60.0).ceil().clamp(2, 600),
                polyline: poly,
                providerName: 'geoapify-routing',
                attribution: mapCfg.attribution,
                isLiveRoute: true,
                tileUrlTemplate: mapCfg.tileUrlTemplate,
                isGeoapifyTiles: mapCfg.isGeoapify,
              );
              _cacheRoute(key, result);
              return result;
            }
          }
        }
      } catch (_) {
        // Fall through to OSRM.
      }
    }

    // 2. Try OSRM public demo routing endpoint.
    await _throttle();
    try {
      final uri = Uri.parse(
        '$osrmBaseUrl/route/v1/driving/'
        '$originLng,$originLat;$destinationLng,$destinationLat'
        '?overview=full&geometries=geojson',
      );
      final res = await http
          .get(uri, headers: {'User-Agent': 'GoSteady-HackathonApp/1.0'})
          .timeout(_httpTimeout);
      if (res.statusCode == 200) {
        final parsed = jsonDecode(res.body) as Map<String, dynamic>;
        final routes = parsed['routes'] as List<dynamic>? ?? [];
        if (routes.isNotEmpty) {
          final r0 = routes.first as Map<String, dynamic>;
          final distMeters = (r0['distance'] as num?)?.toDouble() ?? 0;
          final durSec = (r0['duration'] as num?)?.toDouble() ?? 0;
          final geom = r0['geometry'] as Map<String, dynamic>? ?? {};
          final poly = _parseGeoJsonLineCoords(geom['coordinates']);
          if (distMeters > 0 && poly.length >= 2) {
            final result = CalculatedRoute(
              distanceKm: _round2(distMeters / 1000.0),
              estimatedMinutes: (durSec / 60.0).ceil().clamp(2, 600),
              polyline: poly,
              providerName: 'osrm-driving',
              attribution: mapCfg.attribution,
              isLiveRoute: true,
              tileUrlTemplate: mapCfg.tileUrlTemplate,
              isGeoapifyTiles: mapCfg.isGeoapify,
            );
            _cacheRoute(key, result);
            return result;
          }
        }
      }
    } catch (_) {
      // Fall through to deterministic Haversine estimate.
    }

    // 3. Offline / rate-limit fallback (honestly marked isLiveRoute: false).
    final est = fallback.estimateRoute(
      originLat: originLat,
      originLng: originLng,
      destinationLat: destinationLat,
      destinationLng: destinationLng,
    );
    return CalculatedRoute(
      distanceKm: est.distanceKm,
      estimatedMinutes: est.estimatedMinutes,
      polyline: [
        GeoPointDto(lat: originLat, lng: originLng),
        GeoPointDto(
          lat: (originLat + destinationLat) / 2,
          lng: (originLng + destinationLng) / 2,
        ),
        GeoPointDto(lat: destinationLat, lng: destinationLng),
      ],
      providerName: fallback.providerName,
      attribution: mapCfg.attribution,
      isLiveRoute: false,
      tileUrlTemplate: mapCfg.tileUrlTemplate,
      isGeoapifyTiles: mapCfg.isGeoapify,
    );
  }

  /// Searches places using Geoapify Autocomplete (when key configured) or
  /// explicit throttled Nominatim lookup. Uses TTL caching.
  Future<List<PlaceSuggestion>> searchPlaces(String query) async {
    final trimmed = query.trim();
    if (trimmed.length < 3) return [];

    final cacheKey = trimmed.toLowerCase();
    final cached = _geoCache[cacheKey];
    if (cached != null && cached.expiresAt.isAfter(DateTime.now())) {
      return cached.value;
    }

    if (hasGeoapifyKey) {
      await _throttle();
      try {
        final uri = Uri.https('api.geoapify.com', '/v1/geocode/autocomplete', {
          'text': trimmed,
          'limit': '5',
          'filter': 'countrycode:in',
          'apiKey': geoapifyApiKey!.trim(),
        });
        final res = await http.get(uri).timeout(_httpTimeout);
        if (res.statusCode == 200) {
          final parsed = jsonDecode(res.body) as Map<String, dynamic>;
          final features = parsed['features'] as List<dynamic>? ?? [];
          final results = <PlaceSuggestion>[];
          for (final raw in features) {
            final f = raw as Map<String, dynamic>;
            final props = f['properties'] as Map<String, dynamic>? ?? {};
            final lat = (props['lat'] as num?)?.toDouble();
            final lon = (props['lon'] as num?)?.toDouble();
            final label =
                (props['address_line1'] as String?) ??
                (props['formatted'] as String?) ??
                trimmed;
            if (lat != null && lon != null) {
              results.add(
                PlaceSuggestion(
                  label: label,
                  subtitle: props['address_line2'] as String?,
                  lat: lat,
                  lng: lon,
                  providerName: 'geoapify-autocomplete',
                ),
              );
            }
          }
          _geoCache[cacheKey] = _CacheEntry(
            results,
            DateTime.now().add(_cacheTtl),
          );
          return results;
        }
      } catch (_) {
        // Fall through to Nominatim explicit search.
      }
    }

    // Explicit Nominatim fallback (throttled & cached).
    await _throttle();
    try {
      final base = Uri.parse(nominatimBaseUrl);
      final uri = base.replace(
        path: '/search',
        queryParameters: {
          'q': trimmed,
          'format': 'json',
          'limit': '5',
          'countrycodes': 'in',
        },
      );
      final res = await http
          .get(uri, headers: {'User-Agent': 'GoSteady-HackathonApp/1.0'})
          .timeout(_httpTimeout);
      if (res.statusCode == 200) {
        final list = jsonDecode(res.body) as List<dynamic>;
        final results = list
            .map((e) => e as Map<String, dynamic>)
            .map(
              (m) => PlaceSuggestion(
                label: (m['display_name'] as String? ?? trimmed).split(',').first,
                subtitle: m['display_name'] as String?,
                lat: double.tryParse('${m['lat']}') ?? 0,
                lng: double.tryParse('${m['lon']}') ?? 0,
                providerName: 'nominatim-osm',
              ),
            )
            .where((p) => p.lat != 0 && p.lng != 0)
            .toList();
        _geoCache[cacheKey] = _CacheEntry(
          results,
          DateTime.now().add(_cacheTtl),
        );
        return results;
      }
    } catch (_) {
      // Return empty gracefully.
    }

    return [];
  }

  Future<void> _throttle() async {
    final now = DateTime.now();
    final elapsed = now.difference(_lastExternalCall);
    if (elapsed < _minThrottleGap) {
      await Future<void>.delayed(_minThrottleGap - elapsed);
    }
    _lastExternalCall = DateTime.now();
  }

  void _cacheRoute(String key, CalculatedRoute route) {
    if (_routeCache.length > 100) {
      _routeCache.remove(_routeCache.keys.first);
    }
    _routeCache[key] = _CacheEntry(route, DateTime.now().add(_cacheTtl));
  }

  /// Parses either GeoJSON `LineString` (`[[lng,lat], ...]`) or
  /// `MultiLineString` (`[[[lng,lat], ...], ...]`) into [GeoPointDto] list.
  static List<GeoPointDto> _parseGeoJsonLineCoords(dynamic coords) {
    final out = <GeoPointDto>[];
    if (coords is! List) return out;
    if (coords.isEmpty) return out;

    final first = coords.first;
    if (first is List && first.isNotEmpty && first.first is num) {
      for (final pt in coords) {
        if (pt is List && pt.length >= 2) {
          out.add(
            GeoPointDto(
              lat: (pt[1] as num).toDouble(),
              lng: (pt[0] as num).toDouble(),
            ),
          );
        }
      }
    } else if (first is List && first.isNotEmpty && first.first is List) {
      for (final segment in coords) {
        if (segment is List) {
          for (final pt in segment) {
            if (pt is List && pt.length >= 2) {
              out.add(
                GeoPointDto(
                  lat: (pt[1] as num).toDouble(),
                  lng: (pt[0] as num).toDouble(),
                ),
              );
            }
          }
        }
      }
    }

    // Downsample very dense polylines for snappy client rendering.
    if (out.length > 160) {
      final step = (out.length / 120).ceil();
      final reduced = <GeoPointDto>[];
      for (var i = 0; i < out.length; i += step) {
        reduced.add(out[i]);
      }
      if (reduced.last.lat != out.last.lat ||
          reduced.last.lng != out.last.lng) {
        reduced.add(out.last);
      }
      return reduced;
    }
    return out;
  }

  static double _round2(double v) => (v * 100).roundToDouble() / 100;
}

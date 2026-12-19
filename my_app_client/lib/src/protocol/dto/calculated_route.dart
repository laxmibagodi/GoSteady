/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:my_app_client/src/protocol/protocol.dart' as _i1y7gueo;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../dto/geo_point_dto.dart' as _iqcp0pq2;

abstract class CalculatedRoute
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CalculatedRoute._({
    required this.distanceKm,
    required this.estimatedMinutes,
    required this.polyline,
    required this.providerName,
    required this.attribution,
    required this.isLiveRoute,
    required this.tileUrlTemplate,
    required this.isGeoapifyTiles,
  });

  factory CalculatedRoute({
    required double distanceKm,
    required int estimatedMinutes,
    required List<_iqcp0pq2.GeoPointDto> polyline,
    required String providerName,
    required String attribution,
    required bool isLiveRoute,
    required String tileUrlTemplate,
    required bool isGeoapifyTiles,
  }) = _CalculatedRouteImpl;

  factory CalculatedRoute.fromJson(Map<String, dynamic> jsonSerialization) {
    return CalculatedRoute(
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      polyline: _i1y7gueo.Protocol().deserialize<List<_iqcp0pq2.GeoPointDto>>(
        jsonSerialization['polyline'],
      ),
      providerName: jsonSerialization['providerName'] as String,
      attribution: jsonSerialization['attribution'] as String,
      isLiveRoute: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isLiveRoute'],
      ),
      tileUrlTemplate: jsonSerialization['tileUrlTemplate'] as String,
      isGeoapifyTiles: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isGeoapifyTiles'],
      ),
    );
  }

  double distanceKm;

  int estimatedMinutes;

  List<_iqcp0pq2.GeoPointDto> polyline;

  String providerName;

  String attribution;

  bool isLiveRoute;

  String tileUrlTemplate;

  bool isGeoapifyTiles;

  /// Returns a shallow copy of this [CalculatedRoute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalculatedRoute copyWith({
    double? distanceKm,
    int? estimatedMinutes,
    List<_iqcp0pq2.GeoPointDto>? polyline,
    String? providerName,
    String? attribution,
    bool? isLiveRoute,
    String? tileUrlTemplate,
    bool? isGeoapifyTiles,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CalculatedRoute',
      'distanceKm': distanceKm,
      'estimatedMinutes': estimatedMinutes,
      'polyline': polyline.toJson(valueToJson: (v) => v.toJson()),
      'providerName': providerName,
      'attribution': attribution,
      'isLiveRoute': isLiveRoute,
      'tileUrlTemplate': tileUrlTemplate,
      'isGeoapifyTiles': isGeoapifyTiles,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CalculatedRoute',
      'distanceKm': distanceKm,
      'estimatedMinutes': estimatedMinutes,
      'polyline': polyline.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'providerName': providerName,
      'attribution': attribution,
      'isLiveRoute': isLiveRoute,
      'tileUrlTemplate': tileUrlTemplate,
      'isGeoapifyTiles': isGeoapifyTiles,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CalculatedRouteImpl extends CalculatedRoute {
  _CalculatedRouteImpl({
    required double distanceKm,
    required int estimatedMinutes,
    required List<_iqcp0pq2.GeoPointDto> polyline,
    required String providerName,
    required String attribution,
    required bool isLiveRoute,
    required String tileUrlTemplate,
    required bool isGeoapifyTiles,
  }) : super._(
         distanceKm: distanceKm,
         estimatedMinutes: estimatedMinutes,
         polyline: polyline,
         providerName: providerName,
         attribution: attribution,
         isLiveRoute: isLiveRoute,
         tileUrlTemplate: tileUrlTemplate,
         isGeoapifyTiles: isGeoapifyTiles,
       );

  /// Returns a shallow copy of this [CalculatedRoute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalculatedRoute copyWith({
    double? distanceKm,
    int? estimatedMinutes,
    List<_iqcp0pq2.GeoPointDto>? polyline,
    String? providerName,
    String? attribution,
    bool? isLiveRoute,
    String? tileUrlTemplate,
    bool? isGeoapifyTiles,
  }) {
    return CalculatedRoute(
      distanceKm: distanceKm ?? this.distanceKm,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      polyline: polyline ?? this.polyline.map((e0) => e0.copyWith()).toList(),
      providerName: providerName ?? this.providerName,
      attribution: attribution ?? this.attribution,
      isLiveRoute: isLiveRoute ?? this.isLiveRoute,
      tileUrlTemplate: tileUrlTemplate ?? this.tileUrlTemplate,
      isGeoapifyTiles: isGeoapifyTiles ?? this.isGeoapifyTiles,
    );
  }
}

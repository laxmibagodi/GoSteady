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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class GeoPointDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GeoPointDto._({
    required this.lat,
    required this.lng,
  });

  factory GeoPointDto({
    required double lat,
    required double lng,
  }) = _GeoPointDtoImpl;

  factory GeoPointDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return GeoPointDto(
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lng: (jsonSerialization['lng'] as num).toDouble(),
    );
  }

  double lat;

  double lng;

  /// Returns a shallow copy of this [GeoPointDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GeoPointDto copyWith({
    double? lat,
    double? lng,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GeoPointDto',
      'lat': lat,
      'lng': lng,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GeoPointDto',
      'lat': lat,
      'lng': lng,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _GeoPointDtoImpl extends GeoPointDto {
  _GeoPointDtoImpl({
    required double lat,
    required double lng,
  }) : super._(
         lat: lat,
         lng: lng,
       );

  /// Returns a shallow copy of this [GeoPointDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GeoPointDto copyWith({
    double? lat,
    double? lng,
  }) {
    return GeoPointDto(
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }
}

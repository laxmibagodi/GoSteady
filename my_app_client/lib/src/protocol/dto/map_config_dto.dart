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

abstract class MapConfigDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MapConfigDto._({
    required this.tileUrlTemplate,
    required this.attribution,
    required this.providerName,
    required this.isGeoapify,
  });

  factory MapConfigDto({
    required String tileUrlTemplate,
    required String attribution,
    required String providerName,
    required bool isGeoapify,
  }) = _MapConfigDtoImpl;

  factory MapConfigDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return MapConfigDto(
      tileUrlTemplate: jsonSerialization['tileUrlTemplate'] as String,
      attribution: jsonSerialization['attribution'] as String,
      providerName: jsonSerialization['providerName'] as String,
      isGeoapify: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isGeoapify'],
      ),
    );
  }

  String tileUrlTemplate;

  String attribution;

  String providerName;

  bool isGeoapify;

  /// Returns a shallow copy of this [MapConfigDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MapConfigDto copyWith({
    String? tileUrlTemplate,
    String? attribution,
    String? providerName,
    bool? isGeoapify,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MapConfigDto',
      'tileUrlTemplate': tileUrlTemplate,
      'attribution': attribution,
      'providerName': providerName,
      'isGeoapify': isGeoapify,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MapConfigDto',
      'tileUrlTemplate': tileUrlTemplate,
      'attribution': attribution,
      'providerName': providerName,
      'isGeoapify': isGeoapify,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MapConfigDtoImpl extends MapConfigDto {
  _MapConfigDtoImpl({
    required String tileUrlTemplate,
    required String attribution,
    required String providerName,
    required bool isGeoapify,
  }) : super._(
         tileUrlTemplate: tileUrlTemplate,
         attribution: attribution,
         providerName: providerName,
         isGeoapify: isGeoapify,
       );

  /// Returns a shallow copy of this [MapConfigDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MapConfigDto copyWith({
    String? tileUrlTemplate,
    String? attribution,
    String? providerName,
    bool? isGeoapify,
  }) {
    return MapConfigDto(
      tileUrlTemplate: tileUrlTemplate ?? this.tileUrlTemplate,
      attribution: attribution ?? this.attribution,
      providerName: providerName ?? this.providerName,
      isGeoapify: isGeoapify ?? this.isGeoapify,
    );
  }
}

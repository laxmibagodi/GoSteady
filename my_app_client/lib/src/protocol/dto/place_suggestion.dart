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

abstract class PlaceSuggestion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlaceSuggestion._({
    required this.label,
    this.subtitle,
    required this.lat,
    required this.lng,
    required this.providerName,
  });

  factory PlaceSuggestion({
    required String label,
    String? subtitle,
    required double lat,
    required double lng,
    required String providerName,
  }) = _PlaceSuggestionImpl;

  factory PlaceSuggestion.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaceSuggestion(
      label: jsonSerialization['label'] as String,
      subtitle: jsonSerialization['subtitle'] as String?,
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lng: (jsonSerialization['lng'] as num).toDouble(),
      providerName: jsonSerialization['providerName'] as String,
    );
  }

  String label;

  String? subtitle;

  double lat;

  double lng;

  String providerName;

  /// Returns a shallow copy of this [PlaceSuggestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlaceSuggestion copyWith({
    String? label,
    String? subtitle,
    double? lat,
    double? lng,
    String? providerName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaceSuggestion',
      'label': label,
      if (subtitle != null) 'subtitle': subtitle,
      'lat': lat,
      'lng': lng,
      'providerName': providerName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaceSuggestion',
      'label': label,
      if (subtitle != null) 'subtitle': subtitle,
      'lat': lat,
      'lng': lng,
      'providerName': providerName,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlaceSuggestionImpl extends PlaceSuggestion {
  _PlaceSuggestionImpl({
    required String label,
    String? subtitle,
    required double lat,
    required double lng,
    required String providerName,
  }) : super._(
         label: label,
         subtitle: subtitle,
         lat: lat,
         lng: lng,
         providerName: providerName,
       );

  /// Returns a shallow copy of this [PlaceSuggestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlaceSuggestion copyWith({
    String? label,
    Object? subtitle = _Undefined,
    double? lat,
    double? lng,
    String? providerName,
  }) {
    return PlaceSuggestion(
      label: label ?? this.label,
      subtitle: subtitle is String? ? subtitle : this.subtitle,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      providerName: providerName ?? this.providerName,
    );
  }
}

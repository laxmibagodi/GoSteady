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

abstract class SystemConfig
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SystemConfig._({
    this.id,
    int? cancellationGraceMinutes,
    double? maxDetourKm,
    int? recoveryWindowMinutes,
    String? routingProviderMode,
    bool? autoRescueFallback,
    DateTime? updatedAt,
  }) : cancellationGraceMinutes = cancellationGraceMinutes ?? 60,
       maxDetourKm = maxDetourKm ?? 5.0,
       recoveryWindowMinutes = recoveryWindowMinutes ?? 30,
       routingProviderMode = routingProviderMode ?? 'geoapify-osm',
       autoRescueFallback = autoRescueFallback ?? true,
       updatedAt = updatedAt ?? DateTime.now();

  factory SystemConfig({
    int? id,
    int? cancellationGraceMinutes,
    double? maxDetourKm,
    int? recoveryWindowMinutes,
    String? routingProviderMode,
    bool? autoRescueFallback,
    DateTime? updatedAt,
  }) = _SystemConfigImpl;

  factory SystemConfig.fromJson(Map<String, dynamic> jsonSerialization) {
    return SystemConfig(
      id: jsonSerialization['id'] as int?,
      cancellationGraceMinutes:
          jsonSerialization['cancellationGraceMinutes'] as int?,
      maxDetourKm: (jsonSerialization['maxDetourKm'] as num?)?.toDouble(),
      recoveryWindowMinutes: jsonSerialization['recoveryWindowMinutes'] as int?,
      routingProviderMode: jsonSerialization['routingProviderMode'] as String?,
      autoRescueFallback: jsonSerialization['autoRescueFallback'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['autoRescueFallback'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int cancellationGraceMinutes;

  double maxDetourKm;

  int recoveryWindowMinutes;

  String routingProviderMode;

  bool autoRescueFallback;

  DateTime updatedAt;

  /// Returns a shallow copy of this [SystemConfig]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SystemConfig copyWith({
    int? id,
    int? cancellationGraceMinutes,
    double? maxDetourKm,
    int? recoveryWindowMinutes,
    String? routingProviderMode,
    bool? autoRescueFallback,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SystemConfig',
      if (id != null) 'id': id,
      'cancellationGraceMinutes': cancellationGraceMinutes,
      'maxDetourKm': maxDetourKm,
      'recoveryWindowMinutes': recoveryWindowMinutes,
      'routingProviderMode': routingProviderMode,
      'autoRescueFallback': autoRescueFallback,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SystemConfig',
      if (id != null) 'id': id,
      'cancellationGraceMinutes': cancellationGraceMinutes,
      'maxDetourKm': maxDetourKm,
      'recoveryWindowMinutes': recoveryWindowMinutes,
      'routingProviderMode': routingProviderMode,
      'autoRescueFallback': autoRescueFallback,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SystemConfigImpl extends SystemConfig {
  _SystemConfigImpl({
    int? id,
    int? cancellationGraceMinutes,
    double? maxDetourKm,
    int? recoveryWindowMinutes,
    String? routingProviderMode,
    bool? autoRescueFallback,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         cancellationGraceMinutes: cancellationGraceMinutes,
         maxDetourKm: maxDetourKm,
         recoveryWindowMinutes: recoveryWindowMinutes,
         routingProviderMode: routingProviderMode,
         autoRescueFallback: autoRescueFallback,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [SystemConfig]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SystemConfig copyWith({
    Object? id = _Undefined,
    int? cancellationGraceMinutes,
    double? maxDetourKm,
    int? recoveryWindowMinutes,
    String? routingProviderMode,
    bool? autoRescueFallback,
    DateTime? updatedAt,
  }) {
    return SystemConfig(
      id: id is int? ? id : this.id,
      cancellationGraceMinutes:
          cancellationGraceMinutes ?? this.cancellationGraceMinutes,
      maxDetourKm: maxDetourKm ?? this.maxDetourKm,
      recoveryWindowMinutes:
          recoveryWindowMinutes ?? this.recoveryWindowMinutes,
      routingProviderMode: routingProviderMode ?? this.routingProviderMode,
      autoRescueFallback: autoRescueFallback ?? this.autoRescueFallback,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

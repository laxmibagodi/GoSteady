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

abstract class CommuteRoute
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CommuteRoute._({
    this.id,
    required this.name,
    required this.corridorCode,
    required this.originLabel,
    required this.originLat,
    required this.originLng,
    required this.destinationLabel,
    required this.destinationLat,
    required this.destinationLng,
    required this.distanceKm,
    required this.estimatedMinutes,
    this.waypointsJson,
    bool? isActive,
    DateTime? createdAt,
  }) : isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory CommuteRoute({
    int? id,
    required String name,
    required String corridorCode,
    required String originLabel,
    required double originLat,
    required double originLng,
    required String destinationLabel,
    required double destinationLat,
    required double destinationLng,
    required double distanceKm,
    required int estimatedMinutes,
    String? waypointsJson,
    bool? isActive,
    DateTime? createdAt,
  }) = _CommuteRouteImpl;

  factory CommuteRoute.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommuteRoute(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      corridorCode: jsonSerialization['corridorCode'] as String,
      originLabel: jsonSerialization['originLabel'] as String,
      originLat: (jsonSerialization['originLat'] as num).toDouble(),
      originLng: (jsonSerialization['originLng'] as num).toDouble(),
      destinationLabel: jsonSerialization['destinationLabel'] as String,
      destinationLat: (jsonSerialization['destinationLat'] as num).toDouble(),
      destinationLng: (jsonSerialization['destinationLng'] as num).toDouble(),
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      waypointsJson: jsonSerialization['waypointsJson'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String corridorCode;

  String originLabel;

  double originLat;

  double originLng;

  String destinationLabel;

  double destinationLat;

  double destinationLng;

  double distanceKm;

  int estimatedMinutes;

  String? waypointsJson;

  bool isActive;

  DateTime createdAt;

  /// Returns a shallow copy of this [CommuteRoute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CommuteRoute copyWith({
    int? id,
    String? name,
    String? corridorCode,
    String? originLabel,
    double? originLat,
    double? originLng,
    String? destinationLabel,
    double? destinationLat,
    double? destinationLng,
    double? distanceKm,
    int? estimatedMinutes,
    String? waypointsJson,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommuteRoute',
      if (id != null) 'id': id,
      'name': name,
      'corridorCode': corridorCode,
      'originLabel': originLabel,
      'originLat': originLat,
      'originLng': originLng,
      'destinationLabel': destinationLabel,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'distanceKm': distanceKm,
      'estimatedMinutes': estimatedMinutes,
      if (waypointsJson != null) 'waypointsJson': waypointsJson,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommuteRoute',
      if (id != null) 'id': id,
      'name': name,
      'corridorCode': corridorCode,
      'originLabel': originLabel,
      'originLat': originLat,
      'originLng': originLng,
      'destinationLabel': destinationLabel,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'distanceKm': distanceKm,
      'estimatedMinutes': estimatedMinutes,
      if (waypointsJson != null) 'waypointsJson': waypointsJson,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommuteRouteImpl extends CommuteRoute {
  _CommuteRouteImpl({
    int? id,
    required String name,
    required String corridorCode,
    required String originLabel,
    required double originLat,
    required double originLng,
    required String destinationLabel,
    required double destinationLat,
    required double destinationLng,
    required double distanceKm,
    required int estimatedMinutes,
    String? waypointsJson,
    bool? isActive,
    DateTime? createdAt,
  }) : super._(
         id: id,
         name: name,
         corridorCode: corridorCode,
         originLabel: originLabel,
         originLat: originLat,
         originLng: originLng,
         destinationLabel: destinationLabel,
         destinationLat: destinationLat,
         destinationLng: destinationLng,
         distanceKm: distanceKm,
         estimatedMinutes: estimatedMinutes,
         waypointsJson: waypointsJson,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CommuteRoute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CommuteRoute copyWith({
    Object? id = _Undefined,
    String? name,
    String? corridorCode,
    String? originLabel,
    double? originLat,
    double? originLng,
    String? destinationLabel,
    double? destinationLat,
    double? destinationLng,
    double? distanceKm,
    int? estimatedMinutes,
    Object? waypointsJson = _Undefined,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return CommuteRoute(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      corridorCode: corridorCode ?? this.corridorCode,
      originLabel: originLabel ?? this.originLabel,
      originLat: originLat ?? this.originLat,
      originLng: originLng ?? this.originLng,
      destinationLabel: destinationLabel ?? this.destinationLabel,
      destinationLat: destinationLat ?? this.destinationLat,
      destinationLng: destinationLng ?? this.destinationLng,
      distanceKm: distanceKm ?? this.distanceKm,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      waypointsJson: waypointsJson is String?
          ? waypointsJson
          : this.waypointsJson,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

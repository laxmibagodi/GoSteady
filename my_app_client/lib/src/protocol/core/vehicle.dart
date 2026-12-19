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

abstract class Vehicle
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Vehicle._({
    this.id,
    required this.ownerId,
    required this.make,
    required this.model,
    required this.color,
    required this.plateNumber,
    required this.seatCapacity,
    String? fuelType,
    double? co2GramsPerKm,
    bool? isActive,
    DateTime? createdAt,
  }) : fuelType = fuelType ?? 'petrol',
       co2GramsPerKm = co2GramsPerKm ?? 145.0,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory Vehicle({
    int? id,
    required int ownerId,
    required String make,
    required String model,
    required String color,
    required String plateNumber,
    required int seatCapacity,
    String? fuelType,
    double? co2GramsPerKm,
    bool? isActive,
    DateTime? createdAt,
  }) = _VehicleImpl;

  factory Vehicle.fromJson(Map<String, dynamic> jsonSerialization) {
    return Vehicle(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as int,
      make: jsonSerialization['make'] as String,
      model: jsonSerialization['model'] as String,
      color: jsonSerialization['color'] as String,
      plateNumber: jsonSerialization['plateNumber'] as String,
      seatCapacity: jsonSerialization['seatCapacity'] as int,
      fuelType: jsonSerialization['fuelType'] as String?,
      co2GramsPerKm: (jsonSerialization['co2GramsPerKm'] as num?)?.toDouble(),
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

  int ownerId;

  String make;

  String model;

  String color;

  String plateNumber;

  int seatCapacity;

  String fuelType;

  double co2GramsPerKm;

  bool isActive;

  DateTime createdAt;

  /// Returns a shallow copy of this [Vehicle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Vehicle copyWith({
    int? id,
    int? ownerId,
    String? make,
    String? model,
    String? color,
    String? plateNumber,
    int? seatCapacity,
    String? fuelType,
    double? co2GramsPerKm,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Vehicle',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'make': make,
      'model': model,
      'color': color,
      'plateNumber': plateNumber,
      'seatCapacity': seatCapacity,
      'fuelType': fuelType,
      'co2GramsPerKm': co2GramsPerKm,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Vehicle',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'make': make,
      'model': model,
      'color': color,
      'plateNumber': plateNumber,
      'seatCapacity': seatCapacity,
      'fuelType': fuelType,
      'co2GramsPerKm': co2GramsPerKm,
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

class _VehicleImpl extends Vehicle {
  _VehicleImpl({
    int? id,
    required int ownerId,
    required String make,
    required String model,
    required String color,
    required String plateNumber,
    required int seatCapacity,
    String? fuelType,
    double? co2GramsPerKm,
    bool? isActive,
    DateTime? createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         make: make,
         model: model,
         color: color,
         plateNumber: plateNumber,
         seatCapacity: seatCapacity,
         fuelType: fuelType,
         co2GramsPerKm: co2GramsPerKm,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Vehicle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Vehicle copyWith({
    Object? id = _Undefined,
    int? ownerId,
    String? make,
    String? model,
    String? color,
    String? plateNumber,
    int? seatCapacity,
    String? fuelType,
    double? co2GramsPerKm,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return Vehicle(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      make: make ?? this.make,
      model: model ?? this.model,
      color: color ?? this.color,
      plateNumber: plateNumber ?? this.plateNumber,
      seatCapacity: seatCapacity ?? this.seatCapacity,
      fuelType: fuelType ?? this.fuelType,
      co2GramsPerKm: co2GramsPerKm ?? this.co2GramsPerKm,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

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
import '../enums/commuter_type.dart' as _ijdtj6h9;

abstract class CommuteBackupGroup
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CommuteBackupGroup._({
    this.id,
    required this.name,
    required this.corridorCode,
    required this.commuterType,
    required this.originLabel,
    required this.destinationLabel,
    required this.departureWindow,
    bool? isPrimary,
    int? maxMembers,
    int? activeSeatsAvailable,
    this.createdByUserId,
    bool? isActive,
    DateTime? createdAt,
  }) : isPrimary = isPrimary ?? false,
       maxMembers = maxMembers ?? 12,
       activeSeatsAvailable = activeSeatsAvailable ?? 0,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory CommuteBackupGroup({
    int? id,
    required String name,
    required String corridorCode,
    required _ijdtj6h9.CommuterType commuterType,
    required String originLabel,
    required String destinationLabel,
    required String departureWindow,
    bool? isPrimary,
    int? maxMembers,
    int? activeSeatsAvailable,
    int? createdByUserId,
    bool? isActive,
    DateTime? createdAt,
  }) = _CommuteBackupGroupImpl;

  factory CommuteBackupGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommuteBackupGroup(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      corridorCode: jsonSerialization['corridorCode'] as String,
      commuterType: _ijdtj6h9.CommuterType.fromJson(
        (jsonSerialization['commuterType'] as String),
      ),
      originLabel: jsonSerialization['originLabel'] as String,
      destinationLabel: jsonSerialization['destinationLabel'] as String,
      departureWindow: jsonSerialization['departureWindow'] as String,
      isPrimary: jsonSerialization['isPrimary'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPrimary']),
      maxMembers: jsonSerialization['maxMembers'] as int?,
      activeSeatsAvailable: jsonSerialization['activeSeatsAvailable'] as int?,
      createdByUserId: jsonSerialization['createdByUserId'] as int?,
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

  _ijdtj6h9.CommuterType commuterType;

  String originLabel;

  String destinationLabel;

  String departureWindow;

  bool isPrimary;

  int maxMembers;

  int activeSeatsAvailable;

  int? createdByUserId;

  bool isActive;

  DateTime createdAt;

  /// Returns a shallow copy of this [CommuteBackupGroup]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CommuteBackupGroup copyWith({
    int? id,
    String? name,
    String? corridorCode,
    _ijdtj6h9.CommuterType? commuterType,
    String? originLabel,
    String? destinationLabel,
    String? departureWindow,
    bool? isPrimary,
    int? maxMembers,
    int? activeSeatsAvailable,
    int? createdByUserId,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommuteBackupGroup',
      if (id != null) 'id': id,
      'name': name,
      'corridorCode': corridorCode,
      'commuterType': commuterType.toJson(),
      'originLabel': originLabel,
      'destinationLabel': destinationLabel,
      'departureWindow': departureWindow,
      'isPrimary': isPrimary,
      'maxMembers': maxMembers,
      'activeSeatsAvailable': activeSeatsAvailable,
      if (createdByUserId != null) 'createdByUserId': createdByUserId,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommuteBackupGroup',
      if (id != null) 'id': id,
      'name': name,
      'corridorCode': corridorCode,
      'commuterType': commuterType.toJson(),
      'originLabel': originLabel,
      'destinationLabel': destinationLabel,
      'departureWindow': departureWindow,
      'isPrimary': isPrimary,
      'maxMembers': maxMembers,
      'activeSeatsAvailable': activeSeatsAvailable,
      if (createdByUserId != null) 'createdByUserId': createdByUserId,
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

class _CommuteBackupGroupImpl extends CommuteBackupGroup {
  _CommuteBackupGroupImpl({
    int? id,
    required String name,
    required String corridorCode,
    required _ijdtj6h9.CommuterType commuterType,
    required String originLabel,
    required String destinationLabel,
    required String departureWindow,
    bool? isPrimary,
    int? maxMembers,
    int? activeSeatsAvailable,
    int? createdByUserId,
    bool? isActive,
    DateTime? createdAt,
  }) : super._(
         id: id,
         name: name,
         corridorCode: corridorCode,
         commuterType: commuterType,
         originLabel: originLabel,
         destinationLabel: destinationLabel,
         departureWindow: departureWindow,
         isPrimary: isPrimary,
         maxMembers: maxMembers,
         activeSeatsAvailable: activeSeatsAvailable,
         createdByUserId: createdByUserId,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CommuteBackupGroup]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CommuteBackupGroup copyWith({
    Object? id = _Undefined,
    String? name,
    String? corridorCode,
    _ijdtj6h9.CommuterType? commuterType,
    String? originLabel,
    String? destinationLabel,
    String? departureWindow,
    bool? isPrimary,
    int? maxMembers,
    int? activeSeatsAvailable,
    Object? createdByUserId = _Undefined,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return CommuteBackupGroup(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      corridorCode: corridorCode ?? this.corridorCode,
      commuterType: commuterType ?? this.commuterType,
      originLabel: originLabel ?? this.originLabel,
      destinationLabel: destinationLabel ?? this.destinationLabel,
      departureWindow: departureWindow ?? this.departureWindow,
      isPrimary: isPrimary ?? this.isPrimary,
      maxMembers: maxMembers ?? this.maxMembers,
      activeSeatsAvailable: activeSeatsAvailable ?? this.activeSeatsAvailable,
      createdByUserId: createdByUserId is int?
          ? createdByUserId
          : this.createdByUserId,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

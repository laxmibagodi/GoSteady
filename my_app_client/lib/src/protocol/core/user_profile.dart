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
import '../enums/user_role.dart' as _ifev4lwy;

abstract class UserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserProfile._({
    this.id,
    required this.authUserId,
    required this.email,
    this.username,
    required this.fullName,
    this.phone,
    _ifev4lwy.UserRole? role,
    _ijdtj6h9.CommuterType? commuterType,
    this.organization,
    this.homeLabel,
    this.homeLat,
    this.homeLng,
    this.destinationLabel,
    this.destinationLat,
    this.destinationLng,
    this.preferredDepartureTime,
    double? maxDetourKm,
    this.emergencyContactName,
    this.emergencyContactPhone,
    bool? notificationsEnabled,
    double? trustScore,
    int? completedRidesCount,
    bool? isVerified,
    int? reliabilityPoints,
    int? rewardPoints,
    int? currentOnTimeStreak,
    int? bestOnTimeStreak,
    String? tierBadge,
    this.returnTime,
    String? operatingDays,
    bool? locationSharingConsent,
    bool? isDriverOnline,
    String? accountStatus,
    this.suspensionReason,
    bool? isDemoAccount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : role = role ?? _ifev4lwy.UserRole.passenger,
       commuterType = commuterType ?? _ijdtj6h9.CommuterType.college,
       maxDetourKm = maxDetourKm ?? 3.0,
       notificationsEnabled = notificationsEnabled ?? true,
       trustScore = trustScore ?? 80.0,
       completedRidesCount = completedRidesCount ?? 0,
       isVerified = isVerified ?? true,
       reliabilityPoints = reliabilityPoints ?? 120,
       rewardPoints = rewardPoints ?? 100,
       currentOnTimeStreak = currentOnTimeStreak ?? 0,
       bestOnTimeStreak = bestOnTimeStreak ?? 0,
       tierBadge = tierBadge ?? 'Reliable',
       operatingDays = operatingDays ?? 'MON,TUE,WED,THU,FRI',
       locationSharingConsent = locationSharingConsent ?? true,
       isDriverOnline = isDriverOnline ?? true,
       accountStatus = accountStatus ?? 'active',
       isDemoAccount = isDemoAccount ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory UserProfile({
    int? id,
    required _isc.UuidValue authUserId,
    required String email,
    String? username,
    required String fullName,
    String? phone,
    _ifev4lwy.UserRole? role,
    _ijdtj6h9.CommuterType? commuterType,
    String? organization,
    String? homeLabel,
    double? homeLat,
    double? homeLng,
    String? destinationLabel,
    double? destinationLat,
    double? destinationLng,
    String? preferredDepartureTime,
    double? maxDetourKm,
    String? emergencyContactName,
    String? emergencyContactPhone,
    bool? notificationsEnabled,
    double? trustScore,
    int? completedRidesCount,
    bool? isVerified,
    int? reliabilityPoints,
    int? rewardPoints,
    int? currentOnTimeStreak,
    int? bestOnTimeStreak,
    String? tierBadge,
    String? returnTime,
    String? operatingDays,
    bool? locationSharingConsent,
    bool? isDriverOnline,
    String? accountStatus,
    String? suspensionReason,
    bool? isDemoAccount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      email: jsonSerialization['email'] as String,
      username: jsonSerialization['username'] as String?,
      fullName: jsonSerialization['fullName'] as String,
      phone: jsonSerialization['phone'] as String?,
      role: jsonSerialization['role'] == null
          ? null
          : _ifev4lwy.UserRole.fromJson((jsonSerialization['role'] as String)),
      commuterType: jsonSerialization['commuterType'] == null
          ? null
          : _ijdtj6h9.CommuterType.fromJson(
              (jsonSerialization['commuterType'] as String),
            ),
      organization: jsonSerialization['organization'] as String?,
      homeLabel: jsonSerialization['homeLabel'] as String?,
      homeLat: (jsonSerialization['homeLat'] as num?)?.toDouble(),
      homeLng: (jsonSerialization['homeLng'] as num?)?.toDouble(),
      destinationLabel: jsonSerialization['destinationLabel'] as String?,
      destinationLat: (jsonSerialization['destinationLat'] as num?)?.toDouble(),
      destinationLng: (jsonSerialization['destinationLng'] as num?)?.toDouble(),
      preferredDepartureTime:
          jsonSerialization['preferredDepartureTime'] as String?,
      maxDetourKm: (jsonSerialization['maxDetourKm'] as num?)?.toDouble(),
      emergencyContactName:
          jsonSerialization['emergencyContactName'] as String?,
      emergencyContactPhone:
          jsonSerialization['emergencyContactPhone'] as String?,
      notificationsEnabled: jsonSerialization['notificationsEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['notificationsEnabled'],
            ),
      trustScore: (jsonSerialization['trustScore'] as num?)?.toDouble(),
      completedRidesCount: jsonSerialization['completedRidesCount'] as int?,
      isVerified: jsonSerialization['isVerified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isVerified']),
      reliabilityPoints: jsonSerialization['reliabilityPoints'] as int?,
      rewardPoints: jsonSerialization['rewardPoints'] as int?,
      currentOnTimeStreak: jsonSerialization['currentOnTimeStreak'] as int?,
      bestOnTimeStreak: jsonSerialization['bestOnTimeStreak'] as int?,
      tierBadge: jsonSerialization['tierBadge'] as String?,
      returnTime: jsonSerialization['returnTime'] as String?,
      operatingDays: jsonSerialization['operatingDays'] as String?,
      locationSharingConsent:
          jsonSerialization['locationSharingConsent'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['locationSharingConsent'],
            ),
      isDriverOnline: jsonSerialization['isDriverOnline'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isDriverOnline'],
            ),
      accountStatus: jsonSerialization['accountStatus'] as String?,
      suspensionReason: jsonSerialization['suspensionReason'] as String?,
      isDemoAccount: jsonSerialization['isDemoAccount'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemoAccount']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  String email;

  String? username;

  String fullName;

  String? phone;

  _ifev4lwy.UserRole role;

  _ijdtj6h9.CommuterType commuterType;

  String? organization;

  String? homeLabel;

  double? homeLat;

  double? homeLng;

  String? destinationLabel;

  double? destinationLat;

  double? destinationLng;

  String? preferredDepartureTime;

  double maxDetourKm;

  String? emergencyContactName;

  String? emergencyContactPhone;

  bool notificationsEnabled;

  double trustScore;

  int completedRidesCount;

  bool isVerified;

  int reliabilityPoints;

  int rewardPoints;

  int currentOnTimeStreak;

  int bestOnTimeStreak;

  String tierBadge;

  String? returnTime;

  String operatingDays;

  bool locationSharingConsent;

  bool isDriverOnline;

  String accountStatus;

  String? suspensionReason;

  bool isDemoAccount;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    String? email,
    String? username,
    String? fullName,
    String? phone,
    _ifev4lwy.UserRole? role,
    _ijdtj6h9.CommuterType? commuterType,
    String? organization,
    String? homeLabel,
    double? homeLat,
    double? homeLng,
    String? destinationLabel,
    double? destinationLat,
    double? destinationLng,
    String? preferredDepartureTime,
    double? maxDetourKm,
    String? emergencyContactName,
    String? emergencyContactPhone,
    bool? notificationsEnabled,
    double? trustScore,
    int? completedRidesCount,
    bool? isVerified,
    int? reliabilityPoints,
    int? rewardPoints,
    int? currentOnTimeStreak,
    int? bestOnTimeStreak,
    String? tierBadge,
    String? returnTime,
    String? operatingDays,
    bool? locationSharingConsent,
    bool? isDriverOnline,
    String? accountStatus,
    String? suspensionReason,
    bool? isDemoAccount,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'email': email,
      if (username != null) 'username': username,
      'fullName': fullName,
      if (phone != null) 'phone': phone,
      'role': role.toJson(),
      'commuterType': commuterType.toJson(),
      if (organization != null) 'organization': organization,
      if (homeLabel != null) 'homeLabel': homeLabel,
      if (homeLat != null) 'homeLat': homeLat,
      if (homeLng != null) 'homeLng': homeLng,
      if (destinationLabel != null) 'destinationLabel': destinationLabel,
      if (destinationLat != null) 'destinationLat': destinationLat,
      if (destinationLng != null) 'destinationLng': destinationLng,
      if (preferredDepartureTime != null)
        'preferredDepartureTime': preferredDepartureTime,
      'maxDetourKm': maxDetourKm,
      if (emergencyContactName != null)
        'emergencyContactName': emergencyContactName,
      if (emergencyContactPhone != null)
        'emergencyContactPhone': emergencyContactPhone,
      'notificationsEnabled': notificationsEnabled,
      'trustScore': trustScore,
      'completedRidesCount': completedRidesCount,
      'isVerified': isVerified,
      'reliabilityPoints': reliabilityPoints,
      'rewardPoints': rewardPoints,
      'currentOnTimeStreak': currentOnTimeStreak,
      'bestOnTimeStreak': bestOnTimeStreak,
      'tierBadge': tierBadge,
      if (returnTime != null) 'returnTime': returnTime,
      'operatingDays': operatingDays,
      'locationSharingConsent': locationSharingConsent,
      'isDriverOnline': isDriverOnline,
      'accountStatus': accountStatus,
      if (suspensionReason != null) 'suspensionReason': suspensionReason,
      'isDemoAccount': isDemoAccount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'email': email,
      if (username != null) 'username': username,
      'fullName': fullName,
      if (phone != null) 'phone': phone,
      'role': role.toJson(),
      'commuterType': commuterType.toJson(),
      if (organization != null) 'organization': organization,
      if (homeLabel != null) 'homeLabel': homeLabel,
      if (homeLat != null) 'homeLat': homeLat,
      if (homeLng != null) 'homeLng': homeLng,
      if (destinationLabel != null) 'destinationLabel': destinationLabel,
      if (destinationLat != null) 'destinationLat': destinationLat,
      if (destinationLng != null) 'destinationLng': destinationLng,
      if (preferredDepartureTime != null)
        'preferredDepartureTime': preferredDepartureTime,
      'maxDetourKm': maxDetourKm,
      if (emergencyContactName != null)
        'emergencyContactName': emergencyContactName,
      if (emergencyContactPhone != null)
        'emergencyContactPhone': emergencyContactPhone,
      'notificationsEnabled': notificationsEnabled,
      'trustScore': trustScore,
      'completedRidesCount': completedRidesCount,
      'isVerified': isVerified,
      'reliabilityPoints': reliabilityPoints,
      'rewardPoints': rewardPoints,
      'currentOnTimeStreak': currentOnTimeStreak,
      'bestOnTimeStreak': bestOnTimeStreak,
      'tierBadge': tierBadge,
      if (returnTime != null) 'returnTime': returnTime,
      'operatingDays': operatingDays,
      'locationSharingConsent': locationSharingConsent,
      'isDriverOnline': isDriverOnline,
      'accountStatus': accountStatus,
      if (suspensionReason != null) 'suspensionReason': suspensionReason,
      'isDemoAccount': isDemoAccount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
    required String email,
    String? username,
    required String fullName,
    String? phone,
    _ifev4lwy.UserRole? role,
    _ijdtj6h9.CommuterType? commuterType,
    String? organization,
    String? homeLabel,
    double? homeLat,
    double? homeLng,
    String? destinationLabel,
    double? destinationLat,
    double? destinationLng,
    String? preferredDepartureTime,
    double? maxDetourKm,
    String? emergencyContactName,
    String? emergencyContactPhone,
    bool? notificationsEnabled,
    double? trustScore,
    int? completedRidesCount,
    bool? isVerified,
    int? reliabilityPoints,
    int? rewardPoints,
    int? currentOnTimeStreak,
    int? bestOnTimeStreak,
    String? tierBadge,
    String? returnTime,
    String? operatingDays,
    bool? locationSharingConsent,
    bool? isDriverOnline,
    String? accountStatus,
    String? suspensionReason,
    bool? isDemoAccount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         email: email,
         username: username,
         fullName: fullName,
         phone: phone,
         role: role,
         commuterType: commuterType,
         organization: organization,
         homeLabel: homeLabel,
         homeLat: homeLat,
         homeLng: homeLng,
         destinationLabel: destinationLabel,
         destinationLat: destinationLat,
         destinationLng: destinationLng,
         preferredDepartureTime: preferredDepartureTime,
         maxDetourKm: maxDetourKm,
         emergencyContactName: emergencyContactName,
         emergencyContactPhone: emergencyContactPhone,
         notificationsEnabled: notificationsEnabled,
         trustScore: trustScore,
         completedRidesCount: completedRidesCount,
         isVerified: isVerified,
         reliabilityPoints: reliabilityPoints,
         rewardPoints: rewardPoints,
         currentOnTimeStreak: currentOnTimeStreak,
         bestOnTimeStreak: bestOnTimeStreak,
         tierBadge: tierBadge,
         returnTime: returnTime,
         operatingDays: operatingDays,
         locationSharingConsent: locationSharingConsent,
         isDriverOnline: isDriverOnline,
         accountStatus: accountStatus,
         suspensionReason: suspensionReason,
         isDemoAccount: isDemoAccount,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    String? email,
    Object? username = _Undefined,
    String? fullName,
    Object? phone = _Undefined,
    _ifev4lwy.UserRole? role,
    _ijdtj6h9.CommuterType? commuterType,
    Object? organization = _Undefined,
    Object? homeLabel = _Undefined,
    Object? homeLat = _Undefined,
    Object? homeLng = _Undefined,
    Object? destinationLabel = _Undefined,
    Object? destinationLat = _Undefined,
    Object? destinationLng = _Undefined,
    Object? preferredDepartureTime = _Undefined,
    double? maxDetourKm,
    Object? emergencyContactName = _Undefined,
    Object? emergencyContactPhone = _Undefined,
    bool? notificationsEnabled,
    double? trustScore,
    int? completedRidesCount,
    bool? isVerified,
    int? reliabilityPoints,
    int? rewardPoints,
    int? currentOnTimeStreak,
    int? bestOnTimeStreak,
    String? tierBadge,
    Object? returnTime = _Undefined,
    String? operatingDays,
    bool? locationSharingConsent,
    bool? isDriverOnline,
    String? accountStatus,
    Object? suspensionReason = _Undefined,
    bool? isDemoAccount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      email: email ?? this.email,
      username: username is String? ? username : this.username,
      fullName: fullName ?? this.fullName,
      phone: phone is String? ? phone : this.phone,
      role: role ?? this.role,
      commuterType: commuterType ?? this.commuterType,
      organization: organization is String? ? organization : this.organization,
      homeLabel: homeLabel is String? ? homeLabel : this.homeLabel,
      homeLat: homeLat is double? ? homeLat : this.homeLat,
      homeLng: homeLng is double? ? homeLng : this.homeLng,
      destinationLabel: destinationLabel is String?
          ? destinationLabel
          : this.destinationLabel,
      destinationLat: destinationLat is double?
          ? destinationLat
          : this.destinationLat,
      destinationLng: destinationLng is double?
          ? destinationLng
          : this.destinationLng,
      preferredDepartureTime: preferredDepartureTime is String?
          ? preferredDepartureTime
          : this.preferredDepartureTime,
      maxDetourKm: maxDetourKm ?? this.maxDetourKm,
      emergencyContactName: emergencyContactName is String?
          ? emergencyContactName
          : this.emergencyContactName,
      emergencyContactPhone: emergencyContactPhone is String?
          ? emergencyContactPhone
          : this.emergencyContactPhone,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      trustScore: trustScore ?? this.trustScore,
      completedRidesCount: completedRidesCount ?? this.completedRidesCount,
      isVerified: isVerified ?? this.isVerified,
      reliabilityPoints: reliabilityPoints ?? this.reliabilityPoints,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      currentOnTimeStreak: currentOnTimeStreak ?? this.currentOnTimeStreak,
      bestOnTimeStreak: bestOnTimeStreak ?? this.bestOnTimeStreak,
      tierBadge: tierBadge ?? this.tierBadge,
      returnTime: returnTime is String? ? returnTime : this.returnTime,
      operatingDays: operatingDays ?? this.operatingDays,
      locationSharingConsent:
          locationSharingConsent ?? this.locationSharingConsent,
      isDriverOnline: isDriverOnline ?? this.isDriverOnline,
      accountStatus: accountStatus ?? this.accountStatus,
      suspensionReason: suspensionReason is String?
          ? suspensionReason
          : this.suspensionReason,
      isDemoAccount: isDemoAccount ?? this.isDemoAccount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

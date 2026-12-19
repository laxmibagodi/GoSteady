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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import '../enums/commuter_type.dart' as _ijdtj6h9;
import '../enums/user_role.dart' as _ifev4lwy;

abstract class UserProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserProfile._({
    this.id,
    required this.authUserId,
    required this.email,
    this.username,
    this.passwordHash,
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
    required _is.UuidValue authUserId,
    required String email,
    String? username,
    String? passwordHash,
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
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      email: jsonSerialization['email'] as String,
      username: jsonSerialization['username'] as String?,
      passwordHash: jsonSerialization['passwordHash'] as String?,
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
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['notificationsEnabled'],
            ),
      trustScore: (jsonSerialization['trustScore'] as num?)?.toDouble(),
      completedRidesCount: jsonSerialization['completedRidesCount'] as int?,
      isVerified: jsonSerialization['isVerified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isVerified']),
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
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['locationSharingConsent'],
            ),
      isDriverOnline: jsonSerialization['isDriverOnline'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDriverOnline']),
      accountStatus: jsonSerialization['accountStatus'] as String?,
      suspensionReason: jsonSerialization['suspensionReason'] as String?,
      isDemoAccount: jsonSerialization['isDemoAccount'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDemoAccount']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = UserProfileTable();

  static const db = UserProfileRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  String email;

  String? username;

  String? passwordHash;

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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserProfile copyWith({
    int? id,
    _is.UuidValue? authUserId,
    String? email,
    String? username,
    String? passwordHash,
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
      if (passwordHash != null) 'passwordHash': passwordHash,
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

  static UserProfileInclude include() {
    return UserProfileInclude._();
  }

  static UserProfileIncludeList includeList({
    _is.WhereExpressionBuilder<UserProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    UserProfileInclude? include,
  }) {
    return UserProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    int? id,
    required _is.UuidValue authUserId,
    required String email,
    String? username,
    String? passwordHash,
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
         passwordHash: passwordHash,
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
  @_is.useResult
  @override
  UserProfile copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    String? email,
    Object? username = _Undefined,
    Object? passwordHash = _Undefined,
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
      passwordHash: passwordHash is String? ? passwordHash : this.passwordHash,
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

class UserProfileUpdateTable extends _is.UpdateTable<UserProfileTable> {
  UserProfileUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> username(String? value) => _is.ColumnValue(
    table.username,
    value,
  );

  _is.ColumnValue<String, String> passwordHash(String? value) =>
      _is.ColumnValue(
        table.passwordHash,
        value,
      );

  _is.ColumnValue<String, String> fullName(String value) => _is.ColumnValue(
    table.fullName,
    value,
  );

  _is.ColumnValue<String, String> phone(String? value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<_ifev4lwy.UserRole, _ifev4lwy.UserRole> role(
    _ifev4lwy.UserRole value,
  ) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<_ijdtj6h9.CommuterType, _ijdtj6h9.CommuterType> commuterType(
    _ijdtj6h9.CommuterType value,
  ) => _is.ColumnValue(
    table.commuterType,
    value,
  );

  _is.ColumnValue<String, String> organization(String? value) =>
      _is.ColumnValue(
        table.organization,
        value,
      );

  _is.ColumnValue<String, String> homeLabel(String? value) => _is.ColumnValue(
    table.homeLabel,
    value,
  );

  _is.ColumnValue<double, double> homeLat(double? value) => _is.ColumnValue(
    table.homeLat,
    value,
  );

  _is.ColumnValue<double, double> homeLng(double? value) => _is.ColumnValue(
    table.homeLng,
    value,
  );

  _is.ColumnValue<String, String> destinationLabel(String? value) =>
      _is.ColumnValue(
        table.destinationLabel,
        value,
      );

  _is.ColumnValue<double, double> destinationLat(double? value) =>
      _is.ColumnValue(
        table.destinationLat,
        value,
      );

  _is.ColumnValue<double, double> destinationLng(double? value) =>
      _is.ColumnValue(
        table.destinationLng,
        value,
      );

  _is.ColumnValue<String, String> preferredDepartureTime(String? value) =>
      _is.ColumnValue(
        table.preferredDepartureTime,
        value,
      );

  _is.ColumnValue<double, double> maxDetourKm(double value) => _is.ColumnValue(
    table.maxDetourKm,
    value,
  );

  _is.ColumnValue<String, String> emergencyContactName(String? value) =>
      _is.ColumnValue(
        table.emergencyContactName,
        value,
      );

  _is.ColumnValue<String, String> emergencyContactPhone(String? value) =>
      _is.ColumnValue(
        table.emergencyContactPhone,
        value,
      );

  _is.ColumnValue<bool, bool> notificationsEnabled(bool value) =>
      _is.ColumnValue(
        table.notificationsEnabled,
        value,
      );

  _is.ColumnValue<double, double> trustScore(double value) => _is.ColumnValue(
    table.trustScore,
    value,
  );

  _is.ColumnValue<int, int> completedRidesCount(int value) => _is.ColumnValue(
    table.completedRidesCount,
    value,
  );

  _is.ColumnValue<bool, bool> isVerified(bool value) => _is.ColumnValue(
    table.isVerified,
    value,
  );

  _is.ColumnValue<int, int> reliabilityPoints(int value) => _is.ColumnValue(
    table.reliabilityPoints,
    value,
  );

  _is.ColumnValue<int, int> rewardPoints(int value) => _is.ColumnValue(
    table.rewardPoints,
    value,
  );

  _is.ColumnValue<int, int> currentOnTimeStreak(int value) => _is.ColumnValue(
    table.currentOnTimeStreak,
    value,
  );

  _is.ColumnValue<int, int> bestOnTimeStreak(int value) => _is.ColumnValue(
    table.bestOnTimeStreak,
    value,
  );

  _is.ColumnValue<String, String> tierBadge(String value) => _is.ColumnValue(
    table.tierBadge,
    value,
  );

  _is.ColumnValue<String, String> returnTime(String? value) => _is.ColumnValue(
    table.returnTime,
    value,
  );

  _is.ColumnValue<String, String> operatingDays(String value) =>
      _is.ColumnValue(
        table.operatingDays,
        value,
      );

  _is.ColumnValue<bool, bool> locationSharingConsent(bool value) =>
      _is.ColumnValue(
        table.locationSharingConsent,
        value,
      );

  _is.ColumnValue<bool, bool> isDriverOnline(bool value) => _is.ColumnValue(
    table.isDriverOnline,
    value,
  );

  _is.ColumnValue<String, String> accountStatus(String value) =>
      _is.ColumnValue(
        table.accountStatus,
        value,
      );

  _is.ColumnValue<String, String> suspensionReason(String? value) =>
      _is.ColumnValue(
        table.suspensionReason,
        value,
      );

  _is.ColumnValue<bool, bool> isDemoAccount(bool value) => _is.ColumnValue(
    table.isDemoAccount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class UserProfileTable extends _is.Table<int?> {
  UserProfileTable({super.tableRelation}) : super(tableName: 'user_profile') {
    updateTable = UserProfileUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    username = _is.ColumnString(
      'username',
      this,
    );
    passwordHash = _is.ColumnString(
      'passwordHash',
      this,
    );
    fullName = _is.ColumnString(
      'fullName',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    role = _is.ColumnEnum(
      'role',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    commuterType = _is.ColumnEnum(
      'commuterType',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    organization = _is.ColumnString(
      'organization',
      this,
    );
    homeLabel = _is.ColumnString(
      'homeLabel',
      this,
    );
    homeLat = _is.ColumnDouble(
      'homeLat',
      this,
    );
    homeLng = _is.ColumnDouble(
      'homeLng',
      this,
    );
    destinationLabel = _is.ColumnString(
      'destinationLabel',
      this,
    );
    destinationLat = _is.ColumnDouble(
      'destinationLat',
      this,
    );
    destinationLng = _is.ColumnDouble(
      'destinationLng',
      this,
    );
    preferredDepartureTime = _is.ColumnString(
      'preferredDepartureTime',
      this,
    );
    maxDetourKm = _is.ColumnDouble(
      'maxDetourKm',
      this,
      hasDefault: true,
    );
    emergencyContactName = _is.ColumnString(
      'emergencyContactName',
      this,
    );
    emergencyContactPhone = _is.ColumnString(
      'emergencyContactPhone',
      this,
    );
    notificationsEnabled = _is.ColumnBool(
      'notificationsEnabled',
      this,
      hasDefault: true,
    );
    trustScore = _is.ColumnDouble(
      'trustScore',
      this,
      hasDefault: true,
    );
    completedRidesCount = _is.ColumnInt(
      'completedRidesCount',
      this,
      hasDefault: true,
    );
    isVerified = _is.ColumnBool(
      'isVerified',
      this,
      hasDefault: true,
    );
    reliabilityPoints = _is.ColumnInt(
      'reliabilityPoints',
      this,
      hasDefault: true,
    );
    rewardPoints = _is.ColumnInt(
      'rewardPoints',
      this,
      hasDefault: true,
    );
    currentOnTimeStreak = _is.ColumnInt(
      'currentOnTimeStreak',
      this,
      hasDefault: true,
    );
    bestOnTimeStreak = _is.ColumnInt(
      'bestOnTimeStreak',
      this,
      hasDefault: true,
    );
    tierBadge = _is.ColumnString(
      'tierBadge',
      this,
      hasDefault: true,
    );
    returnTime = _is.ColumnString(
      'returnTime',
      this,
    );
    operatingDays = _is.ColumnString(
      'operatingDays',
      this,
      hasDefault: true,
    );
    locationSharingConsent = _is.ColumnBool(
      'locationSharingConsent',
      this,
      hasDefault: true,
    );
    isDriverOnline = _is.ColumnBool(
      'isDriverOnline',
      this,
      hasDefault: true,
    );
    accountStatus = _is.ColumnString(
      'accountStatus',
      this,
      hasDefault: true,
    );
    suspensionReason = _is.ColumnString(
      'suspensionReason',
      this,
    );
    isDemoAccount = _is.ColumnBool(
      'isDemoAccount',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final UserProfileUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  late final _is.ColumnString email;

  late final _is.ColumnString username;

  late final _is.ColumnString passwordHash;

  late final _is.ColumnString fullName;

  late final _is.ColumnString phone;

  late final _is.ColumnEnum<_ifev4lwy.UserRole> role;

  late final _is.ColumnEnum<_ijdtj6h9.CommuterType> commuterType;

  late final _is.ColumnString organization;

  late final _is.ColumnString homeLabel;

  late final _is.ColumnDouble homeLat;

  late final _is.ColumnDouble homeLng;

  late final _is.ColumnString destinationLabel;

  late final _is.ColumnDouble destinationLat;

  late final _is.ColumnDouble destinationLng;

  late final _is.ColumnString preferredDepartureTime;

  late final _is.ColumnDouble maxDetourKm;

  late final _is.ColumnString emergencyContactName;

  late final _is.ColumnString emergencyContactPhone;

  late final _is.ColumnBool notificationsEnabled;

  late final _is.ColumnDouble trustScore;

  late final _is.ColumnInt completedRidesCount;

  late final _is.ColumnBool isVerified;

  late final _is.ColumnInt reliabilityPoints;

  late final _is.ColumnInt rewardPoints;

  late final _is.ColumnInt currentOnTimeStreak;

  late final _is.ColumnInt bestOnTimeStreak;

  late final _is.ColumnString tierBadge;

  late final _is.ColumnString returnTime;

  late final _is.ColumnString operatingDays;

  late final _is.ColumnBool locationSharingConsent;

  late final _is.ColumnBool isDriverOnline;

  late final _is.ColumnString accountStatus;

  late final _is.ColumnString suspensionReason;

  late final _is.ColumnBool isDemoAccount;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    email,
    username,
    passwordHash,
    fullName,
    phone,
    role,
    commuterType,
    organization,
    homeLabel,
    homeLat,
    homeLng,
    destinationLabel,
    destinationLat,
    destinationLng,
    preferredDepartureTime,
    maxDetourKm,
    emergencyContactName,
    emergencyContactPhone,
    notificationsEnabled,
    trustScore,
    completedRidesCount,
    isVerified,
    reliabilityPoints,
    rewardPoints,
    currentOnTimeStreak,
    bestOnTimeStreak,
    tierBadge,
    returnTime,
    operatingDays,
    locationSharingConsent,
    isDriverOnline,
    accountStatus,
    suspensionReason,
    isDemoAccount,
    createdAt,
    updatedAt,
  ];
}

class UserProfileInclude extends _is.IncludeObject {
  UserProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserProfile.t;
}

class UserProfileIncludeList extends _is.IncludeList {
  UserProfileIncludeList._({
    _is.WhereExpressionBuilder<UserProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserProfile.t;
}

class UserProfileRepository {
  const UserProfileRepository._();

  /// Returns a list of [UserProfile]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<UserProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserProfile>(
      where: where?.call(UserProfile.t),
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserProfile]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `UserProfile.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<UserProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserProfile>(
      where: where?.call(UserProfile.t),
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserProfile] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<UserProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserProfile>(
      where: where?.call(UserProfile.t),
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserProfile] by its [id] or null if no such row exists.
  Future<UserProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [UserProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserProfile>> insert(
    _is.DatabaseSession session,
    List<UserProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserProfile] and returns the inserted row.
  ///
  /// The returned [UserProfile] will have its `id` field set.
  Future<UserProfile> insertRow(
    _is.DatabaseSession session,
    UserProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserProfile]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [UserProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserProfile>> upsert(
    _is.DatabaseSession session,
    List<UserProfile> rows, {
    required _is.ColumnSelections<UserProfileTable> conflictColumns,
    _is.ColumnSelections<UserProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<UserProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserProfile>(
      rows,
      conflictColumns: conflictColumns(UserProfile.t),
      updateColumns: updateColumns?.call(UserProfile.t),
      updateWhere: updateWhere?.call(UserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserProfile] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [UserProfile] will have its `id` field set.
  Future<UserProfile?> upsertRow(
    _is.DatabaseSession session,
    UserProfile row, {
    required _is.ColumnSelections<UserProfileTable> conflictColumns,
    _is.ColumnSelections<UserProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<UserProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserProfile>(
      row,
      conflictColumns: conflictColumns(UserProfile.t),
      updateColumns: updateColumns?.call(UserProfile.t),
      updateWhere: updateWhere?.call(UserProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserProfile>> update(
    _is.DatabaseSession session,
    List<UserProfile> rows, {
    _is.ColumnSelections<UserProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserProfile>(
      rows,
      columns: columns?.call(UserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserProfile> updateRow(
    _is.DatabaseSession session,
    UserProfile row, {
    _is.ColumnSelections<UserProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserProfile>(
      row,
      columns: columns?.call(UserProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserProfile>(
      id,
      columnValues: columnValues(UserProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserProfile>(
      columnValues: columnValues(UserProfile.t.updateTable),
      where: where(UserProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserProfile]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserProfile>> delete(
    _is.DatabaseSession session,
    List<UserProfile> rows, {
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserProfile>(
      rows,
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserProfile].
  Future<UserProfile> deleteRow(
    _is.DatabaseSession session,
    UserProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserProfileTable> where,
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserProfile>(
      where: where(UserProfile.t),
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserProfile>(
      where: where?.call(UserProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserProfile>(
      where: where(UserProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

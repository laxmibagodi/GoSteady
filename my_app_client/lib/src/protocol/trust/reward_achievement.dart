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

abstract class RewardAchievement
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RewardAchievement._({
    this.id,
    required this.userId,
    required this.badgeCode,
    required this.title,
    required this.description,
    required this.points,
    DateTime? unlockedAt,
  }) : unlockedAt = unlockedAt ?? DateTime.now();

  factory RewardAchievement({
    int? id,
    required int userId,
    required String badgeCode,
    required String title,
    required String description,
    required int points,
    DateTime? unlockedAt,
  }) = _RewardAchievementImpl;

  factory RewardAchievement.fromJson(Map<String, dynamic> jsonSerialization) {
    return RewardAchievement(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      badgeCode: jsonSerialization['badgeCode'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      points: jsonSerialization['points'] as int,
      unlockedAt: jsonSerialization['unlockedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['unlockedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  String badgeCode;

  String title;

  String description;

  int points;

  DateTime unlockedAt;

  /// Returns a shallow copy of this [RewardAchievement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RewardAchievement copyWith({
    int? id,
    int? userId,
    String? badgeCode,
    String? title,
    String? description,
    int? points,
    DateTime? unlockedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RewardAchievement',
      if (id != null) 'id': id,
      'userId': userId,
      'badgeCode': badgeCode,
      'title': title,
      'description': description,
      'points': points,
      'unlockedAt': unlockedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RewardAchievement',
      if (id != null) 'id': id,
      'userId': userId,
      'badgeCode': badgeCode,
      'title': title,
      'description': description,
      'points': points,
      'unlockedAt': unlockedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RewardAchievementImpl extends RewardAchievement {
  _RewardAchievementImpl({
    int? id,
    required int userId,
    required String badgeCode,
    required String title,
    required String description,
    required int points,
    DateTime? unlockedAt,
  }) : super._(
         id: id,
         userId: userId,
         badgeCode: badgeCode,
         title: title,
         description: description,
         points: points,
         unlockedAt: unlockedAt,
       );

  /// Returns a shallow copy of this [RewardAchievement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RewardAchievement copyWith({
    Object? id = _Undefined,
    int? userId,
    String? badgeCode,
    String? title,
    String? description,
    int? points,
    DateTime? unlockedAt,
  }) {
    return RewardAchievement(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      badgeCode: badgeCode ?? this.badgeCode,
      title: title ?? this.title,
      description: description ?? this.description,
      points: points ?? this.points,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }
}

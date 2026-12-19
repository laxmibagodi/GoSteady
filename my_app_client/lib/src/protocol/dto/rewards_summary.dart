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
import 'package:my_app_client/src/protocol/protocol.dart' as _i1y7gueo;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../core/user_profile.dart' as _isj1wcqb;
import '../trust/reward_achievement.dart' as _i7rh3k6g;

abstract class RewardsSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RewardsSummary._({
    required this.rewardPoints,
    required this.tierBadge,
    required this.achievements,
    required this.leaderboard,
  });

  factory RewardsSummary({
    required int rewardPoints,
    required String tierBadge,
    required List<_i7rh3k6g.RewardAchievement> achievements,
    required List<_isj1wcqb.UserProfile> leaderboard,
  }) = _RewardsSummaryImpl;

  factory RewardsSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return RewardsSummary(
      rewardPoints: jsonSerialization['rewardPoints'] as int,
      tierBadge: jsonSerialization['tierBadge'] as String,
      achievements: _i1y7gueo.Protocol()
          .deserialize<List<_i7rh3k6g.RewardAchievement>>(
            jsonSerialization['achievements'],
          ),
      leaderboard: _i1y7gueo.Protocol()
          .deserialize<List<_isj1wcqb.UserProfile>>(
            jsonSerialization['leaderboard'],
          ),
    );
  }

  int rewardPoints;

  String tierBadge;

  List<_i7rh3k6g.RewardAchievement> achievements;

  List<_isj1wcqb.UserProfile> leaderboard;

  /// Returns a shallow copy of this [RewardsSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RewardsSummary copyWith({
    int? rewardPoints,
    String? tierBadge,
    List<_i7rh3k6g.RewardAchievement>? achievements,
    List<_isj1wcqb.UserProfile>? leaderboard,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RewardsSummary',
      'rewardPoints': rewardPoints,
      'tierBadge': tierBadge,
      'achievements': achievements.toJson(valueToJson: (v) => v.toJson()),
      'leaderboard': leaderboard.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RewardsSummary',
      'rewardPoints': rewardPoints,
      'tierBadge': tierBadge,
      'achievements': achievements.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'leaderboard': leaderboard.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RewardsSummaryImpl extends RewardsSummary {
  _RewardsSummaryImpl({
    required int rewardPoints,
    required String tierBadge,
    required List<_i7rh3k6g.RewardAchievement> achievements,
    required List<_isj1wcqb.UserProfile> leaderboard,
  }) : super._(
         rewardPoints: rewardPoints,
         tierBadge: tierBadge,
         achievements: achievements,
         leaderboard: leaderboard,
       );

  /// Returns a shallow copy of this [RewardsSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RewardsSummary copyWith({
    int? rewardPoints,
    String? tierBadge,
    List<_i7rh3k6g.RewardAchievement>? achievements,
    List<_isj1wcqb.UserProfile>? leaderboard,
  }) {
    return RewardsSummary(
      rewardPoints: rewardPoints ?? this.rewardPoints,
      tierBadge: tierBadge ?? this.tierBadge,
      achievements:
          achievements ?? this.achievements.map((e0) => e0.copyWith()).toList(),
      leaderboard:
          leaderboard ?? this.leaderboard.map((e0) => e0.copyWith()).toList(),
    );
  }
}

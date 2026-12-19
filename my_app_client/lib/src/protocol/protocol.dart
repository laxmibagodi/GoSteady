/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:my_app_client/src/protocol/core/commute_route.dart'
    as _i6k536ay;
import 'package:my_app_client/src/protocol/core/ride.dart' as _ichjgldn;
import 'package:my_app_client/src/protocol/core/ride_participant.dart'
    as _ibf7d6kj;
import 'package:my_app_client/src/protocol/core/user_profile.dart' as _iv4zf48g;
import 'package:my_app_client/src/protocol/core/vehicle.dart' as _i4ga3i59;
import 'package:my_app_client/src/protocol/dto/place_suggestion.dart'
    as _i2ma9t6l;
import 'package:my_app_client/src/protocol/dto/recovery_snapshot.dart'
    as _i38wmk1d;
import 'package:my_app_client/src/protocol/dto/ride_match_result.dart'
    as _ielwg7p9;
import 'package:my_app_client/src/protocol/recovery/backup_ride_recommendation.dart'
    as _i8n8ejq6;
import 'package:my_app_client/src/protocol/recovery/commute_backup_group.dart'
    as _irql5sxo;
import 'package:my_app_client/src/protocol/recovery/ride_check_in.dart'
    as _ietj0pl4;
import 'package:my_app_client/src/protocol/recovery/ride_event.dart'
    as _ioqmkobz;
import 'package:my_app_client/src/protocol/trust/app_notification.dart'
    as _id5x0ms6;
import 'package:my_app_client/src/protocol/trust/dispute_audit_event.dart'
    as _idub65m3;
import 'package:my_app_client/src/protocol/trust/no_show_prediction.dart'
    as _i2ibgn7n;
import 'package:my_app_client/src/protocol/trust/reliability_point_ledger.dart'
    as _il00ybk4;
import 'package:my_app_client/src/protocol/trust/ride_dispute.dart'
    as _i6sal1n5;
import 'package:my_app_client/src/protocol/trust/voice_interaction.dart'
    as _ilij71q5;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'core/commute_route.dart' as _ie6rm2qz;
import 'core/ride.dart' as _ibrap2cn;
import 'core/ride_participant.dart' as _i4ufuc15;
import 'core/system_config.dart' as _ijay1als;
import 'core/user_profile.dart' as _ixbhs9p2;
import 'core/vehicle.dart' as _i2am077r;
import 'dto/admin_analytics_snapshot.dart' as _ijjokvv7;
import 'dto/backup_group_detail.dart' as _iyx4d063;
import 'dto/calculated_route.dart' as _i0nflcpb;
import 'dto/commute_dashboard_snapshot.dart' as _i1ag69cg;
import 'dto/driver_dashboard_summary.dart' as _ialpclku;
import 'dto/driver_performance_summary.dart' as _ilt53vg8;
import 'dto/driver_simulation_state.dart' as _iqv872az;
import 'dto/geo_point_dto.dart' as _ikhaaj3a;
import 'dto/map_config_dto.dart' as _ic3nn7qu;
import 'dto/place_suggestion.dart' as _ifu60vml;
import 'dto/realtime_event.dart' as _ihomujf8;
import 'dto/recovery_snapshot.dart' as _ih5ddaqp;
import 'dto/rewards_summary.dart' as _imgq6k0z;
import 'dto/ride_match_result.dart' as _imlkyakt;
import 'dto/route_eta_info.dart' as _ihup66rl;
import 'dto/sdg_impact_summary.dart' as _i6txeom9;
import 'dto/trust_summary.dart' as _iwcqc3el;
import 'dto/voice_command_response.dart' as _ijitff34;
import 'enums/check_in_type.dart' as _idgohcjd;
import 'enums/commuter_type.dart' as _iaza6csj;
import 'enums/dispute_category.dart' as _i1dti5f1;
import 'enums/dispute_status.dart' as _iavlvvxg;
import 'enums/disruption_type.dart' as _ibmzz28b;
import 'enums/notification_type.dart' as _ij5x7qg1;
import 'enums/participant_status.dart' as _ibkno7wd;
import 'enums/recommendation_status.dart' as _i037ckkj;
import 'enums/recovery_status.dart' as _i45q5jqa;
import 'enums/ride_status.dart' as _iqgezc7k;
import 'enums/ridesure_exception.dart' as _ijf49xpc;
import 'enums/risk_level.dart' as _ire0sfqk;
import 'enums/user_role.dart' as _iez5w9yk;
import 'enums/voice_intent.dart' as _ip631wb1;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'recovery/backup_ride_recommendation.dart' as _ismw4s6u;
import 'recovery/commute_backup_group.dart' as _i9za5ghv;
import 'recovery/commute_backup_group_member.dart' as _i4c4mnx2;
import 'recovery/recovery_request.dart' as _izjrz20n;
import 'recovery/ride_check_in.dart' as _i8e7u3if;
import 'recovery/ride_disruption.dart' as _im89l4w4;
import 'recovery/ride_event.dart' as _ih9970r9;
import 'trust/app_notification.dart' as _i1dfulij;
import 'trust/dispute_audit_event.dart' as _if01wpp0;
import 'trust/impact_record.dart' as _itxm97em;
import 'trust/no_show_model_metadata.dart' as _i5rqst7y;
import 'trust/no_show_prediction.dart' as _idu03dh4;
import 'trust/prediction_record.dart' as _ihh484pf;
import 'trust/reliability_event.dart' as _igneosf7;
import 'trust/reliability_point_ledger.dart' as _ipud9ny5;
import 'trust/reward_achievement.dart' as _ixk2yzgv;
import 'trust/ride_dispute.dart' as _imbyn4wd;
import 'trust/ride_outcome.dart' as _i2a1my6j;
import 'trust/trust_score_history.dart' as _i07r0hzh;
import 'trust/voice_interaction.dart' as _i4z6uyih;
export 'core/commute_route.dart';
export 'core/ride.dart';
export 'core/ride_participant.dart';
export 'core/system_config.dart';
export 'core/user_profile.dart';
export 'core/vehicle.dart';
export 'dto/admin_analytics_snapshot.dart';
export 'dto/backup_group_detail.dart';
export 'dto/calculated_route.dart';
export 'dto/commute_dashboard_snapshot.dart';
export 'dto/driver_dashboard_summary.dart';
export 'dto/driver_performance_summary.dart';
export 'dto/driver_simulation_state.dart';
export 'dto/geo_point_dto.dart';
export 'dto/map_config_dto.dart';
export 'dto/place_suggestion.dart';
export 'dto/realtime_event.dart';
export 'dto/recovery_snapshot.dart';
export 'dto/rewards_summary.dart';
export 'dto/ride_match_result.dart';
export 'dto/route_eta_info.dart';
export 'dto/sdg_impact_summary.dart';
export 'dto/trust_summary.dart';
export 'dto/voice_command_response.dart';
export 'enums/check_in_type.dart';
export 'enums/commuter_type.dart';
export 'enums/dispute_category.dart';
export 'enums/dispute_status.dart';
export 'enums/disruption_type.dart';
export 'enums/notification_type.dart';
export 'enums/participant_status.dart';
export 'enums/recommendation_status.dart';
export 'enums/recovery_status.dart';
export 'enums/ride_status.dart';
export 'enums/ridesure_exception.dart';
export 'enums/risk_level.dart';
export 'enums/user_role.dart';
export 'enums/voice_intent.dart';
export 'greetings/greeting.dart';
export 'recovery/backup_ride_recommendation.dart';
export 'recovery/commute_backup_group.dart';
export 'recovery/commute_backup_group_member.dart';
export 'recovery/recovery_request.dart';
export 'recovery/ride_check_in.dart';
export 'recovery/ride_disruption.dart';
export 'recovery/ride_event.dart';
export 'trust/app_notification.dart';
export 'trust/dispute_audit_event.dart';
export 'trust/impact_record.dart';
export 'trust/no_show_model_metadata.dart';
export 'trust/no_show_prediction.dart';
export 'trust/prediction_record.dart';
export 'trust/reliability_event.dart';
export 'trust/reliability_point_ledger.dart';
export 'trust/reward_achievement.dart';
export 'trust/ride_dispute.dart';
export 'trust/ride_outcome.dart';
export 'trust/trust_score_history.dart';
export 'trust/voice_interaction.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ie6rm2qz.CommuteRoute>,
          _isc.getType<_ibrap2cn.Ride>,
          _isc.getType<_i4ufuc15.RideParticipant>,
          _isc.getType<_ijay1als.SystemConfig>,
          _isc.getType<_ixbhs9p2.UserProfile>,
          _isc.getType<_i2am077r.Vehicle>,
          _isc.getType<_ijjokvv7.AdminAnalyticsSnapshot>,
          _isc.getType<_iyx4d063.BackupGroupDetail>,
          _isc.getType<_i0nflcpb.CalculatedRoute>,
          _isc.getType<_i1ag69cg.CommuteDashboardSnapshot>,
          _isc.getType<_ialpclku.DriverDashboardSummary>,
          _isc.getType<_ilt53vg8.DriverPerformanceSummary>,
          _isc.getType<_iqv872az.DriverSimulationState>,
          _isc.getType<_ikhaaj3a.GeoPointDto>,
          _isc.getType<_ic3nn7qu.MapConfigDto>,
          _isc.getType<_ifu60vml.PlaceSuggestion>,
          _isc.getType<_ihomujf8.RealtimeEvent>,
          _isc.getType<_ih5ddaqp.RecoverySnapshot>,
          _isc.getType<_imgq6k0z.RewardsSummary>,
          _isc.getType<_imlkyakt.RideMatchResult>,
          _isc.getType<_ihup66rl.RouteEtaInfo>,
          _isc.getType<_i6txeom9.SdgImpactSummary>,
          _isc.getType<_iwcqc3el.TrustSummary>,
          _isc.getType<_ijitff34.VoiceCommandResponse>,
          _isc.getType<_idgohcjd.CheckInType>,
          _isc.getType<_iaza6csj.CommuterType>,
          _isc.getType<_i1dti5f1.DisputeCategory>,
          _isc.getType<_iavlvvxg.DisputeStatus>,
          _isc.getType<_ibmzz28b.DisruptionType>,
          _isc.getType<_ij5x7qg1.NotificationType>,
          _isc.getType<_ibkno7wd.ParticipantStatus>,
          _isc.getType<_i037ckkj.RecommendationStatus>,
          _isc.getType<_i45q5jqa.RecoveryStatus>,
          _isc.getType<_iqgezc7k.RideStatus>,
          _isc.getType<_ijf49xpc.RideSureException>,
          _isc.getType<_ire0sfqk.RiskLevel>,
          _isc.getType<_iez5w9yk.UserRole>,
          _isc.getType<_ip631wb1.VoiceIntent>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ismw4s6u.BackupRideRecommendation>,
          _isc.getType<_i9za5ghv.CommuteBackupGroup>,
          _isc.getType<_i4c4mnx2.CommuteBackupGroupMember>,
          _isc.getType<_izjrz20n.RecoveryRequest>,
          _isc.getType<_i8e7u3if.RideCheckIn>,
          _isc.getType<_im89l4w4.RideDisruption>,
          _isc.getType<_ih9970r9.RideEvent>,
          _isc.getType<_i1dfulij.AppNotification>,
          _isc.getType<_if01wpp0.DisputeAuditEvent>,
          _isc.getType<_itxm97em.ImpactRecord>,
          _isc.getType<_i5rqst7y.NoShowModelMetadata>,
          _isc.getType<_idu03dh4.NoShowPrediction>,
          _isc.getType<_ihh484pf.PredictionRecord>,
          _isc.getType<_igneosf7.ReliabilityEvent>,
          _isc.getType<_ipud9ny5.ReliabilityPointLedger>,
          _isc.getType<_ixk2yzgv.RewardAchievement>,
          _isc.getType<_imbyn4wd.RideDispute>,
          _isc.getType<_i2a1my6j.RideOutcome>,
          _isc.getType<_i07r0hzh.TrustScoreHistory>,
          _isc.getType<_i4z6uyih.VoiceInteraction>,
          _isc.getType<_ie6rm2qz.CommuteRoute?>,
          _isc.getType<_ibrap2cn.Ride?>,
          _isc.getType<_i4ufuc15.RideParticipant?>,
          _isc.getType<_ijay1als.SystemConfig?>,
          _isc.getType<_ixbhs9p2.UserProfile?>,
          _isc.getType<_i2am077r.Vehicle?>,
          _isc.getType<_ijjokvv7.AdminAnalyticsSnapshot?>,
          _isc.getType<_iyx4d063.BackupGroupDetail?>,
          _isc.getType<_i0nflcpb.CalculatedRoute?>,
          _isc.getType<_i1ag69cg.CommuteDashboardSnapshot?>,
          _isc.getType<_ialpclku.DriverDashboardSummary?>,
          _isc.getType<_ilt53vg8.DriverPerformanceSummary?>,
          _isc.getType<_iqv872az.DriverSimulationState?>,
          _isc.getType<_ikhaaj3a.GeoPointDto?>,
          _isc.getType<_ic3nn7qu.MapConfigDto?>,
          _isc.getType<_ifu60vml.PlaceSuggestion?>,
          _isc.getType<_ihomujf8.RealtimeEvent?>,
          _isc.getType<_ih5ddaqp.RecoverySnapshot?>,
          _isc.getType<_imgq6k0z.RewardsSummary?>,
          _isc.getType<_imlkyakt.RideMatchResult?>,
          _isc.getType<_ihup66rl.RouteEtaInfo?>,
          _isc.getType<_i6txeom9.SdgImpactSummary?>,
          _isc.getType<_iwcqc3el.TrustSummary?>,
          _isc.getType<_ijitff34.VoiceCommandResponse?>,
          _isc.getType<_idgohcjd.CheckInType?>,
          _isc.getType<_iaza6csj.CommuterType?>,
          _isc.getType<_i1dti5f1.DisputeCategory?>,
          _isc.getType<_iavlvvxg.DisputeStatus?>,
          _isc.getType<_ibmzz28b.DisruptionType?>,
          _isc.getType<_ij5x7qg1.NotificationType?>,
          _isc.getType<_ibkno7wd.ParticipantStatus?>,
          _isc.getType<_i037ckkj.RecommendationStatus?>,
          _isc.getType<_i45q5jqa.RecoveryStatus?>,
          _isc.getType<_iqgezc7k.RideStatus?>,
          _isc.getType<_ijf49xpc.RideSureException?>,
          _isc.getType<_ire0sfqk.RiskLevel?>,
          _isc.getType<_iez5w9yk.UserRole?>,
          _isc.getType<_ip631wb1.VoiceIntent?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ismw4s6u.BackupRideRecommendation?>,
          _isc.getType<_i9za5ghv.CommuteBackupGroup?>,
          _isc.getType<_i4c4mnx2.CommuteBackupGroupMember?>,
          _isc.getType<_izjrz20n.RecoveryRequest?>,
          _isc.getType<_i8e7u3if.RideCheckIn?>,
          _isc.getType<_im89l4w4.RideDisruption?>,
          _isc.getType<_ih9970r9.RideEvent?>,
          _isc.getType<_i1dfulij.AppNotification?>,
          _isc.getType<_if01wpp0.DisputeAuditEvent?>,
          _isc.getType<_itxm97em.ImpactRecord?>,
          _isc.getType<_i5rqst7y.NoShowModelMetadata?>,
          _isc.getType<_idu03dh4.NoShowPrediction?>,
          _isc.getType<_ihh484pf.PredictionRecord?>,
          _isc.getType<_igneosf7.ReliabilityEvent?>,
          _isc.getType<_ipud9ny5.ReliabilityPointLedger?>,
          _isc.getType<_ixk2yzgv.RewardAchievement?>,
          _isc.getType<_imbyn4wd.RideDispute?>,
          _isc.getType<_i2a1my6j.RideOutcome?>,
          _isc.getType<_i07r0hzh.TrustScoreHistory?>,
          _isc.getType<_i4z6uyih.VoiceInteraction?>,
          _isc.getType<Map<String, int>>,
          _isc.getType<List<_i4c4mnx2.CommuteBackupGroupMember>>,
          _isc.getType<Map<int, String>>,
          _isc.getType<List<_ibrap2cn.Ride>>,
          _isc.getType<List<_ikhaaj3a.GeoPointDto>>,
          _isc.getType<List<_i4ufuc15.RideParticipant>>,
          _isc.getType<List<_i1dfulij.AppNotification>>,
          _isc.getType<List<_i07r0hzh.TrustScoreHistory>>,
          _isc.getType<List<int>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ismw4s6u.BackupRideRecommendation>>,
          _isc.getType<List<_ixk2yzgv.RewardAchievement>>,
          _isc.getType<List<_ixbhs9p2.UserProfile>>,
          _isc.getType<List<_iv4zf48g.UserProfile>>,
          _isc.getType<List<_i6sal1n5.RideDispute>>,
          _isc.getType<List<_ichjgldn.Ride>>,
          _isc.getType<Map<String, String>>,
          _isc.getType<List<_ioqmkobz.RideEvent>>,
          _isc.getType<List<_idub65m3.DisputeAuditEvent>>,
          _isc.getType<List<_i2ma9t6l.PlaceSuggestion>>,
          _isc.getType<List<_id5x0ms6.AppNotification>>,
          _isc.getType<List<_i38wmk1d.RecoverySnapshot>>,
          _isc.getType<List<_i8n8ejq6.BackupRideRecommendation>>,
          _isc.getType<List<_irql5sxo.CommuteBackupGroup>>,
          _isc.getType<List<_i6k536ay.CommuteRoute>>,
          _isc.getType<List<_ielwg7p9.RideMatchResult>>,
          _isc.getType<List<_ibf7d6kj.RideParticipant>>,
          _isc.getType<List<_ietj0pl4.RideCheckIn>>,
          _isc.getType<List<_i4ga3i59.Vehicle>>,
          _isc.getType<List<_il00ybk4.ReliabilityPointLedger>>,
          _isc.getType<List<_i2ibgn7n.NoShowPrediction>>,
          _isc.getType<List<_ilij71q5.VoiceInteraction>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'CommuteRoute',
          'Ride',
          'RideParticipant',
          'SystemConfig',
          'UserProfile',
          'Vehicle',
          'AdminAnalyticsSnapshot',
          'BackupGroupDetail',
          'CalculatedRoute',
          'CommuteDashboardSnapshot',
          'DriverDashboardSummary',
          'DriverPerformanceSummary',
          'DriverSimulationState',
          'GeoPointDto',
          'MapConfigDto',
          'PlaceSuggestion',
          'RealtimeEvent',
          'RecoverySnapshot',
          'RewardsSummary',
          'RideMatchResult',
          'RouteEtaInfo',
          'SdgImpactSummary',
          'TrustSummary',
          'VoiceCommandResponse',
          'CheckInType',
          'CommuterType',
          'DisputeCategory',
          'DisputeStatus',
          'DisruptionType',
          'NotificationType',
          'ParticipantStatus',
          'RecommendationStatus',
          'RecoveryStatus',
          'RideStatus',
          'RideSureException',
          'RiskLevel',
          'UserRole',
          'VoiceIntent',
          'Greeting',
          'BackupRideRecommendation',
          'CommuteBackupGroup',
          'CommuteBackupGroupMember',
          'RecoveryRequest',
          'RideCheckIn',
          'RideDisruption',
          'RideEvent',
          'AppNotification',
          'DisputeAuditEvent',
          'ImpactRecord',
          'NoShowModelMetadata',
          'NoShowPrediction',
          'PredictionRecord',
          'ReliabilityEvent',
          'ReliabilityPointLedger',
          'RewardAchievement',
          'RideDispute',
          'RideOutcome',
          'TrustScoreHistory',
          'VoiceInteraction',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ie6rm2qz.CommuteRoute) {
      return _ie6rm2qz.CommuteRoute.fromJson(data) as T;
    }
    if (t == _ibrap2cn.Ride) {
      return _ibrap2cn.Ride.fromJson(data) as T;
    }
    if (t == _i4ufuc15.RideParticipant) {
      return _i4ufuc15.RideParticipant.fromJson(data) as T;
    }
    if (t == _ijay1als.SystemConfig) {
      return _ijay1als.SystemConfig.fromJson(data) as T;
    }
    if (t == _ixbhs9p2.UserProfile) {
      return _ixbhs9p2.UserProfile.fromJson(data) as T;
    }
    if (t == _i2am077r.Vehicle) {
      return _i2am077r.Vehicle.fromJson(data) as T;
    }
    if (t == _ijjokvv7.AdminAnalyticsSnapshot) {
      return _ijjokvv7.AdminAnalyticsSnapshot.fromJson(data) as T;
    }
    if (t == _iyx4d063.BackupGroupDetail) {
      return _iyx4d063.BackupGroupDetail.fromJson(data) as T;
    }
    if (t == _i0nflcpb.CalculatedRoute) {
      return _i0nflcpb.CalculatedRoute.fromJson(data) as T;
    }
    if (t == _i1ag69cg.CommuteDashboardSnapshot) {
      return _i1ag69cg.CommuteDashboardSnapshot.fromJson(data) as T;
    }
    if (t == _ialpclku.DriverDashboardSummary) {
      return _ialpclku.DriverDashboardSummary.fromJson(data) as T;
    }
    if (t == _ilt53vg8.DriverPerformanceSummary) {
      return _ilt53vg8.DriverPerformanceSummary.fromJson(data) as T;
    }
    if (t == _iqv872az.DriverSimulationState) {
      return _iqv872az.DriverSimulationState.fromJson(data) as T;
    }
    if (t == _ikhaaj3a.GeoPointDto) {
      return _ikhaaj3a.GeoPointDto.fromJson(data) as T;
    }
    if (t == _ic3nn7qu.MapConfigDto) {
      return _ic3nn7qu.MapConfigDto.fromJson(data) as T;
    }
    if (t == _ifu60vml.PlaceSuggestion) {
      return _ifu60vml.PlaceSuggestion.fromJson(data) as T;
    }
    if (t == _ihomujf8.RealtimeEvent) {
      return _ihomujf8.RealtimeEvent.fromJson(data) as T;
    }
    if (t == _ih5ddaqp.RecoverySnapshot) {
      return _ih5ddaqp.RecoverySnapshot.fromJson(data) as T;
    }
    if (t == _imgq6k0z.RewardsSummary) {
      return _imgq6k0z.RewardsSummary.fromJson(data) as T;
    }
    if (t == _imlkyakt.RideMatchResult) {
      return _imlkyakt.RideMatchResult.fromJson(data) as T;
    }
    if (t == _ihup66rl.RouteEtaInfo) {
      return _ihup66rl.RouteEtaInfo.fromJson(data) as T;
    }
    if (t == _i6txeom9.SdgImpactSummary) {
      return _i6txeom9.SdgImpactSummary.fromJson(data) as T;
    }
    if (t == _iwcqc3el.TrustSummary) {
      return _iwcqc3el.TrustSummary.fromJson(data) as T;
    }
    if (t == _ijitff34.VoiceCommandResponse) {
      return _ijitff34.VoiceCommandResponse.fromJson(data) as T;
    }
    if (t == _idgohcjd.CheckInType) {
      return _idgohcjd.CheckInType.fromJson(data) as T;
    }
    if (t == _iaza6csj.CommuterType) {
      return _iaza6csj.CommuterType.fromJson(data) as T;
    }
    if (t == _i1dti5f1.DisputeCategory) {
      return _i1dti5f1.DisputeCategory.fromJson(data) as T;
    }
    if (t == _iavlvvxg.DisputeStatus) {
      return _iavlvvxg.DisputeStatus.fromJson(data) as T;
    }
    if (t == _ibmzz28b.DisruptionType) {
      return _ibmzz28b.DisruptionType.fromJson(data) as T;
    }
    if (t == _ij5x7qg1.NotificationType) {
      return _ij5x7qg1.NotificationType.fromJson(data) as T;
    }
    if (t == _ibkno7wd.ParticipantStatus) {
      return _ibkno7wd.ParticipantStatus.fromJson(data) as T;
    }
    if (t == _i037ckkj.RecommendationStatus) {
      return _i037ckkj.RecommendationStatus.fromJson(data) as T;
    }
    if (t == _i45q5jqa.RecoveryStatus) {
      return _i45q5jqa.RecoveryStatus.fromJson(data) as T;
    }
    if (t == _iqgezc7k.RideStatus) {
      return _iqgezc7k.RideStatus.fromJson(data) as T;
    }
    if (t == _ijf49xpc.RideSureException) {
      return _ijf49xpc.RideSureException.fromJson(data) as T;
    }
    if (t == _ire0sfqk.RiskLevel) {
      return _ire0sfqk.RiskLevel.fromJson(data) as T;
    }
    if (t == _iez5w9yk.UserRole) {
      return _iez5w9yk.UserRole.fromJson(data) as T;
    }
    if (t == _ip631wb1.VoiceIntent) {
      return _ip631wb1.VoiceIntent.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ismw4s6u.BackupRideRecommendation) {
      return _ismw4s6u.BackupRideRecommendation.fromJson(data) as T;
    }
    if (t == _i9za5ghv.CommuteBackupGroup) {
      return _i9za5ghv.CommuteBackupGroup.fromJson(data) as T;
    }
    if (t == _i4c4mnx2.CommuteBackupGroupMember) {
      return _i4c4mnx2.CommuteBackupGroupMember.fromJson(data) as T;
    }
    if (t == _izjrz20n.RecoveryRequest) {
      return _izjrz20n.RecoveryRequest.fromJson(data) as T;
    }
    if (t == _i8e7u3if.RideCheckIn) {
      return _i8e7u3if.RideCheckIn.fromJson(data) as T;
    }
    if (t == _im89l4w4.RideDisruption) {
      return _im89l4w4.RideDisruption.fromJson(data) as T;
    }
    if (t == _ih9970r9.RideEvent) {
      return _ih9970r9.RideEvent.fromJson(data) as T;
    }
    if (t == _i1dfulij.AppNotification) {
      return _i1dfulij.AppNotification.fromJson(data) as T;
    }
    if (t == _if01wpp0.DisputeAuditEvent) {
      return _if01wpp0.DisputeAuditEvent.fromJson(data) as T;
    }
    if (t == _itxm97em.ImpactRecord) {
      return _itxm97em.ImpactRecord.fromJson(data) as T;
    }
    if (t == _i5rqst7y.NoShowModelMetadata) {
      return _i5rqst7y.NoShowModelMetadata.fromJson(data) as T;
    }
    if (t == _idu03dh4.NoShowPrediction) {
      return _idu03dh4.NoShowPrediction.fromJson(data) as T;
    }
    if (t == _ihh484pf.PredictionRecord) {
      return _ihh484pf.PredictionRecord.fromJson(data) as T;
    }
    if (t == _igneosf7.ReliabilityEvent) {
      return _igneosf7.ReliabilityEvent.fromJson(data) as T;
    }
    if (t == _ipud9ny5.ReliabilityPointLedger) {
      return _ipud9ny5.ReliabilityPointLedger.fromJson(data) as T;
    }
    if (t == _ixk2yzgv.RewardAchievement) {
      return _ixk2yzgv.RewardAchievement.fromJson(data) as T;
    }
    if (t == _imbyn4wd.RideDispute) {
      return _imbyn4wd.RideDispute.fromJson(data) as T;
    }
    if (t == _i2a1my6j.RideOutcome) {
      return _i2a1my6j.RideOutcome.fromJson(data) as T;
    }
    if (t == _i07r0hzh.TrustScoreHistory) {
      return _i07r0hzh.TrustScoreHistory.fromJson(data) as T;
    }
    if (t == _i4z6uyih.VoiceInteraction) {
      return _i4z6uyih.VoiceInteraction.fromJson(data) as T;
    }
    if (t == _isc.getType<_ie6rm2qz.CommuteRoute?>()) {
      return (data != null ? _ie6rm2qz.CommuteRoute.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibrap2cn.Ride?>()) {
      return (data != null ? _ibrap2cn.Ride.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4ufuc15.RideParticipant?>()) {
      return (data != null ? _i4ufuc15.RideParticipant.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ijay1als.SystemConfig?>()) {
      return (data != null ? _ijay1als.SystemConfig.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixbhs9p2.UserProfile?>()) {
      return (data != null ? _ixbhs9p2.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2am077r.Vehicle?>()) {
      return (data != null ? _i2am077r.Vehicle.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijjokvv7.AdminAnalyticsSnapshot?>()) {
      return (data != null
              ? _ijjokvv7.AdminAnalyticsSnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iyx4d063.BackupGroupDetail?>()) {
      return (data != null ? _iyx4d063.BackupGroupDetail.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0nflcpb.CalculatedRoute?>()) {
      return (data != null ? _i0nflcpb.CalculatedRoute.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1ag69cg.CommuteDashboardSnapshot?>()) {
      return (data != null
              ? _i1ag69cg.CommuteDashboardSnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ialpclku.DriverDashboardSummary?>()) {
      return (data != null
              ? _ialpclku.DriverDashboardSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ilt53vg8.DriverPerformanceSummary?>()) {
      return (data != null
              ? _ilt53vg8.DriverPerformanceSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iqv872az.DriverSimulationState?>()) {
      return (data != null
              ? _iqv872az.DriverSimulationState.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ikhaaj3a.GeoPointDto?>()) {
      return (data != null ? _ikhaaj3a.GeoPointDto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ic3nn7qu.MapConfigDto?>()) {
      return (data != null ? _ic3nn7qu.MapConfigDto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ifu60vml.PlaceSuggestion?>()) {
      return (data != null ? _ifu60vml.PlaceSuggestion.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihomujf8.RealtimeEvent?>()) {
      return (data != null ? _ihomujf8.RealtimeEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ih5ddaqp.RecoverySnapshot?>()) {
      return (data != null ? _ih5ddaqp.RecoverySnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imgq6k0z.RewardsSummary?>()) {
      return (data != null ? _imgq6k0z.RewardsSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imlkyakt.RideMatchResult?>()) {
      return (data != null ? _imlkyakt.RideMatchResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihup66rl.RouteEtaInfo?>()) {
      return (data != null ? _ihup66rl.RouteEtaInfo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i6txeom9.SdgImpactSummary?>()) {
      return (data != null ? _i6txeom9.SdgImpactSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwcqc3el.TrustSummary?>()) {
      return (data != null ? _iwcqc3el.TrustSummary.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijitff34.VoiceCommandResponse?>()) {
      return (data != null
              ? _ijitff34.VoiceCommandResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idgohcjd.CheckInType?>()) {
      return (data != null ? _idgohcjd.CheckInType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iaza6csj.CommuterType?>()) {
      return (data != null ? _iaza6csj.CommuterType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1dti5f1.DisputeCategory?>()) {
      return (data != null ? _i1dti5f1.DisputeCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iavlvvxg.DisputeStatus?>()) {
      return (data != null ? _iavlvvxg.DisputeStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ibmzz28b.DisruptionType?>()) {
      return (data != null ? _ibmzz28b.DisruptionType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ij5x7qg1.NotificationType?>()) {
      return (data != null ? _ij5x7qg1.NotificationType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ibkno7wd.ParticipantStatus?>()) {
      return (data != null ? _ibkno7wd.ParticipantStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i037ckkj.RecommendationStatus?>()) {
      return (data != null
              ? _i037ckkj.RecommendationStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i45q5jqa.RecoveryStatus?>()) {
      return (data != null ? _i45q5jqa.RecoveryStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqgezc7k.RideStatus?>()) {
      return (data != null ? _iqgezc7k.RideStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijf49xpc.RideSureException?>()) {
      return (data != null ? _ijf49xpc.RideSureException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ire0sfqk.RiskLevel?>()) {
      return (data != null ? _ire0sfqk.RiskLevel.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iez5w9yk.UserRole?>()) {
      return (data != null ? _iez5w9yk.UserRole.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ip631wb1.VoiceIntent?>()) {
      return (data != null ? _ip631wb1.VoiceIntent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ismw4s6u.BackupRideRecommendation?>()) {
      return (data != null
              ? _ismw4s6u.BackupRideRecommendation.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i9za5ghv.CommuteBackupGroup?>()) {
      return (data != null ? _i9za5ghv.CommuteBackupGroup.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4c4mnx2.CommuteBackupGroupMember?>()) {
      return (data != null
              ? _i4c4mnx2.CommuteBackupGroupMember.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izjrz20n.RecoveryRequest?>()) {
      return (data != null ? _izjrz20n.RecoveryRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8e7u3if.RideCheckIn?>()) {
      return (data != null ? _i8e7u3if.RideCheckIn.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_im89l4w4.RideDisruption?>()) {
      return (data != null ? _im89l4w4.RideDisruption.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ih9970r9.RideEvent?>()) {
      return (data != null ? _ih9970r9.RideEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1dfulij.AppNotification?>()) {
      return (data != null ? _i1dfulij.AppNotification.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_if01wpp0.DisputeAuditEvent?>()) {
      return (data != null ? _if01wpp0.DisputeAuditEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itxm97em.ImpactRecord?>()) {
      return (data != null ? _itxm97em.ImpactRecord.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5rqst7y.NoShowModelMetadata?>()) {
      return (data != null
              ? _i5rqst7y.NoShowModelMetadata.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idu03dh4.NoShowPrediction?>()) {
      return (data != null ? _idu03dh4.NoShowPrediction.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihh484pf.PredictionRecord?>()) {
      return (data != null ? _ihh484pf.PredictionRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igneosf7.ReliabilityEvent?>()) {
      return (data != null ? _igneosf7.ReliabilityEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ipud9ny5.ReliabilityPointLedger?>()) {
      return (data != null
              ? _ipud9ny5.ReliabilityPointLedger.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixk2yzgv.RewardAchievement?>()) {
      return (data != null ? _ixk2yzgv.RewardAchievement.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imbyn4wd.RideDispute?>()) {
      return (data != null ? _imbyn4wd.RideDispute.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2a1my6j.RideOutcome?>()) {
      return (data != null ? _i2a1my6j.RideOutcome.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i07r0hzh.TrustScoreHistory?>()) {
      return (data != null ? _i07r0hzh.TrustScoreHistory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4z6uyih.VoiceInteraction?>()) {
      return (data != null ? _i4z6uyih.VoiceInteraction.fromJson(data) : null)
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_i4c4mnx2.CommuteBackupGroupMember>) {
      return (data as List)
              .map((e) => deserialize<_i4c4mnx2.CommuteBackupGroupMember>(e))
              .toList()
          as T;
    }
    if (t == Map<int, String>) {
      return Map.fromEntries(
            (data as List).map(
              (e) => MapEntry(
                deserialize<int>(e['k']),
                deserialize<String>(e['v']),
              ),
            ),
          )
          as T;
    }
    if (t == List<_ibrap2cn.Ride>) {
      return (data as List).map((e) => deserialize<_ibrap2cn.Ride>(e)).toList()
          as T;
    }
    if (t == List<_ikhaaj3a.GeoPointDto>) {
      return (data as List)
              .map((e) => deserialize<_ikhaaj3a.GeoPointDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i4ufuc15.RideParticipant>) {
      return (data as List)
              .map((e) => deserialize<_i4ufuc15.RideParticipant>(e))
              .toList()
          as T;
    }
    if (t == List<_i1dfulij.AppNotification>) {
      return (data as List)
              .map((e) => deserialize<_i1dfulij.AppNotification>(e))
              .toList()
          as T;
    }
    if (t == List<_i07r0hzh.TrustScoreHistory>) {
      return (data as List)
              .map((e) => deserialize<_i07r0hzh.TrustScoreHistory>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ismw4s6u.BackupRideRecommendation>) {
      return (data as List)
              .map((e) => deserialize<_ismw4s6u.BackupRideRecommendation>(e))
              .toList()
          as T;
    }
    if (t == List<_ixk2yzgv.RewardAchievement>) {
      return (data as List)
              .map((e) => deserialize<_ixk2yzgv.RewardAchievement>(e))
              .toList()
          as T;
    }
    if (t == List<_ixbhs9p2.UserProfile>) {
      return (data as List)
              .map((e) => deserialize<_ixbhs9p2.UserProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_iv4zf48g.UserProfile>) {
      return (data as List)
              .map((e) => deserialize<_iv4zf48g.UserProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_i6sal1n5.RideDispute>) {
      return (data as List)
              .map((e) => deserialize<_i6sal1n5.RideDispute>(e))
              .toList()
          as T;
    }
    if (t == List<_ichjgldn.Ride>) {
      return (data as List).map((e) => deserialize<_ichjgldn.Ride>(e)).toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == List<_ioqmkobz.RideEvent>) {
      return (data as List)
              .map((e) => deserialize<_ioqmkobz.RideEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_idub65m3.DisputeAuditEvent>) {
      return (data as List)
              .map((e) => deserialize<_idub65m3.DisputeAuditEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_i2ma9t6l.PlaceSuggestion>) {
      return (data as List)
              .map((e) => deserialize<_i2ma9t6l.PlaceSuggestion>(e))
              .toList()
          as T;
    }
    if (t == List<_id5x0ms6.AppNotification>) {
      return (data as List)
              .map((e) => deserialize<_id5x0ms6.AppNotification>(e))
              .toList()
          as T;
    }
    if (t == List<_i38wmk1d.RecoverySnapshot>) {
      return (data as List)
              .map((e) => deserialize<_i38wmk1d.RecoverySnapshot>(e))
              .toList()
          as T;
    }
    if (t == List<_i8n8ejq6.BackupRideRecommendation>) {
      return (data as List)
              .map((e) => deserialize<_i8n8ejq6.BackupRideRecommendation>(e))
              .toList()
          as T;
    }
    if (t == List<_irql5sxo.CommuteBackupGroup>) {
      return (data as List)
              .map((e) => deserialize<_irql5sxo.CommuteBackupGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_i6k536ay.CommuteRoute>) {
      return (data as List)
              .map((e) => deserialize<_i6k536ay.CommuteRoute>(e))
              .toList()
          as T;
    }
    if (t == List<_ielwg7p9.RideMatchResult>) {
      return (data as List)
              .map((e) => deserialize<_ielwg7p9.RideMatchResult>(e))
              .toList()
          as T;
    }
    if (t == List<_ibf7d6kj.RideParticipant>) {
      return (data as List)
              .map((e) => deserialize<_ibf7d6kj.RideParticipant>(e))
              .toList()
          as T;
    }
    if (t == List<_ietj0pl4.RideCheckIn>) {
      return (data as List)
              .map((e) => deserialize<_ietj0pl4.RideCheckIn>(e))
              .toList()
          as T;
    }
    if (t == List<_i4ga3i59.Vehicle>) {
      return (data as List)
              .map((e) => deserialize<_i4ga3i59.Vehicle>(e))
              .toList()
          as T;
    }
    if (t == List<_il00ybk4.ReliabilityPointLedger>) {
      return (data as List)
              .map((e) => deserialize<_il00ybk4.ReliabilityPointLedger>(e))
              .toList()
          as T;
    }
    if (t == List<_i2ibgn7n.NoShowPrediction>) {
      return (data as List)
              .map((e) => deserialize<_i2ibgn7n.NoShowPrediction>(e))
              .toList()
          as T;
    }
    if (t == List<_ilij71q5.VoiceInteraction>) {
      return (data as List)
              .map((e) => deserialize<_ilij71q5.VoiceInteraction>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ie6rm2qz.CommuteRoute => 'CommuteRoute',
      _ibrap2cn.Ride => 'Ride',
      _i4ufuc15.RideParticipant => 'RideParticipant',
      _ijay1als.SystemConfig => 'SystemConfig',
      _ixbhs9p2.UserProfile => 'UserProfile',
      _i2am077r.Vehicle => 'Vehicle',
      _ijjokvv7.AdminAnalyticsSnapshot => 'AdminAnalyticsSnapshot',
      _iyx4d063.BackupGroupDetail => 'BackupGroupDetail',
      _i0nflcpb.CalculatedRoute => 'CalculatedRoute',
      _i1ag69cg.CommuteDashboardSnapshot => 'CommuteDashboardSnapshot',
      _ialpclku.DriverDashboardSummary => 'DriverDashboardSummary',
      _ilt53vg8.DriverPerformanceSummary => 'DriverPerformanceSummary',
      _iqv872az.DriverSimulationState => 'DriverSimulationState',
      _ikhaaj3a.GeoPointDto => 'GeoPointDto',
      _ic3nn7qu.MapConfigDto => 'MapConfigDto',
      _ifu60vml.PlaceSuggestion => 'PlaceSuggestion',
      _ihomujf8.RealtimeEvent => 'RealtimeEvent',
      _ih5ddaqp.RecoverySnapshot => 'RecoverySnapshot',
      _imgq6k0z.RewardsSummary => 'RewardsSummary',
      _imlkyakt.RideMatchResult => 'RideMatchResult',
      _ihup66rl.RouteEtaInfo => 'RouteEtaInfo',
      _i6txeom9.SdgImpactSummary => 'SdgImpactSummary',
      _iwcqc3el.TrustSummary => 'TrustSummary',
      _ijitff34.VoiceCommandResponse => 'VoiceCommandResponse',
      _idgohcjd.CheckInType => 'CheckInType',
      _iaza6csj.CommuterType => 'CommuterType',
      _i1dti5f1.DisputeCategory => 'DisputeCategory',
      _iavlvvxg.DisputeStatus => 'DisputeStatus',
      _ibmzz28b.DisruptionType => 'DisruptionType',
      _ij5x7qg1.NotificationType => 'NotificationType',
      _ibkno7wd.ParticipantStatus => 'ParticipantStatus',
      _i037ckkj.RecommendationStatus => 'RecommendationStatus',
      _i45q5jqa.RecoveryStatus => 'RecoveryStatus',
      _iqgezc7k.RideStatus => 'RideStatus',
      _ijf49xpc.RideSureException => 'RideSureException',
      _ire0sfqk.RiskLevel => 'RiskLevel',
      _iez5w9yk.UserRole => 'UserRole',
      _ip631wb1.VoiceIntent => 'VoiceIntent',
      _izw8z7ou.Greeting => 'Greeting',
      _ismw4s6u.BackupRideRecommendation => 'BackupRideRecommendation',
      _i9za5ghv.CommuteBackupGroup => 'CommuteBackupGroup',
      _i4c4mnx2.CommuteBackupGroupMember => 'CommuteBackupGroupMember',
      _izjrz20n.RecoveryRequest => 'RecoveryRequest',
      _i8e7u3if.RideCheckIn => 'RideCheckIn',
      _im89l4w4.RideDisruption => 'RideDisruption',
      _ih9970r9.RideEvent => 'RideEvent',
      _i1dfulij.AppNotification => 'AppNotification',
      _if01wpp0.DisputeAuditEvent => 'DisputeAuditEvent',
      _itxm97em.ImpactRecord => 'ImpactRecord',
      _i5rqst7y.NoShowModelMetadata => 'NoShowModelMetadata',
      _idu03dh4.NoShowPrediction => 'NoShowPrediction',
      _ihh484pf.PredictionRecord => 'PredictionRecord',
      _igneosf7.ReliabilityEvent => 'ReliabilityEvent',
      _ipud9ny5.ReliabilityPointLedger => 'ReliabilityPointLedger',
      _ixk2yzgv.RewardAchievement => 'RewardAchievement',
      _imbyn4wd.RideDispute => 'RideDispute',
      _i2a1my6j.RideOutcome => 'RideOutcome',
      _i07r0hzh.TrustScoreHistory => 'TrustScoreHistory',
      _i4z6uyih.VoiceInteraction => 'VoiceInteraction',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('my_app.', '');
    }

    switch (data) {
      case _ie6rm2qz.CommuteRoute():
        return 'CommuteRoute';
      case _ibrap2cn.Ride():
        return 'Ride';
      case _i4ufuc15.RideParticipant():
        return 'RideParticipant';
      case _ijay1als.SystemConfig():
        return 'SystemConfig';
      case _ixbhs9p2.UserProfile():
        return 'UserProfile';
      case _i2am077r.Vehicle():
        return 'Vehicle';
      case _ijjokvv7.AdminAnalyticsSnapshot():
        return 'AdminAnalyticsSnapshot';
      case _iyx4d063.BackupGroupDetail():
        return 'BackupGroupDetail';
      case _i0nflcpb.CalculatedRoute():
        return 'CalculatedRoute';
      case _i1ag69cg.CommuteDashboardSnapshot():
        return 'CommuteDashboardSnapshot';
      case _ialpclku.DriverDashboardSummary():
        return 'DriverDashboardSummary';
      case _ilt53vg8.DriverPerformanceSummary():
        return 'DriverPerformanceSummary';
      case _iqv872az.DriverSimulationState():
        return 'DriverSimulationState';
      case _ikhaaj3a.GeoPointDto():
        return 'GeoPointDto';
      case _ic3nn7qu.MapConfigDto():
        return 'MapConfigDto';
      case _ifu60vml.PlaceSuggestion():
        return 'PlaceSuggestion';
      case _ihomujf8.RealtimeEvent():
        return 'RealtimeEvent';
      case _ih5ddaqp.RecoverySnapshot():
        return 'RecoverySnapshot';
      case _imgq6k0z.RewardsSummary():
        return 'RewardsSummary';
      case _imlkyakt.RideMatchResult():
        return 'RideMatchResult';
      case _ihup66rl.RouteEtaInfo():
        return 'RouteEtaInfo';
      case _i6txeom9.SdgImpactSummary():
        return 'SdgImpactSummary';
      case _iwcqc3el.TrustSummary():
        return 'TrustSummary';
      case _ijitff34.VoiceCommandResponse():
        return 'VoiceCommandResponse';
      case _idgohcjd.CheckInType():
        return 'CheckInType';
      case _iaza6csj.CommuterType():
        return 'CommuterType';
      case _i1dti5f1.DisputeCategory():
        return 'DisputeCategory';
      case _iavlvvxg.DisputeStatus():
        return 'DisputeStatus';
      case _ibmzz28b.DisruptionType():
        return 'DisruptionType';
      case _ij5x7qg1.NotificationType():
        return 'NotificationType';
      case _ibkno7wd.ParticipantStatus():
        return 'ParticipantStatus';
      case _i037ckkj.RecommendationStatus():
        return 'RecommendationStatus';
      case _i45q5jqa.RecoveryStatus():
        return 'RecoveryStatus';
      case _iqgezc7k.RideStatus():
        return 'RideStatus';
      case _ijf49xpc.RideSureException():
        return 'RideSureException';
      case _ire0sfqk.RiskLevel():
        return 'RiskLevel';
      case _iez5w9yk.UserRole():
        return 'UserRole';
      case _ip631wb1.VoiceIntent():
        return 'VoiceIntent';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ismw4s6u.BackupRideRecommendation():
        return 'BackupRideRecommendation';
      case _i9za5ghv.CommuteBackupGroup():
        return 'CommuteBackupGroup';
      case _i4c4mnx2.CommuteBackupGroupMember():
        return 'CommuteBackupGroupMember';
      case _izjrz20n.RecoveryRequest():
        return 'RecoveryRequest';
      case _i8e7u3if.RideCheckIn():
        return 'RideCheckIn';
      case _im89l4w4.RideDisruption():
        return 'RideDisruption';
      case _ih9970r9.RideEvent():
        return 'RideEvent';
      case _i1dfulij.AppNotification():
        return 'AppNotification';
      case _if01wpp0.DisputeAuditEvent():
        return 'DisputeAuditEvent';
      case _itxm97em.ImpactRecord():
        return 'ImpactRecord';
      case _i5rqst7y.NoShowModelMetadata():
        return 'NoShowModelMetadata';
      case _idu03dh4.NoShowPrediction():
        return 'NoShowPrediction';
      case _ihh484pf.PredictionRecord():
        return 'PredictionRecord';
      case _igneosf7.ReliabilityEvent():
        return 'ReliabilityEvent';
      case _ipud9ny5.ReliabilityPointLedger():
        return 'ReliabilityPointLedger';
      case _ixk2yzgv.RewardAchievement():
        return 'RewardAchievement';
      case _imbyn4wd.RideDispute():
        return 'RideDispute';
      case _i2a1my6j.RideOutcome():
        return 'RideOutcome';
      case _i07r0hzh.TrustScoreHistory():
        return 'TrustScoreHistory';
      case _i4z6uyih.VoiceInteraction():
        return 'VoiceInteraction';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'CommuteRoute') {
      return deserialize<_ie6rm2qz.CommuteRoute>(data['data']);
    }
    if (dataClassName == 'Ride') {
      return deserialize<_ibrap2cn.Ride>(data['data']);
    }
    if (dataClassName == 'RideParticipant') {
      return deserialize<_i4ufuc15.RideParticipant>(data['data']);
    }
    if (dataClassName == 'SystemConfig') {
      return deserialize<_ijay1als.SystemConfig>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ixbhs9p2.UserProfile>(data['data']);
    }
    if (dataClassName == 'Vehicle') {
      return deserialize<_i2am077r.Vehicle>(data['data']);
    }
    if (dataClassName == 'AdminAnalyticsSnapshot') {
      return deserialize<_ijjokvv7.AdminAnalyticsSnapshot>(data['data']);
    }
    if (dataClassName == 'BackupGroupDetail') {
      return deserialize<_iyx4d063.BackupGroupDetail>(data['data']);
    }
    if (dataClassName == 'CalculatedRoute') {
      return deserialize<_i0nflcpb.CalculatedRoute>(data['data']);
    }
    if (dataClassName == 'CommuteDashboardSnapshot') {
      return deserialize<_i1ag69cg.CommuteDashboardSnapshot>(data['data']);
    }
    if (dataClassName == 'DriverDashboardSummary') {
      return deserialize<_ialpclku.DriverDashboardSummary>(data['data']);
    }
    if (dataClassName == 'DriverPerformanceSummary') {
      return deserialize<_ilt53vg8.DriverPerformanceSummary>(data['data']);
    }
    if (dataClassName == 'DriverSimulationState') {
      return deserialize<_iqv872az.DriverSimulationState>(data['data']);
    }
    if (dataClassName == 'GeoPointDto') {
      return deserialize<_ikhaaj3a.GeoPointDto>(data['data']);
    }
    if (dataClassName == 'MapConfigDto') {
      return deserialize<_ic3nn7qu.MapConfigDto>(data['data']);
    }
    if (dataClassName == 'PlaceSuggestion') {
      return deserialize<_ifu60vml.PlaceSuggestion>(data['data']);
    }
    if (dataClassName == 'RealtimeEvent') {
      return deserialize<_ihomujf8.RealtimeEvent>(data['data']);
    }
    if (dataClassName == 'RecoverySnapshot') {
      return deserialize<_ih5ddaqp.RecoverySnapshot>(data['data']);
    }
    if (dataClassName == 'RewardsSummary') {
      return deserialize<_imgq6k0z.RewardsSummary>(data['data']);
    }
    if (dataClassName == 'RideMatchResult') {
      return deserialize<_imlkyakt.RideMatchResult>(data['data']);
    }
    if (dataClassName == 'RouteEtaInfo') {
      return deserialize<_ihup66rl.RouteEtaInfo>(data['data']);
    }
    if (dataClassName == 'SdgImpactSummary') {
      return deserialize<_i6txeom9.SdgImpactSummary>(data['data']);
    }
    if (dataClassName == 'TrustSummary') {
      return deserialize<_iwcqc3el.TrustSummary>(data['data']);
    }
    if (dataClassName == 'VoiceCommandResponse') {
      return deserialize<_ijitff34.VoiceCommandResponse>(data['data']);
    }
    if (dataClassName == 'CheckInType') {
      return deserialize<_idgohcjd.CheckInType>(data['data']);
    }
    if (dataClassName == 'CommuterType') {
      return deserialize<_iaza6csj.CommuterType>(data['data']);
    }
    if (dataClassName == 'DisputeCategory') {
      return deserialize<_i1dti5f1.DisputeCategory>(data['data']);
    }
    if (dataClassName == 'DisputeStatus') {
      return deserialize<_iavlvvxg.DisputeStatus>(data['data']);
    }
    if (dataClassName == 'DisruptionType') {
      return deserialize<_ibmzz28b.DisruptionType>(data['data']);
    }
    if (dataClassName == 'NotificationType') {
      return deserialize<_ij5x7qg1.NotificationType>(data['data']);
    }
    if (dataClassName == 'ParticipantStatus') {
      return deserialize<_ibkno7wd.ParticipantStatus>(data['data']);
    }
    if (dataClassName == 'RecommendationStatus') {
      return deserialize<_i037ckkj.RecommendationStatus>(data['data']);
    }
    if (dataClassName == 'RecoveryStatus') {
      return deserialize<_i45q5jqa.RecoveryStatus>(data['data']);
    }
    if (dataClassName == 'RideStatus') {
      return deserialize<_iqgezc7k.RideStatus>(data['data']);
    }
    if (dataClassName == 'RideSureException') {
      return deserialize<_ijf49xpc.RideSureException>(data['data']);
    }
    if (dataClassName == 'RiskLevel') {
      return deserialize<_ire0sfqk.RiskLevel>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_iez5w9yk.UserRole>(data['data']);
    }
    if (dataClassName == 'VoiceIntent') {
      return deserialize<_ip631wb1.VoiceIntent>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'BackupRideRecommendation') {
      return deserialize<_ismw4s6u.BackupRideRecommendation>(data['data']);
    }
    if (dataClassName == 'CommuteBackupGroup') {
      return deserialize<_i9za5ghv.CommuteBackupGroup>(data['data']);
    }
    if (dataClassName == 'CommuteBackupGroupMember') {
      return deserialize<_i4c4mnx2.CommuteBackupGroupMember>(data['data']);
    }
    if (dataClassName == 'RecoveryRequest') {
      return deserialize<_izjrz20n.RecoveryRequest>(data['data']);
    }
    if (dataClassName == 'RideCheckIn') {
      return deserialize<_i8e7u3if.RideCheckIn>(data['data']);
    }
    if (dataClassName == 'RideDisruption') {
      return deserialize<_im89l4w4.RideDisruption>(data['data']);
    }
    if (dataClassName == 'RideEvent') {
      return deserialize<_ih9970r9.RideEvent>(data['data']);
    }
    if (dataClassName == 'AppNotification') {
      return deserialize<_i1dfulij.AppNotification>(data['data']);
    }
    if (dataClassName == 'DisputeAuditEvent') {
      return deserialize<_if01wpp0.DisputeAuditEvent>(data['data']);
    }
    if (dataClassName == 'ImpactRecord') {
      return deserialize<_itxm97em.ImpactRecord>(data['data']);
    }
    if (dataClassName == 'NoShowModelMetadata') {
      return deserialize<_i5rqst7y.NoShowModelMetadata>(data['data']);
    }
    if (dataClassName == 'NoShowPrediction') {
      return deserialize<_idu03dh4.NoShowPrediction>(data['data']);
    }
    if (dataClassName == 'PredictionRecord') {
      return deserialize<_ihh484pf.PredictionRecord>(data['data']);
    }
    if (dataClassName == 'ReliabilityEvent') {
      return deserialize<_igneosf7.ReliabilityEvent>(data['data']);
    }
    if (dataClassName == 'ReliabilityPointLedger') {
      return deserialize<_ipud9ny5.ReliabilityPointLedger>(data['data']);
    }
    if (dataClassName == 'RewardAchievement') {
      return deserialize<_ixk2yzgv.RewardAchievement>(data['data']);
    }
    if (dataClassName == 'RideDispute') {
      return deserialize<_imbyn4wd.RideDispute>(data['data']);
    }
    if (dataClassName == 'RideOutcome') {
      return deserialize<_i2a1my6j.RideOutcome>(data['data']);
    }
    if (dataClassName == 'TrustScoreHistory') {
      return deserialize<_i07r0hzh.TrustScoreHistory>(data['data']);
    }
    if (dataClassName == 'VoiceInteraction') {
      return deserialize<_i4z6uyih.VoiceInteraction>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('my_app', this);
    _iacc.Protocol().registerHostProtocol('my_app', this);
  }

  @override
  String getModuleName() => 'my_app';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

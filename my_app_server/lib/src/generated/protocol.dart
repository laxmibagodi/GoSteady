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
import 'package:my_app_server/src/generated/core/commute_route.dart'
    as _icyumlq1;
import 'package:my_app_server/src/generated/core/ride.dart' as _iuysi6m6;
import 'package:my_app_server/src/generated/core/ride_participant.dart'
    as _ion6shu8;
import 'package:my_app_server/src/generated/core/user_profile.dart'
    as _idtxx1oo;
import 'package:my_app_server/src/generated/core/vehicle.dart' as _i6pi6rvy;
import 'package:my_app_server/src/generated/dto/place_suggestion.dart'
    as _i9krdne5;
import 'package:my_app_server/src/generated/dto/recovery_snapshot.dart'
    as _iar7kaen;
import 'package:my_app_server/src/generated/dto/ride_match_result.dart'
    as _iamdp91m;
import 'package:my_app_server/src/generated/recovery/backup_ride_recommendation.dart'
    as _iydy15mv;
import 'package:my_app_server/src/generated/recovery/commute_backup_group.dart'
    as _iaj21ihw;
import 'package:my_app_server/src/generated/recovery/ride_check_in.dart'
    as _i5ck7vem;
import 'package:my_app_server/src/generated/recovery/ride_event.dart'
    as _iov81f1b;
import 'package:my_app_server/src/generated/trust/app_notification.dart'
    as _ifoicphr;
import 'package:my_app_server/src/generated/trust/dispute_audit_event.dart'
    as _i3tz6tue;
import 'package:my_app_server/src/generated/trust/no_show_prediction.dart'
    as _idyf81az;
import 'package:my_app_server/src/generated/trust/reliability_point_ledger.dart'
    as _iziq1hb9;
import 'package:my_app_server/src/generated/trust/ride_dispute.dart'
    as _iley74vc;
import 'package:my_app_server/src/generated/trust/voice_interaction.dart'
    as _iu4hm4x9;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ie6rm2qz.CommuteRoute>,
          _is.getType<_ibrap2cn.Ride>,
          _is.getType<_i4ufuc15.RideParticipant>,
          _is.getType<_ijay1als.SystemConfig>,
          _is.getType<_ixbhs9p2.UserProfile>,
          _is.getType<_i2am077r.Vehicle>,
          _is.getType<_ijjokvv7.AdminAnalyticsSnapshot>,
          _is.getType<_iyx4d063.BackupGroupDetail>,
          _is.getType<_i0nflcpb.CalculatedRoute>,
          _is.getType<_i1ag69cg.CommuteDashboardSnapshot>,
          _is.getType<_ialpclku.DriverDashboardSummary>,
          _is.getType<_ilt53vg8.DriverPerformanceSummary>,
          _is.getType<_iqv872az.DriverSimulationState>,
          _is.getType<_ikhaaj3a.GeoPointDto>,
          _is.getType<_ic3nn7qu.MapConfigDto>,
          _is.getType<_ifu60vml.PlaceSuggestion>,
          _is.getType<_ihomujf8.RealtimeEvent>,
          _is.getType<_ih5ddaqp.RecoverySnapshot>,
          _is.getType<_imgq6k0z.RewardsSummary>,
          _is.getType<_imlkyakt.RideMatchResult>,
          _is.getType<_ihup66rl.RouteEtaInfo>,
          _is.getType<_i6txeom9.SdgImpactSummary>,
          _is.getType<_iwcqc3el.TrustSummary>,
          _is.getType<_ijitff34.VoiceCommandResponse>,
          _is.getType<_idgohcjd.CheckInType>,
          _is.getType<_iaza6csj.CommuterType>,
          _is.getType<_i1dti5f1.DisputeCategory>,
          _is.getType<_iavlvvxg.DisputeStatus>,
          _is.getType<_ibmzz28b.DisruptionType>,
          _is.getType<_ij5x7qg1.NotificationType>,
          _is.getType<_ibkno7wd.ParticipantStatus>,
          _is.getType<_i037ckkj.RecommendationStatus>,
          _is.getType<_i45q5jqa.RecoveryStatus>,
          _is.getType<_iqgezc7k.RideStatus>,
          _is.getType<_ijf49xpc.RideSureException>,
          _is.getType<_ire0sfqk.RiskLevel>,
          _is.getType<_iez5w9yk.UserRole>,
          _is.getType<_ip631wb1.VoiceIntent>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ismw4s6u.BackupRideRecommendation>,
          _is.getType<_i9za5ghv.CommuteBackupGroup>,
          _is.getType<_i4c4mnx2.CommuteBackupGroupMember>,
          _is.getType<_izjrz20n.RecoveryRequest>,
          _is.getType<_i8e7u3if.RideCheckIn>,
          _is.getType<_im89l4w4.RideDisruption>,
          _is.getType<_ih9970r9.RideEvent>,
          _is.getType<_i1dfulij.AppNotification>,
          _is.getType<_if01wpp0.DisputeAuditEvent>,
          _is.getType<_itxm97em.ImpactRecord>,
          _is.getType<_i5rqst7y.NoShowModelMetadata>,
          _is.getType<_idu03dh4.NoShowPrediction>,
          _is.getType<_ihh484pf.PredictionRecord>,
          _is.getType<_igneosf7.ReliabilityEvent>,
          _is.getType<_ipud9ny5.ReliabilityPointLedger>,
          _is.getType<_ixk2yzgv.RewardAchievement>,
          _is.getType<_imbyn4wd.RideDispute>,
          _is.getType<_i2a1my6j.RideOutcome>,
          _is.getType<_i07r0hzh.TrustScoreHistory>,
          _is.getType<_i4z6uyih.VoiceInteraction>,
          _is.getType<_ie6rm2qz.CommuteRoute?>,
          _is.getType<_ibrap2cn.Ride?>,
          _is.getType<_i4ufuc15.RideParticipant?>,
          _is.getType<_ijay1als.SystemConfig?>,
          _is.getType<_ixbhs9p2.UserProfile?>,
          _is.getType<_i2am077r.Vehicle?>,
          _is.getType<_ijjokvv7.AdminAnalyticsSnapshot?>,
          _is.getType<_iyx4d063.BackupGroupDetail?>,
          _is.getType<_i0nflcpb.CalculatedRoute?>,
          _is.getType<_i1ag69cg.CommuteDashboardSnapshot?>,
          _is.getType<_ialpclku.DriverDashboardSummary?>,
          _is.getType<_ilt53vg8.DriverPerformanceSummary?>,
          _is.getType<_iqv872az.DriverSimulationState?>,
          _is.getType<_ikhaaj3a.GeoPointDto?>,
          _is.getType<_ic3nn7qu.MapConfigDto?>,
          _is.getType<_ifu60vml.PlaceSuggestion?>,
          _is.getType<_ihomujf8.RealtimeEvent?>,
          _is.getType<_ih5ddaqp.RecoverySnapshot?>,
          _is.getType<_imgq6k0z.RewardsSummary?>,
          _is.getType<_imlkyakt.RideMatchResult?>,
          _is.getType<_ihup66rl.RouteEtaInfo?>,
          _is.getType<_i6txeom9.SdgImpactSummary?>,
          _is.getType<_iwcqc3el.TrustSummary?>,
          _is.getType<_ijitff34.VoiceCommandResponse?>,
          _is.getType<_idgohcjd.CheckInType?>,
          _is.getType<_iaza6csj.CommuterType?>,
          _is.getType<_i1dti5f1.DisputeCategory?>,
          _is.getType<_iavlvvxg.DisputeStatus?>,
          _is.getType<_ibmzz28b.DisruptionType?>,
          _is.getType<_ij5x7qg1.NotificationType?>,
          _is.getType<_ibkno7wd.ParticipantStatus?>,
          _is.getType<_i037ckkj.RecommendationStatus?>,
          _is.getType<_i45q5jqa.RecoveryStatus?>,
          _is.getType<_iqgezc7k.RideStatus?>,
          _is.getType<_ijf49xpc.RideSureException?>,
          _is.getType<_ire0sfqk.RiskLevel?>,
          _is.getType<_iez5w9yk.UserRole?>,
          _is.getType<_ip631wb1.VoiceIntent?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ismw4s6u.BackupRideRecommendation?>,
          _is.getType<_i9za5ghv.CommuteBackupGroup?>,
          _is.getType<_i4c4mnx2.CommuteBackupGroupMember?>,
          _is.getType<_izjrz20n.RecoveryRequest?>,
          _is.getType<_i8e7u3if.RideCheckIn?>,
          _is.getType<_im89l4w4.RideDisruption?>,
          _is.getType<_ih9970r9.RideEvent?>,
          _is.getType<_i1dfulij.AppNotification?>,
          _is.getType<_if01wpp0.DisputeAuditEvent?>,
          _is.getType<_itxm97em.ImpactRecord?>,
          _is.getType<_i5rqst7y.NoShowModelMetadata?>,
          _is.getType<_idu03dh4.NoShowPrediction?>,
          _is.getType<_ihh484pf.PredictionRecord?>,
          _is.getType<_igneosf7.ReliabilityEvent?>,
          _is.getType<_ipud9ny5.ReliabilityPointLedger?>,
          _is.getType<_ixk2yzgv.RewardAchievement?>,
          _is.getType<_imbyn4wd.RideDispute?>,
          _is.getType<_i2a1my6j.RideOutcome?>,
          _is.getType<_i07r0hzh.TrustScoreHistory?>,
          _is.getType<_i4z6uyih.VoiceInteraction?>,
          _is.getType<Map<String, int>>,
          _is.getType<List<_i4c4mnx2.CommuteBackupGroupMember>>,
          _is.getType<Map<int, String>>,
          _is.getType<List<_ibrap2cn.Ride>>,
          _is.getType<List<_ikhaaj3a.GeoPointDto>>,
          _is.getType<List<_i4ufuc15.RideParticipant>>,
          _is.getType<List<_i1dfulij.AppNotification>>,
          _is.getType<List<_i07r0hzh.TrustScoreHistory>>,
          _is.getType<List<int>>,
          _is.getType<List<String>>,
          _is.getType<List<_ismw4s6u.BackupRideRecommendation>>,
          _is.getType<List<_ixk2yzgv.RewardAchievement>>,
          _is.getType<List<_ixbhs9p2.UserProfile>>,
          _is.getType<List<_idtxx1oo.UserProfile>>,
          _is.getType<List<_iley74vc.RideDispute>>,
          _is.getType<List<_iuysi6m6.Ride>>,
          _is.getType<Map<String, String>>,
          _is.getType<List<_iov81f1b.RideEvent>>,
          _is.getType<List<_i3tz6tue.DisputeAuditEvent>>,
          _is.getType<List<_i9krdne5.PlaceSuggestion>>,
          _is.getType<List<_ifoicphr.AppNotification>>,
          _is.getType<List<_iar7kaen.RecoverySnapshot>>,
          _is.getType<List<_iydy15mv.BackupRideRecommendation>>,
          _is.getType<List<_iaj21ihw.CommuteBackupGroup>>,
          _is.getType<List<_icyumlq1.CommuteRoute>>,
          _is.getType<List<_iamdp91m.RideMatchResult>>,
          _is.getType<List<_ion6shu8.RideParticipant>>,
          _is.getType<List<_i5ck7vem.RideCheckIn>>,
          _is.getType<List<_i6pi6rvy.Vehicle>>,
          _is.getType<List<_iziq1hb9.ReliabilityPointLedger>>,
          _is.getType<List<_idyf81az.NoShowPrediction>>,
          _is.getType<List<_iu4hm4x9.VoiceInteraction>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'app_notification',
      dartName: 'AppNotification',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'recoveryRequestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:NotificationType',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dedupeKey',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isRead',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'delivered\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'app_notification_fk_0',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_notification_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isRead',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'app_notification_dedupe_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'dedupeKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'backup_ride_recommendation',
      dartName: 'BackupRideRecommendation',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'recoveryRequestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'passengerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'candidateRideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'driverName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'driverTrustScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '85.0',
        ),
        _isp.ColumnDefinition(
          name: 'pickupPoint',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'departureTime',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedArrivalTime',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'availableSeatsSnapshot',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'routeOverlapPct',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'additionalDetourKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'compatibilityScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'explanation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'rank',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isRescueGroupOption',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RecommendationStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'respondedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'backup_ride_recommendation_fk_0',
          columns: ['recoveryRequestId'],
          referenceTable: 'recovery_request',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'backup_ride_recommendation_fk_1',
          columns: ['passengerId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'backup_ride_recommendation_fk_2',
          columns: ['candidateRideId'],
          referenceTable: 'ride',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'backup_rec_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recoveryRequestId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'passengerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'candidateRideId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'backup_rec_passenger_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'passengerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'commute_backup_group',
      dartName: 'CommuteBackupGroup',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'corridorCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'commuterType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CommuterType',
        ),
        _isp.ColumnDefinition(
          name: 'originLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'departureWindow',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isPrimary',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'maxMembers',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '12',
        ),
        _isp.ColumnDefinition(
          name: 'activeSeatsAvailable',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdByUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'commute_backup_group_corridor_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'corridorCode',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'commute_backup_group_member',
      dartName: 'CommuteBackupGroupMember',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'groupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'memberRole',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'member\'',
        ),
        _isp.ColumnDefinition(
          name: 'hasBackupVehicle',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'backupSeatCapacity',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'commute_backup_group_member_fk_0',
          columns: ['groupId'],
          referenceTable: 'commute_backup_group',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'commute_backup_group_member_fk_1',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'commute_group_member_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'groupId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'commute_group_member_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'commute_route',
      dartName: 'CommuteRoute',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'corridorCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'originLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'distanceKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'waypointsJson',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'commute_route_corridor_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'corridorCode',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'dispute_audit_event',
      dartName: 'DisputeAuditEvent',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'disputeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'actorUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'detail',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'dispute_audit_event_fk_0',
          columns: ['disputeId'],
          referenceTable: 'ride_dispute',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'dispute_audit_dispute_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'disputeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'impact_record',
      dartName: 'ImpactRecord',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'passengersTransported',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sharedDistanceKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'driverDetourKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedVktAvoidedKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedNetVktAvoidedKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedCo2AvoidedKg',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'emissionFactorKgPerKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.171',
        ),
        _isp.ColumnDefinition(
          name: 'assumptionNote',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isEstimate',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'recordedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'impact_record_fk_0',
          columns: ['rideId'],
          referenceTable: 'ride',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'impact_record_ride_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'no_show_model_metadata',
      dartName: 'NoShowModelMetadata',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'modelVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'modelName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'trainedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'evaluationMetricsJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'active',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'artifactReference',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'no_show_model_metadata__modelVersion__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'modelVersion',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'no_show_prediction',
      dartName: 'NoShowPrediction',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'driverId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'prediction',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'riskProbability',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'riskCategory',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'modelVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'predictionSource',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'predictionTimestamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'featureSnapshotJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'explanation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'active\'',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'no_show_pred_ride_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'predictionTimestamp',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'no_show_pred_driver_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'driverId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'predictionTimestamp',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'prediction_record',
      dartName: 'PredictionRecord',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'predictorName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'riskLevel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RiskLevel',
        ),
        _isp.ColumnDefinition(
          name: 'riskScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceLevel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'indicatorsJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'explanation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recommendedAction',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'prediction_record_fk_0',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'prediction_record_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'recovery_request',
      dartName: 'RecoveryRequest',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'disruptionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'originalRideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RecoveryStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'affectedPassengers',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'recoveredPassengers',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'rescueFallbackUsed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'fallbackGroupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'avgRecoverySeconds',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'summaryMessage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_request_fk_0',
          columns: ['disruptionId'],
          referenceTable: 'ride_disruption',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_request_fk_1',
          columns: ['originalRideId'],
          referenceTable: 'ride',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'recovery_request_original_ride_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'originalRideId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'recovery_request_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'reliability_event',
      dartName: 'ReliabilityEvent',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'eventType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'impactWeight',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'verified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'excludedAsEmergency',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'occurredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'reliability_event_fk_0',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'reliability_event_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'reliability_point_ledger',
      dartName: 'ReliabilityPointLedger',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'eventType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pointsDelta',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'balanceAfter',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'policyVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'v1\'',
        ),
        _isp.ColumnDefinition(
          name: 'noticeMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'penaltyRate',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'calculationBreakdown',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'idempotencyKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isReversed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'reversedLedgerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'reliability_point_ledger_fk_0',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'reliability_point_ledger__idempotencyKey__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'idempotencyKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ledger_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'reward_achievement',
      dartName: 'RewardAchievement',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'badgeCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'points',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'unlockedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'reward_achievement_fk_0',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'reward_achievement_user_badge_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'badgeCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride',
      dartName: 'Ride',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'driverId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'routeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'corridorCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'originLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'distanceKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'departureTime',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedArrivalTime',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'isRecurring',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'recurrenceDays',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'totalSeats',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'availableSeats',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'maxDetourKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '3.0',
        ),
        _isp.ColumnDefinition(
          name: 'currentDelayMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'lastLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'lastLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'lastLocationAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RideStatus',
          columnDefault: '\'scheduled\'',
        ),
        _isp.ColumnDefinition(
          name: 'cancellationReason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isEmergency',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_fk_0',
          columns: ['driverId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_fk_1',
          columns: ['vehicleId'],
          referenceTable: 'vehicle',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_fk_2',
          columns: ['routeId'],
          referenceTable: 'commute_route',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_corridor_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'corridorCode',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_departure_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departureTime',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_driver_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'driverId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_check_in',
      dartName: 'RideCheckIn',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'checkInType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CheckInType',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'lat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'lng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'isVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'recordedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_check_in_fk_0',
          columns: ['rideId'],
          referenceTable: 'ride',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_check_in_fk_1',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_check_in_ride_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_check_in_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_dispute',
      dartName: 'RideDispute',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'filedByUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'againstUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DisputeCategory',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceSummary',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DisputeStatus',
          columnDefault: '\'open\'',
        ),
        _isp.ColumnDefinition(
          name: 'adminReviewerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'resolutionNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'appealNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'trustScoreAdjusted',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_dispute_fk_0',
          columns: ['rideId'],
          referenceTable: 'ride',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_dispute_fk_1',
          columns: ['filedByUserId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_dispute_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_dispute_filer_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'filedByUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_disruption',
      dartName: 'RideDisruption',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'reportedByUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'disruptionType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DisruptionType',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isEmergency',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'affectedPassengerCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'leadTimeMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_disruption_fk_0',
          columns: ['rideId'],
          referenceTable: 'ride',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_disruption_fk_1',
          columns: ['reportedByUserId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_disruption_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'disruptionType',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_event',
      dartName: 'RideEvent',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'actorUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'eventType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'metadataJson',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_event_fk_0',
          columns: ['rideId'],
          referenceTable: 'ride',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_event_ride_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_outcome',
      dartName: 'RideOutcome',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'driverId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'actualOutcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'actualCheckIn',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'actualCompletion',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'cancellationStatus',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_outcome__rideId__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_outcome_driver_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'driverId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'verifiedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_participant',
      dartName: 'RideParticipant',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'passengerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'dropLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dropLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'dropLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ParticipantStatus',
          columnDefault: '\'requested\'',
        ),
        _isp.ColumnDefinition(
          name: 'isBackupReplacement',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'replacedFromRideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'detourKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'requestedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'confirmedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'checkedInAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'cancelledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_participant_fk_0',
          columns: ['rideId'],
          referenceTable: 'ride',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_participant_fk_1',
          columns: ['passengerId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_participant_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'passengerId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_participant_passenger_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'passengerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'system_config',
      dartName: 'SystemConfig',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'cancellationGraceMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '60',
        ),
        _isp.ColumnDefinition(
          name: 'maxDetourKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '5.0',
        ),
        _isp.ColumnDefinition(
          name: 'recoveryWindowMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '30',
        ),
        _isp.ColumnDefinition(
          name: 'routingProviderMode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'geoapify-osm\'',
        ),
        _isp.ColumnDefinition(
          name: 'autoRescueFallback',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'trust_score_history',
      dartName: 'TrustScoreHistory',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'rideId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'disputeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'previousScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'newScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'delta',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'eventType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isVerifiedSource',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'trust_score_history_fk_0',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'trust_history_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_profile',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'username',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'passwordHash',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'fullName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'phone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:UserRole',
          columnDefault: '\'passenger\'',
        ),
        _isp.ColumnDefinition(
          name: 'commuterType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CommuterType',
          columnDefault: '\'college\'',
        ),
        _isp.ColumnDefinition(
          name: 'organization',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'homeLabel',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'homeLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'homeLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLabel',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'destinationLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'preferredDepartureTime',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'maxDetourKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '3.0',
        ),
        _isp.ColumnDefinition(
          name: 'emergencyContactName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'emergencyContactPhone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'notificationsEnabled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'trustScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '80.0',
        ),
        _isp.ColumnDefinition(
          name: 'completedRidesCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'isVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'reliabilityPoints',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '120',
        ),
        _isp.ColumnDefinition(
          name: 'rewardPoints',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '100',
        ),
        _isp.ColumnDefinition(
          name: 'currentOnTimeStreak',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'bestOnTimeStreak',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'tierBadge',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'Reliable\'',
        ),
        _isp.ColumnDefinition(
          name: 'returnTime',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'operatingDays',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'MON,TUE,WED,THU,FRI\'',
        ),
        _isp.ColumnDefinition(
          name: 'locationSharingConsent',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'isDriverOnline',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'accountStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'suspensionReason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isDemoAccount',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_profile__authUserId__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_profile__email__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_profile__username__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'username',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_profile_role_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'role',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'vehicle',
      dartName: 'Vehicle',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'make',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'model',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'color',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'plateNumber',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'seatCapacity',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'fuelType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'petrol\'',
        ),
        _isp.ColumnDefinition(
          name: 'co2GramsPerKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '145.0',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'vehicle_fk_0',
          columns: ['ownerId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'vehicle__plateNumber__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'plateNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'vehicle_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'voice_interaction',
      dartName: 'VoiceInteraction',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'providerName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isMockProvider',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'transcript',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'detectedIntent',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:VoiceIntent',
        ),
        _isp.ColumnDefinition(
          name: 'responseText',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'requiresConfirmation',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'wasConfirmed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'voice_interaction_fk_0',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'voice_interaction_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_ie6rm2qz.CommuteRoute?>()) {
      return (data != null ? _ie6rm2qz.CommuteRoute.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ibrap2cn.Ride?>()) {
      return (data != null ? _ibrap2cn.Ride.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i4ufuc15.RideParticipant?>()) {
      return (data != null ? _i4ufuc15.RideParticipant.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ijay1als.SystemConfig?>()) {
      return (data != null ? _ijay1als.SystemConfig.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixbhs9p2.UserProfile?>()) {
      return (data != null ? _ixbhs9p2.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2am077r.Vehicle?>()) {
      return (data != null ? _i2am077r.Vehicle.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijjokvv7.AdminAnalyticsSnapshot?>()) {
      return (data != null
              ? _ijjokvv7.AdminAnalyticsSnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iyx4d063.BackupGroupDetail?>()) {
      return (data != null ? _iyx4d063.BackupGroupDetail.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i0nflcpb.CalculatedRoute?>()) {
      return (data != null ? _i0nflcpb.CalculatedRoute.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i1ag69cg.CommuteDashboardSnapshot?>()) {
      return (data != null
              ? _i1ag69cg.CommuteDashboardSnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ialpclku.DriverDashboardSummary?>()) {
      return (data != null
              ? _ialpclku.DriverDashboardSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ilt53vg8.DriverPerformanceSummary?>()) {
      return (data != null
              ? _ilt53vg8.DriverPerformanceSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqv872az.DriverSimulationState?>()) {
      return (data != null
              ? _iqv872az.DriverSimulationState.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ikhaaj3a.GeoPointDto?>()) {
      return (data != null ? _ikhaaj3a.GeoPointDto.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ic3nn7qu.MapConfigDto?>()) {
      return (data != null ? _ic3nn7qu.MapConfigDto.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ifu60vml.PlaceSuggestion?>()) {
      return (data != null ? _ifu60vml.PlaceSuggestion.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihomujf8.RealtimeEvent?>()) {
      return (data != null ? _ihomujf8.RealtimeEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ih5ddaqp.RecoverySnapshot?>()) {
      return (data != null ? _ih5ddaqp.RecoverySnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imgq6k0z.RewardsSummary?>()) {
      return (data != null ? _imgq6k0z.RewardsSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imlkyakt.RideMatchResult?>()) {
      return (data != null ? _imlkyakt.RideMatchResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihup66rl.RouteEtaInfo?>()) {
      return (data != null ? _ihup66rl.RouteEtaInfo.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6txeom9.SdgImpactSummary?>()) {
      return (data != null ? _i6txeom9.SdgImpactSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iwcqc3el.TrustSummary?>()) {
      return (data != null ? _iwcqc3el.TrustSummary.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijitff34.VoiceCommandResponse?>()) {
      return (data != null
              ? _ijitff34.VoiceCommandResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_idgohcjd.CheckInType?>()) {
      return (data != null ? _idgohcjd.CheckInType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iaza6csj.CommuterType?>()) {
      return (data != null ? _iaza6csj.CommuterType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i1dti5f1.DisputeCategory?>()) {
      return (data != null ? _i1dti5f1.DisputeCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iavlvvxg.DisputeStatus?>()) {
      return (data != null ? _iavlvvxg.DisputeStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibmzz28b.DisruptionType?>()) {
      return (data != null ? _ibmzz28b.DisruptionType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ij5x7qg1.NotificationType?>()) {
      return (data != null ? _ij5x7qg1.NotificationType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibkno7wd.ParticipantStatus?>()) {
      return (data != null ? _ibkno7wd.ParticipantStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i037ckkj.RecommendationStatus?>()) {
      return (data != null
              ? _i037ckkj.RecommendationStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i45q5jqa.RecoveryStatus?>()) {
      return (data != null ? _i45q5jqa.RecoveryStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqgezc7k.RideStatus?>()) {
      return (data != null ? _iqgezc7k.RideStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijf49xpc.RideSureException?>()) {
      return (data != null ? _ijf49xpc.RideSureException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ire0sfqk.RiskLevel?>()) {
      return (data != null ? _ire0sfqk.RiskLevel.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iez5w9yk.UserRole?>()) {
      return (data != null ? _iez5w9yk.UserRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ip631wb1.VoiceIntent?>()) {
      return (data != null ? _ip631wb1.VoiceIntent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ismw4s6u.BackupRideRecommendation?>()) {
      return (data != null
              ? _ismw4s6u.BackupRideRecommendation.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9za5ghv.CommuteBackupGroup?>()) {
      return (data != null ? _i9za5ghv.CommuteBackupGroup.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4c4mnx2.CommuteBackupGroupMember?>()) {
      return (data != null
              ? _i4c4mnx2.CommuteBackupGroupMember.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izjrz20n.RecoveryRequest?>()) {
      return (data != null ? _izjrz20n.RecoveryRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i8e7u3if.RideCheckIn?>()) {
      return (data != null ? _i8e7u3if.RideCheckIn.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_im89l4w4.RideDisruption?>()) {
      return (data != null ? _im89l4w4.RideDisruption.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ih9970r9.RideEvent?>()) {
      return (data != null ? _ih9970r9.RideEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i1dfulij.AppNotification?>()) {
      return (data != null ? _i1dfulij.AppNotification.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_if01wpp0.DisputeAuditEvent?>()) {
      return (data != null ? _if01wpp0.DisputeAuditEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_itxm97em.ImpactRecord?>()) {
      return (data != null ? _itxm97em.ImpactRecord.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5rqst7y.NoShowModelMetadata?>()) {
      return (data != null
              ? _i5rqst7y.NoShowModelMetadata.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_idu03dh4.NoShowPrediction?>()) {
      return (data != null ? _idu03dh4.NoShowPrediction.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihh484pf.PredictionRecord?>()) {
      return (data != null ? _ihh484pf.PredictionRecord.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igneosf7.ReliabilityEvent?>()) {
      return (data != null ? _igneosf7.ReliabilityEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ipud9ny5.ReliabilityPointLedger?>()) {
      return (data != null
              ? _ipud9ny5.ReliabilityPointLedger.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ixk2yzgv.RewardAchievement?>()) {
      return (data != null ? _ixk2yzgv.RewardAchievement.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imbyn4wd.RideDispute?>()) {
      return (data != null ? _imbyn4wd.RideDispute.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2a1my6j.RideOutcome?>()) {
      return (data != null ? _i2a1my6j.RideOutcome.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i07r0hzh.TrustScoreHistory?>()) {
      return (data != null ? _i07r0hzh.TrustScoreHistory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4z6uyih.VoiceInteraction?>()) {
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
    if (t == List<_idtxx1oo.UserProfile>) {
      return (data as List)
              .map((e) => deserialize<_idtxx1oo.UserProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_iley74vc.RideDispute>) {
      return (data as List)
              .map((e) => deserialize<_iley74vc.RideDispute>(e))
              .toList()
          as T;
    }
    if (t == List<_iuysi6m6.Ride>) {
      return (data as List).map((e) => deserialize<_iuysi6m6.Ride>(e)).toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == List<_iov81f1b.RideEvent>) {
      return (data as List)
              .map((e) => deserialize<_iov81f1b.RideEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_i3tz6tue.DisputeAuditEvent>) {
      return (data as List)
              .map((e) => deserialize<_i3tz6tue.DisputeAuditEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_i9krdne5.PlaceSuggestion>) {
      return (data as List)
              .map((e) => deserialize<_i9krdne5.PlaceSuggestion>(e))
              .toList()
          as T;
    }
    if (t == List<_ifoicphr.AppNotification>) {
      return (data as List)
              .map((e) => deserialize<_ifoicphr.AppNotification>(e))
              .toList()
          as T;
    }
    if (t == List<_iar7kaen.RecoverySnapshot>) {
      return (data as List)
              .map((e) => deserialize<_iar7kaen.RecoverySnapshot>(e))
              .toList()
          as T;
    }
    if (t == List<_iydy15mv.BackupRideRecommendation>) {
      return (data as List)
              .map((e) => deserialize<_iydy15mv.BackupRideRecommendation>(e))
              .toList()
          as T;
    }
    if (t == List<_iaj21ihw.CommuteBackupGroup>) {
      return (data as List)
              .map((e) => deserialize<_iaj21ihw.CommuteBackupGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_icyumlq1.CommuteRoute>) {
      return (data as List)
              .map((e) => deserialize<_icyumlq1.CommuteRoute>(e))
              .toList()
          as T;
    }
    if (t == List<_iamdp91m.RideMatchResult>) {
      return (data as List)
              .map((e) => deserialize<_iamdp91m.RideMatchResult>(e))
              .toList()
          as T;
    }
    if (t == List<_ion6shu8.RideParticipant>) {
      return (data as List)
              .map((e) => deserialize<_ion6shu8.RideParticipant>(e))
              .toList()
          as T;
    }
    if (t == List<_i5ck7vem.RideCheckIn>) {
      return (data as List)
              .map((e) => deserialize<_i5ck7vem.RideCheckIn>(e))
              .toList()
          as T;
    }
    if (t == List<_i6pi6rvy.Vehicle>) {
      return (data as List)
              .map((e) => deserialize<_i6pi6rvy.Vehicle>(e))
              .toList()
          as T;
    }
    if (t == List<_iziq1hb9.ReliabilityPointLedger>) {
      return (data as List)
              .map((e) => deserialize<_iziq1hb9.ReliabilityPointLedger>(e))
              .toList()
          as T;
    }
    if (t == List<_idyf81az.NoShowPrediction>) {
      return (data as List)
              .map((e) => deserialize<_idyf81az.NoShowPrediction>(e))
              .toList()
          as T;
    }
    if (t == List<_iu4hm4x9.VoiceInteraction>) {
      return (data as List)
              .map((e) => deserialize<_iu4hm4x9.VoiceInteraction>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('my_app', this);
    _iacs.Protocol().registerHostProtocol('my_app', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ie6rm2qz.CommuteRoute:
        return _ie6rm2qz.CommuteRoute.t;
      case _ibrap2cn.Ride:
        return _ibrap2cn.Ride.t;
      case _i4ufuc15.RideParticipant:
        return _i4ufuc15.RideParticipant.t;
      case _ijay1als.SystemConfig:
        return _ijay1als.SystemConfig.t;
      case _ixbhs9p2.UserProfile:
        return _ixbhs9p2.UserProfile.t;
      case _i2am077r.Vehicle:
        return _i2am077r.Vehicle.t;
      case _ismw4s6u.BackupRideRecommendation:
        return _ismw4s6u.BackupRideRecommendation.t;
      case _i9za5ghv.CommuteBackupGroup:
        return _i9za5ghv.CommuteBackupGroup.t;
      case _i4c4mnx2.CommuteBackupGroupMember:
        return _i4c4mnx2.CommuteBackupGroupMember.t;
      case _izjrz20n.RecoveryRequest:
        return _izjrz20n.RecoveryRequest.t;
      case _i8e7u3if.RideCheckIn:
        return _i8e7u3if.RideCheckIn.t;
      case _im89l4w4.RideDisruption:
        return _im89l4w4.RideDisruption.t;
      case _ih9970r9.RideEvent:
        return _ih9970r9.RideEvent.t;
      case _i1dfulij.AppNotification:
        return _i1dfulij.AppNotification.t;
      case _if01wpp0.DisputeAuditEvent:
        return _if01wpp0.DisputeAuditEvent.t;
      case _itxm97em.ImpactRecord:
        return _itxm97em.ImpactRecord.t;
      case _i5rqst7y.NoShowModelMetadata:
        return _i5rqst7y.NoShowModelMetadata.t;
      case _idu03dh4.NoShowPrediction:
        return _idu03dh4.NoShowPrediction.t;
      case _ihh484pf.PredictionRecord:
        return _ihh484pf.PredictionRecord.t;
      case _igneosf7.ReliabilityEvent:
        return _igneosf7.ReliabilityEvent.t;
      case _ipud9ny5.ReliabilityPointLedger:
        return _ipud9ny5.ReliabilityPointLedger.t;
      case _ixk2yzgv.RewardAchievement:
        return _ixk2yzgv.RewardAchievement.t;
      case _imbyn4wd.RideDispute:
        return _imbyn4wd.RideDispute.t;
      case _i2a1my6j.RideOutcome:
        return _i2a1my6j.RideOutcome.t;
      case _i07r0hzh.TrustScoreHistory:
        return _i07r0hzh.TrustScoreHistory.t;
      case _i4z6uyih.VoiceInteraction:
        return _i4z6uyih.VoiceInteraction.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

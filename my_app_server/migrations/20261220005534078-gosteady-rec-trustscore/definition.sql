BEGIN;

--
-- Function: gen_random_uuid_v7()
-- Source: https://gist.github.com/kjmph/5bd772b2c2df145aa645b837da7eca74
-- License: MIT (copyright notice included on the generator source code).
--
create or replace function gen_random_uuid_v7()
returns uuid
as $$
begin
  -- use random v4 uuid as starting point (which has the same variant we need)
  -- then overlay timestamp
  -- then set version 7 by flipping the 2 and 1 bit in the version 4 string
  return encode(
    set_bit(
      set_bit(
        overlay(uuid_send(gen_random_uuid())
                placing substring(int8send(floor(extract(epoch from clock_timestamp()) * 1000)::bigint) from 3)
                from 1 for 6
        ),
        52, 1
      ),
      53, 1
    ),
    'hex')::uuid;
end
$$
language plpgsql
volatile;

--
-- Class AppNotification as table app_notification
--
CREATE TABLE "app_notification" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "rideId" bigint,
    "recoveryRequestId" bigint,
    "type" text NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "dedupeKey" text,
    "isRead" boolean NOT NULL DEFAULT false,
    "deliveryStatus" text NOT NULL DEFAULT 'delivered'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "app_notification_user_idx" ON "app_notification" USING btree ("userId", "isRead");
CREATE UNIQUE INDEX "app_notification_dedupe_unique_idx" ON "app_notification" USING btree ("userId", "dedupeKey");

--
-- Class BackupRideRecommendation as table backup_ride_recommendation
--
CREATE TABLE "backup_ride_recommendation" (
    "id" bigserial PRIMARY KEY,
    "recoveryRequestId" bigint NOT NULL,
    "passengerId" bigint NOT NULL,
    "candidateRideId" bigint NOT NULL,
    "driverName" text NOT NULL,
    "driverTrustScore" double precision NOT NULL DEFAULT 85.0,
    "pickupPoint" text NOT NULL,
    "departureTime" timestamp without time zone NOT NULL,
    "estimatedArrivalTime" timestamp without time zone NOT NULL,
    "availableSeatsSnapshot" bigint NOT NULL,
    "routeOverlapPct" double precision NOT NULL,
    "additionalDetourKm" double precision NOT NULL,
    "compatibilityScore" double precision NOT NULL,
    "explanation" text NOT NULL,
    "rank" bigint NOT NULL,
    "isRescueGroupOption" boolean NOT NULL DEFAULT false,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "expiresAt" timestamp without time zone NOT NULL,
    "respondedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "backup_rec_unique_idx" ON "backup_ride_recommendation" USING btree ("recoveryRequestId", "passengerId", "candidateRideId");
CREATE INDEX "backup_rec_passenger_idx" ON "backup_ride_recommendation" USING btree ("passengerId", "status");

--
-- Class CommuteBackupGroup as table commute_backup_group
--
CREATE TABLE "commute_backup_group" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "corridorCode" text NOT NULL,
    "commuterType" text NOT NULL,
    "originLabel" text NOT NULL,
    "destinationLabel" text NOT NULL,
    "departureWindow" text NOT NULL,
    "isPrimary" boolean NOT NULL DEFAULT false,
    "maxMembers" bigint NOT NULL DEFAULT 12,
    "activeSeatsAvailable" bigint NOT NULL DEFAULT 0,
    "createdByUserId" bigint,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "commute_backup_group_corridor_idx" ON "commute_backup_group" USING btree ("corridorCode");

--
-- Class CommuteBackupGroupMember as table commute_backup_group_member
--
CREATE TABLE "commute_backup_group_member" (
    "id" bigserial PRIMARY KEY,
    "groupId" bigint NOT NULL,
    "userId" bigint NOT NULL,
    "memberRole" text NOT NULL DEFAULT 'member'::text,
    "hasBackupVehicle" boolean NOT NULL DEFAULT false,
    "backupSeatCapacity" bigint NOT NULL DEFAULT 0,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "commute_group_member_unique_idx" ON "commute_backup_group_member" USING btree ("groupId", "userId");
CREATE INDEX "commute_group_member_user_idx" ON "commute_backup_group_member" USING btree ("userId");

--
-- Class CommuteRoute as table commute_route
--
CREATE TABLE "commute_route" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "corridorCode" text NOT NULL,
    "originLabel" text NOT NULL,
    "originLat" double precision NOT NULL,
    "originLng" double precision NOT NULL,
    "destinationLabel" text NOT NULL,
    "destinationLat" double precision NOT NULL,
    "destinationLng" double precision NOT NULL,
    "distanceKm" double precision NOT NULL,
    "estimatedMinutes" bigint NOT NULL,
    "waypointsJson" text,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "commute_route_corridor_idx" ON "commute_route" USING btree ("corridorCode");

--
-- Class DisputeAuditEvent as table dispute_audit_event
--
CREATE TABLE "dispute_audit_event" (
    "id" bigserial PRIMARY KEY,
    "disputeId" bigint NOT NULL,
    "actorUserId" bigint NOT NULL,
    "action" text NOT NULL,
    "detail" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "dispute_audit_dispute_idx" ON "dispute_audit_event" USING btree ("disputeId");

--
-- Class ImpactRecord as table impact_record
--
CREATE TABLE "impact_record" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint,
    "userId" bigint,
    "passengersTransported" bigint NOT NULL,
    "sharedDistanceKm" double precision NOT NULL,
    "driverDetourKm" double precision NOT NULL,
    "estimatedVktAvoidedKm" double precision NOT NULL,
    "estimatedNetVktAvoidedKm" double precision NOT NULL,
    "estimatedCo2AvoidedKg" double precision NOT NULL,
    "emissionFactorKgPerKm" double precision NOT NULL DEFAULT 0.171,
    "assumptionNote" text NOT NULL,
    "isEstimate" boolean NOT NULL DEFAULT true,
    "recordedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "impact_record_ride_idx" ON "impact_record" USING btree ("rideId");

--
-- Class NoShowModelMetadata as table no_show_model_metadata
--
CREATE TABLE "no_show_model_metadata" (
    "id" bigserial PRIMARY KEY,
    "modelVersion" text NOT NULL,
    "modelName" text NOT NULL,
    "trainedAt" timestamp without time zone NOT NULL,
    "evaluationMetricsJson" text NOT NULL,
    "active" boolean NOT NULL DEFAULT true,
    "artifactReference" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "no_show_model_metadata__modelVersion__unique_idx" ON "no_show_model_metadata" USING btree ("modelVersion");

--
-- Class NoShowPrediction as table no_show_prediction
--
CREATE TABLE "no_show_prediction" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint NOT NULL,
    "driverId" bigint NOT NULL,
    "prediction" bigint NOT NULL,
    "riskProbability" double precision NOT NULL,
    "riskCategory" text NOT NULL,
    "modelVersion" text NOT NULL,
    "predictionSource" text NOT NULL,
    "predictionTimestamp" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "featureSnapshotJson" text NOT NULL,
    "explanation" text NOT NULL,
    "status" text NOT NULL DEFAULT 'active'::text
);

-- Indexes
CREATE INDEX "no_show_pred_ride_idx" ON "no_show_prediction" USING btree ("rideId", "predictionTimestamp");
CREATE INDEX "no_show_pred_driver_idx" ON "no_show_prediction" USING btree ("driverId", "predictionTimestamp");

--
-- Class PredictionRecord as table prediction_record
--
CREATE TABLE "prediction_record" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "rideId" bigint,
    "predictorName" text NOT NULL,
    "riskLevel" text NOT NULL,
    "riskScore" double precision NOT NULL,
    "evidenceLevel" text NOT NULL,
    "indicatorsJson" text NOT NULL,
    "explanation" text NOT NULL,
    "recommendedAction" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "prediction_record_user_idx" ON "prediction_record" USING btree ("userId");

--
-- Class RecoveryRequest as table recovery_request
--
CREATE TABLE "recovery_request" (
    "id" bigserial PRIMARY KEY,
    "disruptionId" bigint NOT NULL,
    "originalRideId" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "affectedPassengers" bigint NOT NULL,
    "recoveredPassengers" bigint NOT NULL DEFAULT 0,
    "rescueFallbackUsed" boolean NOT NULL DEFAULT false,
    "fallbackGroupId" bigint,
    "startedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completedAt" timestamp without time zone,
    "avgRecoverySeconds" double precision,
    "summaryMessage" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "recovery_request_original_ride_unique_idx" ON "recovery_request" USING btree ("originalRideId");
CREATE INDEX "recovery_request_status_idx" ON "recovery_request" USING btree ("status");

--
-- Class ReliabilityEvent as table reliability_event
--
CREATE TABLE "reliability_event" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "rideId" bigint,
    "eventType" text NOT NULL,
    "impactWeight" double precision NOT NULL,
    "verified" boolean NOT NULL DEFAULT true,
    "excludedAsEmergency" boolean NOT NULL DEFAULT false,
    "note" text NOT NULL,
    "occurredAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "reliability_event_user_idx" ON "reliability_event" USING btree ("userId");

--
-- Class ReliabilityPointLedger as table reliability_point_ledger
--
CREATE TABLE "reliability_point_ledger" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "rideId" bigint,
    "eventType" text NOT NULL,
    "pointsDelta" bigint NOT NULL,
    "balanceAfter" bigint NOT NULL,
    "policyVersion" text NOT NULL DEFAULT 'v1'::text,
    "noticeMinutes" bigint,
    "penaltyRate" double precision,
    "calculationBreakdown" text NOT NULL,
    "idempotencyKey" text NOT NULL,
    "isReversed" boolean NOT NULL DEFAULT false,
    "reversedLedgerId" bigint,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "reliability_point_ledger__idempotencyKey__unique_idx" ON "reliability_point_ledger" USING btree ("idempotencyKey");
CREATE INDEX "ledger_user_idx" ON "reliability_point_ledger" USING btree ("userId", "createdAt");

--
-- Class RewardAchievement as table reward_achievement
--
CREATE TABLE "reward_achievement" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "badgeCode" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "points" bigint NOT NULL,
    "unlockedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "reward_achievement_user_badge_idx" ON "reward_achievement" USING btree ("userId", "badgeCode");

--
-- Class Ride as table ride
--
CREATE TABLE "ride" (
    "id" bigserial PRIMARY KEY,
    "driverId" bigint NOT NULL,
    "vehicleId" bigint,
    "routeId" bigint,
    "title" text NOT NULL,
    "corridorCode" text NOT NULL,
    "originLabel" text NOT NULL,
    "originLat" double precision NOT NULL,
    "originLng" double precision NOT NULL,
    "destinationLabel" text NOT NULL,
    "destinationLat" double precision NOT NULL,
    "destinationLng" double precision NOT NULL,
    "distanceKm" double precision NOT NULL,
    "departureTime" timestamp without time zone NOT NULL,
    "estimatedArrivalTime" timestamp without time zone NOT NULL,
    "isRecurring" boolean NOT NULL DEFAULT false,
    "recurrenceDays" text,
    "totalSeats" bigint NOT NULL,
    "availableSeats" bigint NOT NULL,
    "maxDetourKm" double precision NOT NULL DEFAULT 3.0,
    "currentDelayMinutes" bigint NOT NULL DEFAULT 0,
    "lastLat" double precision,
    "lastLng" double precision,
    "lastLocationAt" timestamp without time zone,
    "status" text NOT NULL DEFAULT 'scheduled'::text,
    "cancellationReason" text,
    "isEmergency" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "ride_corridor_status_idx" ON "ride" USING btree ("corridorCode", "status");
CREATE INDEX "ride_departure_idx" ON "ride" USING btree ("departureTime");
CREATE INDEX "ride_driver_idx" ON "ride" USING btree ("driverId");

--
-- Class RideCheckIn as table ride_check_in
--
CREATE TABLE "ride_check_in" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint NOT NULL,
    "userId" bigint NOT NULL,
    "checkInType" text NOT NULL,
    "note" text,
    "lat" double precision,
    "lng" double precision,
    "isVerified" boolean NOT NULL DEFAULT true,
    "recordedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "ride_check_in_ride_idx" ON "ride_check_in" USING btree ("rideId");
CREATE INDEX "ride_check_in_user_idx" ON "ride_check_in" USING btree ("userId");

--
-- Class RideDispute as table ride_dispute
--
CREATE TABLE "ride_dispute" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint NOT NULL,
    "filedByUserId" bigint NOT NULL,
    "againstUserId" bigint,
    "category" text NOT NULL,
    "description" text NOT NULL,
    "evidenceSummary" text,
    "status" text NOT NULL DEFAULT 'open'::text,
    "adminReviewerId" bigint,
    "resolutionNote" text,
    "appealNote" text,
    "trustScoreAdjusted" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "resolvedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "ride_dispute_status_idx" ON "ride_dispute" USING btree ("status");
CREATE INDEX "ride_dispute_filer_idx" ON "ride_dispute" USING btree ("filedByUserId");

--
-- Class RideDisruption as table ride_disruption
--
CREATE TABLE "ride_disruption" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint NOT NULL,
    "reportedByUserId" bigint NOT NULL,
    "disruptionType" text NOT NULL,
    "reason" text NOT NULL,
    "isEmergency" boolean NOT NULL DEFAULT false,
    "affectedPassengerCount" bigint NOT NULL DEFAULT 0,
    "leadTimeMinutes" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ride_disruption_unique_idx" ON "ride_disruption" USING btree ("rideId", "disruptionType");

--
-- Class RideEvent as table ride_event
--
CREATE TABLE "ride_event" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint NOT NULL,
    "actorUserId" bigint,
    "eventType" text NOT NULL,
    "summary" text NOT NULL,
    "metadataJson" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "ride_event_ride_idx" ON "ride_event" USING btree ("rideId");

--
-- Class RideOutcome as table ride_outcome
--
CREATE TABLE "ride_outcome" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint NOT NULL,
    "driverId" bigint NOT NULL,
    "actualOutcome" text NOT NULL,
    "actualCheckIn" timestamp without time zone,
    "actualCompletion" timestamp without time zone,
    "cancellationStatus" text,
    "verifiedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ride_outcome__rideId__unique_idx" ON "ride_outcome" USING btree ("rideId");
CREATE INDEX "ride_outcome_driver_idx" ON "ride_outcome" USING btree ("driverId", "verifiedAt");

--
-- Class RideParticipant as table ride_participant
--
CREATE TABLE "ride_participant" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint NOT NULL,
    "passengerId" bigint NOT NULL,
    "pickupLabel" text NOT NULL,
    "pickupLat" double precision NOT NULL,
    "pickupLng" double precision NOT NULL,
    "dropLabel" text NOT NULL,
    "dropLat" double precision NOT NULL,
    "dropLng" double precision NOT NULL,
    "status" text NOT NULL DEFAULT 'requested'::text,
    "isBackupReplacement" boolean NOT NULL DEFAULT false,
    "replacedFromRideId" bigint,
    "detourKm" double precision NOT NULL DEFAULT 0.0,
    "requestedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "confirmedAt" timestamp without time zone,
    "checkedInAt" timestamp without time zone,
    "completedAt" timestamp without time zone,
    "cancelledAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "ride_participant_unique_idx" ON "ride_participant" USING btree ("rideId", "passengerId");
CREATE INDEX "ride_participant_passenger_idx" ON "ride_participant" USING btree ("passengerId");

--
-- Class SystemConfig as table system_config
--
CREATE TABLE "system_config" (
    "id" bigserial PRIMARY KEY,
    "cancellationGraceMinutes" bigint NOT NULL DEFAULT 60,
    "maxDetourKm" double precision NOT NULL DEFAULT 5.0,
    "recoveryWindowMinutes" bigint NOT NULL DEFAULT 30,
    "routingProviderMode" text NOT NULL DEFAULT 'geoapify-osm'::text,
    "autoRescueFallback" boolean NOT NULL DEFAULT true,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- Class TrustScoreHistory as table trust_score_history
--
CREATE TABLE "trust_score_history" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "rideId" bigint,
    "disputeId" bigint,
    "previousScore" double precision NOT NULL,
    "newScore" double precision NOT NULL,
    "delta" double precision NOT NULL,
    "eventType" text NOT NULL,
    "reason" text NOT NULL,
    "isVerifiedSource" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "trust_history_user_idx" ON "trust_score_history" USING btree ("userId");

--
-- Class UserProfile as table user_profile
--
CREATE TABLE "user_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "email" text NOT NULL,
    "username" text,
    "passwordHash" text,
    "fullName" text NOT NULL,
    "phone" text,
    "role" text NOT NULL DEFAULT 'passenger'::text,
    "commuterType" text NOT NULL DEFAULT 'college'::text,
    "organization" text,
    "homeLabel" text,
    "homeLat" double precision,
    "homeLng" double precision,
    "destinationLabel" text,
    "destinationLat" double precision,
    "destinationLng" double precision,
    "preferredDepartureTime" text,
    "maxDetourKm" double precision NOT NULL DEFAULT 3.0,
    "emergencyContactName" text,
    "emergencyContactPhone" text,
    "notificationsEnabled" boolean NOT NULL DEFAULT true,
    "trustScore" double precision NOT NULL DEFAULT 80.0,
    "completedRidesCount" bigint NOT NULL DEFAULT 0,
    "isVerified" boolean NOT NULL DEFAULT true,
    "reliabilityPoints" bigint NOT NULL DEFAULT 120,
    "rewardPoints" bigint NOT NULL DEFAULT 100,
    "currentOnTimeStreak" bigint NOT NULL DEFAULT 0,
    "bestOnTimeStreak" bigint NOT NULL DEFAULT 0,
    "tierBadge" text NOT NULL DEFAULT 'Reliable'::text,
    "returnTime" text,
    "operatingDays" text NOT NULL DEFAULT 'MON,TUE,WED,THU,FRI'::text,
    "locationSharingConsent" boolean NOT NULL DEFAULT true,
    "isDriverOnline" boolean NOT NULL DEFAULT true,
    "accountStatus" text NOT NULL DEFAULT 'active'::text,
    "suspensionReason" text,
    "isDemoAccount" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_profile__authUserId__unique_idx" ON "user_profile" USING btree ("authUserId");
CREATE UNIQUE INDEX "user_profile__email__unique_idx" ON "user_profile" USING btree ("email");
CREATE UNIQUE INDEX "user_profile__username__unique_idx" ON "user_profile" USING btree ("username");
CREATE INDEX "user_profile_role_idx" ON "user_profile" USING btree ("role");

--
-- Class Vehicle as table vehicle
--
CREATE TABLE "vehicle" (
    "id" bigserial PRIMARY KEY,
    "ownerId" bigint NOT NULL,
    "make" text NOT NULL,
    "model" text NOT NULL,
    "color" text NOT NULL,
    "plateNumber" text NOT NULL,
    "seatCapacity" bigint NOT NULL,
    "fuelType" text NOT NULL DEFAULT 'petrol'::text,
    "co2GramsPerKm" double precision NOT NULL DEFAULT 145.0,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "vehicle__plateNumber__unique_idx" ON "vehicle" USING btree ("plateNumber");
CREATE INDEX "vehicle_owner_idx" ON "vehicle" USING btree ("ownerId");

--
-- Class VoiceInteraction as table voice_interaction
--
CREATE TABLE "voice_interaction" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "providerName" text NOT NULL,
    "isMockProvider" boolean NOT NULL DEFAULT true,
    "transcript" text NOT NULL,
    "detectedIntent" text NOT NULL,
    "responseText" text NOT NULL,
    "requiresConfirmation" boolean NOT NULL DEFAULT false,
    "wasConfirmed" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "voice_interaction_user_idx" ON "voice_interaction" USING btree ("userId");

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json,
    "serializedRetryPolicy" text,
    "failedAttempts" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Class AnonymousAccount as table serverpod_auth_idp_anonymous_account
--
CREATE TABLE "serverpod_auth_idp_anonymous_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class AppleAccount as table serverpod_auth_idp_apple_account
--
CREATE TABLE "serverpod_auth_idp_apple_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userIdentifier" text NOT NULL,
    "refreshToken" text NOT NULL,
    "refreshTokenRequestedWithBundleIdentifier" boolean NOT NULL,
    "lastRefreshedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text,
    "isEmailVerified" boolean,
    "isPrivateEmail" boolean,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_apple_account_identifier" ON "serverpod_auth_idp_apple_account" USING btree ("userIdentifier");

--
-- Class EmailAccount as table serverpod_auth_idp_email_account
--
CREATE TABLE "serverpod_auth_idp_email_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_email" ON "serverpod_auth_idp_email_account" USING btree ("email");

--
-- Class EmailAccountOtpLoginRequest as table serverpod_auth_idp_email_account_otp_login_request
--
CREATE TABLE "serverpod_auth_idp_email_account_otp_login_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "completeChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_otp_login_request_email" ON "serverpod_auth_idp_email_account_otp_login_request" USING btree ("email");

--
-- Class EmailAccountPasswordResetRequest as table serverpod_auth_idp_email_account_password_reset_request
--
CREATE TABLE "serverpod_auth_idp_email_account_password_reset_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "emailAccountId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "challengeId" uuid NOT NULL,
    "setPasswordChallengeId" uuid
);

--
-- Class EmailAccountRequest as table serverpod_auth_idp_email_account_request
--
CREATE TABLE "serverpod_auth_idp_email_account_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "createAccountChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_request_email" ON "serverpod_auth_idp_email_account_request" USING btree ("email");

--
-- Class FacebookAccount as table serverpod_auth_idp_facebook_account
--
CREATE TABLE "serverpod_auth_idp_facebook_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "fullName" text,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_facebook_account_user_identifier" ON "serverpod_auth_idp_facebook_account" USING btree ("userIdentifier");

--
-- Class FirebaseAccount as table serverpod_auth_idp_firebase_account
--
CREATE TABLE "serverpod_auth_idp_firebase_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text,
    "phone" text,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_firebase_account_user_identifier" ON "serverpod_auth_idp_firebase_account" USING btree ("userIdentifier");

--
-- Class GitHubAccount as table serverpod_auth_idp_github_account
--
CREATE TABLE "serverpod_auth_idp_github_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_github_account_user_identifier" ON "serverpod_auth_idp_github_account" USING btree ("userIdentifier");

--
-- Class GoogleAccount as table serverpod_auth_idp_google_account
--
CREATE TABLE "serverpod_auth_idp_google_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_google_account_user_identifier" ON "serverpod_auth_idp_google_account" USING btree ("userIdentifier");

--
-- Class MicrosoftAccount as table serverpod_auth_idp_microsoft_account
--
CREATE TABLE "serverpod_auth_idp_microsoft_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_microsoft_account_user_identifier" ON "serverpod_auth_idp_microsoft_account" USING btree ("userIdentifier");

--
-- Class PasskeyAccount as table serverpod_auth_idp_passkey_account
--
CREATE TABLE "serverpod_auth_idp_passkey_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "keyId" bytea NOT NULL,
    "keyIdBase64" text NOT NULL,
    "clientDataJSON" bytea NOT NULL,
    "attestationObject" bytea NOT NULL,
    "originalChallenge" bytea NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_passkey_account_key_id_base64" ON "serverpod_auth_idp_passkey_account" USING btree ("keyIdBase64");

--
-- Class PasskeyChallenge as table serverpod_auth_idp_passkey_challenge
--
CREATE TABLE "serverpod_auth_idp_passkey_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "challenge" bytea NOT NULL
);

--
-- Class RateLimitedRequestAttempt as table serverpod_auth_idp_rate_limited_request_attempt
--
CREATE TABLE "serverpod_auth_idp_rate_limited_request_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "domain" text NOT NULL,
    "source" text NOT NULL,
    "key" text NOT NULL,
    "ipAddress" text,
    "attemptedAt" timestamp without time zone NOT NULL,
    "extraData" json
);

-- Indexes
CREATE INDEX "serverpod_auth_idp_rate_limited_request_attempt_composite" ON "serverpod_auth_idp_rate_limited_request_attempt" USING btree ("domain", "source", "key", "attemptedAt");

--
-- Class SecretChallenge as table serverpod_auth_idp_secret_challenge
--
CREATE TABLE "serverpod_auth_idp_secret_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "challengeCodeHash" text NOT NULL
);

--
-- Class RefreshToken as table serverpod_auth_core_jwt_refresh_token
--
CREATE TABLE "serverpod_auth_core_jwt_refresh_token" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "extraClaims" text,
    "method" text NOT NULL,
    "fixedSecret" bytea NOT NULL,
    "rotatingSecretHash" text NOT NULL,
    "lastUpdatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "serverpod_auth_core_jwt_refresh_token_last_updated_at" ON "serverpod_auth_core_jwt_refresh_token" USING btree ("lastUpdatedAt");

--
-- Class UserProfile as table serverpod_auth_core_profile
--
CREATE TABLE "serverpod_auth_core_profile" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userName" text,
    "fullName" text,
    "email" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "imageId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_profile_user_profile_email_auth_user_id" ON "serverpod_auth_core_profile" USING btree ("authUserId");

--
-- Class UserProfileImage as table serverpod_auth_core_profile_image
--
CREATE TABLE "serverpod_auth_core_profile_image" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userProfileId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "url" text NOT NULL
);

--
-- Class ServerSideSession as table serverpod_auth_core_session
--
CREATE TABLE "serverpod_auth_core_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastUsedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone,
    "expireAfterUnusedFor" bigint,
    "sessionKeyHash" bytea NOT NULL,
    "sessionKeySalt" bytea NOT NULL,
    "method" text NOT NULL
);

--
-- Class AuthUser as table serverpod_auth_core_user
--
CREATE TABLE "serverpod_auth_core_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "scopeNames" json NOT NULL,
    "blocked" boolean NOT NULL
);

--
-- Foreign relations for "app_notification" table
--
ALTER TABLE ONLY "app_notification"
    ADD CONSTRAINT "app_notification_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "backup_ride_recommendation" table
--
ALTER TABLE ONLY "backup_ride_recommendation"
    ADD CONSTRAINT "backup_ride_recommendation_fk_0"
    FOREIGN KEY("recoveryRequestId")
    REFERENCES "recovery_request"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "backup_ride_recommendation"
    ADD CONSTRAINT "backup_ride_recommendation_fk_1"
    FOREIGN KEY("passengerId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "backup_ride_recommendation"
    ADD CONSTRAINT "backup_ride_recommendation_fk_2"
    FOREIGN KEY("candidateRideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "commute_backup_group_member" table
--
ALTER TABLE ONLY "commute_backup_group_member"
    ADD CONSTRAINT "commute_backup_group_member_fk_0"
    FOREIGN KEY("groupId")
    REFERENCES "commute_backup_group"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "commute_backup_group_member"
    ADD CONSTRAINT "commute_backup_group_member_fk_1"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "dispute_audit_event" table
--
ALTER TABLE ONLY "dispute_audit_event"
    ADD CONSTRAINT "dispute_audit_event_fk_0"
    FOREIGN KEY("disputeId")
    REFERENCES "ride_dispute"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "impact_record" table
--
ALTER TABLE ONLY "impact_record"
    ADD CONSTRAINT "impact_record_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "prediction_record" table
--
ALTER TABLE ONLY "prediction_record"
    ADD CONSTRAINT "prediction_record_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "recovery_request" table
--
ALTER TABLE ONLY "recovery_request"
    ADD CONSTRAINT "recovery_request_fk_0"
    FOREIGN KEY("disruptionId")
    REFERENCES "ride_disruption"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recovery_request"
    ADD CONSTRAINT "recovery_request_fk_1"
    FOREIGN KEY("originalRideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "reliability_event" table
--
ALTER TABLE ONLY "reliability_event"
    ADD CONSTRAINT "reliability_event_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "reliability_point_ledger" table
--
ALTER TABLE ONLY "reliability_point_ledger"
    ADD CONSTRAINT "reliability_point_ledger_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "reward_achievement" table
--
ALTER TABLE ONLY "reward_achievement"
    ADD CONSTRAINT "reward_achievement_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "ride" table
--
ALTER TABLE ONLY "ride"
    ADD CONSTRAINT "ride_fk_0"
    FOREIGN KEY("driverId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride"
    ADD CONSTRAINT "ride_fk_1"
    FOREIGN KEY("vehicleId")
    REFERENCES "vehicle"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride"
    ADD CONSTRAINT "ride_fk_2"
    FOREIGN KEY("routeId")
    REFERENCES "commute_route"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "ride_check_in" table
--
ALTER TABLE ONLY "ride_check_in"
    ADD CONSTRAINT "ride_check_in_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_check_in"
    ADD CONSTRAINT "ride_check_in_fk_1"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "ride_dispute" table
--
ALTER TABLE ONLY "ride_dispute"
    ADD CONSTRAINT "ride_dispute_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_dispute"
    ADD CONSTRAINT "ride_dispute_fk_1"
    FOREIGN KEY("filedByUserId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "ride_disruption" table
--
ALTER TABLE ONLY "ride_disruption"
    ADD CONSTRAINT "ride_disruption_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_disruption"
    ADD CONSTRAINT "ride_disruption_fk_1"
    FOREIGN KEY("reportedByUserId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "ride_event" table
--
ALTER TABLE ONLY "ride_event"
    ADD CONSTRAINT "ride_event_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "ride_participant" table
--
ALTER TABLE ONLY "ride_participant"
    ADD CONSTRAINT "ride_participant_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_participant"
    ADD CONSTRAINT "ride_participant_fk_1"
    FOREIGN KEY("passengerId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "trust_score_history" table
--
ALTER TABLE ONLY "trust_score_history"
    ADD CONSTRAINT "trust_score_history_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "vehicle" table
--
ALTER TABLE ONLY "vehicle"
    ADD CONSTRAINT "vehicle_fk_0"
    FOREIGN KEY("ownerId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "voice_interaction" table
--
ALTER TABLE ONLY "voice_interaction"
    ADD CONSTRAINT "voice_interaction_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_anonymous_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_anonymous_account"
    ADD CONSTRAINT "serverpod_auth_idp_anonymous_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_apple_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_apple_account"
    ADD CONSTRAINT "serverpod_auth_idp_apple_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_otp_login_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_1"
    FOREIGN KEY("completeChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_password_reset_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_0"
    FOREIGN KEY("emailAccountId")
    REFERENCES "serverpod_auth_idp_email_account"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_2"
    FOREIGN KEY("setPasswordChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_1"
    FOREIGN KEY("createAccountChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_facebook_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_facebook_account"
    ADD CONSTRAINT "serverpod_auth_idp_facebook_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_firebase_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_firebase_account"
    ADD CONSTRAINT "serverpod_auth_idp_firebase_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_github_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_github_account"
    ADD CONSTRAINT "serverpod_auth_idp_github_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_google_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_google_account"
    ADD CONSTRAINT "serverpod_auth_idp_google_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_microsoft_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_microsoft_account"
    ADD CONSTRAINT "serverpod_auth_idp_microsoft_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_passkey_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_passkey_account"
    ADD CONSTRAINT "serverpod_auth_idp_passkey_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_jwt_refresh_token" table
--
ALTER TABLE ONLY "serverpod_auth_core_jwt_refresh_token"
    ADD CONSTRAINT "serverpod_auth_core_jwt_refresh_token_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_profile" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_1"
    FOREIGN KEY("imageId")
    REFERENCES "serverpod_auth_core_profile_image"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
    DEFERRABLE INITIALLY DEFERRED;

--
-- Foreign relations for "serverpod_auth_core_profile_image" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile_image"
    ADD CONSTRAINT "serverpod_auth_core_profile_image_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "serverpod_auth_core_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_session" table
--
ALTER TABLE ONLY "serverpod_auth_core_session"
    ADD CONSTRAINT "serverpod_auth_core_session_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR my_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('my_app', '20261220005534078-gosteady-rec-trustscore', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261220005534078-gosteady-rec-trustscore', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;

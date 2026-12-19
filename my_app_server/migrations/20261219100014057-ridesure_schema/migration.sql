BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "backup_ride_recommendation" (
    "id" bigserial PRIMARY KEY,
    "recoveryRequestId" bigint NOT NULL,
    "passengerId" bigint NOT NULL,
    "candidateRideId" bigint NOT NULL,
    "driverName" text NOT NULL,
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "email" text NOT NULL,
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
    "isDemoAccount" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_profile__authUserId__unique_idx" ON "user_profile" USING btree ("authUserId");
CREATE UNIQUE INDEX "user_profile__email__unique_idx" ON "user_profile" USING btree ("email");
CREATE INDEX "user_profile_role_idx" ON "user_profile" USING btree ("role");

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "app_notification"
    ADD CONSTRAINT "app_notification_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "dispute_audit_event"
    ADD CONSTRAINT "dispute_audit_event_fk_0"
    FOREIGN KEY("disputeId")
    REFERENCES "ride_dispute"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "impact_record"
    ADD CONSTRAINT "impact_record_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "prediction_record"
    ADD CONSTRAINT "prediction_record_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "reliability_event"
    ADD CONSTRAINT "reliability_event_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ride_event"
    ADD CONSTRAINT "ride_event_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "trust_score_history"
    ADD CONSTRAINT "trust_score_history_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "vehicle"
    ADD CONSTRAINT "vehicle_fk_0"
    FOREIGN KEY("ownerId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "voice_interaction"
    ADD CONSTRAINT "voice_interaction_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR my_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('my_app', '20261219100014057-ridesure_schema', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219100014057-ridesure_schema', "timestamp" = now();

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

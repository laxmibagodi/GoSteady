BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- MIGRATION VERSION FOR my_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('my_app', '20261219232222093-gosteady-ml-predictions', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219232222093-gosteady-ml-predictions', "timestamp" = now();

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

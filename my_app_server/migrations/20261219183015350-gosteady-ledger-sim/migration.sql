BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION ALTER TABLE
--
ALTER TABLE "user_profile" ADD COLUMN "currentOnTimeStreak" bigint NOT NULL DEFAULT 0;
ALTER TABLE "user_profile" ADD COLUMN "bestOnTimeStreak" bigint NOT NULL DEFAULT 0;
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "reliability_point_ledger"
    ADD CONSTRAINT "reliability_point_ledger_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR my_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('my_app', '20261219183015350-gosteady-ledger-sim', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219183015350-gosteady-ledger-sim', "timestamp" = now();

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

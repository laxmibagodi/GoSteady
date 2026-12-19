BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION ALTER TABLE
--
ALTER TABLE "user_profile" ADD COLUMN "isVerified" boolean NOT NULL DEFAULT true;
ALTER TABLE "user_profile" ADD COLUMN "reliabilityPoints" bigint NOT NULL DEFAULT 120;
ALTER TABLE "user_profile" ADD COLUMN "rewardPoints" bigint NOT NULL DEFAULT 100;
ALTER TABLE "user_profile" ADD COLUMN "tierBadge" text NOT NULL DEFAULT 'Reliable'::text;
ALTER TABLE "user_profile" ADD COLUMN "returnTime" text;
ALTER TABLE "user_profile" ADD COLUMN "operatingDays" text NOT NULL DEFAULT 'MON,TUE,WED,THU,FRI'::text;
ALTER TABLE "user_profile" ADD COLUMN "locationSharingConsent" boolean NOT NULL DEFAULT true;
ALTER TABLE "user_profile" ADD COLUMN "accountStatus" text NOT NULL DEFAULT 'active'::text;
ALTER TABLE "user_profile" ADD COLUMN "suspensionReason" text;
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "reward_achievement"
    ADD CONSTRAINT "reward_achievement_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR my_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('my_app', '20261219165401865-gosteady-roles-rewards', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219165401865-gosteady-roles-rewards', "timestamp" = now();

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

BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "user_profile" ADD COLUMN "username" text;
ALTER TABLE "user_profile" ADD COLUMN "passwordHash" text;
CREATE UNIQUE INDEX "user_profile__username__unique_idx" ON "user_profile" USING btree ("username");

--
-- MIGRATION VERSION FOR my_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('my_app', '20261219223954541-gosteady-email-password-auth', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219223954541-gosteady-email-password-auth', "timestamp" = now();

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

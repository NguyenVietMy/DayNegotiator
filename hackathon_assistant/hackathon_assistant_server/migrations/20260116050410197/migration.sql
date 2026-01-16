BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "action_log" (
    "id" bigserial PRIMARY KEY,
    "userId" text NOT NULL,
    "suggestionId" bigint,
    "actionType" text NOT NULL,
    "payload" text,
    "createdAt" timestamp without time zone
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "routine" (
    "id" bigserial PRIMARY KEY,
    "userId" text NOT NULL,
    "type" text NOT NULL,
    "defaultWindowStart" text,
    "defaultWindowEnd" text,
    "params" text,
    "enabled" boolean,
    "createdAt" timestamp without time zone,
    "updatedAt" timestamp without time zone
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "suggestion_card" (
    "id" bigserial PRIMARY KEY,
    "userId" text NOT NULL,
    "createdAt" timestamp without time zone,
    "type" text NOT NULL,
    "title" text,
    "context" text,
    "status" text NOT NULL,
    "dedupeKey" text,
    "expiresAt" timestamp without time zone
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "time_block" (
    "id" bigserial PRIMARY KEY,
    "userId" text NOT NULL,
    "startAt" timestamp without time zone NOT NULL,
    "endAt" timestamp without time zone NOT NULL,
    "title" text NOT NULL,
    "source" text NOT NULL,
    "metadata" text,
    "reminderScheduled" boolean,
    "createdAt" timestamp without time zone,
    "updatedAt" timestamp without time zone
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profile" (
    "id" bigserial PRIMARY KEY,
    "userId" text NOT NULL,
    "timezone" text NOT NULL,
    "wakeTime" text,
    "sleepTime" text,
    "weekendModeEnabled" boolean,
    "nightQuietEnabled" boolean,
    "weekendDelayStartTime" text,
    "quietHoursStart" text,
    "quietHoursEnd" text,
    "locationLat" double precision,
    "locationLng" double precision,
    "locationCity" text,
    "demoModeEnabled" boolean,
    "createdAt" timestamp without time zone,
    "updatedAt" timestamp without time zone
);

--
-- INDEXES
--
-- Index on userId for user_profile
CREATE INDEX "user_profile_userId_idx" ON "user_profile" USING btree ("userId");

-- Index on userId for routine
CREATE INDEX "routine_userId_idx" ON "routine" USING btree ("userId");

-- Indexes on userId and startAt for time_block
CREATE INDEX "time_block_userId_idx" ON "time_block" USING btree ("userId");
CREATE INDEX "time_block_startAt_idx" ON "time_block" USING btree ("startAt");

-- Indexes on userId, dedupeKey, status, expiresAt, and composite (status, expiresAt) for suggestion_card
CREATE INDEX "suggestion_card_userId_idx" ON "suggestion_card" USING btree ("userId");
CREATE INDEX "suggestion_card_dedupeKey_idx" ON "suggestion_card" USING btree ("dedupeKey");
CREATE INDEX "suggestion_card_status_idx" ON "suggestion_card" USING btree ("status");
CREATE INDEX "suggestion_card_expiresAt_idx" ON "suggestion_card" USING btree ("expiresAt");
CREATE INDEX "suggestion_card_status_expiresAt_idx" ON "suggestion_card" USING btree ("status", "expiresAt");

-- Indexes on userId and suggestionId for action_log
CREATE INDEX "action_log_userId_idx" ON "action_log" USING btree ("userId");
CREATE INDEX "action_log_suggestionId_idx" ON "action_log" USING btree ("suggestionId");

--
-- MIGRATION VERSION FOR hackathon_assistant
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hackathon_assistant', '20260116050410197', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260116050410197', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20251208110333922-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110333922-v3-0-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260109031533194', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260109031533194', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20251208110412389-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110412389-v3-0-0', "timestamp" = now();


COMMIT;

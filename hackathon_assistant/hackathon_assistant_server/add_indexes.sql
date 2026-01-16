-- Script to add missing indexes to the database
-- Run this manually if indexes weren't created during migration

BEGIN;

-- Index on userId for user_profile
CREATE INDEX IF NOT EXISTS "user_profile_userId_idx" ON "user_profile" USING btree ("userId");

-- Index on userId for routine
CREATE INDEX IF NOT EXISTS "routine_userId_idx" ON "routine" USING btree ("userId");

-- Indexes on userId and startAt for time_block
CREATE INDEX IF NOT EXISTS "time_block_userId_idx" ON "time_block" USING btree ("userId");
CREATE INDEX IF NOT EXISTS "time_block_startAt_idx" ON "time_block" USING btree ("startAt");

-- Indexes on userId, dedupeKey, status, expiresAt, and composite (status, expiresAt) for suggestion_card
CREATE INDEX IF NOT EXISTS "suggestion_card_userId_idx" ON "suggestion_card" USING btree ("userId");
CREATE INDEX IF NOT EXISTS "suggestion_card_dedupeKey_idx" ON "suggestion_card" USING btree ("dedupeKey");
CREATE INDEX IF NOT EXISTS "suggestion_card_status_idx" ON "suggestion_card" USING btree ("status");
CREATE INDEX IF NOT EXISTS "suggestion_card_expiresAt_idx" ON "suggestion_card" USING btree ("expiresAt");
CREATE INDEX IF NOT EXISTS "suggestion_card_status_expiresAt_idx" ON "suggestion_card" USING btree ("status", "expiresAt");

-- Indexes on userId and suggestionId for action_log
CREATE INDEX IF NOT EXISTS "action_log_userId_idx" ON "action_log" USING btree ("userId");
CREATE INDEX IF NOT EXISTS "action_log_suggestionId_idx" ON "action_log" USING btree ("suggestionId");

COMMIT;


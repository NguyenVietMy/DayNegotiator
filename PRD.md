PRD (Technical) — “DayNegotiator”

A Flutter Butler that negotiates your day (detect → propose → negotiate → execute)

0. Summary

DayNegotiator is a Flutter app with a Serverpod backend that:

Monitors context (weather, routines, time windows, modes like weekend/night)

Detects conflicts/opportunities

Generates “Negotiation Cards” in a Today Feed with 1-tap action chips (Earlier / Indoor / Skip)

Executes the chosen plan by creating/updating time blocks and scheduling reminders/notifications

Persists everything (profile, routines, time blocks, suggestions, action logs) in Serverpod and optionally supports a demo/weather override mode.

1. Problem Statement

Most reminder apps are context-blind and require manual rescheduling:

A walk reminder triggers even during heavy rain.

Productivity alerts fire at night or during weekends.

Users must manually update time blocks/reminders—no “assistant loop.”

DayNegotiator solves this with a deterministic automation loop plus optional LLM text polishing.

2. Goals (Hackathon-Optimized)
   Product goals

Deliver a 3-minute demo with a visible “wow moment”:

“Heavy rain 4–6pm” overlaps “Walk 3km after class (default 5pm)” → assistant proposes alternatives → user taps → plan updates immediately (time block + reminder).

Ensure the app feels like a butler (proactive, actionable, minimal friction), not a generic chatbot.

Technical goals

Showcase Flutter + Serverpod integration clearly:

Serverpod persistence for user profile, routines, suggestion cards, action logs.

Scheduled backend job evaluates rules and generates cards.

Client consumes feed, performs action calls, receives updated plan, schedules local notifications.

3. Non-Goals (Explicit)

To avoid scope explosion:

Not a full task manager (Notion/ClickUp).

No high-accuracy step counting/calorie estimation required.

No strict performance/uptime SLOs (hackathon).

Scalability only “light-touch” (avoid painting into a corner, but don’t overbuild).

4. Personas

Student Scheduler: packed classes, wants routines without mental overhead.

Goal Chaser: cares about streaks (steps/focus), hates spam.

Weekend Human: wants chill-mode on weekends.

5. Core Concept — Negotiation Cards (Today Feed)

A SuggestionCard is the atomic unit of the assistant experience.

5.1 Card anatomy (must preserve)

Context: e.g. “Heavy rain 4–6pm” + “You usually walk 3km after class”

Proposals (action chips): Earlier / Indoor / Skip

Conditional follow-up: If Earlier → ask pace (slow/normal/fast or slider)

Outcome: “Plan updated + reminder scheduled”

5.2 Why cards over chat

Cards make the assistant’s value visible and interactive.

The “negotiation loop” is explicit: assistant offers bounded choices, user picks, assistant executes.

6. MVP Scope (Ship in Hackathon Time)
   A) Weather-aware walk negotiation (Hero Demo)
   Inputs

Routine: Walk 3km after class (default time window, e.g. 4:30–6:00pm)

Weather forecast: time series or hourly windows with precipitation intensity

User location

Output

Negotiation card if heavy rain overlaps routine window:

Actions: Earlier / Indoor / Skip

Earlier triggers pace question → compute duration → create time block

Required behaviors

Must create a TimeBlock and schedule a local notification when user accepts an option.

Must show updated plan immediately after action.

B) Smart notification modes (Night/Weekend)
Night quiet mode

If current time is within quiet hours (e.g., 10pm–7am):

suppress non-urgent nudges/reminders

keep urgent ones if you implement urgency (optional, but can be a simple rule: all routine reminders are non-urgent)

Weekend mode

If weekend:

delay “productivity” nudges until a configured time (e.g., after 10am)

still allow health reminders if you want, but MVP can simply delay “productivity-classified” reminders

C) Simple time-block engine

CRUD time blocks in an internal timeline view.

Time blocks are the “executed plan.”

D) Serverpod persistence (required)

Persist:

user profile (timezone, sleep/wake, modes, location)

routines (walk distance/time window)

generated suggestion cards

action logs

time blocks

7. Stretch Features (Optional)

Only attempt after MVP is stable:

Google Calendar integration (recommended: read-only to avoid OAuth complexity)

Steps + calorie estimate (rough)

GitHub commit streak goal tracker (GitHub API)

Progress board (% complete)

8. User Stories (MVP, preserved + expanded acceptance criteria)
   US1 — Create walk routine

As a user, I set a walk routine (distance + default time window).
Acceptance criteria

Routine saved server-side via Serverpod (verified via GET /routines returns the routine)

Routine visible/editable in Settings screen

Routine can be enabled/disabled via toggle

Time window validation: start < end, both in HH:mm format

Distance must be > 0 and <= 50 km (reasonable upper bound)

US2 — Receive weather-based negotiation card

As a user, I see "Heavy rain overlaps your walk window. Move it?"
Acceptance criteria

Card appears in Today Feed when overlap condition is true (within 5 seconds of job execution)

Card has action chips: Earlier / Indoor / Skip (all three visible and tappable)

Card shows context: forecast window time range and routine details

Card status is OPEN when first displayed

Card does not duplicate if same condition persists (dedupe logic works)

US3 — Earlier option creates a time block

As a user, if I choose "Earlier," the app asks pace and auto-schedules a time block.
Acceptance criteria

Pace selection (Slow/Normal/Fast) produces a computed duration using exact formula

TimeBlock is created server-side and appears in Plan view within 2 seconds

TimeBlock has correct startAt and endAt (endAt = startAt + computed duration)

A reminder is scheduled locally (verified via notification permission and scheduled notification)

Card status updates to ACCEPTED after action

US4 — Night quiet mode reduces spam

As a user, the app doesn't spam productivity alerts at night.
Acceptance criteria

Alerts classified as productivity are not scheduled during quiet window (22:00-07:00)

Alerts are delayed until next allowed time (after quietHoursEnd)

Urgent notifications (if implemented) bypass quiet mode

US5 — Weekend chill-mode delays productivity nudges

As a user, weekend mode delays productivity nudges until later.
Acceptance criteria

On Sat/Sun, productivity nudges appear after weekendDelayStartTime (default 10:00)

Health reminders (if implemented) are not delayed

Mode can be toggled on/off in Settings

9. UX / Screens (Preserved + technical details)
   Screen 1 — Onboarding

Fields:

timezone (auto-detect + confirm)

sleep/wake times

location: city or lat/lng (lat/lng preferred for weather API)

add routine: walk distance + default time window

toggles: weekend mode, night quiet mode

Validation:

time window must be valid (start < end)

location must exist before enabling weather rules

Screen 2 — Today Feed (main)

Contains list of cards:

NegotiationCard (weather-walk)

Hydration reminder card (optional)

Hot-day card (optional)

Each card:

title + context snippet

action chips

status: OPEN/ACCEPTED/DISMISSED

if accepted → show resulting scheduled block summary

Screen 3 — Plan (timeline)

list time blocks sorted by start time

each block: title, start–end, source, edit/delete

edits should reflect server-side state (sync)

Screen 4 — Settings

routines CRUD

modes toggles

thresholds (optional): what counts as “heavy rain,” quiet hours, weekend delay time

10. System Design Overview
    10.1 High-level architecture

Flutter client

UI (Today Feed, Plan, Settings)

local notification scheduling

optional device location

consumes Serverpod endpoints

Serverpod backend

persistence (Postgres via Serverpod)

scheduled job (forecast fetch + rule evaluation + suggestion generation)

endpoints for feed + actions

demo weather override endpoints (hackathon safety valve)

10.2 Deterministic rule engine + optional LLM layer (preserved)
Why not LLM for everything

Judges have seen too many “ChatGPT apps.” The win is automation/execution.
So:

Decision-making = deterministic rules

LLM = optional text polish (copy rewrite, summaries, friendly phrasing)

11. Rule Engine (Technical)
    11.1 Inputs

Forecast series:

timestamped precip intensity (or categorical: none/light/moderate/heavy)

temperature (for hot day)

Routines:

walk time window

distance

Modes:

weekendModeEnabled

nightQuietEnabled

quiet hours window

Current date/time + timezone

11.2 Outputs

List of SuggestionCard objects (OPEN unless deduped)

Each card includes:

type

context payload (forecast window, routine snapshot)

actions list with follow-up requirements

11.3 MVP rules (preserved, formalized)
R1 — Heavy rain overlaps walk window

If:

exists forecast interval F where F.precipIntensity >= HEAVY

overlap(F.timeRange, routine.walkWindow) is true
Then:

create card type WEATHER_WALK_NEGOTIATION

actions: EARLIER, INDOOR, SKIP

follow-up: on EARLIER ask pace

R2 — Hot day hydration suggestion

If:

daily max temp >= HOT_THRESHOLD
Then:

create card type HOT_DAY_HYDRATE (optional in MVP, but already mentioned)

R3 — Weekend delay productivity alerts

If:

isWeekend(localDate) and weekendModeEnabled
Then:

“productivity nudges” are delayed until configured time

R4 — Night quiet mode suppresses non-urgent

If:

timeInQuietHours and nightQuietEnabled
Then:

suppress or delay non-urgent notifications

11.4 Deduplication logic (important for real feel)

Prevent feed spam:

Use a dedupe key like:

userId + cardType + routineId + forecastWindowBucket(date/hour)

If existing OPEN card matches dedupe key, update context rather than create new.

12. Backend (Serverpod) — Data Model (Preserved + detailed)

Below is the same entity set you already had, expanded with suggested fields and constraints.

12.1 Tables / Entities
UserProfile

id (UUID or int)

userId (auth identity)

timezone (IANA string)

wakeTime (HH:mm)

sleepTime (HH:mm)

weekendModeEnabled (bool)

nightQuietEnabled (bool)

weekendDelayStartTime (HH:mm, optional; default "10:00")

quietHoursStart / quietHoursEnd (HH:mm, optional; default 22:00–07:00)

locationLat (double, nullable)

locationLng (double, nullable)

locationCity (string, nullable)

demoModeEnabled (bool, default false) — enables demo weather override

createdAt, updatedAt

Constraints:

timezone required

if location missing, weather rules cannot run (or run in demo mode)

Routine

id

userId

type enum: WALK | HYDRATE | PILLS

defaultWindowStart (HH:mm)

defaultWindowEnd (HH:mm)

params (JSON/text)

WALK: { distanceKm: number }

HYDRATE: { everyMins: number }

PILLS: { name: string, dosage?: string, times?: [...] }

enabled (bool)

createdAt, updatedAt

TimeBlock

id

userId

startAt (timestamp with timezone normalization)

endAt (timestamp)

title (string)

source enum: ROUTINE | USER | AI

metadata JSON (optional): { routineId, suggestionId, pace, distanceKm }

reminderScheduled (bool, default false) — tracks if local notification was scheduled

createdAt, updatedAt

Constraints:

endAt > startAt

avoid overlaps? (MVP: allow overlaps; stretch: warn only)

SuggestionCard

id

userId

createdAt

type enum:

WEATHER_WALK_NEGOTIATION

HOT_DAY_HYDRATE (optional)

title (string) — human-readable title for the card (e.g., "Heavy rain overlaps your walk")

context JSON:

e.g. { routineId, routineSnapshot, forecastWindow, severity }

status enum: OPEN | ACCEPTED | DISMISSED | EXPIRED

dedupeKey (string)

expiresAt (timestamp, optional)

ActionLog

id

userId

suggestionId

actionType enum: EARLIER | INDOOR | SKIP | DISMISS

payload JSON:

if EARLIER: { pace: "NORMAL", computedStartAt, computedEndAt }

if INDOOR: { minutes: 30 } or { stepTarget: 4000 } (stretch)

createdAt

13. Backend Jobs (Preserved + exact flow)
    13.1 Scheduled job (every 30–60 minutes)

Job: ForecastEvaluationJob
Steps:

For each active user with location:

fetch forecast (hourly is enough for hackathon)

Load routines (enabled)

Evaluate rules

Create/update SuggestionCards (dedupe)

Optionally mark old cards as EXPIRED if past relevant time window

13.2 “Demo Weather Mode” (hackathon safety valve)

If weather API integration is slow:

Provide endpoint to set a fake forecast window:

POST /demo/weatherOverride with { precip: "HEAVY", start, end }

Job uses override first if present.

This avoids a demo-killing dependency.

14. API Surface (Preserved endpoints + technical contracts)

Below is the conceptual API list you already had, expanded with request/response structures.

14.1 POST /profile/setup

Request:

{
"timezone": "America/New_York",
"wakeTime": "07:30",
"sleepTime": "23:30",
"weekendModeEnabled": true,
"nightQuietEnabled": true,
"weekendDelayStartTime": "10:00",
"quietHoursStart": "22:00",
"quietHoursEnd": "07:00",
"location": { "lat": 42.39, "lng": -72.53, "city": "Amherst" }
}

Response:

{ "profileId": "..." }

14.2 GET /today/feed

Query parameters (optional):

- date (ISO 8601 date string, default: today in user's timezone)

Response:

{
"date": "2026-01-16",
"cards": [
{
"id": "card123",
"type": "WEATHER_WALK_NEGOTIATION",
"status": "OPEN",
"title": "Heavy rain overlaps your walk",
"context": {
"forecastWindow": { "start": "...", "end": "...", "severity": "HEAVY_RAIN" },
"routine": { "id": "r1", "type": "WALK", "distanceKm": 3, "window": ["16:30","18:00"] }
},
"actions": [
{ "type": "EARLIER", "requiresFollowup": true },
{ "type": "INDOOR", "requiresFollowup": false },
{ "type": "SKIP", "requiresFollowup": false }
]
}
],
"timeBlocks": [
{ "id": "tb1", "title": "Walk 3km", "startAt": "...", "endAt": "...", "source": "AI", "reminderScheduled": true }
]
}

Note: timeBlocks are filtered to only include blocks where startAt falls on the requested date (in user's timezone). Cards are filtered to status = OPEN or ACCEPTED, and not expired.

14.3 POST /suggestions/{id}/act

Request examples:

EARLIER

{
"actionType": "EARLIER",
"payload": { "pace": "NORMAL" }
}

INDOOR

{
"actionType": "INDOOR",
"payload": { "minutes": 30 }
}

SKIP

{
"actionType": "SKIP",
"payload": {}
}

Response:

{
"cardStatus": "ACCEPTED",
"createdTimeBlock": { "id": "tb99", "startAt": "...", "endAt": "...", "title": "Walk 3km (Earlier)" },
"notificationPlan": [
{ "localId": "notif_123", "fireAt": "...", "title": "Walk time", "body": "3km @ normal pace" }
]
}

Client schedules notifications locally from notificationPlan.

14.4 GET/POST /routines

CRUD routines

14.5 GET/POST /timeblocks

CRUD time blocks

14.6 Demo mode endpoints (optional)

POST /demo/weatherOverride

Request: { "precip": "HEAVY" | "MODERATE" | "LIGHT" | "NONE", "start": "2026-01-16T16:00:00Z", "end": "2026-01-16T18:00:00Z" }

Response: { "success": true, "overrideActive": true }

DELETE /demo/weatherOverride

Response: { "success": true, "overrideActive": false }

14.7 Error Handling

All endpoints return standard error responses:

400 Bad Request: Invalid input (e.g., invalid time format, negative distance)

401 Unauthorized: Missing or invalid authentication

404 Not Found: Resource doesn't exist (e.g., suggestion card ID not found)

500 Internal Server Error: Server-side error (log details, return generic message to client)

Specific error cases:

POST /profile/setup: Returns 400 if timezone invalid, time window invalid (start >= end), or location out of bounds.

GET /today/feed: Returns 200 with empty arrays if no cards/blocks (not an error).

POST /suggestions/{id}/act: Returns 404 if card not found, 400 if actionType invalid or payload missing required fields, 409 if card already ACCEPTED/DISMISSED.

POST /routines: Returns 400 if routine type invalid, time window invalid, or distance out of range.

Weather API errors: Job logs error, continues with next user. If all users fail, job completes with error log (doesn't crash server).

15. Client Notifications Strategy (Preserved + implementation detail)

MVP: Local notifications (no FCM complexity).

Server returns a "notification plan" (timestamps + content).

Client schedules locally.

Notification permission handling:

On first notification attempt, request permission from user.

If permission denied: show in-app banner "Enable notifications in Settings to receive reminders" and continue without scheduling.

If permission granted: schedule all notifications from notificationPlan.

Quiet mode checks can happen client-side:

If in quiet hours → schedule for next allowed time (or suppress).

Weekend delay: same idea.

Notification cancellation:

If user deletes a TimeBlock, cancel associated notification (if scheduled).

If user dismisses a card before accepting, no notification is scheduled.

If notification fires but TimeBlock was deleted, handle gracefully (no-op or show "This reminder is no longer valid").

16. Computation Details (Walk scheduling)
    16.1 Pace → duration mapping (simple & deterministic)

For hackathon, use exact midpoint values:

Slow: 11 min/km (midpoint of 10–12)

Normal: 8.5 min/km (midpoint of 8–9)

Fast: 6.5 min/km (midpoint of 6–7)

DurationMinutes = distanceKm \* paceMinPerKm (rounded to nearest minute)

Block end = start + duration

Example: 3km walk at Normal pace = 3 \* 8.5 = 25.5 minutes → 26 minutes duration

16.2 Choosing “Earlier” start time

Option A (simple):

Move block to immediately before rain window starts (with buffer).

Example: rain starts 16:00 → schedule walk at 15:15 if duration 40m.

Option B (even simpler):

Choose earliest available time within a “safe window” (e.g., now → rainStart).

MVP can ignore calendar conflicts and just schedule; stretch can check overlap with existing time blocks.

17. Deduping + Lifecycle

Cards should expire after the relevant window (e.g., once rain window passed).

If user dismisses a card, don’t regenerate the same dedupeKey for X hours.

18. Edge Cases & Failure Modes (Hackathon-practical)

No location → show banner "Set location for weather automation" + allow demo mode.

Weather API failure → fall back to last known forecast (cached for 6 hours) or demo override. Log error but don't crash job.

Weather API timeout → retry once after 5 seconds, then fall back to cached/demo.

User time zone changes → store timezone and normalize server timestamps. Re-evaluate rules when timezone changes.

Quiet hours wrap across midnight (22:00–07:00) → handle properly using time comparison logic that accounts for day rollover.

Multiple routines overlapping → card generation per routine with dedupe. Each routine gets its own card if conditions match.

Multiple walk routines with same weather conflict → generate separate cards for each routine (dedupe by routineId).

Forecast changes after card is shown → update existing card context if still OPEN, don't create duplicate.

User offline when action is taken → queue action locally, sync when online. Show "Syncing..." indicator.

User accepts "Earlier" but no time available before rain → fall back to "Indoor" or show error "No time available, try Indoor or Skip".

Notification permission denied → continue app functionality, show in-app reminders instead of system notifications.

Card expires while user is viewing it → mark as EXPIRED, remove from feed on next refresh.

User has no routines → show empty state "Add a routine to get started" with link to Settings.

All cards dismissed → show empty state "No suggestions right now. Check back later!"

TimeBlock edit conflicts with another block → MVP: allow overlap, show both. Stretch: warn user.

Server job fails mid-execution → log error, continue with next user. Don't block entire job.

19. Security / Privacy (enough for hackathon)

Authentication:

Serverpod authentication required for all endpoints (userId from session).

No anonymous access to user data.

Data storage:

Store only what you need: location (lat/lng) + routines.

Location data is user-specific and not shared.

No sensitive health claims; pills reminder is just scheduling, no medical advice.

Data retention:

User can delete their profile (cascades to routines, time blocks, cards, action logs).

No automatic data expiration for MVP (hackathon scope).

Privacy:

Location is stored server-side, not shared with third parties (except weather API for forecast).

Weather API calls use location only for forecast, not stored by weather provider (check provider TOS).

No analytics or tracking beyond what's needed for app functionality.

API security:

All endpoints require authenticated session.

Input validation on all user inputs (time windows, distances, etc.).

SQL injection protection via Serverpod ORM.

Error messages don't leak sensitive information.

20. Hackathon 3-Min Demo Script (Preserved + more explicit)

Open Today Feed:

“Heavy rain 4–6pm. You usually walk 3km after class. Move it?”
Buttons: Earlier / Indoor / Skip

Tap Earlier → pace prompt (Slow/Normal/Fast)

Tap Normal → app:

Creates time block 3:45–4:20

Schedules local reminder

Marks card accepted

Toggle weekend mode → show productivity nudges delayed

Final slide: architecture (Flutter UI + Serverpod job + DB + rules + action execution)

21. Implementation Plan / Milestones (Preserved + role split)
    Milestone 1 (Day 1)

Flutter screens skeleton (Onboarding, Today Feed, Plan, Settings)

Serverpod entities + migrations (UserProfile, Routine, TimeBlock, SuggestionCard, ActionLog)

Routine CRUD + TimeBlock CRUD endpoints

Basic authentication setup

Milestone 2 (Day 2)

Rule engine service (server-side)

Suggestion generation + dedupe logic

Today Feed endpoint (GET /today/feed)

Action endpoint creates blocks + logs actions (POST /suggestions/{id}/act)

Scheduled job skeleton (ForecastEvaluationJob, runs every 60 minutes)

Milestone 3 (Day 3)

Weather integration OR demo override (POST /demo/weatherOverride)

Local notifications scheduling (with permission handling)

Demo polish (copy, animations, clean transitions)

Error handling and edge cases

Testing (basic unit tests for rule engine, integration tests for endpoints)

Stretch

Calendar read-only

GitHub streak

Steps/calories rough

22. Testing Strategy

Unit tests:

Rule engine logic (R1-R4 rules with mock forecast data)

Pace calculation (verify exact formulas)

Deduplication logic (test dedupe key generation and matching)

Time zone handling (test quiet hours wrap, weekend detection)

Integration tests:

API endpoints (POST /profile/setup, GET /today/feed, POST /suggestions/{id}/act)

Scheduled job (mock weather API, verify card generation)

Database operations (CRUD for all entities)

E2E tests (optional for hackathon):

Full flow: create routine → receive card → accept action → verify time block created

Notification scheduling (mock notification system)

Performance targets (hackathon-appropriate):

Feed load: < 500ms (with < 10 cards, < 20 time blocks)

Action execution: < 200ms (create time block + log action)

Job execution: < 5 seconds per user (with weather API call)

23. Performance Considerations

Database:

Index on userId for all user-scoped tables (UserProfile, Routine, TimeBlock, SuggestionCard, ActionLog).

Index on dedupeKey for SuggestionCard (for dedupe lookups).

Index on startAt for TimeBlock (for date filtering in feed).

Index on status + expiresAt for SuggestionCard (for feed queries).

Caching:

Cache weather forecast for 30 minutes (avoid repeated API calls in same job run).

Cache user profile in memory during job execution (if processing multiple users).

API:

Limit feed response size (max 50 cards, max 100 time blocks per day).

Paginate if needed (stretch feature).

Job scheduling:

Run ForecastEvaluationJob every 60 minutes (not 30, to reduce API calls).

Process users in batches (if > 10 users, process 10 at a time with 1 second delay between batches).

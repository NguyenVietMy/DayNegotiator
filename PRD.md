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

Routine saved server-side via Serverpod

Routine visible/editable in Settings

US2 — Receive weather-based negotiation card

As a user, I see “Heavy rain overlaps your walk window. Move it?”
Acceptance criteria

Card appears in Today Feed when overlap condition is true

Card has action chips: Earlier / Indoor / Skip

US3 — Earlier option creates a time block

As a user, if I choose “Earlier,” the app asks pace and auto-schedules a time block.
Acceptance criteria

Pace selection produces a computed duration

TimeBlock is created and appears in Plan

A reminder is scheduled locally

US4 — Night quiet mode reduces spam

As a user, the app doesn’t spam productivity alerts at night.
Acceptance criteria

Alerts classified as productivity are not scheduled or are delayed during quiet window

US5 — Weekend chill-mode delays productivity nudges

As a user, weekend mode delays productivity nudges until later.
Acceptance criteria

On Sat/Sun, productivity nudges appear later (configurable)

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

weekendDelayStartTime (HH:mm, optional)

quietHoursStart / quietHoursEnd (HH:mm, optional; default 22:00–07:00)

locationLat (double, nullable)

locationLng (double, nullable)

locationCity (string, nullable)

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
{ "id": "tb1", "title": "Walk 3km", "startAt": "...", "endAt": "...", "source": "AI" }
]
}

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

DELETE /demo/weatherOverride

15. Client Notifications Strategy (Preserved + implementation detail)

MVP: Local notifications (no FCM complexity).

Server returns a “notification plan” (timestamps + content).

Client schedules locally.

Quiet mode checks can happen client-side:

If in quiet hours → schedule for next allowed time (or suppress).

Weekend delay: same idea.

16. Computation Details (Walk scheduling)
    16.1 Pace → duration mapping (simple & deterministic)

For hackathon:

Slow: 10–12 min/km

Normal: 8–9 min/km

Fast: 6–7 min/km

DurationMinutes = distanceKm \* paceMinPerKm
Block end = start + duration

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

No location → show banner “Set location for weather automation” + allow demo mode.

Weather API failure → fall back to last known forecast or demo override.

User time zone changes → store timezone and normalize server timestamps.

Quiet hours wrap across midnight (22:00–07:00) → handle properly.

Multiple routines overlapping → card generation per routine with dedupe.

19. Minimal Security / Privacy (enough for hackathon)

Store only what you need: location (lat/lng) + routines.

No sensitive health claims; pills reminder is just scheduling, no medical advice.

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

Flutter screens skeleton

Serverpod entities + migrations

Routine CRUD + TimeBlock CRUD

Milestone 2 (Day 2)

Rule engine service (server-side)

Suggestion generation + dedupe

Today Feed endpoint

Action endpoint creates blocks + logs actions

Milestone 3 (Day 3)

Weather integration OR demo override

Local notifications scheduling

Demo polish (copy, animations, clean transitions)

Stretch

Calendar read-only

GitHub streak

Steps/calories rough

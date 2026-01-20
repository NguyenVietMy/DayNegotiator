# Testing Task 6: ForecastEvaluationJob and Demo Weather Endpoints

This guide explains how to test Task 6 components.

## Components to Test

1. **Demo Weather Override Endpoints** (`/demoWeather`)
   - `POST setWeatherOverride` - Set demo weather data
   - `DELETE removeWeatherOverride` - Remove demo weather override

2. **ForecastEvaluationJob** - Scheduled job that:
   - Expires old suggestion cards
   - Processes users with locations
   - Fetches forecasts (checks demo override first)
   - Evaluates rules and creates suggestion cards

## Prerequisites

1. **Start the server:**
   ```bash
   cd hackathon_assistant/hackathon_assistant_server
   dart bin/main.dart
   ```

2. **Have a test user account** with:
   - Location set (lat/lng)
   - At least one enabled WALK routine
   - Authentication token

## Testing Methods

### Method 1: Manual API Testing (Recommended for Quick Testing)

#### Step 1: Authenticate and Get Token

First, you need to authenticate. Use your existing sign-in flow or create a test user.

#### Step 2: Set Demo Weather Override

Use curl, Postman, or your Flutter app to call the endpoint:

```bash
curl -X POST http://localhost:8080/demoWeather/setWeatherOverride \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_AUTH_TOKEN" \
  -d '{
    "precip": "HEAVY",
    "start": "2026-01-17T16:00:00Z",
    "end": "2026-01-17T18:00:00Z"
  }'
```

**Expected Response:** 200 OK (no body)

**Valid `precip` values:** `HEAVY`, `MODERATE`, `LIGHT`, `NONE`

#### Step 3: Wait for ForecastEvaluationJob to Run

The job is scheduled to run **1 minute after server startup** (for testing). Check server logs for:
```
ForecastEvaluationJob: Starting evaluation
ForecastEvaluationJob: Processing X users
ForecastEvaluationJob: Created card X for user Y, routine Z
```

#### Step 4: Check Suggestion Cards

Query the database or use your Flutter app to check if suggestion cards were created:

```sql
SELECT * FROM suggestion_card 
WHERE userId = 'YOUR_USER_ID' 
AND status = 'OPEN'
ORDER BY createdAt DESC;
```

#### Step 5: Remove Demo Override

```bash
curl -X DELETE http://localhost:8080/demoWeather/removeWeatherOverride \
  -H "Authorization: Bearer YOUR_AUTH_TOKEN"
```

**Expected Response:** 200 OK (no body)

### Method 2: Automated Integration Tests

Run the integration tests:

```bash
cd hackathon_assistant/hackathon_assistant_server
dart test test/integration/task6_test.dart
```

**Note:** The tests currently show the structure but require authentication setup to fully work.

### Method 3: Test via Flutter App

1. **Start the server** (if not already running)
2. **Open your Flutter app** and sign in
3. **Set demo weather override** (you'll need to add UI or use a debug menu)
4. **Wait 1 minute** for the job to run
5. **Check Today Feed** - you should see a suggestion card about heavy rain

## Testing Scenarios

### Scenario 1: Heavy Rain Overlaps Walk Window

1. Set demo override with `HEAVY` precip from 16:00-18:00
2. Ensure you have a WALK routine with window 16:30-18:00
3. Wait for job to run
4. **Expected:** Suggestion card created with type `WEATHER_WALK_NEGOTIATION`

### Scenario 2: Light Rain (No Card)

1. Set demo override with `LIGHT` precip
2. Wait for job to run
3. **Expected:** No suggestion card (precip below threshold)

### Scenario 3: No Overlap (No Card)

1. Set demo override with `HEAVY` precip from 20:00-22:00
2. Ensure walk routine is 16:30-18:00
3. Wait for job to run
4. **Expected:** No suggestion card (no time overlap)

### Scenario 4: Card Expiration

1. Create a suggestion card with `expiresAt` in the past
2. Wait for job to run
3. **Expected:** Card status changed to `EXPIRED`

### Scenario 5: Deduplication

1. Set demo override
2. Wait for job to run (creates card)
3. Wait for job to run again (same forecast bucket)
4. **Expected:** Only one card exists (dedupeKey prevents duplicates)

## Debugging Tips

### Check Server Logs

The job logs extensively. Look for:
- `ForecastEvaluationJob: Starting evaluation`
- `WeatherCache: Using demo override for user X`
- `ForecastEvaluationJob: Created card X`
- `ForecastEvaluationJob: Expired X old cards`

### Verify Demo Override is Set

The override is stored in memory. Check server logs when setting:
```
WeatherCache: Set demo override for user X
```

### Check Job Schedule

In `server.dart`, the job runs 1 minute after startup. To test immediately:
1. Change `Duration(minutes: 1)` to `Duration(seconds: 10)`
2. Restart server
3. Wait 10 seconds

### Database Queries

Check what's in the database:

```sql
-- Check suggestion cards
SELECT id, userId, type, status, title, expiresAt, createdAt 
FROM suggestion_card 
ORDER BY createdAt DESC 
LIMIT 10;

-- Check user profiles with locations
SELECT userId, locationLat, locationLng 
FROM user_profile 
WHERE locationLat IS NOT NULL;

-- Check enabled routines
SELECT id, userId, type, defaultWindowStart, defaultWindowEnd, enabled 
FROM routine 
WHERE enabled = true;
```

## Common Issues

### Issue: No cards created

**Possible causes:**
1. User has no location set
2. No enabled WALK routines
3. Demo override not set
4. Time windows don't overlap
5. Precip intensity below threshold

**Solution:** Check server logs and database

### Issue: Job not running

**Possible causes:**
1. Server not started
2. Job not registered (check `server.dart`)
3. FutureCall table issues

**Solution:** Check server startup logs for job registration

### Issue: Demo override not working

**Possible causes:**
1. Not authenticated
2. Wrong user ID
3. Override cleared (in-memory, lost on restart)

**Solution:** Set override again and check logs

## Next Steps

Once Task 6 is verified:
1. Change job schedule from 1 minute to 60 minutes in `server.dart`
2. Integrate real weather API (currently returns empty list)
3. Add UI in Flutter app to set/remove demo overrides
4. Add monitoring/alerting for job failures


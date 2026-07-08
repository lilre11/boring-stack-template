Bootstrap a new project from this template. This is the day-0 verb.

Interview me — ONE question at a time, short answers expected:
1. Project name (and one-line description).
2. The idea brief: what is the ONE core action this app exists for?
3. Data lane: does the core action inherently require shared data or user
   accounts? If not → expo-sqlite (local lane). If yes → Supabase (backend
   lane). Record the lane in STACK.md's data-layer row. This choice is
   frozen after /init.
4. Who are the 2–3 people for the tracer gate's silent observed test?

Then do the mechanical work:
- Set app.json: name, slug, scheme, android.package + ios.bundleIdentifier
  (com.emrey.<slug>), and update flows/smoke.yaml appId to match.
- DRAFT process/SHIP_DEFINITION.md from my answers:
  - Today's date, target listing date = today + 14 days.
  - Propose the core actions (max 3) from the idea brief.
  - Propose a NOT-in-v1 list LONGER than the core list. Be aggressive:
    auth (if local lane), settings, onboarding, themes, i18n, exports are
    all NOT-list by default.
- Fill process/LEDGER.md header: project name, phase TRACER, kill gate
  scheduled at 50% of packets (number TBD after /packet planning).
- Create LATER.md and ARCHITECTURE.md from their templates if missing.
- If backend lane: add @supabase/supabase-js to package.json, create
  lib/supabase.ts stub, and add "Supabase project created + keys in .env"
  to the day-0 checklist. Never commit keys.

Hard rules:
- Do NOT mark the ship definition SIGNED. Show me the draft, make me edit
  at least the NOT-list myself, and require me to literally type "SIGNED"
  before writing Status: SIGNED. If I try to skip this, refuse.
- Do NOT create any feature code, screens, or packets. /init ends at the
  signed ship definition. The tracer bullet starts tomorrow, not tonight.
- Remind me at the end: dev build first (npx expo run:android), then
  maestro test flows/ — Expo Go will not match the appId.

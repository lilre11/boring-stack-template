# boring-stack-template

One frozen stack + the Workflow OS process layer, so every new project starts
disciplined instead of blank. See `process/` for the gates and `CLAUDE.md`
for the rules Claude Code enforces automatically.

## New project (30 seconds)

```bash
npx degit lilre11/boring-stack-template my-app
cd my-app
npm install
claude        # then run: /init
```

`/init` interviews you, drafts the ship definition, sets app identifiers, and
schedules the gates. You sign the ship definition — that part stays human.

---

## One-time machine setup (do once, not per project)

**1. Node 20+** — `node -v` to check.

**2. Android Studio** — install, then create one AVD (Pixel-class, API 34+).
This is your emulator for Maestro and `expo run:android`.

**3. Java 17+** — required by Maestro. `java -version` to check; install
Temurin 17 if missing. Set `JAVA_HOME`.

**4. Maestro — native Windows install (do NOT use WSL2 for this):**
   1. Download the Maestro Windows zip from the official docs
      (docs.maestro.dev → Installing Maestro → Windows).
   2. Extract anywhere (e.g. `C:\tools\maestro`).
   3. Add `C:\tools\maestro\bin` to your PATH. Restart the terminal.
   4. Verify: `maestro --version`.
   Note: the WSL2 route exists but requires an ADB server bridge with port
   configuration and is explicitly not recommended by Maestro's docs.

**5. Accounts (needed later, not day 0):**
   - Sentry account + project → DSN goes in during PKT-00M.
   - Expo account + `npm i -g eas-cli` → needed at first `/ship`, not before.
   - Google Play Console (one-time $25) → needed at first `/ship`.

**6. GitHub:** open this repo → Settings → check **Template repository**, so
"Use this template" works in addition to degit.

---

## Per-project setup

1. `npx degit` + `npm install` (above).
2. In Claude Code: `/init` — sets `app.json` name/slug/scheme/package,
   drafts `process/SHIP_DEFINITION.md`, fills the ledger header.
3. **Build a dev build before running Maestro** — this is the gotcha:

```bash
npx expo run:android        # builds + installs the dev build on the emulator
maestro test flows/         # now the appId in smoke.yaml matches
```

   Maestro targets the `appId` in each flow. **Expo Go will not work** — its
   package is `host.exp.exponent`, not your app's. You need the dev build
   (or later, the EAS build) installed on the emulator/device.

4. Day 0: fill and sign the ship definition (1 hour, manual on purpose).
5. Days 1–3: tracer bullet. See `02_TRACER_BULLET_PLAYBOOK.md` in your vault.

## The command verbs

| Command | When |
|---|---|
| `/init` | Day 0 — new project bootstrap |
| `/packet` | Seal a work packet before building |
| `/verify` | Audit a diff against its packet's sealed checks |
| `/triage` | Classify findings; cap enforced at 10 |
| `/killgate` | At 50% packets done (or day 4 without a tracer) |
| `/ship` | Blocking queue empty → listing checklist |

## Data layer — two lanes, chosen at /init, frozen after

- **Local lane (default):** `expo-sqlite`. If the core action works for one
  user on one device, take this lane. No backend, no auth, no network states.
- **Backend lane:** Supabase (`@supabase/supabase-js`). Only if the core
  action *inherently* requires shared data or accounts. Auth screens count
  against your 3 core actions — they are never free.

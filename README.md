# boring-stack-template

Starter for "Workflow OS" mobile projects: Expo Router + Zustand + SQLite,
wired to the process in `process/` and enforced by `.claude/`.

## Start a new project

```bash
npx degit lilre11/boring-stack-template my-app
cd my-app && npm install
claude   # CLAUDE.md loads the workflow rules automatically
```

## Day 0

1. Fill in `process/SHIP_DEFINITION.md` (~1 hr). Do not edit it after today.
2. Fill in `ARCHITECTURE.md` — data model, navigation map, conventions.
3. Run the tracer bullet per `02_TRACER_BULLET_PLAYBOOK.md`; log the result
   in `process/VALIDATION.md` before writing any feature code.

## Commands

`/packet` seal a work packet · `/verify` audit a diff against its packet ·
`/triage` classify findings against the blocking cap · `/killgate` run the
50%-checkpoint · `/ship` build the listing checklist from the ledger.

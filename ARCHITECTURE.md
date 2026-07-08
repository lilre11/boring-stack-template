# ARCHITECTURE.md — constraints only, max 1 page

This file + one packet is EVERYTHING the Builder (opencode) sees.
Keep it current; keep it short. Filled during /init and the tracer days.

## Data lane
[ local: expo-sqlite | backend: Supabase ] — chosen at /init, frozen.

## Data model
[Tables/entities and their key fields. 5–10 lines.]

## Navigation map
[Screens in app/ and how they connect. e.g. index → detail/[id]]

## State
Zustand stores in lib/. [List stores and what each owns.]

## Conventions the Builder must follow
- New screens: app/<name>.tsx (expo-router file routing)
- DB access only through lib/db.ts helpers — no raw SQLite in components
  (backend lane: only through lib/supabase.ts — no direct client calls in components)
- UI: react-native-paper components only; no custom styling systems
- Every screen's primary element gets a testID for Maestro

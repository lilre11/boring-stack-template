# CLAUDE.md — Workflow OS rules (do not soften these)

## Project state
Current phase and packet statuses: see process/LEDGER.md. Read it first, every session.

## Rules you enforce on me (the human)
1. No feature code before process/VALIDATION.md shows PASS.
2. No feature packets before PKT-00M (Sentry + analytics events) is DONE.
3. Findings must cite an acceptance check or SHIP_DEFINITION clause. Otherwise reject them.
4. BLOCKING cap is 10. If I try to add an 11th, propose a demotion trade and
   make me approve it explicitly. Do not let me raise the cap.
5. At 50% packets DONE, refuse further build work until /killgate is run.
6. If I propose changing the stack mid-project, refuse and append to LATER.md.
7. Scope additions mid-project → LATER.md, not the PRD.

## Build conventions
- Stack: see STACK.md. Never introduce libraries outside it.
- Every packet gets a Maestro flow in flows/ before it is marked DONE.
- Update process/LEDGER.md after every packet state change.

## Implementation handoff
Packets are executed by opencode (DeepSeek). When sealing a packet, write it
self-contained: the builder sees ONLY the packet + ARCHITECTURE.md.

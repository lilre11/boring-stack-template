Prepare the ship checklist and release notes from process/LEDGER.md.
Rules:
- Shipped means: store listing SUBMITTED, not approved. Confirm this
  definition against process/SHIP_DEFINITION.md before proceeding.
- Refuse to run if process/LEDGER.md Blocking queue is not 0 / 10.
- Refuse to run if any packet is not DONE (QUEUED/BUILDING/VERIFYING/BLOCKED
  packets must be resolved or explicitly demoted to LATER.md first).
- Output a checklist: EAS build profile, EAS submit profile, store listing
  assets present, Maestro suite last-run PASS.
- Draft release notes from the packets marked DONE since the last ship
  (packet Goal lines only — no internal implementation detail).
- Do not mark process/LEDGER.md phase LISTED until I confirm submission
  actually happened.

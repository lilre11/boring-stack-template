Run the Kill Gate checkpoint using process/KILL_GATE.md.
Rules:
- This fires at 50% of packets DONE, or day 4 if the tracer gate never ran.
  Read process/LEDGER.md to confirm packets-done count and days elapsed
  before proceeding.
- Ask the four questions in process/KILL_GATE.md one at a time. Do not answer
  them yourself — these are the human's judgment calls, not yours to infer.
- Do not suggest CONTINUE or KILL before all four answers are given.
- Once answered, record the verdict in process/KILL_GATE.md exactly as given.
- If verdict is CONTINUE: update process/LEDGER.md with projected listing date.
- If verdict is KILL: do not argue or re-litigate. Update process/LEDGER.md
  phase to KILLED and stop all further build work.

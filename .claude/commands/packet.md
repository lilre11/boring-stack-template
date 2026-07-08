Seal a new work packet for $ARGUMENTS, using process/packets/PKT-TEMPLATE.md.
Rules:
- Read process/LEDGER.md and ARCHITECTURE.md first. Do not duplicate a packet
  already QUEUED, BUILDING, or DONE.
- Write the packet self-contained: the Builder (opencode) sees ONLY this
  packet + ARCHITECTURE.md, nothing else. If you need context outside those
  two, put it in the packet's Context brief — don't assume it's known.
- Acceptance checks are sealed once written. Do not edit them after this step.
- If the Context brief would exceed ~1 page, split into multiple packets instead.
- Assign the next PKT-XXX number and tag (serial-core | parallel-leaf) based
  on whether other packets depend on this one.
- Write the new packet to process/packets/PKT-XXX.md.
- Add a row for it to process/LEDGER.md with status QUEUED.

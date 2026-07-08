Audit the most recent diff against the packet named in $ARGUMENTS.
Rules:
- Check ONLY the packet's sealed acceptance checks + SHIP_DEFINITION.md clauses.
- Every finding must cite which AC or clause it violates. No citation = not a finding.
- Do NOT suggest improvements, refactors, or best practices outside the ACs.
- Output: PASS, or FAIL with a findings table ready for /triage.
Then run: maestro test flows/ and report suite results.

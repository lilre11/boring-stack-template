#!/bin/bash
COUNT=$(grep -c '^| F-' process/TRIAGE.md 2>/dev/null | head -1)
BLOCKING=$(awk '/## BLOCKING/,/## POST-SHIP/' process/TRIAGE.md | grep -c '^| F-')
if [ "$BLOCKING" -gt 10 ]; then
  echo "BLOCKED: blocking queue is $BLOCKING/10. Demote something first." >&2
  exit 2   # exit 2 = Claude Code shows the error and blocks
fi

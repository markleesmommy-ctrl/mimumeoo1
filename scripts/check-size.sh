#!/usr/bin/env bash
# Fails if any tracked/site file exceeds the per-file limit.
# Default: 23 MB per file (hard cap 25 MB). Override with MAX_BYTES.
set -euo pipefail
MAX_BYTES="${MAX_BYTES:-$((23*1000*1000))}"
HARD_CAP=$((25*1000*1000))
[ "$MAX_BYTES" -gt "$HARD_CAP" ] && MAX_BYTES=$HARD_CAP
cd "$(dirname "$0")/.."
fail=0
while IFS= read -r -d '' f; do
  size=$(wc -c < "$f")
  printf '%10d bytes  %s\n' "$size" "$f"
  if [ "$size" -gt "$MAX_BYTES" ]; then echo "  ^ TOO LARGE (limit $MAX_BYTES)"; fail=1; fi
done < <(find . -type f -not -path './.git/*' -print0)
exit $fail

#!/usr/bin/env bash
# Stop hook: when source files changed, run scripts/check.sh; on failure exit 2 so Claude fixes it.
# One retry only (stop_hook_active), so a stuck failure cannot loop.
input=$(cat)
cd "${CLAUDE_PROJECT_DIR:-$(dirname "$0")/../..}" || { echo "no project dir" >&2; exit 2; }
if printf '%s' "$input" | grep -q '"stop_hook_active": *true'; then echo "check: retry already used"; exit 0; fi
changed=$(git status --porcelain 2>/dev/null | awk '{print $NF}' | grep -vE '^(promo|docs|dist|build|shots)/|\.md$' || true)
if [ -z "$changed" ]; then echo "check: no source changes"; exit 0; fi
log=$(mktemp)
if ./scripts/check.sh >"$log" 2>&1; then echo "check: passed"; rm -f "$log"; exit 0; fi
{ echo "scripts/check.sh failed. Fix the cause (do not weaken tests):"; tail -n 60 "$log"; } >&2
rm -f "$log"; echo "check: failed"; exit 2

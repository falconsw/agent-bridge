#!/usr/bin/env bash
# Single check entry point: runs every fast check, exits non-zero on any failure.
set -uo pipefail
cd "$(dirname "$0")/.."
fail=0
echo "== tests"; npm test || { echo "FAIL: tests"; fail=1; }
exit $fail

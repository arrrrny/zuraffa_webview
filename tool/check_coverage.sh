#!/usr/bin/env bash
# Fails when line coverage of lib/ is below 100%.
#
# Reads the lcov report produced by `flutter test --coverage`. Files outside
# lib/ (tests, generated build output) never appear in the report.
set -euo pipefail

report="${1:-coverage/lcov.info}"

if [ ! -f "$report" ]; then
  echo "coverage: $report not found (run: flutter test --coverage)" >&2
  exit 1
fi

found=$(awk -F: '/^LF:/{lf+=$2} /^LH:/{lh+=$2} END{printf "%d %d", lh, lf}' "$report")
read -r hit total <<<"$found"

if [ "$total" -eq 0 ]; then
  echo "coverage: no coverable lines in $report" >&2
  exit 1
fi

percent=$(awk -v h="$hit" -v t="$total" 'BEGIN{printf "%.2f", (h*100)/t}')
echo "coverage: $hit/$total lines ($percent%)"

if [ "$hit" -lt "$total" ]; then
  echo "coverage: FAIL - required 100%" >&2
  awk -F: '
    /^SF:/{file=$2}
    /^LF:/{lf=$2}
    /^LH:/{lh=$2; if (lf>lh) printf "  %s: %d/%d\n", file, lh, lf}
  ' "$report" >&2
  exit 1
fi

echo "coverage: PASS"

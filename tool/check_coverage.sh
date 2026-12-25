#!/usr/bin/env bash
# Fail-closed hand-written coverage gate with a committed ratchet floor.
#
# Exits non-zero when:
#   - the lcov report is missing or empty (no records),
#   - coverage-floor.txt is missing or not a number,
#   - the hand-written line coverage is below the committed floor.
# The floor is ratchet-only: it never goes down, and a regression fails the
# build instead of silently lowering the bar. Cross-ref arrrrny/zuraffa#2510.
set -euo pipefail

report="${1:-coverage/lcov.info}"
floor_file="${COVERAGE_FLOOR:-coverage-floor.txt}"
exclude='(\.zorphy\.dart|\.g\.dart|/domain/usecases/|webview_platform_surface\.dart|webview_windows_[a-z_]+\.dart)'

if [ ! -s "$report" ]; then
  echo "coverage: report '$report' is missing or empty" >&2
  exit 1
fi
if [ ! -s "$floor_file" ]; then
  echo "coverage: floor file '$floor_file' is missing or empty" >&2
  exit 1
fi
floor="$(tr -d '[:space:]' < "$floor_file")"
case "$floor" in
  '' | *[!0-9.]*) echo "coverage: floor file must contain a number, got '$floor'" >&2; exit 1 ;;
esac

filtered="$(mktemp)"
trap 'rm -f "$filtered"' EXIT
awk -v exclude="$exclude" '
  /^SF:/ { file=$0; sub(/^SF:/, "", file); keep = (file !~ exclude) }
  keep { print }
  /^end_of_record/ { keep = 1 }
' "$report" > "$filtered"

read -r hit total < <(awk -F: '/^LF:/{lf+=$2} /^LH:/{lh+=$2} END{print lh, lf}' "$filtered")
echo "coverage (hand-written): $hit/$total"
[ "$total" -gt 0 ] || { echo "coverage: no executable lines after exclusions" >&2; exit 1; }

pct="$(awk -v h="$hit" -v t="$total" 'BEGIN{printf "%.4f", (t>0 ? h*100/t : 0)}')"
echo "coverage: ${pct}% (floor ${floor}%)"
if ! awk -v p="$pct" -v f="$floor" 'BEGIN{ exit (p+0 < f+0) ? 1 : 0 }'; then
  echo "coverage: FAIL - below floor ${floor}%" >&2
  exit 1
fi
echo "coverage: PASS"
#!/usr/bin/env bash
# Fail-closed line-coverage gate for zuraffa_webview.
#
# Exits non-zero when the coverage report is missing, holds no executable
# lines, or falls below the committed floor in coverage-floor.txt
# (ratchet-only: the floor never decreases, so a drop fails the gate).
#
# Scope matches the measurement: lib/ hand-written Dart, excluding generated
# (*.g.dart, *.zorphy.dart, *.g.theme.dart, generated domain/usecases/),
# webview_platform_surface.dart and webview_windows_*.dart — per AGENTS.md the
# platform surface and the Windows/Linux Dart hosts cannot execute on the VM
# gate and are validated on their own runners.
set -euo pipefail

report="${1:-coverage/lcov.info}"
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
floor_file="$repo_root/coverage-floor.txt"

fail() { echo "coverage: FAIL - $*" >&2; exit 1; }

[ -f "$report" ] || fail "coverage report '$report' not found"
[ -f "$floor_file" ] || fail "coverage floor '$floor_file' not found"

floor_percent="$(sed -n 's/^floor_percent=//p' "$floor_file" | head -n1 | tr -d '[:space:]')"
# Strict numeric pattern: digits with an optional single 1-2dp fraction.
# Rejects multi-dot values like `1.2.3`/`..` that awk would silently misparse
# as a smaller floor — fail-open in a gate that must fail closed.
if ! [[ "$floor_percent" =~ ^[0-9]+(\.[0-9]{1,2})?$ ]]; then
  fail "coverage floor unreadable in $floor_file (expected 'floor_percent=<number>')"
fi

exclude='(\.zorphy\.dart|\.g\.dart|/domain/usecases/|webview_platform_surface\.dart|webview_windows_[a-z_]+\.dart)'

filtered="$(mktemp)"
trap 'rm -f "$filtered"' EXIT
awk -v exclude="$exclude" '
  /^SF:/ { file=$0; sub(/^SF:/, "", file); keep = (file !~ exclude) }
  keep { print }
  /^end_of_record/ { keep = 1 }
' "$report" > "$filtered"

read -r hit total < <(awk -F: '/^LF:/{lf+=$2} /^LH:/{lh+=$2} END{print lh, lf}' "$filtered")

[ "$total" -gt 0 ] || fail "no executable lines in the filtered report (total == 0)"

# Integer-hundredths comparison (exact — no float rounding):
#   floor_h = floor_percent * 100 (exact: the floor is at most 2dp),
#   meas_h  = trunc(hit/total*10000) = trunc(measured% * 100).
# Because floor_h is an integer, meas_h < floor_h  <=>  measured% < floor%.
read -r floor_h meas_h < <(awk -v hit="$hit" -v total="$total" -v floor="$floor_percent" 'BEGIN{
  printf "%d %d\n", int(floor * 100 + 0.5), int(hit * 10000 / total);
}')
measured="$(awk -v h="$meas_h" 'BEGIN{printf "%.2f", h / 100}')"
echo "coverage: $hit/$total lines (${measured}% measured vs ${floor_percent}% floor)"

if [ "$meas_h" -lt "$floor_h" ]; then
  echo "coverage: FAIL - below floor ${floor_percent}% (measured ${measured}%)" >&2
  awk -F: '/^SF:/{f=$2} /^LF:/{lf=$2} /^LH:/{lh=$2; if(lf>lh) print "  " f ": " lh "/" lf}' "$filtered" >&2
  exit 1
fi

echo "coverage: PASS"

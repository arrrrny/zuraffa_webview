#!/usr/bin/env bash
set -euo pipefail

report="${1:-coverage/lcov.info}"
exclude='(\.zorphy\.dart|\.g\.dart|/domain/usecases/|webview_platform_surface\.dart|webview_windows_content_host\.dart|webview_cef_content_host\.dart)'

filtered="$(mktemp)"
trap 'rm -f "$filtered"' EXIT
awk -v exclude="$exclude" '
  /^SF:/ { file=$0; sub(/^SF:/, "", file); keep = (file !~ exclude) }
  keep { print }
  /^end_of_record/ { keep = 1 }
' "$report" > "$filtered"

read -r hit total < <(awk -F: '/^LF:/{lf+=$2} /^LH:/{lh+=$2} END{print lh, lf}' "$filtered")
echo "coverage (hand-written): $hit/$total"
[ "$total" -gt 0 ] || { echo "coverage: no lines" >&2; exit 1; }
if [ "$hit" -ne "$total" ]; then
  echo "coverage: FAIL - required 100%" >&2
  awk -F: '/^SF:/{f=$2} /^LF:/{lf=$2} /^LH:/{lh=$2; if(lf>lh) print "  " f ": " lh "/" lf}' "$filtered" >&2
  exit 1
fi
echo "coverage: PASS"

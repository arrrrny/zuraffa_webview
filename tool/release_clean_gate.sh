#!/usr/bin/env bash
# Fleet RELEASE GATE - simulate CI on a pristine clone of the release commit
# before a push or a publish. A release is proven only by CI's clean checkout,
# never by the maintainer's working tree (see ~/.agents/AGENTS.md).
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d "${TMPDIR:-/tmp}/issue-44-release-gate.XXXXXX")"
trap 'rm -rf "$work"' EXIT

echo "release gate: cloning the release commit into $work"
git clone --quiet "$root" "$work/zuraffa_webview"
cd "$work/zuraffa_webview"

if [ -f pubspec_overrides.yaml ]; then
  echo "release gate: pubspec_overrides.yaml is committed - a release resolves from pub.dev only" >&2
  exit 1
fi

version="$(sed -n 's/^version:[[:space:]]*//p' pubspec.yaml | head -1)"
echo "release gate: version $version"
if ! grep -qE "^## ${version//./\\.}([[:space:]]|$)" CHANGELOG.md; then
  echo "release gate: version $version has no CHANGELOG.md section" >&2
  exit 1
fi

flutter pub get --enforce-lockfile
(cd example && flutter pub get --enforce-lockfile)

dart format --output=none --set-exit-if-changed lib test tool hooks
(cd example && dart format --output=none --set-exit-if-changed lib integration_test)

flutter analyze --no-fatal-infos
(cd example && flutter analyze --no-fatal-infos)

flutter test --concurrency=2
flutter test --coverage --concurrency=2
bash tool/check_coverage.sh
bash tool/check_provenance.sh

echo "release gate: PASS ($version)"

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
version_re="$(printf '%s' "$version" | sed 's/[][\.^$*+?(){}|]/\\&/g')"
if ! grep -qE "^## ${version_re}([[:space:]]|$)" CHANGELOG.md; then
  echo "release gate: version $version has no CHANGELOG.md section" >&2
  exit 1
fi

flutter pub get --enforce-lockfile
(cd example && flutter pub get --enforce-lockfile)

# Call the sip definitions instead of restating them: the gate cannot drift
# from CI or from what a developer runs locally.
sip run format check
sip run analyze
sip run test
sip run coverage
sip run provenance

echo "release gate: PASS ($version)"

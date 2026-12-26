#!/bin/sh
# gate-timeout: 7200
# local_ci.sh — this repo's CI gate adapter. The engine is zuraffa_ci; this
# script only makes sure it is installed, then hands every argument and the
# exit code straight to it (0 pass, 1 failed, 2 config, 3 inconclusive, 4 hung).
set -eu
ZURAFFA_CI_VERSION="${ZURAFFA_CI_VERSION:-^1.5.7}"
PATH="${PUB_CACHE:-$HOME/.pub-cache}/bin:$PATH"
export PATH
. "$(dirname "$0")/zci_engine.sh"
zci_engine_guard || exit 2
if command -v local_ci >/dev/null 2>&1; then exec local_ci "$@"; fi
exec zci "$@"

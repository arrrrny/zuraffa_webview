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
# #281: the Coverage step needs more than the engine's default 45m per-step
# ceiling on 2-core merge-lane hosts, which truncated the full-coverage gate
# (SIGTERM at 2700s). Raise the default per-step ceiling unless the caller
# passes one explicitly; STEP_TIMEOUT overrides the default.
case " $* " in
  *" --step-timeout "*|*" --timeout "*|*" --step-timeout="*|*" --timeout="*) ;;
  *) set -- --step-timeout "${STEP_TIMEOUT:-90m}" "$@" ;;
esac
if command -v local_ci >/dev/null 2>&1; then exec local_ci "$@"; fi
exec zci "$@"

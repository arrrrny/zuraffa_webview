<!-- fleet-agents-pointer:begin -->
# ⚠️ FLEET RULES — LOAD ~/.agents/AGENTS.md FIRST

Before applying any rule in this file, load and follow `~/.agents/AGENTS.md` —
the fleet-level rules file every machine carries (synced from
`arrrrny/skills`, the single source of truth, by `sync-skills` inside
`kimi-code-update`, 3x/day). It owns the fleet-wide HARD RULES: the
skills-sync rule, the English-only response rule, the GitHub account spelling
(`arrrrny` = a + exactly 4 r's + ny), and the machine bootstrap contract
(`arrrrny/scripts` + `arrrrny/skills`). Where this file and the fleet file
disagree, the fleet file wins unless this file is MORE restrictive.
<!-- fleet-agents-pointer:end -->

<!-- misfire-rule:begin -->
## ZURAFFA MISFIRE RULE (HARD, NON-NEGOTIABLE — HARDCODED TOP RULE)

**On ANY misfire (test failure, compilation error, runtime crash, unexpected output) related to zuraffa:**

1. **STOP IMMEDIATELY** on the first misfire.
2. **Report the issue** to zuraffa GitHub (`arrrrny/zuraffa`) with: the command that failed, expected vs actual output, and root cause.
3. **Continue with a workaround** to make the task pass (e.g., skip the failing test, use an alternative approach, or mock the failing component).
4. **Track the workaround rigidly** in the git-tracked `.workarounds/<slug>/workaround.md` folder (prefer `/skill:speckit-workaround-record`) with **why** (the misfire + root cause), **what** (exact files, lines, symbols, or skipped tests changed), the **opened GitHub issue link**, the **proper implementation plan**, and **exit criteria** — AND add an inline `WORKAROUND(<slug>): <issue-url> — .workarounds/<slug>/workaround.md` comment at every workaround site in the code.

**On ANY misfire related to the repo itself (not zuraffa):**

1. **STOP IMMEDIATELY** on the first misfire.
2. **Report the issue** to the repo's GitHub with full details.
3. **Continue with a workaround** to make the task pass.
4. **Track the workaround rigidly** in the git-tracked `.workarounds/<slug>/workaround.md` folder (prefer `/skill:speckit-workaround-record`) with **why**, **what**, the **opened GitHub issue link**, the **proper implementation plan**, and **exit criteria** — AND add an inline `WORKAROUND(<slug>): <issue-url> — .workarounds/<slug>/workaround.md` comment at every workaround site in the code.

When the upstream/tracking issue is resolved, remove the workaround and land the proper implementation with `/skill:workaround-whole <slug>`.

This rule takes precedence over all other rules. Never skip a misfire, rationalize it away, or leave an untracked workaround in code.
<!-- misfire-rule:end -->

# AGENTS.md — Zuraffa WebView

**Audience**: AI coding agents. Read this before editing code.

## What this repository is

`zuraffa_webview` is an enterprise-grade Flutter WebView plugin built on
Zuraffa 8 and Zorphy 3.x with Clean Architecture and SOLID boundaries. It is a
greenfield rewrite: no compatibility with `zikzak_inappwebview` is required.

Read `.specify/memory/constitution.md` for the non-negotiable principles and
`specs/001-webview-platform-core/spec.md` for the first feature.

## Toolchain

The latest prerelease toolchain is used. Upstream defects that still require a
documented workaround are listed in [TOOLCHAIN.md](TOOLCHAIN.md); read it before
running `zfa`.

Quick version:

```bash
PATH="$HOME/.pub-cache/bin:$PATH" zfa <command>   # avoid the stale ~/.local/bin/zfa
flutter pub get
flutter test --concurrency=2
flutter analyze
```

## Platform hosts

| Platform | Host | Where |
| --- | --- | --- |
| Android | Kotlin | `android/src/main/kotlin/...` |
| iOS / macOS | Swift (SPM) | `ios/`, `macos/` |
| Web | iframe DOM | `lib/src/data/platforms/web/` |
| Windows | Dart over `webview_windows` (WebView2) | `lib/src/data/platforms/windows/` |
| Linux | WebKitGTK (C++ host + Dart channel adapter) | `linux/webview_host.cc`, `lib/src/data/platforms/linux/` |

The Windows and Linux Dart hosts and the platform surface cannot run on a macOS
development machine: they are excluded from the coverage gate and must be
validated on their own runner. The shared port contract for both runs in CI on
`windows-latest` and `ubuntu-latest`.

## Hard rules

- Entities and value objects are Zorphy-generated only; never hand-write them.
- Behaviors are generated Zuraffa use cases (`zfa make`), never hand-rolled
  application layers.
- TDD is mandatory and line coverage is 100%.
- On any misfire: stop, report the upstream issue with evidence, then apply a
  documented workaround and continue.
- English only in every artifact.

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

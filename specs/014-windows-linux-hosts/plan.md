# Implementation Plan: Windows and Linux Hosts

**Feature**: `014-windows-linux-hosts` · **Branch**: `feat/issue-25` ·
**Tracking issue**: [#25](https://github.com/arrrrny/zuraffa_webview/issues/25)

## Context

The Windows host already speaks WebView2 through `webview_windows`, and the
Linux side was a placeholder: a channel adapter whose descriptor declared no
operation because the native host was the `flutter create` template. This
change completes both hosts to the shared port contract and adds the CI jobs
that run that contract on their own runners.

## Approach

1. **Windows (Dart over WebView2).** `WebviewWindowsContentHost` now serves the
   full contract it can: history navigation and a recorded history, page info,
   origin-based reload, settings, user scripts and the outgoing bridge. Cookie
   reads/writes stay undeclared because the wrapper does not expose them (only
   clearing). A missing WebView2 Runtime is a typed `webview.unsupported`
   failure with installation guidance (FR-004). Pure script/decoding helpers
   live in `webview2_scripts.dart` so they are unit tested on any host.
2. **Linux (native WebKitGTK host).** `linux/webview_host.cc` answers the
   `dev.zuraffa.webview/linux` channel with the same versioned envelope as the
   macOS host, over WebKitGTK 4.1: views, navigation, JavaScript, cookies,
   storage, history, page info, user scripts, settings and engine events. The
   reply values are the same shapes the Dart channel host already decodes.
   JavaScript container results cross as a tagged JSON string
   (`__zuraffaJson`) that the Dart host decodes back to its Dart shape.
3. **Descriptor parity (FR-003, SC-002).** The Dart descriptor and the native
   registry are checked against each other: `WebViewHostOperations()` in C++ is
   the single native list, and `linux_descriptor_drift_test.dart` reads it and
   compares it with `linuxWebViewCapabilities()`. A one-sided edit fails on
   both sides (the native gtest pins the size).
4. **CI (FR-005, US3).** `contract-windows` on `windows-latest` and
   `contract-linux` on `ubuntu-latest` run the shared port contract for their
   adapter plus the platform matrix; the Linux build job installs
   `libwebkit2gtk-4.1-dev`.

## Constraints and decisions

- The native C++ host cannot be compiled on this development host (no GTK or
  WebKitGTK development packages, no C++ toolchain); the Linux CI build job is
  its compiler, exactly as the spec's FR-006 requires for platform evidence.
  The Dart half of both hosts is fully verified here.
- Windows and Linux embed differently: Windows embeds through
  `webview_windows`, Linux runs a headless WebKitGTK engine
  (`supportsEmbedded: false` until the widget surface is wired).
- Capture and interception are not implemented on either host and are
  declared false; the bridge is one-way (outgoing) so `supportsBridge` is
  false on Linux.

## Verification

| Gate | Command |
| --- | --- |
| Full suite | `flutter test --concurrency=2` |
| Coverage (100%) | `flutter test --coverage --concurrency=2 && bash tool/check_coverage.sh` |
| Analyzer | `flutter analyze --no-fatal-infos` |
| Provenance | `bash tool/check_provenance.sh` |
| Windows contract (CI) | `flutter test --concurrency=2 test/data/platforms/windows test/data/platforms/platform_matrix_test.dart` |
| Linux contract + drift (CI) | `flutter test --concurrency=2 test/data/platforms/linux test/data/platforms/platform_matrix_test.dart` |
| Native Linux host (CI) | `flutter build linux --debug` in `example/` + native gtest |

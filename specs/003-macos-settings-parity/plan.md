# Implementation Plan: macOS Settings Parity

**Feature**: `003-macos-settings-parity` · **Spec**: [spec.md](./spec.md) ·
**Issue**: [#14](https://github.com/arrrrny/zuraffa_webview/issues/14)

## Summary

The settings surface grows from the legacy 11-field model to the full shared
profile of the reference (153 fields) plus the five subject-only fields, with
documented defaults, validation, precedence, creation/runtime classification
and a typed report, applied through the existing platform port.

## Technical context

- Language: Dart 3.14 / Flutter, Zuraffa 8, Zorphy 3.8.
- Test runner: `flutter test --concurrency=2`; coverage gate
  `tool/check_coverage.sh` (100% of hand-written `lib/`).
- Native host: the macOS Swift plugin (`macos/.../ZuraffaWebviewPlugin.swift`)
  consumes the settings JSON; the Dart side owns all policy.

## Architecture decisions

1. **One generated profile entity.** `WebViewSettingsProfile` is a Zorphy value
   object produced by `zfa make entity` with one nullable field per setting.
   It carries the reference's 153 fields plus `backgroundColor`,
   `debuggingEnabled`, `bridgeEnabled`, `bridgeAllowedOrigins` and
   `captureEnabled`, and provides loss-free `toWire`/`fromWire` (FR-001,
   FR-010, FR-015).
2. **One catalog owns metadata.** `WebViewSettingsCatalog` holds, per setting,
   its kind, concern group, default, bounds or closed values, macOS support and
   creation/runtime mutability, and its precedence winner (FR-002, FR-008,
   FR-013, FR-014). A test asserts the profile entity represents every entry.
3. **The policy plans, the host executes.** `WebViewSettingsPolicy` resolves
   the payload onto the documented defaults, validates it, applies precedence,
   and returns a `SettingsPlan` partitioning the request into applied,
   unsupported and ignored for a platform (FR-003..FR-006, FR-012).
4. **The report rides the handle.** `SettingsReport` (Zorphy value) is carried
   as `WebViewHandle.settingsReportJson`, so creation and runtime updates both
   expose requested/applied/unsupported outcomes without a new port operation
   (FR-007). `WebViewController.settingsReport` decodes it.
5. **The legacy surface is untouched.** `WebViewSettings` keeps its 11 fields
   and `WebViewSettingsPolicy.resolve` keeps its exact legacy behavior
   (FR-011).
6. **The macOS host maps the profile.** Creation settings are applied to
   `WKWebViewConfiguration` before the view exists and the rest to the live
   `WKWebView`; `applySettings` is now a host operation (FR-003, FR-005).

## Project structure

```text
lib/src/data/datasources/
  web_view_settings_catalog.dart      # per-setting metadata
  web_view_settings_policy.dart       # resolve / validate / diff / plan
lib/src/domain/entities/
  web_view_settings_profile/          # generated full profile
  settings_report/                    # generated report value
  web_view_handle/                    # + settingsReportJson
lib/src/presentation/webview/
  webview_controller.dart             # typed settingsReport readback
macos/zuraffa_webview/Sources/.../ZuraffaWebviewPlugin.swift
test/data/datasources/
  web_view_settings_catalog_test.dart
  web_view_settings_policy_profile_test.dart
test/data/platforms/web/web_webview_adapter_test.dart
tool/settings_reference.dart          # regenerates doc/webview-settings.md
```

## Verification

- `flutter analyze` clean; `dart format --set-exit-if-changed` clean.
- `flutter test --concurrency=2` green.
- `flutter test --coverage --concurrency=2` + `tool/check_coverage.sh` at 100%.
- `tool/check_provenance.sh` passes (generated files committed).
- The macOS Swift host compiles in CI's `build-macos` job (not runnable on
  this Linux host).

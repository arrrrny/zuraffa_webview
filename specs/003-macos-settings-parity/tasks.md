# Tasks: macOS Settings Parity

**Feature**: `003-macos-settings-parity` · **Issue**: #14

## Model

- [x] T001 Generate `WebViewSettingsProfile` with the 153 shared settings and
      the five subject-only fields (`zfa make entity`, Zorphy part by
      `build_runner`). [FR-001, FR-010, FR-015]
- [x] T002 Generate `SettingsReport` (platform, applied, unsupported, ignored,
      conflicts, effectiveJson). [FR-007]
- [x] T003 Extend `WebViewHandle` with a nullable `settingsReportJson`.
      [FR-007]
- [x] T004 Build `WebViewSettingsCatalog`: kind, group, default, bounds/closed
      values, macOS support, mutability, precedence winner per setting.
      [FR-002, FR-008, FR-013, FR-014]

## Policy

- [x] T005 Resolve a payload onto the documented defaults and validate every
      supplied value with a typed error naming the field and range. [FR-008]
- [x] T006 Apply precedence and report each conflict; the restrictive setting
      wins. [FR-014]
- [x] T007 Plan a payload for a platform: applied, unsupported, ignored
      (creation-only at runtime), with the values to send. [FR-003..FR-006,
      FR-012]
- [x] T008 Keep the legacy 11-field `resolve` and `diff` semantics. [FR-011]

## Integration

- [x] T009 `HostWebViewAdapter.createView` sends the planned creation payload
      and returns the report on the handle. [FR-003, FR-007]
- [x] T010 `HostWebViewAdapter.applySettings` merges onto the previous profile,
      sends only runtime-mutable changes, and returns the report. [FR-005,
      FR-006]
- [x] T011 `WebViewController.settingsReport` exposes the latest report.
      [FR-007]
- [x] T012 macOS Swift host: apply configuration settings before `WKWebView`
      creation, live settings after it, and serve `applySettings`. [FR-003,
      FR-005]

## Evidence

- [x] T013 Catalog tests: 158 unique settings, every default validates, every
      field is represented by the profile entity, default profile round-trips.
      [SC-001, SC-003]
- [x] T014 Policy tests: every setting classified exactly once at creation,
      split by mutability at runtime, all precedence rules, typed validation,
      merge semantics. [SC-002, SC-004]
- [x] T015 Adapter tests: create reports applied/unsupported, runtime
      creation-only is reported and not sent, a settings change does not
      cancel an in-flight load. [SC-005]
- [x] T016 Generate `doc/webview-settings.md` from the catalog. [FR-013]
- [x] T017 `flutter analyze`, `dart format`, full suite and the 100% coverage
      gate. [SC-006]

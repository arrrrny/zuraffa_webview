---

description: "Task list for macOS cookie, storage and profile parity"

---

# Tasks: macOS Cookie, Storage and Profile Parity

**Input**: Design documents from `specs/005-macos-cookie-storage-profile-parity/`

**Prerequisites**: plan.md, spec.md

**Tests**: TDD is mandatory in this repository (constitution IV). No
implementation task started before its failing test was observed red. Behavior
ids (`[U3]`, `[A1]`) come from `tdd/test-list.md`.

## Phase 1: Setup

- [X] T001 Record the green baseline: `flutter test --concurrency=2` -> 496 passed, 26 skipped (cycle-log baseline)
- [X] T002 Confirm the toolchain: Flutter 3.50.1 / Dart 3.14 on macOS, Xcode 26.5 SDK for the Swift host

## Phase 2: Foundational

- [X] T003 Resolve a profile to a platform store key at `lib/src/data/datasources/profile_store_registry.dart` [U1]-[U6]

## Phase 3: US2 - Profiles (P1)

- [X] T004 Add `incognito` and the registry to `WebViewController.create` / `createHeadless`, with a typed empty-name refusal [A6]-[A9]
- [X] T005 Pass `incognito` through `WebView` at `lib/src/presentation/webview/webview_widget.dart` [A9]
- [X] T006 Use a non-persistent `WKWebsiteDataStore` for `incognito:` profiles in the macOS host [A8]
- [X] T007 Export the registry from `lib/zuraffa_webview.dart`

## Phase 4: US1 - Cookie manager (P1)

- [X] T008 Inject a clock into `HostWebViewAdapter` and filter expired cookies from `readCookies` [A1], [A2], [U7]
- [X] T009 Validate cookie name, domain, path, expiry and SameSite=None+Secure before the host [A15], [U8]-[U12]
- [X] T010 Require an absolute cookie URL (scheme + host) [A15], [U13]
- [X] T011 Map every cookie attribute and same-site variant on read [A1], [U14], [U15]
- [X] T012 Refuse cookie and storage operations on a disposed view [A14], [U16]
- [X] T013 Set HTTP-only/same-site and filter expired cookies on the Swift host [A3], [A4]

## Phase 5: US3 - Web storage manager (P2)

- [X] T014 Add the four manager operations to `WebViewPlatformPort` and `WebViewContentHost` [A10]-[A13]
- [X] T015 Implement the manager in `HostWebViewAdapter`: area/origin validation, normalization, dedupe/sort, payload mapping [U17]-[U24]
- [X] T016 Forward the manager operations on the method channel [U25]
- [X] T017 Expose the manager on `WebViewController` [U26]
- [X] T018 Answer typed unsupported from the Web and Windows hosts (capabilities do not declare the operations)
- [X] T019 Implement the manager over `WKWebsiteDataStore` in the macOS host: origin records, temporary foreign-origin page, origin/all removal [A10]-[A13]
- [X] T020 Declare the four operations in the macOS capability descriptor [A17]

## Phase 6: Verification

- [X] T021 `dart format` and `flutter analyze` clean on the touched paths (`No issues found!`)
- [X] T022 Full suite green: `flutter test --coverage --concurrency=2` -> 554 passed, 26 skipped
- [X] T023 Coverage gate: `bash tool/check_coverage.sh` -> `coverage (hand-written): 1972/1972`, `coverage: PASS`
- [X] T024 Swift host typechecks: `xcrun swiftc -typecheck ...` -> only the pre-existing `createArgsCodec` optionality warning
- [X] T025 Open the PR with red/green evidence and acceptance parity

# Implementation Plan: macOS Cookie, Storage and Profile Parity

**Branch**: `feat/issue-16` | **Date**: 2026-12-14 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `specs/005-macos-cookie-storage-profile-parity/spec.md`

## Summary

Bring the cookie manager, browser profiles and the web storage manager to
zikzak_inappwebview parity on macOS. The Dart core gains: profile store-key
resolution (named profiles persist, incognito profiles never do), cookie
validation and expiry filtering at the adapter boundary, and four storage
manager operations (list origins, read one origin, delete one origin, delete
all). The macOS Swift host gains: a non-persistent store for incognito
profiles, HTTP-only/same-site cookie attributes with expiry filtering, and the
storage manager over `WKWebsiteDataStore`.

## Technical Context

**Language/Version**: Dart 3.14 (Flutter 3.50), Swift 5.9

**Primary Dependencies**: `zuraffa_core`/`zuraffa_flutter` 8.0.0-dev, Zorphy 3.8,
`plugin_platform_interface`, WebKit (`WKWebView`, `WKHTTPCookieStore`,
`WKWebsiteDataStore`)

**Storage**: The platform's persistent store is the source of truth
(`WKWebsiteDataStore`); the app keeps no parallel cookie jar.

**Testing**: `flutter_test` (`flutter test --concurrency=2`), Swift host
validated by compiling against the macOS SDK

**Target Platform**: Flutter plugin (macOS host implemented here; the port is
shared by Android, iOS, Web, Windows and Linux)

**Project Type**: library (Flutter federated-style plugin, single package)

**Performance**: no runtime budget is part of this spec; operations are one
channel round-trip

**Constraints**: 100% line coverage of hand-written Dart; no generated code
hand-edited; TDD (red before green)

**Scale/Scope**: 3 user stories, 15 functional requirements, 6 success criteria

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Gate | Status | Evidence |
| --- | --- | --- |
| I. Clean Architecture boundaries | PASS | Port owns the interface (`webview_platform_port.dart`); the adapter maps, the host transports |
| II. Zorphy-generated entities | PASS | No new entity was hand-written; existing generated intents/entities are untouched |
| III. Zuraffa use cases for behaviors | PASS | The four manager operations extend the existing port operation class (`clearCookies` precedent, 001 FR-022); no application layer was hand-rolled |
| IV. Test-first, 100% coverage | PASS | Red evidence in `tdd/cycle-log.md`; coverage gate re-run before the PR |
| V. English only | PASS | Every artifact is English |
| VI. No generated code edited | PASS | `.zorphy.dart` files untouched |

## Project Structure

### Documentation (this feature)

```text
specs/005-macos-cookie-storage-profile-parity/
├── plan.md              # This file
├── spec.md              # Input specification
├── checklists/
│   └── requirements.md
├── tasks.md             # Implementation tasks
└── tdd/
    ├── test-list.md     # Behavior list
    ├── cycle-log.md     # Red/green evidence
    └── verification.md  # Final audit
```

### Source Code (repository root)

```text
lib/src/
├── data/
│   ├── datasources/
│   │   └── profile_store_registry.dart          # NEW: profile -> store key
│   └── platforms/
│       ├── host_webview_adapter.dart            # cookie validation/expiry, storage manager
│       ├── webview_content_host.dart            # host seam: storage manager
│       ├── channel/method_channel_webview_content_host.dart
│       ├── macos/macos_webview_adapter.dart     # capability descriptor
│       ├── web/dom_web_content_host.dart        # typed unsupported
│       └── windows/webview_windows_content_host.dart
├── domain/ports/webview_platform_port.dart      # port: storage manager
└── presentation/webview/
    ├── webview_controller.dart                 # profile resolution + manager API
    └── webview_widget.dart                    # incognito pass-through

macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift

test/
├── data/datasources/profile_store_registry_test.dart
├── data/platforms/host_webview_adapter_cookie_parity_test.dart
├── data/platforms/host_webview_adapter_storage_manager_test.dart
├── data/platforms/channel/method_channel_web_content_host_test.dart
└── presentation/webview/
    ├── webview_profile_test.dart
    └── webview_controller_storage_manager_test.dart
```

## Design Decisions

1. **Profile identity is a store key, resolved in Dart.** A named profile's key
   is its name, so `WKWebsiteDataStore(forIdentifier:)` finds the same data
   after a restart. An incognito profile's key is
   `incognito:<name>:<process nonce>`: views of one profile share it in the
   process, and a restart gets a fresh key. The key prefix is the contract the
   native host reads to pick `.nonPersistent()`.
2. **Cookie policy is enforced before the platform.** The adapter validates
   name, domain, path, expiry and `SameSite=None`+`Secure` (FR-014) and filters
   expired cookies from reads at an injected clock (FR-004). The native host
   repeats both as defense in depth.
3. **The storage manager extends the port operation class, not the durable
   intents.** 001 FR-023 fixes the origin guard on `read/write/clearStorage`
   intents, and 005 FR-015 keeps their semantics. Manager operations
   (`listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`,
   `deleteAllStorage`) follow the existing `clearCookies` port-op precedent, so
   the origin guard stays intact.
4. **Origins are normalized at the boundary.** `scheme://host[:port]` only
   (no path, query or fragment), so the native side compares exact origins and
   enumeration de-duplicates and sorts deterministically (SC-004).
5. **Foreign-origin reads on macOS load a temporary page in the profile's data
   store.** `localStorage` is not readable for another origin from the current
   page; the host opens a short-lived `WKWebView` on that origin, reads, and
   discards it. Session storage remains per-view.

## Complexity Tracking

No constitution violations.

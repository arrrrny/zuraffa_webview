---
feature: 005-macos-cookie-storage-profile-parity
loop: outside-in
profile: .specify/memory/tdd-profile.md
spec_criteria: 13
planned_at: f486394
updated_at: f486394
suite_baseline: green
---

# Test List: macOS Cookie, Storage and Profile Parity

Every line is one behavior phrased as an observable result. `A*` is the outer loop (one per
acceptance scenario in `spec.md`), `U*` the inner loop (one per component rule). Ids are stable
forever. The full suite baseline at planning time: 496 passed, 26 skipped (green).

Hosting note: the profile's acceptance runner needs a device, so the outer loop is hosted by
`flutter_test` against the composed controller/adapter with recording fakes, and the native Swift
host is validated by compiling it against the macOS SDK (it has no Dart-observable unit).

## Outer loop: acceptance behaviors

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| A1 | A cookie set with a future expiry reads back with every attribute | US1-AC1 | example | DONE | `test/data/platforms/host_webview_adapter_cookie_parity_test.dart` |
| A2 | An expired cookie is absent from a read | US1-AC2 | example | DONE | same |
| A3 | An HTTP-only cookie is mapped as HTTP-only for the app | US1-AC3 | contract | DONE | same + Swift `HttpOnly` property |
| A4 | Deleting one same-name cookie on a path leaves the other | US1-AC4 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` + Swift path filter |
| A5 | Clearing all cookies leaves no cookie for any URL | US1-AC5 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| A6 | Two named profiles never share a store key | US2-AC1 | example | DONE | `test/presentation/webview/webview_profile_test.dart` |
| A7 | A named profile keeps its key across a restart | US2-AC2 | example | DONE | same |
| A8 | An incognito profile gets a fresh key after a restart | US2-AC3 | example | DONE | same |
| A9 | Concurrent views of one profile share a key | US2-AC4 | example | DONE | same + `profile_store_registry_test.dart` |
| A10 | Listed origins appear exactly once | US3-AC1 | example | DONE | `test/data/platforms/host_webview_adapter_storage_manager_test.dart` |
| A11 | Reading an origin returns every key/value pair | US3-AC2 | example | DONE | same |
| A12 | Deleting an origin removes its data | US3-AC3 | example | DONE | same + Swift `removeData` |
| A13 | Deleting all data empties the origin list | US3-AC4 | example | DONE | same |
| A14 | Cookie and storage operations refuse a disposed view with `webview.disposed` | FR-013 | example | DONE | cookie parity + storage manager tests |
| A15 | Invalid URLs and cookie attributes are refused before the platform | FR-014 | example | DONE | cookie parity test |
| A16 | Host failures surface typed with their code | FR-012 | example | DONE | storage manager test |
| A17 | The macOS adapter declares the manager operations | FR-009..FR-011 | contract | DONE | `test/data/platforms/macos/macos_webview_adapter_test.dart` |

## Inner loop: unit behaviors

### `lib/src/data/datasources/profile_store_registry.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U1 | A named profile resolves to its name | FR-006, FR-007 | example | DONE | `test/data/datasources/profile_store_registry_test.dart` |
| U2 | A named key is stable across registries (restart) | FR-007 | example | DONE | same |
| U3 | Two named profiles differ | FR-006 | example | DONE | same |
| U4 | An incognito key is ephemeral, not the name | FR-008 | example | DONE | same |
| U5 | An incognito key differs after a restart | FR-008 | example | DONE | same |
| U6 | Concurrent incognito views share a key | FR-006 | example | DONE | same |
| U7 | Two incognito profiles differ | FR-006 | example | DONE | same |
| U8 | Incognito and named keys never collide | FR-008 | example | DONE | same |
| U9 | An empty profile name is refused | FR-014 | example | DONE | same |
| U10 | Default registries get distinct nonces | FR-008 | example | DONE | same |
| U11 | The shared registry is stable per process | FR-006 | example | DONE | same |

### `lib/src/data/platforms/host_webview_adapter.dart` - cookies

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U12 | Expiry boundary: past and now drop, future and session stay | FR-004 | example | DONE | cookie parity test |
| U13 | Every attribute is mapped on read | FR-002 | example | DONE | same |
| U14 | Same-site variants map exhaustively, unknown is unspecified | FR-002 | example | DONE | same |
| U15 | Set forwards name, value, domain, path, expiry, secure, HTTP-only, same-site | FR-001 | example | DONE | same |
| U16 | Set refuses an empty name, empty domain, bad path, bad expiry, SameSite=None without Secure | FR-014, FR-005 | example | DONE | same |
| U17 | Read requires an absolute URL | FR-014 | example | DONE | same |
| U18 | Cookie and storage operations refuse a disposed view | FR-013 | example | DONE | same |

### `lib/src/data/platforms/host_webview_adapter.dart` - storage manager

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U19 | Origins are de-duplicated and sorted | FR-009, SC-004 | example | DONE | storage manager test |
| U20 | A null area is forwarded as every area | FR-009 | example | DONE | same |
| U21 | An unknown area is refused before the host | FR-014 | example | DONE | same |
| U22 | A non-list reply degrades to empty | FR-009 | example | DONE | same |
| U23 | Origin data maps to a typed snapshot | FR-010 | example | DONE | same |
| U24 | The origin is normalized before the host | FR-010 | example | DONE | same |
| U25 | A malformed origin is refused before the host | FR-014 | example | DONE | same |
| U26 | An origin with a path is refused | FR-014 | example | DONE | same |
| U27 | An unknown area is refused on read | FR-014 | example | DONE | same |
| U28 | A malformed storage payload is typed | FR-012 | example | DONE | same |
| U29 | Delete forwards origin and area once | FR-011 | example | DONE | same |
| U30 | Delete refuses a malformed origin | FR-014 | example | DONE | same |
| U31 | Delete-all reaches the host once | FR-011 | example | DONE | same |
| U32 | All four refuse a disposed view | FR-013 | example | DONE | same |
| U33 | All four refuse typed when the host lacks them | FR-012 | example | DONE | same |
| U34 | A host failure keeps its code | FR-012 | example | DONE | same |
| U35 | A query or fragment disqualifies an origin | FR-014 | example | DONE | same |
| U36 | A map reply and a scalar reply map correctly | FR-010 | example | DONE | same |
| U37 | Delete refuses an unknown area | FR-014 | example | DONE | same |
| U38 | The channel forwards the four payloads | FR-009..FR-011 | contract | DONE | `test/data/platforms/channel/method_channel_web_content_host_test.dart` |
| U39 | The controller forwards the four calls | FR-009..FR-011 | example | DONE | `test/presentation/webview/webview_controller_storage_manager_test.dart` |
| U40 | A disposed controller refuses all four | FR-013 | example | DONE | same |

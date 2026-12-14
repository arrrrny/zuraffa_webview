---
feature: 002-macos-navigation-history-parity
loop: outside-in
profile: .specify/memory/tdd-profile.md
spec_criteria: 18
planned_at: 0909a51
updated_at: 0909a51
suite_baseline: green
---

# Test List: macOS Navigation and History Parity

Every line is one behavior phrased as an observable result. `A*` is the outer loop (one per
acceptance scenario in `spec.md`), `U*` the inner loop (one per component rule). Ids are stable
forever. The full suite baseline at planning time: 439 passed, 22 skipped (green).

Hosting note: the profile's acceptance runner needs a device (`cd example && flutter test
integration_test/{file} -d <device>`), so the outer loop here is hosted by `flutter_test` against
the composed controller + recording port and by the macOS adapter contract suite. The native
Swift host is validated by `flutter build macos`; it has no Dart-observable unit.

## Outer loop: acceptance behaviors

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| A1 | Going to a valid history index sends exactly one command carrying that index and the reported navigation state reflects the new entry | US1-AC1 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| A2 | Reading the back-forward list returns every entry in order with index, URL and title, plus the current index | US1-AC2 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| A3 | Reloading from origin sends exactly one command distinct from a plain reload | US1-AC3 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| A4 | Going to index 7 or -3 on a three-entry history fails typed with `webview.invalidRequest` and sends nothing | US1-AC4 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| A5 | Go-to, history read and reload-from-origin all fail typed with `webview.disposed` after disposal | US1-AC5 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| A6 | A redirected page reports a current URL that differs from its original URL | US2-AC1 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| A7 | A mixed-content page reports secure content false while an all-HTTPS page reports true | US2-AC2 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| A8 | A loading page reports progress between 0 and 1 and the loading flag true | US2-AC3 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| A9 | A page that never loaded reports empty URL and title, zero progress and a false secure flag | US2-AC4 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| A10 | Reading page metadata after disposal fails typed with `webview.disposed` | US2-AC5 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| A11 | An engine title change reaches the developer as a typed title event carrying that title | US3-AC1 | example | DONE | `test/presentation/webview/webview_controller_events_test.dart` |
| A12 | An engine URL change reaches the developer as a typed URL event carrying the new URL | US3-AC2 | example | DONE | `test/presentation/webview/webview_controller_events_test.dart` |
| A13 | An engine visited-history update reaches the developer as an event with the updated back/forward availability | US3-AC3 | example | DONE | `test/presentation/webview/webview_controller_events_test.dart` |
| A14 | No page-state event is delivered after the view is disposed | US3-AC4 | example | DONE | `test/presentation/webview/webview_controller_events_test.dart` |
| A15 | The macOS adapter declares and passes the shared contract for all four operations | US4-AC1 | contract | DONE | `test/data/platforms/macos/macos_webview_adapter_test.dart` |
| A16 | An adapter that does not support `goToHistoryEntry` fails typed with `webview.unsupported` naming the operation | US4-AC2 | contract | DONE | `test/data/platforms/host_webview_adapter_test.dart` |
| A17 | The macOS adapter answers history and metadata ops from the host reply without fabricating values | US4-AC3 | contract | DONE | `test/data/platforms/macos/macos_webview_adapter_test.dart` |
| A18 | A native failure surfaces as a typed domain error preserving the original code for diagnostics | US4-AC4 | example | DONE | `test/data/platforms/host_webview_adapter_test.dart` |

## Inner loop: unit behaviors

### `lib/src/domain/entities/web_history_entry/web_history_entry.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U1 | Carries index, URL, title and current flag, and `copyWith` produces a new value with exactly one field changed | FR-003 | example | DONE | `test/domain/entities/web_history_entry/web_history_entry_invariants_test.dart` |
| U2 | Two entries differing only in title are not equal | FR-003 | example | DONE | `test/domain/entities/web_history_entry/web_history_entry_invariants_test.dart` |
| U3 | Accepts a null URL and a null title | FR-003 | example | DONE | `test/domain/entities/web_history_entry/web_history_entry_invariants_test.dart` |

### `lib/src/domain/entities/web_history/web_history.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U4 | An empty history reports current index -1 and no entries | FR-003 | example | DONE | `test/domain/entities/web_history/web_history_invariants_test.dart` |
| U5 | Entries preserve engine order and exactly one is marked current | FR-003 | example | DONE | `test/domain/entities/web_history/web_history_invariants_test.dart` |
| U6 | Two histories are equal only when current index and entries are equal | FR-003 | example | DONE | `test/domain/entities/web_history/web_history_invariants_test.dart` |

### `lib/src/domain/entities/page_info/page_info.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U7 | Defaults are null URLs and title, zero progress, not loading and not secure | FR-006, FR-007 | example | DONE | `test/domain/entities/page_info/page_info_invariants_test.dart` |
| U8 | Carries all six fields and `copyWith` changes exactly one | FR-006 | example | DONE | `test/domain/entities/page_info/page_info_invariants_test.dart` |
| U9 | Progress 0.0 and 1.0 are preserved and distinct | FR-006 | example | DONE | `test/domain/entities/page_info/page_info_invariants_test.dart` |

### `lib/src/domain/entities/web_view_event/web_view_event.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U10 | `PageTitleChanged` carries the view id and title | FR-009 | example | DONE | `test/domain/entities/web_view_event/web_view_event_exhaustive_test.dart` |
| U11 | `PageUrlChanged` carries the view id and URL | FR-010 | example | DONE | `test/domain/entities/web_view_event/web_view_event_exhaustive_test.dart` |
| U12 | `HistoryChanged` carries the view id and both back/forward flags | FR-011 | example | DONE | `test/domain/entities/web_view_event/web_view_event_exhaustive_test.dart` |
| U13 | The event union stays exhaustively switchable with the three new variants | FR-009, FR-010, FR-011 | example | DONE | `test/domain/entities/web_view_event/web_view_event_exhaustive_test.dart` |

### `lib/src/domain/usecases/go_to_history_entry.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U14 | Dispatches exactly one `GoToHistoryEntryIntent` to the port | FR-001 | example | DONE | `test/domain/usecases/go_to_history_entry_usecase_test.dart` |
| U15 | Returns the port's typed failure unchanged | FR-016 | example | DONE | `test/domain/usecases/go_to_history_entry_usecase_test.dart` |
| U16 | Two calls with distinct nonces reach the port twice | FR-001 | example | DONE | `test/domain/usecases/go_to_history_entry_usecase_test.dart` |

### `lib/src/domain/usecases/read_web_history.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U17 | Returns the port's `WebHistory` unchanged | FR-003 | example | DONE | `test/domain/usecases/read_web_history_usecase_test.dart` |

### `lib/src/domain/usecases/reload_from_origin.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U18 | Dispatches `ReloadFromOriginIntent`, distinct from `ReloadIntent` | FR-004 | example | DONE | `test/domain/usecases/reload_from_origin_usecase_test.dart` |

### `lib/src/domain/usecases/read_page_info.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U19 | Returns the port's `PageInfo` unchanged | FR-006 | example | DONE | `test/domain/usecases/read_page_info_usecase_test.dart` |
| U20 | Returns a typed failure when the port fails | FR-016 | example | DONE | `test/domain/usecases/read_page_info_usecase_test.dart` |

### `lib/src/data/platforms/host_webview_adapter.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U21 | `goToHistoryEntry` forwards the index to the content host exactly once | FR-001 | example | DONE | `test/data/platforms/host_webview_adapter_test.dart` |
| U22 | `readWebHistory` maps the host reply preserving entry order and current index | FR-003 | example | DONE | `test/data/platforms/host_webview_adapter_test.dart` |
| U23 | `readWebHistory` maps an empty host reply to an empty history | FR-003 | example | DONE | `test/data/platforms/host_webview_adapter_test.dart` |
| U24 | `reloadFromOrigin` forwards exactly once | FR-004 | example | DONE | `test/data/platforms/host_webview_adapter_test.dart` |
| U25 | `readPageInfo` maps every field including original URL and secure content | FR-006 | example | DONE | `test/data/platforms/host_webview_adapter_test.dart` |
| U26 | An operation absent from the capability descriptor fails `webview.unsupported` and never reaches the host | FR-015 | example | DONE | `test/data/platforms/host_webview_adapter_test.dart` |
| U27 | A host failure surfaces as a typed `AppFailure` preserving its code | FR-016 | example | DONE | `test/data/platforms/host_webview_adapter_test.dart` |
| U28 | A disposed view fails `webview.disposed` for all four operations | FR-017 | example | DONE | `test/data/platforms/host_webview_adapter_test.dart` |

### `lib/src/data/platforms/channel/method_channel_webview_content_host.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U29 | `goToHistoryEntry` sends op `goToHistoryEntry` with the view id and index | FR-001 | example | DONE | `test/data/platforms/channel/method_channel_web_content_host_test.dart` |
| U30 | `readWebHistory` sends op `readWebHistory` with the view id | FR-003 | example | DONE | `test/data/platforms/channel/method_channel_web_content_host_test.dart` |
| U31 | `reloadFromOrigin` sends op `reloadFromOrigin` with the view id | FR-004 | example | DONE | `test/data/platforms/channel/method_channel_web_content_host_test.dart` |
| U32 | `readPageInfo` sends op `readPageInfo` with the view id | FR-006 | example | DONE | `test/data/platforms/channel/method_channel_web_content_host_test.dart` |
| U33 | A malformed host reply becomes a typed failure | FR-016 | example | DONE | `test/data/platforms/channel/method_channel_web_content_host_test.dart` |
| U34 | The event envelope maps `pageTitleChanged`, `pageUrlChanged` and `historyChanged` | FR-009, FR-010, FR-011 | example | DONE | `test/data/platforms/channel/method_channel_web_content_host_test.dart` |

### `lib/src/presentation/webview/webview_controller.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U35 | `goToHistoryEntry` with a valid index reads the history then sends that index once | FR-001, FR-005 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| U36 | `goToHistoryEntry` with an out-of-range or negative index fails `webview.invalidRequest` and sends nothing | FR-002 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| U37 | `goToHistoryEntry` on an empty history fails `webview.invalidRequest` | FR-002 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| U38 | `readWebHistory` returns the history and caches it for validation | FR-003 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| U39 | `reloadFromOrigin` dispatches once | FR-004 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| U40 | `readPageInfo` returns the snapshot | FR-006 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| U41 | All four operations fail `webview.disposed` after disposal | FR-017 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |

### `lib/src/data/platforms/macos/macos_webview_adapter.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U42 | The capability descriptor lists all four operations | FR-013, FR-014 | contract | DONE | `test/data/platforms/macos/macos_webview_adapter_test.dart` |
| U43 | The macOS adapter passes the shared contract suite for the four operations | FR-013 | contract | DONE | `test/data/platforms/macos/macos_webview_adapter_test.dart` |

## Invariants and edge cases still to place

- A native view that has crashed or been terminated must fail typed, not return stale values (FR-016).
- Metadata read racing a navigation must return one internally consistent snapshot (FR-008).
- A history index equal to the current index still sends exactly one command (spec edge case).

## Out of scope

- Settings parity (153 fields): spec 003.
- JavaScript/messaging parity: spec 004.
- Cookie/storage/profile parity: spec 005.
- UI-delegate dialogs, file chooser and downloads: spec 006.
- Windows and Linux hosts: spec 014, deferred.

## Verification commands

Copied verbatim from `.specify/memory/tdd-profile.md` at planning time:

- Single test: `flutter test --plain-name "{name}" --concurrency=2`
- File: `flutter test {file} --concurrency=2`
- Full suite: `flutter test --concurrency=2`
- Coverage: `flutter test --coverage --concurrency=2`
- Acceptance: `cd example && flutter test integration_test/{file} -d <device>`

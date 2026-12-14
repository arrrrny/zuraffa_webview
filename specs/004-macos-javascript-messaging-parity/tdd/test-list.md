# TDD Test List: macOS JavaScript and Messaging Parity

Each behavior names the test that proves it. `DONE` means the test exists and
passes on this branch.

## US1 - asynchronous evaluation (FR-001..FR-003, FR-015)

| Id | Behavior | Test | State |
| --- | --- | --- | --- |
| U1 | The script is embedded as a JSON literal and arguments as a JSON array | `test/presentation/webview/javascript_evaluation_test.dart` | DONE |
| U2 | The completion value is awaited and a function is called with the arguments | same | DONE |
| U3 | A throw becomes the `__zuraffaException` marker with message and stack | same | DONE |
| U4 | The argument list defaults to `[]` | same | DONE |
| U5 | The controller forwards the composed script once | `test/presentation/webview/webview_controller_test.dart` | DONE |
| U6 | Non-JSON arguments are refused typed before the port | same | DONE |
| U7 | Oversized arguments are refused typed before the port | same | DONE |
| U8 | A disposed view refuses evaluation | `test/data/platforms/host_webview_adapter_test.dart` | DONE |

## US2 - handlers (FR-004..FR-006)

| Id | Behavior | Test | State |
| --- | --- | --- | --- |
| U9 | A payload is decoded before the callback and the reply encoded | `test/presentation/webview/webview_controller_messaging_test.dart` | DONE |
| U10 | An empty payload decodes to null | same | DONE |
| U11 | A malformed payload fails the callback typed | same | DONE |
| U12 | Unregistering forwards the name | same | DONE |
| U13 | A duplicate name is rejected, never replaced | `test/data/datasources/bridge_protocol_test.dart` | DONE |

## US3 - injection and groups (FR-007..FR-011)

| Id | Behavior | Test | State |
| --- | --- | --- | --- |
| U14 | Inline content is returned verbatim | `test/data/datasources/injection_content_resolver_test.dart` | DONE |
| U15 | An asset is read through the bundle; a missing one is typed | same | DONE |
| U16 | A URL is fetched; invalid, missing fetcher, timeout, parse and fetch failures are typed | same | DONE |
| U17 | Oversized content is a typed boundary failure | same | DONE |
| U18 | CSS is embedded as a JSON literal and applies at head or DOMContentLoaded | `test/data/datasources/javascript_evaluation_test.dart` | DONE |
| U19 | CSS injection is one document-end user script | `test/data/platforms/host_webview_messaging_test.dart` | DONE |
| U20 | JS injection is verbatim at document start | same | DONE |
| U21 | Asset content is resolved before injection | same | DONE |
| U22 | A resolution failure injects nothing | same | DONE |
| U23 | A group installs every member with deterministic ids, timing and frame scope | same | DONE |
| U24 | Removing a group removes every member | same | DONE |
| U25 | A duplicate group id is a conflict | same | DONE |
| U26 | A failed script member rolls the group back | same | DONE |
| U27 | A failed style member rolls the group back | same | DONE |
| U28 | Removing an unknown group is typed not-found | same | DONE |
| U29 | Every injection operation refuses after dispose | same | DONE |
| U30 | The controller forwards style/script/group calls and defaults the time | `test/presentation/webview/webview_controller_messaging_test.dart` | DONE |

## US4 - message channels (FR-012..FR-014)

| Id | Behavior | Test | State |
| --- | --- | --- | --- |
| U31 | A channel delivers page messages with data, origin and frame | `test/presentation/webview/webview_controller_messaging_test.dart` | DONE |
| U32 | A channel that failed to open delivers nothing | same | DONE |
| U33 | Posting encodes the data and forwards the channel | same | DONE |
| U34 | Posting non-JSON data is refused before the port | same | DONE |
| U35 | Closing stops delivery on the channel | same | DONE |
| U36 | An unsuccessfully closed channel keeps delivering | same | DONE |
| U37 | The message stream closes on dispose | same | DONE |
| U38 | Every messaging operation refuses after dispose | same | DONE |
| U39 | The adapter tracks open channels and refuses closed posts | `test/data/platforms/host_webview_messaging_test.dart` | DONE |
| U40 | A capability-less host refuses channel creation | same | DONE |
| U41 | Host failures surface typed for create/post/close | same | DONE |
| U42 | `webMessagesOf` maps only message events | same | DONE |
| U43 | Message envelopes and the `webMessage` event decode | `test/data/platforms/channel/method_channel_web_content_host_test.dart` | DONE |

## Native host

| Id | Behavior | State |
| --- | --- | --- |
| N1 | `callAsyncJavaScript` awaits the composed expression | UNVERIFIED on Linux - macOS CI |
| N2 | The channel shim and native origin/frame reporting | UNVERIFIED on Linux - macOS CI |
| N3 | The page promise rejects for an unregistered handler | UNVERIFIED on Linux - macOS CI |

## Disclosure

The Dart behaviors were implemented and then proven by tests in this run; the
red phase was not recorded before each implementation. The recorded red runs
are the real failures met during integration (see `tdd/cycle-log.md`).

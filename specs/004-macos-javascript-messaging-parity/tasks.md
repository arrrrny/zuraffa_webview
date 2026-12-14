# Tasks: macOS JavaScript and Messaging Parity

Legend: `[x]` done and evidenced in this branch; `[ ]` not done.

## Domain

- [x] T1 `InjectionContent` union with string, asset and URL leaves.
- [x] T2 `UserScriptGroup` value (id, injection time, frame scope, scripts,
      styles).
- [x] T3 `WebMessageChannel` and `WebMessage` values.
- [x] T4 `UserScript.forMainFrameOnly` (nullable, optional).
- [x] T5 `WebMessageReceived` event leaf.
- [x] T6 Regenerate every `*.zorphy.dart` part with build_runner.

## Data

- [x] T7 `InjectionContentResolver` with typed failures and a 1 MiB ceiling.
- [x] T8 `composeStyleInjection` (head now, DOMContentLoaded otherwise).
- [x] T9 Port + host methods for injection and message channels.
- [x] T10 Adapter policy: live checks, group registry with rollback, channel
      registry, JSON validation, `webview.channelClosed`.
- [x] T11 Channel-host envelope operations and the `webMessage` event decode.
- [x] T12 macOS capabilities declare the messaging operations.
- [x] T13 Dom and Windows hosts answer typed `webview.unsupported`.

## Presentation

- [x] T14 `composeJavaScriptEvaluation` (arguments, await, exception marker).
- [x] T15 `evaluateJavaScript(arguments:)` with JSON and size validation.
- [x] T16 Handler decode/reply methods and duplicate-name documentation.
- [x] T17 Injection, group and messaging controller methods.
- [x] T18 `webMessages` stream: open-channel filter, close on dispose.

## macOS host (Swift)

- [x] T19 Async evaluation through `callAsyncJavaScript` with a legacy
      fallback.
- [x] T20 Frame-scoped user scripts (`forMainFrameOnly`).
- [x] T21 Message channel shim, native dispatch and origin/frame reporting.
- [x] T22 Rejecting bridge reply path and JSON reply decoding.
- [ ] T23 Compile and exercise the Swift host on macOS (`flutter build macos`).
      Not possible on the Linux lane; the macOS CI job covers it.

## Evidence

- [x] T24 Unit/contract tests for every new Dart unit.
- [x] T25 `flutter analyze --no-fatal-infos` clean.
- [x] T26 Full suite green and 100% hand-written line coverage.
- [x] T27 Spec artifacts (plan, data model, contracts, tasks, TDD records).

## Deferred

- [ ] URL injection transport in the example app (the plugin stays web-safe by
      injecting the fetcher; a host that wants it supplies one).
- [ ] Web and Windows message channels (spec 013 owns cross-platform catch-up).

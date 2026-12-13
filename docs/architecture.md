# Architecture

`zuraffa_webview` is a federated Flutter WebView plugin built as a generated,
Clean-Architecture application on Zuraffa 8 and Zorphy 3. Nothing in the
behavioral core is hand-written: entities, value objects, intents and use cases
are emitted by `zfa`, and the hand-written code is limited to ports, adapters,
datasources, presentation, and DI.

## Layers

```
lib/src/
  domain/
    entities/     Zorphy entities and value objects (generated)
    intents/      Zorphy intent commands, one per behavior (generated)
    usecases/     Zuraffa durable use cases over the intents (generated)
    ports/        WebViewPlatformPort - the single platform seam (hand-written)
  data/
    platforms/    one adapter per platform: android, ios, macos, web, windows, linux
    datasources/  capture, cookies, bridge, events, lifecycle, failures, redaction
  presentation/
    webview/      controller, widget, platform surface, headless instance
    browser/      in-app browser
  di/
    webview_module.dart   registers the core use cases on ZuraffaBootstrap
```

Dependency direction is enforced by `test/architecture/dependency_rule_test.dart`:
presentation depends on domain, data implements domain, domain depends on
nothing platform-specific.

## The platform seam

`lib/src/domain/ports/webview_platform_port.dart` is the only abstraction the
use cases know. It exposes the WebView operations (create, dispose, load,
reload, stop, back, forward, navigation state, JavaScript evaluation, cookies,
storage, capture, browser, headless instances) as typed methods over domain
entities. Every platform provides an implementation through
`lib/src/data/platforms/platform_adapter_selector.dart`:

| Platform | Adapter | Native host |
| --- | --- | --- |
| Android | `android/` | Kotlin plugin (`android/src/main/kotlin/...`) |
| iOS | `ios/` | Swift package (`ios/`) |
| macOS | `macos/` | Swift package (`macos/`) |
| Web | `web/` | iframe-based DOM host |
| Windows | `windows/webview_windows_content_host.dart` | Dart host over the `webview_windows` WebView2 package |
| Linux | `linux/webview_cef_content_host.dart` | Dart host over the `webview_cef` CEF package |

The Apple platforms are consumed exclusively through Swift Package Manager -
there is no CocoaPods podspec in the repository.

## Behavior pipeline

Every behavior goes through the same generated pipeline:

```
WebViewController
  -> <Behavior>Intent          (Zorphy command)
  -> <Behavior>UseCase         (Zuraffa durable task: identity, wire codec, phases)
  -> WebViewPlatformPort       (platform seam)
  -> platform adapter / native host
```

Durability, identity extraction, wire encoding and failure mapping all live in
the generated use case; adapters only translate to the native API.

## Capture

`startCapture` opens a `CaptureSession` (bounded buffer, secret redaction) and
evaluates `captureInstrumentationScript` in the page. The script wraps `fetch`
and `XMLHttpRequest` without changing them and posts one JSON object per
exchange to the reserved `zuraffa.capture` bridge handler. `CaptureFeed`
subscribes to the view's events, validates each payload, and records it into the
session; malformed exchanges are dropped, never surfaced as view failures.
`stopCapture` and `disposeView` cancel the feed before the session is released.
Platforms advertise this through `supportsCapture` - currently Android, iOS and
macOS, the platforms whose host serves the page bridge.

## Durable identity

Every use case is a Zuraffa durable task whose persisted key is
`<TaskName>@v<version>#<canonical JSON of extractIdentity(input)>`. The runner
resumes a task by that key: an identical command - even after the first one
completed - is treated as a replay and returns the stored result instead of
executing again.

Consequences:

- `identityFields` must include every intent field that changes what the
  request does. An identity of only `webViewId` makes two different loads, or
  two different script evaluations, collapse into one task.
- A command that must run once per invocation (for example creating a second
  view with the same configuration) needs a per-invocation discriminator in its
  input, not just the resource id.
- The identity is structural on purpose: trace and span ids must never enter it.

Observed while testing user scripts: a second `evaluateJavaScript` on the same
view returned the first call's value, and a second `create` with the same
runner and configuration resumed the first view. `EvaluateJavaScript` now
extracts identity from `webViewId` plus `script`, and `create` carries a
per-invocation `instanceId`.

A read has no such discriminator: `readCookies(webViewId, url)` twice is the
same task id, so the second read returns the first snapshot - observed on the
simulator as a cookie read returning the pre-update value even though the
update had succeeded. Read-style use cases must therefore not be durable (or
must carry a per-invocation nonce); regenerating them with `"durable": false`
is the next correction.

## Generation workflow

| Artifact | Command |
| --- | --- |
| Entity / value object | `zfa make entity:<Name> --spec '{...}'` |
| Intent | `zfa make entity:<Name>Intent --spec '{...}'` |
| Use case | `zfa make usecase:<Name> --only --spec '{...}'` |
| Zorphy outputs | `dart run build_runner build` |

Rules that the generator enforces and that shape the design:

- The `outputType` of a use case must be a project type - a domain entity or
  value object, never a primitive.
- Union branches may not carry lifecycle booleans; state is modelled as
  separate entities or fields.
- Intent fields are limited to the canonical command allowlist.
- `zfa make` is atomic: a capability-closure conflict rolls back everything,
  so use `--only` when generating a single artifact.
- Generated files are never hand-edited. If a generated artifact is wrong, the
  spec is wrong or the generator is - in the latter case an issue is filed
  upstream with evidence before any workaround is applied.

## Page bridge

When the resolved settings enable the bridge, the adapter attaches one
`BridgeRuntime` per view. It listens for page messages from the host, hands
them to `BridgeProtocol` (origin allowlist, handler registry, payload cap and
JSON check, exactly-once settlement) and posts the typed reply back through the
host.

- Handlers are registered from the app through
  `WebViewPlatformPort.registerBridgeHandler` (exposed by
  `WebViewController.registerBridgeHandler`); a name must match
  `^[A-Za-z][A-Za-z0-9_.-]{0,63}$` and a duplicate is refused.
- An unknown handler, a denied origin, a non-JSON payload or one over the cap is
  answered with a typed error envelope; nothing runs.
- The reserved handler `zuraffa.capture` carries capture instrumentation
  exchanges to `CaptureFeed` (see Capture).

## Command queue

`WebViewCommandQueue` (`lib/src/data/datasources/`) serializes the commands
sent to one view: they run in call order, every caller owns its result, a newer
navigation settles the in-flight one as `webview.cancelled`, a failed command
never poisons later ones, and everything after `close` is rejected as
`webview.disposed`. A superseded caller settles immediately, but its body
still runs to completion - Dart cannot abandon an awaited future.

## Provenance

`tool/check_provenance.sh` (also a CI step) enforces the generation rules
mechanically: every `*.zorphy.dart` / `*.g.dart` is tracked with no
uncommitted drift, every entity or intent source declares a Zorphy part and
imports no Flutter/UI/IO library, and every use case carries the
`GENERATED BY zuraffa_codegen` header.

## Quality gates

- `flutter analyze --no-fatal-infos` - warnings and errors fail, style infos do
  not.
- `flutter test --concurrency=2` - behavior suite.
- `bash tool/check_coverage.sh` - 100% line coverage of hand-written code
  (`coverage/lcov.info` from `flutter test --coverage`).
- `zfa tdd verify` - test-first evidence.
- Native builds: `flutter build macos --debug`, `flutter build ios --simulator`,
  `flutter build apk --debug`; Windows and Linux in CI.

## CI

`.github/workflows/ci.yml` runs `analyze` and `test` plus `build-macos`,
`build-ios`, `build-android`, `build-windows` and `build-linux` on every pull
request into `master`.

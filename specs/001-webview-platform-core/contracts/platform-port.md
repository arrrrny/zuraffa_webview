# Contract: Platform Port

The single seam between the Dart core and every platform engine. Six adapters implement it;
the domain and application layers never see it directly (the generated repository does).

## Interface

```dart
abstract interface class WebViewPlatformPort {
  String get platform;
  PlatformCapabilities get capabilities;

  Future<Result<T, AppFailure>> invoke<T>(
      WebViewCommand command, ZfaContext ctx);

  Stream<WebViewEvent> eventsOf(WebViewHandle handle);
}
```

`WebViewCommand` is a Zorphy union with one leaf per operation (the same set generated as
repository methods). `invoke` is the only entry point, so an adapter cannot grow a private
back door, and the contract suite exercises every adapter through exactly one signature.

## Operations

| Group | Operations |
| --- | --- |
| Lifecycle | `createView`, `createHeadlessView`, `disposeView`, `attachWidget` |
| Navigation | `loadRequest`, `reload`, `stop`, `goBack`, `goForward`, `readNavigationState` |
| Settings | `applySettings` |
| Scripting | `evaluateJavaScript`, `addUserScript`, `removeUserScript` |
| Cookies | `readCookies`, `setCookie`, `deleteCookie`, `clearCookies` |
| Storage | `readStorage`, `writeStorage`, `clearStorage` |
| Browser | `openBrowser`, `closeBrowser`, `updateChrome` |
| Bridge | `registerBridgeHandler`, `unregisterBridgeHandler`, `sendBridgeMessage` |
| Capture | `startCapture`, `stopCapture`, `readCapturedExchanges`, `setInterceptionRules` |

## Wire envelope (native adapters)

Each operation is one request on the platform channel and one response:

```json
{"v":1,"id":"<uuid>","op":"evaluateJavaScript","webViewId":"w1","payload":{"script":"1+1"}}
```

```json
{"v":1,"id":"<uuid>","ok":true,"value":{"kind":"number","value":2}}
```

```json
{"v":1,"id":"<uuid>","ok":false,"code":"webview.loadFailed","message":"...",
 "platformCode":"-1009","retryable":false}
```

Events flow on a separate channel:

```json
{"v":1,"webViewId":"w1","type":"loadStarted","payload":{"url":"https://example.com"}}
```

Rules:

- `v` is the envelope version; an unknown version is a typed `unsupported` failure.
- `id` correlates reply to request; an adapter never settles an id twice.
- `platformCode` is diagnostic only; `code` is the public, stable code.
- Payload values are JSON primitives, lists or maps. Binary data is base64 with an explicit
  encoding field.
- A response that is malformed, unknown, or for an unknown id is dropped with a diagnostic log;
  the waiting operation then times out typed.

## Timeouts and cancellation

| Operation class | Default deadline |
| --- | --- |
| Lifecycle | 10 s |
| Navigation start | 10 s |
| Page load (until `loadStopped`/`loadFailed`) | 45 s |
| Script evaluation | 30 s |
| Cookie/storage | 10 s |
| Capture read | 10 s |

A deadline produces `AppFailure.timeout` with `code: webview.timeout`. When the `ZfaContext`
is cancelled, the adapter sends a best-effort cancel and settles with the context's typed
failure. Late native responses are discarded by id.

## Adapter obligations

1. Declare `capabilities` from the real engine, including the Web adapter's cross-origin limits.
2. Map every native error code to exactly one `WebViewErrorKind` (see data model, family 7).
3. Never throw; catch everything at the transport boundary and return `Err(AppFailure…)`.
4. Redact before sending: no cookie or storage value appears in an event payload outside its
   designated field.
5. Release the engine on `disposeView`; the platform's live-view count must reach zero.
6. Pass the shared contract suite, which is parameterized over the port and a transport double.

## Contract suite

`test/data/platform_port_contract_test.dart` asserts, for every adapter:

- every capability in `supportedOperations` succeeds against the transport double and every
  other operation returns `webview.unsupported`;
- every transport error code maps to the documented `AppFailure` variant and code;
- event ordering, id correlation, double-settle rejection and post-dispose silence;
- timeout and cancellation behavior with a virtual clock;
- the capability descriptor matches the operations the adapter actually dispatches (a table
  check, so a capability cannot be claimed and not implemented).

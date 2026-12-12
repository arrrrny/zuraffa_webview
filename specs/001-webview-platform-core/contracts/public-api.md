# Contract: Public API

The app-facing surface of `package:zuraffa_webview`. Every method returns a
`Future<Result<T, AppFailure>>` (or a `Stream`/`ValueListenable` of typed values); nothing
throws a raw exception across this boundary. Names follow the repository's role-descriptive
convention: no `Impl` suffix anywhere.

## Entry points

```dart
// Registers repositories, use cases and platform adapters with a Zuraffa container.
final class WebViewModule { void register(ZfaContainer container); }

// The Flutter widget (presentation).
final class WebView extends StatefulWidget {
  const WebView({required this.configuration, this.controller, this.onCreated});
}

// A full browser window over the same engine.
final class InAppBrowser extends StatefulWidget {
  const InAppBrowser({required this.configuration, required this.chrome});
}
```

## `WebViewController`

A facade over the generated use cases. One instance owns exactly one view (embedded, headless,
or browser-backed) until `dispose`.

```dart
abstract interface class WebViewController {
  WebViewHandle get handle;
  Stream<WebViewEvent> get events;
  ValueListenable<NavigationState> get navigationState;
  PlatformCapabilities get capabilities;

  Future<Result<void, AppFailure>> loadRequest(WebViewRequest request);
  Future<Result<void, AppFailure>> reload();
  Future<Result<void, AppFailure>> stop();
  Future<Result<void, AppFailure>> goBack();
  Future<Result<void, AppFailure>> goForward();

  Future<Result<JavaScriptResult, AppFailure>> evaluateJavaScript(String script);
  Future<Result<void, AppFailure>> addUserScript(UserScript script);
  Future<Result<void, AppFailure>> removeUserScript(String scriptId);

  Future<Result<List<Cookie>, AppFailure>> readCookies(Uri url);
  Future<Result<void, AppFailure>> setCookie(Cookie cookie, {Uri? scope});
  Future<Result<void, AppFailure>> deleteCookie(String name, {String? domain, String? path});
  Future<Result<void, AppFailure>> clearCookies();

  Future<Result<Map<String, String>, AppFailure>> readStorage(StorageArea area);
  Future<Result<void, AppFailure>> writeStorage(StorageArea area, Map<String, String> entries);
  Future<Result<void, AppFailure>> clearStorage(StorageArea area);

  Future<Result<void, AppFailure>> applySettings(WebViewSettings settings);

  Future<Result<void, AppFailure>> registerBridgeHandler(
      String name, Future<String> Function(BridgeMessage message) handler);
  Future<Result<void, AppFailure>> unregisterBridgeHandler(String name);
  Future<Result<void, AppFailure>> sendBridgeMessage(String handler, String payloadJson);

  Future<Result<void, AppFailure>> startCapture({CaptureOptions options});
  Future<Result<List<CapturedExchange>, AppFailure>> readCapturedExchanges({int? limit});
  Future<Result<void, AppFailure>> stopCapture();
  Future<Result<void, AppFailure>> setInterceptionRules(List<InterceptionRule> rules);

  Future<void> dispose();
}

// Headless creation: no widget tree required.
Future<Result<WebViewController, AppFailure>> createHeadlessWebView(
    WebViewConfiguration configuration);

// Configured before the first headless view; rejects values below 1 and
// rejects changes after any headless view is live.
final class HeadlessWebViewSettings { static int maxLiveInstances; }
```

## Semantics

- `dispose` is idempotent. After it completes, every pending operation has settled with an
  `AppFailure` whose `code` is `webview.disposed`, no event is delivered, and every call on the
  controller fails typed.
- `events` is a single-subscription stream ordered exactly as the engine produced events,
  normalized to `WebViewEvent`.
- `navigationState` updates only from engine events, never optimistically.
- `capabilities` is known at creation; an operation it does not list fails with
  `AppFailure.unsupported` and `code: webview.unsupported`.
- Bridge handlers are stored per view; a handler name is unique and unregistering settles its
  outstanding calls with `code: webview.bridgeHandlerGone`.
- `WebView` never disposes a controller it did not create; `onCreated` hands ownership to the
  caller.

## Error codes (stable, documented)

| Code | `AppFailure` variant | Meaning |
| --- | --- | --- |
| `webview.disposed` | `conflict` | The view is gone |
| `webview.unsupported` | `unsupported` | Not available on this platform |
| `webview.capacityExceeded` | `resourceExhausted` | Headless cap reached |
| `webview.resultTooLarge` | `boundaryViolation` | Script/payload over cap |
| `webview.bridgeOriginDenied` | `permission` | Origin not allowed |
| `webview.bridgeHandlerGone` | `notFound` | Handler no longer registered |
| `webview.timeout` | `timeout` | Operation deadline hit |
| `webview.loadFailed` | `network`/`unknown` | Page load failed |
| `webview.invalidRequest` | `validation` | Malformed request/settings |
| `webview.originMismatch` | `permission` | Storage/cookie origin refused |
| `webview.storageUnavailable` | `storage` | Platform storage failed |

Native error codes are preserved only in the diagnostic log, never in the public message.

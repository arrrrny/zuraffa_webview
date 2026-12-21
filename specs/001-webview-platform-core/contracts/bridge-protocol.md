# Contract: JavaScript Bridge Protocol

The only page-facing surface the plugin injects. Disabled by default; enabled per view with an
explicit origin allowlist.

## Page surface

```js
window.zuraffaWebview = {
  version: 1,
  callHandler(name, payload) -> Promise<reply>,   // page → app, awaits the app's reply
  onMessage(listener),                            // app → page; returns an unsubscribe function
  postMessage(handler, payload) -> void,           // page → app, fire-and-forget
};
```

Nothing else is exposed. No Dart object, function, or class is reachable from the page.

## Envelopes

Page → app:

```json
{"v":1,"id":"<uuid>","handler":"geo.lookup","payload":{"city":"Izmir"},"origin":"https://example.com","ts":1765426800000}
```

App → page:

```json
{"v":1,"id":"<uuid>","handler":"session.changed","payload":{"loggedIn":true},"origin":"app","ts":1765426800000}
```

Reply (both directions):

```json
{"v":1,"id":"<uuid>","replyTo":"<request uuid>","ok":true,"payload":{...}}
{"v":1,"id":"<uuid>","replyTo":"<request uuid>","ok":false,"error":{"code":"webview.bridgeHandlerGone","message":"..."}}
```

## Rules

1. **Opt-in**: with `bridgeEnabled: false` the global is not injected at all.
2. **Origin allowlist**: the embedded origin must match an entry in `bridgeAllowedOrigins`
   (scheme + host + port). An entry matches exactly, or as a glob where `*` matches any run of
   characters (`https://*.example.com` serves its subdomains), and the single entry `*` serves
   every origin. The list is empty by default, so the bridge is deny-by-default; a mismatch is
   answered with `webview.bridgeOriginDenied` and no handler runs.
3. **Handler names**: `^[A-Za-z][A-Za-z0-9_.-]{0,63}$`. Invalid names are refused at registration.
4. **Payloads**: JSON only, depth ≤ 32, size ≤ 1 MiB (configurable, capped). Non-JSON or
   oversized payloads are refused with `webview.resultTooLarge` / `webview.invalidRequest`.
5. **Exactly once**: each request id settles once. Duplicate ids are ignored after the first
   settlement; a late native reply for a settled id is discarded.
6. **Timeouts**: a request with no reply within 30 s settles with `webview.timeout`.
7. **Handler lifecycle**: unregistering a handler settles its outstanding requests with
   `webview.bridgeHandlerGone`; disposing the view settles them with `webview.disposed`.
8. **No eval**: the bridge never evaluates page-provided strings as Dart or as injected JS
   source; payloads are data only.
9. **Redaction**: bridge payloads are developer data and are not logged by default; when tracing
   is enabled they pass through the same `SecretRedactor` as capture.

## Injection

An adapter injects a fixed, minimal script (the shim) at document start when the bridge is
enabled. The shim only defines the global, marshals JSON, and correlates ids; all decisions
(allowlist, handler lookup, size caps) are made on the app side, so a page cannot bypass them
by rewriting the shim.

## Native notes

- Android: `WebView.addJavascriptInterface` exposes one object with the shim entrypoint; no
  reflective `@JavascriptInterface` methods beyond it.
- iOS/macOS: `WKUserContentController` message handler named `zuraffaWebview`.
- Windows: `WebView2.addWebMessageReceived` mapped to the same envelope.
- Linux: WPE `webkit_user_content_manager` script message handler.
- Web: `window.postMessage` with a strict origin check; unavailable cross-origin.

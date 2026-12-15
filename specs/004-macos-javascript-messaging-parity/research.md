# Research: macOS JavaScript and Messaging Parity

## R1 - How to await async JavaScript on WKWebView

`evaluateJavaScript` returns the promise object, not its settled value. The
macOS 11+ `callAsyncJavaScript(_:arguments:in:in:completionHandler:)` treats
the source as an async function body and awaits its completion value, and it
accepts typed arguments natively. **Decision**: the Dart controller composes
one self-contained async expression and the host calls it through
`callAsyncJavaScript`, with the old `evaluateJavaScript` path kept for older
systems.

## R2 - Arguments without regenerating the intent

`EvaluateJavaScriptIntent` is generated and its durable identity is
`(webViewId, script)`. Adding an argument field would both require regenerating
the use case and leave two evaluations of the same script with different
arguments sharing an identity. **Decision**: encode the arguments into the
composed script (as JSON), so the identity stays correct and no generated file
is touched.

## R3 - Typed JS errors

The result mapper already understands `{"__zuraffaException": true, message,
stack}`. **Decision**: the composed expression catches its own errors and
returns that marker, so the stack survives as JS produced it instead of being
reconstructed from `NSError` user info.

## R4 - CSS injection

There is no WKWebView CSS API. **Decision**: wrap the CSS in a script that
appends a `<style>` element (now when `document.head` exists, on
`DOMContentLoaded` otherwise) and install it as an ordinary user script, so
document-start/end timing and group removal come for free.

## R5 - Script groups

**Decision**: expand a group into deterministic member user scripts
(`<group>:js:<i>`, `<group>:css:<i>`) rather than add a native group concept.
Removal, rollback and disposal reuse the existing registry; no new Swift state
is needed.

## R6 - URL content transport

Importing `dart:io` into the shared data layer would break the web lane, and
the plugin is web-safe today. **Decision**: `InjectionContentResolver` takes
the fetcher as a parameter (no fetcher → `webview.injectionFetchUnavailable`).
The app supplies the transport it trusts, and tests inject a fake.

## R7 - Message channels

WKWebView already has one script-message handler in this host
(`zuraffaWebview`). **Decision**: multiplex channels over it with a `kind:
'channel'` envelope; native tracks open channel ids per view and drops messages
for closed ones; app→page messages are DOM custom events handled by the shim.

# Data Model: WebView Platform Core

All families below are **generated with Zorphy 3.x** (`zfa entity create`). No field, class, or
companion file is hand-written. Archetypes: `@ZorphyEntity` (identity), `@ZorphyValue`
(immutable value object), `@ZorphyUnion` (closed variant set), `@ZorphyIntent` (a command
driving one use case), `@ZorphyState` (mutable normalized state).

Conventions:

- Every value object has structural equality, `copyWith`, `toWire`/`fromWire` and a
  `descriptor` (Zorphy's generated surface).
- Every union is switched exhaustively with **no default arm**.
- Timestamps are injected (`ZfaClock` in the use case), never read from `DateTime.now()` in
  domain code; captured timestamps are `DateTime` values in entities.
- Sensitive fields never reach an event or log unredacted.

## Entity families

### 1. `WebViewHandle` (`@ZorphyValue`)

| Field | Type | Notes |
| --- | --- | --- |
| `id` | `String` | Non-empty, stable for the lifetime of one view |

Principal key: `id`. Invariant: `id` is non-empty and unique among live views.

### 2. `WebViewSettings` (`@ZorphyValue`)

| Field | Type | Default |
| --- | --- | --- |
| `javaScriptEnabled` | `bool` | `true` |
| `domStorageEnabled` | `bool` | `true` |
| `userAgent` | `String?` | platform default |
| `mediaPlaybackRequiresUserGesture` | `bool` | `true` |
| `mixedContentMode` | `String` (`neverAllow` \| `compatibility` \| `alwaysAllow`), validated by the use case | `neverAllow` |
| `supportZoom` | `bool` | `false` |
| `backgroundColor` | `int` | transparent |
| `debuggingEnabled` | `bool` | `false` |
| `bridgeEnabled` | `bool` | `false` |
| `bridgeAllowedOrigins` | `List<String>` | empty |
| `captureEnabled` | `bool` | `false` |

`mixedContentMode` is flattened to a validated `String`: the entity emitter cannot resolve a sibling generated union (zuraffa_codegen#498).
Invariants: enabling the bridge requires at least one allowed origin; `backgroundColor` is a
valid ARGB int; the object is immutable and equality is structural.

### 3. `WebViewRequest` (`@ZorphyValue`)

| Field | Type | Notes |
| --- | --- | --- |
| `loadType` | `WebViewLoadType` | union: `Remote`, `Asset`, `File`, `HtmlString` |
| `uri` | `Uri?` | required for remote/asset/file |
| `method` | `WebViewHttpMethod` | union: `Get`, `Post` |
| `headers` | `Map<String, String>` | immutable copy |
| `body` | `String?` | POST only |
| `html` | `String?` | `HtmlString` only |
| `baseUri` | `Uri?` | optional for `HtmlString` |

Invariants: exactly one payload source matches `loadType`; POST requires a body; a remote
request requires an absolute `http(s)` URI unless the navigation guard allows another scheme.

### 4. `WebViewConfiguration` (`@ZorphyValue`)

Composes `WebViewSettings`, an optional initial `WebViewRequest`, `profileId` (`String`, default
`"default"`), and optional `BrowserChromeOptions`. Invariant: the initial request, if present,
is valid on its own.

### 5. `Cookie` (`@ZorphyValue`)

| Field | Type | Notes |
| --- | --- | --- |
| `name` | `String` | non-empty |
| `value` | `String` | redacted in logs |
| `domain` | `String` | non-empty |
| `path` | `String` | default `/` |
| `expiresAt` | `DateTime?` | `null` = session cookie |
| `secure` | `bool` | |
| `httpOnly` | `bool` | |
| `sameSite` | `SameSitePolicy` | union: `None`, `Lax`, `Strict`, `Unspecified` |

Identity for upsert: `(name, domain, path)`. Invariant: an expired cookie is never returned by a
read.

### 6. `NavigationState` (`@ZorphyValue`)

Fields: `url` (`Uri?`), `title` (`String?`), `isLoading` (`bool`), `progress` (`double`),
`canGoBack` (`bool`), `canGoForward` (`bool`). Invariant: `0 <= progress <= 1`.

### 7. `WebResourceError` (`@ZorphyUnion`)

Variants: `NetworkError(message, statusCode?)`, `TimeoutError(message)`,
`HttpError(message, statusCode)`, `CancelledError(message)`, `TlsError(message)`,
`PlatformUnsupportedError(message, capability)`, `PermissionError(message, origin?)`,
`DisposedError(message)`, `CapacityExceededError(message, cap)`,
`ResultTooLargeError(message, limitBytes)`, `BridgeOriginDeniedError(origin)`,
`UnknownPlatformError(message, platformCode?)`.

Invariant: every adapter maps its native error codes onto exactly one variant; the original
platform code is preserved in `platformCode` for diagnostics only.

### 8. `WebViewEvent` (`@ZorphyUnion`)

Variants: `Created(handle)`, `LoadStarted(url)`, `ProgressChanged(progress)`,
`LoadStopped(url, title)`, `LoadFailed(error)`, `NavigationStateChanged(state)`,
`BridgeMessageReceived(message)`, `CaptureRecorded(exchangeId)`, `Disposed(handle)`.

Ordering invariants: `Created` is first, `Disposed` is last and unique, nothing follows
`Disposed`, progress is non-decreasing within one load, and a superseded load ends with a
`CancelledError`.

### 9. `JavaScriptResult` (`@ZorphyUnion`)

Variants: `JavaScriptString(value)`, `JavaScriptNumber(value)`, `JavaScriptBoolean(value)`,
`JavaScriptList(valuesJson)`, `JavaScriptMap(valueJson)`, `JavaScriptNull()`,
`JavaScriptException(message, stack?)`, `JavaScriptResultTooLarge(limitBytes)`,
`JavaScriptDisposed()`.

Invariant: exactly one variant per call; JSON containers are carried as canonical JSON strings
so the value survives the platform boundary unchanged.

### 10. `UserScript` (`@ZorphyValue`)

Fields: `id` (String), `source` (String), `injectionTime` (`ScriptInjectionTime` union:
`DocumentStart` | `DocumentEnd`), `allowList` (`List<String>`), `blockList` (`List<String>`).
Invariant: `id` is unique per view; `source` is non-empty.

### 11. `BridgeMessage` (`@ZorphyValue`)

Fields: `id` (String), `handler` (String), `origin` (String), `payloadJson` (String),
`direction` (`BridgeDirection` union: `PageToApp` | `AppToPage`), `replyTo` (String?),
`errorCode` (String?). Invariant: `payloadJson` is valid JSON within the size cap; a reply's
`replyTo` names an outstanding request exactly once.

### 12. `CapturedExchange` (`@ZorphyValue`)

Fields: `id`, `webViewId`, `requestUri`, `method`, `requestHeaders` (`Map<String,String>`),
`statusCode` (`int?`), `responseHeaders` (`Map<String,String>`), `contentType` (`String?`),
`sizeBytes` (`int`), `startedAt` (`DateTime`), `durationMs` (`int`), `body` (`String?`),
`redactedFields` (`List<String>`).

Invariants: every sensitive field appears in `redactedFields`; `body` is present only for a
textual content type within the byte cap; ids are unique and stable.

### 13. `InterceptionRule` (`@ZorphyValue`)

Fields: `id`, `position` (`int`), `urlPattern` (`String`, glob), `action`
(`InterceptionAction` union: `Allow` | `Block` | `Redirect(uri)`).
Invariant: rules are evaluated by ascending `position`; the first match wins; no match allows.

### 14. `PlatformCapabilities` (`@ZorphyValue`)

Fields: `platform` (`String`), `supportedOperations` (`List<String>`), `supportsEmbedded`
(`bool`), `supportsHeadless` (`bool`), `supportsBrowser` (`bool`), `supportsBridge` (`bool`),
`supportsCapture` (`bool`), `supportsInterception` (`bool`), `supportsFileAccess` (`bool`),
`notes` (`String?`). Invariant: an operation absent from `supportedOperations` fails with
`UnsupportedError`, never a silent no-op.

### 15. `BrowserChromeOptions` (`@ZorphyValue`)

Fields: `title` (`String?`), `showToolbar` (`bool`), `backgroundColor` (`int`),
`foregroundColor` (`int`), `showShareAction` (`bool`), `showCopyAction` (`bool`).

### 16. Intents (`@ZorphyIntent`, one per behavior)

Naming: `<Verb><Subject>Intent`, each carrying exactly the inputs of its use case:

`CreateWebViewIntent`, `CreateHeadlessWebViewIntent`, `DisposeWebViewIntent`,
`LoadRequestIntent`, `ReloadIntent`, `StopLoadingIntent`, `GoBackIntent`, `GoForwardIntent`,
`ReadNavigationStateIntent`, `ApplySettingsIntent`, `EvaluateJavaScriptIntent`,
`AddUserScriptIntent`, `RemoveUserScriptIntent`, `ReadCookiesIntent`, `SetCookieIntent`,
`DeleteCookieIntent`, `ClearCookiesIntent`, `ReadStorageIntent`, `WriteStorageIntent`,
`ClearStorageIntent`, `OpenBrowserIntent`, `CloseBrowserIntent`, `RegisterBridgeHandlerIntent`,
`UnregisterBridgeHandlerIntent`, `SendBridgeMessageIntent`, `StartCaptureIntent`,
`StopCaptureIntent`, `ReadCapturedExchangesIntent`, `SetInterceptionRulesIntent`.

Each intent has an `id` field where a reply must be correlated (bridge, capture, evaluate).

## Relationships

```text
WebViewConfiguration ──composes──> WebViewSettings
                     ──composes──> WebViewRequest (initial)
                     ──composes──> BrowserChromeOptions (browser only)
WebViewHandle ──identifies──> one live view
WebViewEvent ──references──> WebViewHandle, WebResourceError, NavigationState,
                            BridgeMessage, CapturedExchange
CapturedExchange ──belongs to──> WebViewHandle
BridgeMessage ──belongs to──> WebViewHandle
UserScript ──belongs to──> one view configuration
PlatformCapabilities ──describes──> one adapter
InterceptionRule ──ordered list──> one view
```

## Validation summary (traced to requirements)

| Rule | Requirement |
| --- | --- |
| Settings immutable, diffed apply | FR-010, FR-012 |
| Progress within 0..1 | FR-005 |
| Typed event ordering, no post-dispose events | FR-006, FR-008 |
| Cookie identity `(name, domain, path)` | FR-018..FR-020 |
| Storage origin guard | FR-023 |
| Bridge requires enabled + allowed origins | FR-037 |
| Payload JSON-serializable and capped | FR-017, FR-038 |
| Capture bounded and redacted | FR-039..FR-041 |
| Capabilities gate unsupported operations | FR-046 |
| All failures typed | FR-009, FR-048 |

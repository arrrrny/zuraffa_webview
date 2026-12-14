# Contract: Settings Port

**Feature**: 003-macos-settings-parity
**Owner**: `WebViewPlatformPort` (consumer-owned interface)

## Operations

### `applySettings`

```dart
Future<Result<void, AppFailure>> applySettings(
  ApplySettingsIntent intent, {
  required String requestId,
  required ZfaContext context,
});
```

**Intent**: `webViewId`, `settings` (the requested `WebViewSettings`).

**Preconditions**: the view exists and is not disposed.

**Postconditions**:
- Runtime-mutable fields whose values changed are applied to the platform.
- Creation-only fields are recorded in the report, not applied.
- Unsupported fields are recorded with a reason.
- No field is silently dropped.
- An in-flight page load is not cancelled.
- The view's effective settings are updated with the applied values.

**Failures** (typed `AppFailure`):
| Code | When |
| --- | --- |
| `webview.invalidRequest` | A field fails validation; the message lists every invalid field |
| `webview.disposed` | The view was disposed |
| `webview.unsupported` | The platform cannot apply any settings at all |
| `webview.platformFailure` | The native host returned a failure (cause preserved) |

### `readEffectiveSettings`

```dart
Future<Result<EffectiveSettings, AppFailure>> readEffectiveSettings(
  ReadEffectiveSettingsIntent intent, {
  required String requestId,
  required ZfaContext context,
});
```

**Intent**: `webViewId`.

**Postconditions**: returns the last requested profile merged with the applied
values plus the last report.

**Failures**: `webview.disposed`, `webview.notFound`, `webview.platformFailure`.

## Channel envelope (macOS)

Request:

```json
{
  "id": "cmd-1",
  "op": "applySettings",
  "payload": {
    "webViewId": "w1",
    "settings": { "javaScriptEnabled": false, "userAgent": "x" }
  }
}
```

Reply on success:

```json
{
  "ok": true,
  "value": {
    "applied": ["javaScriptEnabled"],
    "immutable": ["someCreationOnlySetting"],
    "unsupported": [ { "name": "forceDark", "reason": "not supported on WKWebView" } ]
  }
}
```

Reply on failure:

```json
{ "ok": false, "code": "invalidRequest", "message": "index: expected >= 0" }
```

Rules:
- `settings` contains only fields whose values changed since the last apply.
- `applied`, `immutable`, `unsupported` are disjoint and together cover every
  key in `settings`.
- The native side never throws across the channel; a malformed reply becomes a
  typed `webview.platformFailure`.

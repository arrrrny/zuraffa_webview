# Contract: platform port additions

Every addition is a method on `WebViewPlatformPort`
(`lib/src/domain/ports/webview_platform_port.dart`). A host that cannot serve
one answers a typed `webview.unsupported` failure; a disposed view answers
`webview.disposed`.

```dart
// Evaluation (existing intent; the controller composes script + arguments)
Future<Result<JavaScriptResult, AppFailure>> evaluateJavaScript(
  EvaluateJavaScriptIntent intent, {required String requestId, required ZfaContext context});

// Injection
Future<Result<void, AppFailure>> injectStyle(
  String webViewId, InjectionContent content, {required ScriptInjectionTime injectionTime});
Future<Result<void, AppFailure>> injectJavaScript(
  String webViewId, InjectionContent content, {required ScriptInjectionTime injectionTime});
Future<Result<void, AppFailure>> addUserScriptGroup(String webViewId, UserScriptGroup group);
Future<Result<void, AppFailure>> removeUserScriptGroup(String webViewId, String groupId);

// Messaging
Future<Result<WebMessageChannel, AppFailure>> createWebMessageChannel(String webViewId);
Future<Result<void, AppFailure>> postWebMessage(String webViewId, String channelId, String dataJson);
Future<Result<void, AppFailure>> closeWebMessageChannel(String webViewId, String channelId);
Stream<WebMessage> webMessagesOf(String webViewId);
```

## Behavior rules

| Operation | Rule |
| --- | --- |
| `evaluateJavaScript` | The controller wraps the script in an async expression. A JS throw becomes `JavaScriptException` (message + stack); a result over 1 MiB is `webview.resultTooLarge`; a non-JSON argument is `webview.invalidRequest`. |
| `injectStyle` / `injectJavaScript` | Content resolves first (`webview.injectionAssetMissing`, `webview.injectionFetchUnavailable`, `webview.injectionTimeout`, `webview.injectionParseFailed`, `webview.injectionFetchFailed`, `webview.injectionTooLarge`). A resolved injection is one user script. |
| `addUserScriptGroup` | A duplicate group id is `webview.conflict`. A member failure removes every member already installed and returns the member's failure. |
| `removeUserScriptGroup` | An unknown group is `webview.notFound`. |
| `createWebMessageChannel` | Needs the `createWebMessageChannel` capability; the host id is tracked as open. |
| `postWebMessage` | An unopened/closed channel is `webview.channelClosed`; malformed `dataJson` is `webview.invalidRequest`. |
| `closeWebMessageChannel` | Idempotency is expressed as a typed `webview.channelClosed` for an unknown channel; a known channel is removed before the native close. |
| `webMessagesOf` | Maps `WebMessageReceived` events; closes when the view's event stream closes (dispose). |

## Host envelope operations (method channel)

`createMessageChannel` → channel id string; `postWebMessage`;
`closeMessageChannel`. Native page messages arrive as
`{"type": "webMessage", "payload": {channelId, dataJson, sourceOrigin, sourceFrameId}}`.

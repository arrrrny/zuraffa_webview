# Contract: public API additions

Exported from `package:zuraffa_webview/zuraffa_webview.dart`.

## Controller (`WebViewController`)

```dart
// Evaluation - arguments are JSON-encoded; a function completion value is called with them.
Future<Result<JavaScriptResult, AppFailure>> evaluateJavaScript({
  required String script,
  List<Object?> arguments = const <Object?>[],
});

// Handlers
Future<Result<void, AppFailure>> registerJavaScriptHandler({
  required String name,
  required Future<Object?> Function(Object? payload) onMessage,
});
Future<Result<void, AppFailure>> unregisterJavaScriptHandler({required String name});

// Injection
Future<Result<void, AppFailure>> injectStyleSheet({
  required InjectionContent content,
  ScriptInjectionTime injectionTime = const DocumentEnd(),
});
Future<Result<void, AppFailure>> injectJavaScript({
  required InjectionContent content,
  ScriptInjectionTime injectionTime = const DocumentEnd(),
});
Future<Result<void, AppFailure>> addUserScriptGroup(UserScriptGroup group);
Future<Result<void, AppFailure>> removeUserScriptGroup(String groupId);

// Messaging
Stream<WebMessage> get webMessages;
Future<Result<WebMessageChannel, AppFailure>> createWebMessageChannel();
Future<Result<void, AppFailure>> postWebMessage({required String channelId, required Object? data});
Future<Result<void, AppFailure>> closeWebMessageChannel({required String channelId});
```

## Documented semantics

- `registerJavaScriptHandler` rejects a duplicate name with
  `webview.bridgeHandlerExists` (FR-006: rejection, never replacement).
- `webMessages` is a broadcast stream; it delivers only messages on open
  channels and closes when the controller is disposed.
- Every method refuses after `dispose()` with `webview.disposed`.

## Exported types

`InjectionContent` (`StringInjection`, `AssetInjection`, `UrlInjection`),
`UserScriptGroup`, `WebMessage`, `WebMessageChannel`,
`InjectionContentResolver`, and the `WebMessageReceived` event leaf.

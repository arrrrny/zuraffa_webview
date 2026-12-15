## Summary

Eliminate two Swift compiler warnings in the native plugin hosts: an unnecessary `try` around a non-throwing initializer, and a `createArgsCodec()` return type whose optionality does not match the `FlutterPlatformViewFactory` protocol requirement. This is maintenance (warning cleanup), not a bug (the app builds and runs) and not a feature (no user-facing capability changes).

Verbatim from `flutter run` on macOS:

```
ZuraffaWebviewPlugin.swift:3575:8: warning: result of 'createArgsCodec()' has different optionality than expected by protocol 'FlutterPlatformViewFactory'
ZuraffaWebviewPlugin.swift:858:22: warning: no calls to throwing functions occur within 'try' expression
```

## Affected Paths

- `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift:858` — `let server = try LocalhostServer(root: root, port: rawPort)`; `LocalhostServer.init(root:port:)` (same file, line 3636) is non-throwing, only `server.start()` throws.
- `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift:3575` — `func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol` in `WebViewFactory`; protocol requirement is optional.
- `ios/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift:575` — same `createArgsCodec()` optionality mismatch in the iOS host; CI builds iOS too (`flutter build ios --simulator --debug`).

## Proposed Approach

- macOS line 858: drop `try` from the `LocalhostServer` initializer call; keep the surrounding `do/catch` because `server.start()` still throws.
- Both hosts: change the signature to `func createArgsCodec() -> (FlutterMessageCodec & NSObjectProtocol)?` and return the shared standard codec unchanged.

## Constitution Check

Honors `.specify/memory/constitution.md`: no entities/value objects touched (I), no Dart architecture changes (II, III), no generated files touched, no new dependencies, and platform isolation (VI) is unchanged. Verification is the native build CI already runs (`build-macos`, `build-ios`), plus a green Dart analyze/test suite.

## Verification

- `flutter build macos --debug` in `example/` — zero warnings from these files.
- `flutter build ios --simulator --debug` — CI's `build-ios` command.
- `flutter analyze` and the Dart test suite remain green (no Dart change).

Assessment: `.specify/chores/swift-build-warnings/assessment.md`

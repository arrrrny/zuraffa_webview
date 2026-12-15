## Summary

Eliminates the two Swift compiler warnings emitted by the macOS plugin host:

- `createArgsCodec()` returned a non-optional codec while `FlutterPlatformViewFactory` expects an optional one.
- `try` was applied to `LocalhostServer(root:port:)`, which does not throw; only `start()` does.

## Changes

| File | Change |
|------|--------|
| `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift` | Dropped the unnecessary `try`; `createArgsCodec()` now returns `(FlutterMessageCodec & NSObjectProtocol)?` |

The iOS host was checked too but left unchanged: its Flutter framework requires the non-optional `createArgsCodec()` signature (an optional one fails to compile).

## Verification

- `flutter build macos --debug` in `example/` → `✓ Built .../zuraffa_webview_example.app`, zero warnings.
- `flutter build ios --simulator --debug` in `example/` → `✓ Built build/ios/iphonesimulator/Runner.app`, zero warnings.
- No Dart source changed.

Assessment: `.specify/chores/swift-build-warnings/assessment.md`

Closes #67.

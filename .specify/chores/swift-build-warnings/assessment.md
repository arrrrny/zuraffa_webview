# Chore Assessment: Swift build warnings in the macOS/iOS plugin hosts

- **Slug**: swift-build-warnings
- **Created**: 2026-12-15
- **Source**: pasted text (flutter run output) + user request
- **Verdict**: in scope
- **Size**: small

## Report (verbatim or summarized)

From `flutter run` on macOS in `example/`:

```
ZuraffaWebviewPlugin.swift:3575:8: warning: result of 'createArgsCodec()' has different optionality than expected by protocol 'FlutterPlatformViewFactory'
  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
     ^                          ? optional func createArgsCodec() -> (any FlutterMessageCodec & NSObjectProtocol)?
ZuraffaWebviewPlugin.swift:858:22: warning: no calls to throwing functions occur within 'try' expression
  let server = try LocalhostServer(root: root, port: rawPort)
```

## Summary

Eliminate two Swift compiler warnings in the native plugin hosts: an
unnecessary `try` around a non-throwing initializer, and a `createArgsCodec()`
return type whose optionality does not match the `FlutterPlatformViewFactory`
protocol requirement. This is maintenance (warning cleanup), not a bug (the app
builds and runs) and not a feature (no user-facing capability changes).

## Constitution Check

- **I. Generated Domain Model** — no entities or value objects touched.
- **II. Use-Case Centric Delivery** / **III. Clean Architecture** — only the
  native platform host changes; no domain/application/presentation Dart code.
- **IV. Test-First, 100% Coverage** — applies to hand-written Dart code; this
  chore changes native Swift only. Verification is the native build (the same
  commands CI runs in `build-macos` / `build-ios`), plus the Dart suite stays
  green since nothing Dart-side changes.
- **VI. Platform Isolation** — the Swift hosts remain the platform adapters;
  no port contract changes.
- No new dependencies, no generated files (`*.zorphy.dart`, `*.g.dart`) touched.

## Affected Paths

- `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift:858` — `let server = try LocalhostServer(root: root, port: rawPort)`; `LocalhostServer.init(root:port:)` (same file, line 3636) is non-throwing, only `server.start()` throws.
- `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift:3575` — `func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol` in `WebViewFactory`; protocol requirement is optional.
- `ios/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift:575` — same `createArgsCodec()` optionality mismatch in the iOS host; CI builds iOS too (`flutter build ios --simulator --debug`), so the same warning class applies there.

## Proposed Approach

**Preferred**:
- macOS line 858: drop `try` from the `LocalhostServer` initializer call; keep
  the surrounding `do/catch` because `server.start()` still throws.
- Both hosts: change the signature to
  `func createArgsCodec() -> (FlutterMessageCodec & NSObjectProtocol)?` and
  return the shared standard codec unchanged.

**Alternatives**:
- Suppress with `@available`/protocol-extension tricks — rejected: fixing the
  optionality is the correct signature.

**Paths likely to change**:
- `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift`
- `ios/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift`

**Verification to run**:
- `flutter build macos --debug` in `example/` — expect zero warnings from these files.
- `flutter build ios --simulator --debug` in `example/` (or the plugin example) — CI's `build-ios` command.
- `flutter analyze` and the Dart test suite remain green (no Dart change).

## Risks & Considerations

- Low blast radius: signature-level compatibility fix; `FlutterStandardMessageCodec.sharedInstance()` still satisfies the optional return.
- Removing `try` must not remove the `do/catch`: `server.start()` still throws.
- Swift hosts cannot be unit-tested from Dart; the build is the gate.

## Open Questions

- None.

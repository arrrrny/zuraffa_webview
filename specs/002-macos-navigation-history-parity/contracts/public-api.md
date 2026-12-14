# Contract: Public API Additions

`WebViewController` gains four methods. All return `Result<T, AppFailure>` and
refuse after disposal.

```dart
Future<Result<NavigationState, AppFailure>> goToHistoryEntry(int index);
Future<Result<WebHistory, AppFailure>> readWebHistory();
Future<Result<NavigationState, AppFailure>> reloadFromOrigin();
Future<Result<PageInfo, AppFailure>> readPageInfo();
```

`WebViewEvent` gains `PageTitleChanged`, `PageUrlChanged`, `HistoryChanged`.

The macOS adapter's capability descriptor adds `goToHistoryEntry`,
`readWebHistory`, `reloadFromOrigin`, `readPageInfo` to `supportedOperations`.

## Guarantees

- `goToHistoryEntry` validates the index against the latest `WebHistory`
  before dispatching; an invalid index never reaches the platform.
- `readPageInfo` returns one atomic snapshot; fields never come from separate
  engine reads.
- No event is emitted after `dispose`.
- Unsupported adapters fail with `webview.unsupported`; they never return a
  fabricated success.

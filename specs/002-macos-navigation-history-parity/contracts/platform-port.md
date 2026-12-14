# Contract: Platform Port Additions

The four operations extend `WebViewPlatformPort`. Every adapter implements
them or declares them unsupported.

```dart
Future<Result<NavigationState, AppFailure>> goToHistoryEntry(
  GoToHistoryEntryIntent intent, {
  required String requestId,
  required ZfaContext context,
});

Future<Result<WebHistory, AppFailure>> readWebHistory(
  ReadWebHistoryIntent intent, {
  required String requestId,
  required ZfaContext context,
});

Future<Result<NavigationState, AppFailure>> reloadFromOrigin(
  ReloadFromOriginIntent intent, {
  required String requestId,
  required ZfaContext context,
});

Future<Result<PageInfo, AppFailure>> readPageInfo(
  ReadPageInfoIntent intent, {
  required String requestId,
  required ZfaContext context,
});
```

## Failure contract

| Condition | Code | Type |
| --- | --- | --- |
| index outside the current history | `webview.invalidRequest` | unexpected |
| adapter does not implement the operation | `webview.unsupported` | unsupported |
| view disposed | `webview.disposed` | conflict |
| native error | mapped by `WebViewFailureMapper` | preserves cause |

## macOS channel operations

| Op | Payload | Reply |
| --- | --- | --- |
| `goToHistoryEntry` | `webViewId`, `index` | navigation state |
| `readWebHistory` | `webViewId` | `{currentIndex, entries:[{index,url,title,isCurrent}]}` |
| `reloadFromOrigin` | `webViewId` | navigation state |
| `readPageInfo` | `webViewId` | `{url, originalUrl, title, progress, isLoading, hasOnlySecureContent}` |

Events on the existing envelope: `pageTitleChanged`, `pageUrlChanged`,
`historyChanged`.

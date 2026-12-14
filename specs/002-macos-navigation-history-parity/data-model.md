# Data Model: macOS Navigation and History Parity

All types are Zorphy-generated (`@ZorphyValue` / `@ZorphyUnion`); no field is
hand-written.

## WebHistoryEntry

One entry of the session history.

| Field | Type | Rules |
| --- | --- | --- |
| `index` | `int` | 0-based position in the list; unique within a history |
| `url` | `Uri?` | the entry's URL, null for an empty entry |
| `title` | `String?` | the title WebKit last recorded, null when unknown |
| `isCurrent` | `bool` | true for exactly one entry in a non-empty history |

## WebHistory

The ordered session history.

| Field | Type | Rules |
| --- | --- | --- |
| `currentIndex` | `int` | index of the current entry; -1 only when the list is empty |
| `entries` | `List<WebHistoryEntry>` | ordered oldest to newest; bounded by the engine |

Validation: `entries.isEmpty` implies `currentIndex == -1`; otherwise
`0 <= currentIndex < entries.length` and exactly one entry has `isCurrent`.

## PageInfo

One atomic page snapshot.

| Field | Type | Rules |
| --- | --- | --- |
| `url` | `Uri?` | current URL, null before the first navigation |
| `originalUrl` | `Uri?` | first URL of the redirect chain |
| `title` | `String?` | page title, may be empty |
| `progress` | `double` | 0.0–1.0 |
| `isLoading` | `bool` | true while the engine is loading |
| `hasOnlySecureContent` | `bool` | true when every resource was delivered securely |

## Event variants added to `WebViewEvent`

| Variant | Fields |
| --- | --- |
| `PageTitleChanged` | `webViewId`, `title` |
| `PageUrlChanged` | `webViewId`, `url` |
| `HistoryChanged` | `webViewId`, `canGoBack`, `canGoForward` |

## Intents added

| Intent | Fields |
| --- | --- |
| `GoToHistoryEntryIntent` | `webViewId`, `index`, `requestNonce` |
| `ReadWebHistoryIntent` | `webViewId`, `requestNonce` |
| `ReloadFromOriginIntent` | `webViewId`, `requestNonce` |
| `ReadPageInfoIntent` | `webViewId`, `requestNonce` |

## State transitions

A view starts with an empty history (`currentIndex = -1`, no entries) and a
zero `PageInfo`. Each successful navigation appends or moves the current
entry; `HistoryChanged` follows every engine history update. Disposal freezes
all values: later reads fail typed and no event is delivered.

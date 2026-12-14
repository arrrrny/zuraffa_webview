# Data Model: macOS JavaScript and Messaging Parity

All domain types are Zorphy-generated declarations; only the source
declaration is hand-written and the `*.zorphy.dart` part is generated.

## New entities

### `InjectionContent` (union, `lib/src/domain/entities/injection_content/`)

| Leaf | Field | Meaning |
| --- | --- | --- |
| `StringInjection` | `String content` | Content carried inline. |
| `AssetInjection` | `String assetPath` | Content read from a Flutter asset. |
| `UrlInjection` | `String url` | Content fetched from an absolute HTTP(S) URL. |

Resolved to text by `InjectionContentResolver` before any platform call.

### `UserScriptGroup` (value, `lib/src/domain/entities/user_script_group/`)

| Field | Type | Meaning |
| --- | --- | --- |
| `id` | `String` | Developer-supplied identity; duplicates are rejected. |
| `injectionTime` | `ScriptInjectionTime` | `DocumentStart` or `DocumentEnd`. |
| `forMainFrameOnly` | `bool` | Per-frame injection switch. |
| `scripts` | `List<InjectionContent>` | JavaScript members. |
| `styles` | `List<InjectionContent>` | CSS members. |

Expanded into user scripts `<id>:js:<i>` / `<id>:css:<i>`, removed as a unit.

### `WebMessageChannel` (value, `lib/src/domain/entities/web_message_channel/`)

| Field | Type | Meaning |
| --- | --- | --- |
| `id` | `String` | Native channel id (`channel-<n>`). |
| `webViewId` | `String` | The view that owns it. |

### `WebMessage` (value, `lib/src/domain/entities/web_message/`)

| Field | Type | Meaning |
| --- | --- | --- |
| `channelId` | `String` | The channel the page posted on. |
| `dataJson` | `String` | The payload in JSON form. |
| `sourceOrigin` | `String` | Security origin of the posting frame. |
| `sourceFrameId` | `String` | `main` or `sub`. |

## Extended types

- `UserScript` gains `bool? forMainFrameOnly` (null = platform default, main
  frame only). The macOS host forwards it to `WKUserScript`.
- `WebViewEvent` gains `WebMessageReceived { webViewId, channelId, dataJson,
  sourceOrigin, sourceFrameId }`.

## State owned by `HostWebViewAdapter`

| Map | Key → value | Lifetime |
| --- | --- | --- |
| `_scriptGroups` | view → group id → installed script ids | cleared on group removal and dispose |
| `_messageChannels` | view → open channel ids | cleared on close and dispose |

## State owned by `WebViewController`

| Field | Meaning |
| --- | --- |
| `_openChannels` | Channels whose creation succeeded and that are not closed. |
| `_webMessages` | Broadcast stream of accepted page messages; closed on dispose. |

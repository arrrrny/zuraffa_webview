# Darwin verification rows

Two acceptance rows of the parity tour can only run on a macOS host with an
iOS simulator, and the tour lives in the `flutter_intercept_app` app repo,
which is not reachable from this repository. This file records the rows, the
measured blocker, the evidence that already exists in this repo, and the run
that closes them. It is the documented-blocker resolution the first row's
parenthetical allows.

Tracking follow-up: [#239](https://github.com/arrrrny/zuraffa_webview/issues/239),
from [#232](https://github.com/arrrrny/zuraffa_webview/issues/232) via
PR [#237](https://github.com/arrrrny/zuraffa_webview/pull/237).

## The rows

- [ ] capture yields the `/api/orders` exchange on macOS and on the iOS
      simulator (or the unsupported setting is reported as the documented
      blocker).
- [ ] headless order fetch extracts the orders/items on the iOS simulator,
      matching macOS.

## Why they are not run here

- **No Darwin runtime on this host.** The pool task that owns this follow-up
  ran on a Linux host (`moskva`, platform `linux`). Only hosts declaring
  `macos`/`ios` in `concurrency.hosts.<machine>.platforms` can run the rows,
  and the pool's Linux lanes cannot.
- **The parity tour is not reachable.** The tour is
  `integration_test/parity_tour_test.dart` in the `flutter_intercept_app` app
  repo, and that repository is not reachable from this repo or from the fleet
  (`gh repo view` cannot resolve it under any owner tried). A Darwin host
  alone would not be enough.
- **Device checks are release-lane work.** This repo already records that
  boundary: `specs/015-darwin-native-parity-gaps/spec.md` states that device
  smoke tests and a published release are owned by the release lane and
  cannot be produced by an implementation task on this host.

## The settings report (from #232)

The tour printed these on macOS 26.7.3 and an iPhone 17 Pro simulator
(iOS 26.5) — the pre-fix report that issue #254 corrects:

```text
macOS: platform=macos applied=[bridgeEnabled, mediaPlaybackRequiresUserGesture] unsupported=[bridgeAllowedOrigins, captureEnabled] ignored=[]
iOS:   platform=ios  applied=[bridgeAllowedOrigins, bridgeEnabled, captureEnabled, mediaPlaybackRequiresUserGesture] unsupported=[] ignored=[]
```

Issue #254 fixes the macOS half of that mismatch: the settings catalog now
honors `bridgeAllowedOrigins` and `captureEnabled` on macOS — they are
Dart-enforced (the origin allow-list in `BridgeProtocol`, the capture
orchestration in `host_webview_media.dart`), so reporting them `unsupported`
was a reporting bug, not a capability gap — and the macOS/iOS Swift hosts
record both as applied in `createView`. After the fix the macOS plan report
shows both as `applied`, identical to iOS, and `doc/webview-settings.md`
lists them as `creation-only` (not `unsupported`) in the macOS column. A
re-run of the tour on a Darwin host should therefore show them applied; the
pre-fix block above is retained as the evidence of the bug.

`doc/webview-settings.md` (generated from the settings catalog) previously
listed `captureEnabled` and `bridgeAllowedOrigins` as `unsupported` in the
macOS column; that is corrected by the #254 fix.

The report is not the whole story, and a Darwin run should settle it: capture
instrumentation posts through the page bridge, and `startCapture` refuses with
`webview.bridgeDisabled` unless `bridgeEnabled` is on
(`lib/src/data/platforms/host/host_webview_media.dart`). macOS reports
`bridgeEnabled` as applied, so the unsupported `captureEnabled` alone did not
prove why the exchange never arrived — and the #254 regression test pins that
`startCapture` returns `webview.bridgeDisabled` with `bridgeEnabled: false`
and records exchanges with `bridgeEnabled: true` + `captureEnabled: true`.

## Evidence already on master

- **Capture across navigations:** PR #237 (merged as `aed0711`) installs the
  capture instrumentation as a document-start user script for the lifetime of
  the capture session, so a page load after `startCapture` no longer drops the
  wrappers. Unit evidence:
  `test/data/platforms/host_webview_capture_lifecycle_test.dart`.
- **iOS script evaluation:** the empty/`{}` result the iOS headless row named
  ([#206](https://github.com/arrrrny/zuraffa_webview/issues/206)) was fixed by
  PR #207 (merged as `ed5d830`): the iOS host awaits the composed script with
  `callAsyncJavaScript`
  (`ios/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+NavigationAndDelegates.swift`).

## Runbook

On a macOS host that has the `flutter_intercept_app` checkout:

```bash
# in flutter_intercept_app, with the platform's device available:
flutter test integration_test/parity_tour_test.dart -d macos
flutter test integration_test/parity_tour_test.dart -d <ios-simulator-id>
```

The rows pass when the tour's capture row observes the first exchange whose
URL contains `/api/orders` on both Darwin platforms, and the
`headless_order_fetch` row reports the same `orders`/`items` counts on the iOS
simulator as on macOS (macOS measured `orders=2 items=1`). Record the tour
table in the tracking issue and tick the two boxes there.

## Ownership

The rows stay unticked until that Darwin run happens; they are owned by the
release lane, not by an implementation task on a Linux host. The settings
report mismatch itself (#254 — macOS reporting `bridgeAllowedOrigins` and
`captureEnabled` `unsupported`) is fixed by the implementation PR and does
not gate either row; the two rows remain blocked only by the external
constraints above (no Darwin runtime on Linux hosts and the unreachable
`flutter_intercept_app` parity tour).

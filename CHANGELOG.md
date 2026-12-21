## 8.0.0-dev.53

* Cross-origin page bridge (#185): the allowlist accepts exact origins,
  glob entries and the single wildcard `*`, so a multi-origin guided flow
  (login redirect through an identity provider and back) keeps the bridge,
  and with it capture, without an app-side navigation hook. Deny-by-default
  is unchanged: an empty allowlist still disables the bridge.
* Darwin native passkeys (#188): `webAuthenticationSupport` is a real Darwin
  creation setting, `PasskeyCeremony` owns one create/get ceremony through
  `ASAuthorizationController`, the platform-authenticator availability probe
  is answered natively, and background/headless behavior is explicit.
* Darwin parity gaps (#189): native file drop reaches the page, `LoadFailed`
  carries frame identity, the PDF export is bounded to the full document, and
  element fullscreen is applied on both Darwin hosts.
* Per-profile proxy (#187): the set/read/clear proxy intents carry an optional
  `profileId`, the host adapter forwards it, and the macOS/iOS hosts keep
  proxy settings per profile instead of mirroring one route onto every
  `WKWebsiteDataStore` (arrrrny/zuraffa_browser#1311). Versions without
  per-store proxies answer a typed `unsupported` instead of a silent success.

## 8.0.0-dev.52

* Carries the full-parity work of #96 (macOS/iOS/Android parity for
  `zuraffa_browser` and `zik_zak`), so consumers locked on that fix can move
  off `zikzak_inappwebview`.
* Hardening since 8.0.0-dev.51: native `LocalhostServer` hosts hardened
  (#154), method/headers/body forwarded through the content host (#152),
  base href escaped, URL credentials redacted, DOM host and Android archive
  cleanup hardened (#156), strict analyzer modes with safe channel reply
  decoding and guarded Swift casts (#157).
* macOS host extensions split and `LocalhostServer` extracted to keep files
  under 600 LOC (#146); `CookieCollection` exported from the barrel (#135);
  public API golden refreshed (#112) and context-menu row paths covered.

## 8.0.0-dev.45

* Align with the Zuraffa 8.0.0-dev.45 fleet: `zorphy`/`zorphy_annotation`
  `^3.9.5`, `zuraffa_core`/`zuraffa`/`zuraffa_flutter`/`zuraffa_codegen`
  `^8.0.0-dev.45`, and regenerate every Zorphy part.

## 8.0.0-dev.39

* Mobile interactive parity (#47): the iOS and Android hosts now serve page
  info, history navigation, origin-storage enumeration, content blockers,
  pull-to-refresh, screenshots and the interactive delegates (JS dialogs, new
  windows, HTTP auth, downloads, media permissions, file choosers), and
  `doc/platform-parity.md` is regenerated from the widened descriptors.
  `WebViewSessionService`/`PortableSession` bridge cookies and DOM storage
  through `zuraffa_core`'s `SessionService`.
* Align the package on the Zuraffa 8 lockstep train: `zuraffa_core`
  `^8.0.0-dev.40`, `zuraffa`/`zuraffa_flutter` `^8.0.0-dev.38`, `zorphy`
  `^3.9.1`, `zuraffa_codegen` `^8.0.0-dev.42`. Drop the unused
  `zuraffa_mutation_gate` dev dependency and commit the `.zfa.json` package
  manifest. CI gains a `proof` job running `zfa proof skew`,
  `zfa app --dry-run` and `zfa proof check --app example`.
* Retire the `requestNonce` workaround and regenerate every behavior as its
  true Zuraffa execution shape: all 52 use cases are ephemeral
  `ZfaUseCase<I, O>` subclasses over `WebViewPlatformPort`, no intent carries
  `requestNonce`, and `WebViewController`, `WebViewModule` and `WebView` no
  longer take a `ZfaTaskRunner`.
* Cross-platform parity contract (spec 013): every `WebViewPlatformPort`
  operation is capability-gated by its adapter's `PlatformCapabilities`
  descriptor, so an undeclared operation returns the typed
  `webview.unsupported` failure without a platform call. The descriptors are
  the single source of truth for macOS, iOS, Android, Web, Windows and Linux,
  and a shared parity matrix asserts descriptor/behavior agreement for every
  operation on every testable adapter.
* The presentation surface is reactive: `WebViewController` exposes
  `navigationState`, `pageInfo`, `webHistory` and `navigationSlice` as
  `ZfaSignal`s, with `canGoBack`, `canGoForward` and `isLoading` as
  `ZfaComputed` projections. The reactive core is a dedicated
  `ZfaController<NavigationState, ZorphyIntentBase, NavigationState>`;
  `WebViewController` stays the Flutter-facing facade over the platform
  operations. This is a breaking change for consumers of the published API:
  `WebViewController` no longer extends
  `ZfaController<NavigationState, ZorphyIntentBase, NavigationState>`,
  `navigationState` was a `ValueListenable<NavigationState>` (so
  `ValueListenableBuilder` and `addListener` call sites must move to
  `ZfaSignalBuilder` / `ZfaEffect`), `EmbeddedWebView.onSizeChanged` now
  takes a `({int width, int height, double devicePixelRatio})` record
  instead of an `EmbeddedViewSize`,
  `WebViewController.reportViewSize` takes named
  `{required int width, required int height, required double devicePixelRatio}`
  arguments, `setContextMenuEntries` takes
  `List<({String id, String label})>` records, and `WebViewPlatformPort`
  gains `profileStoreKeys`, `initialNavigationStateOf` and
  `createPrintJobRegistry`.
* The architectural proof gates are green and wired: `zfa proof check`
  reports zero boundary violations on the package tree and
  `zfa doctor --strict` exits 0 in CI alongside `zfa proof skew`,
  `zfa plugin verify`, `zfa app --dry-run` and `zfa proof check --app example`
  (webview#49). The event union now carries typed entities
  (`NavigationStateChanged.state`, `WebMessageReceived.message`,
  `PasskeyRequested.request`, `NotificationClicked.notification`), and
  `WebViewSettings` is a `@ZorphyValue` (a settings profile is a value, not
  behavioral state). `WebViewSessionService` is renamed
  `WebViewSessionDataSource`; the profile-store keys, print-job registry and
  headless pool reach presentation through domain ports.

## 8.0.0-dev.38

* Remove unused `zuraffa_ui: ^0.3.1` from `dependencies:` so consumers on
  `zuraffa_ui` 8.x resolve without version conflicts.
* Move `zorphy` from `dependencies:` to `dev_dependencies:`.

## 8.0.0-dev.37

Aligns the package onto the Zuraffa v8 kernel (`zuraffa_core`,
`zuraffa_flutter` and `zuraffa` `^8.0.0-dev.37`) and Zorphy `3.8.2`.

* `WebViewModule` now implements `ZfaModule` (identity, descriptors,
  configure, start/stop lifecycle) while keeping constructor-injected ports.
* Regenerated every `.zorphy.dart` part with Zorphy 3.8.2; no `.g.dart`
  directives remain. Entity collection getters (`CaptureLog.exchanges`,
  `CapturedExchange.requestHeaders`, `WebViewRequest.headers`, ...) now return
  `List`/`Map.unmodifiable`, so mutating one throws `UnsupportedError` — a
  runtime-visible change for consumers.
* Removed the analyzer's remaining infos and migrated the example to
  `material_ui`.
* Moved the documentation folder to the Pub-conventional `doc/`.

## 0.0.1

Initial development release of the federated Flutter WebView.

* One platform port (`WebViewPlatformPort`) over generated Zuraffa use cases
  and Zorphy entities.
* Embedded, headless and in-app browser controllers.
* Navigation, JavaScript evaluation with a bounded typed result, cookies
  (read/set/delete/clear), web storage, capture and a page bridge.
* User-script injection at document start and document end.
* Dart hosts for Web and Windows (WebView2); native hosts for Android
  (Kotlin), iOS and macOS (Swift).
* 100% line coverage of hand-written Dart, enforced by
  `tool/check_coverage.sh`, plus a provenance gate for generated files.

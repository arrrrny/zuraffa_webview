# Cycle Log: WebView Platform Core

Append only. Newest last. Every entry's `red` block is the evidence that the test
existed and failed before the implementation.

## Baseline

- suite: `flutter test --concurrency=2` -> 3 passed, 0 failed
- commit: `402d642`
- recorded: cycle 0, before any change

## Cycle 1: U1 WebViewHandle equality and wire round-trip

- test: `test/domain/entities/web_view_handle/web_view_handle_invariants_test.dart::equal handles share the same id` and `::wire round-trip preserves the id` (new)
- red: `flutter test test/domain/entities/web_view_handle/web_view_handle_invariants_test.dart --concurrency=2`
  -> `Error: Undefined name 'WebViewHandle'` (1 failed)
- green: `zfa make entity:WebViewHandle --spec '{"principalKey":"id","fields":{"id":"String"}}'`
  emitted `lib/src/domain/entities/web_view_handle/web_view_handle.dart`; the `.zorphy.dart`
  part required `dart run build_runner build --delete-conflicting-outputs` because the
  make step exited 1 without emitting it.
  `flutter test test/domain/entities/web_view_handle --concurrency=2` -> 7 passed, 0 failed
- refactor: the invariant test was corrected to Zorphy's boundary constructor
  (`WebViewHandle.fromTrusted`) after the first green attempt showed there is no raw
  constructor; no production code changed.
- follow-up: the generated seed test imported `package:test`, which a Flutter package does
  not have; filed zuraffa_codegen#495 and added `test` as a dev dependency (TOOLCHAIN.md).
- misfires: `zfa entity create` and `zfa build` are absent in 8.0.0-dev.26 (comment on
  zuraffa_codegen#491); `zfa make entity:` wrote the entity but not its Zorphy part.
- commit: pending

## Cycle 2: U3 WebResourceError is a closed union

- test: `test/domain/entities/web_resource_error/web_resource_error_exhaustive_test.dart::is a closed union with one leaf per failure kind` (new)
- red: `flutter test test/domain/entities/web_resource_error --concurrency=2`
  -> compile error, the union types do not exist (1 failed)
- green: `zfa make entity:WebResourceError --spec '{"archetype":"union","explicitSubTypes":[...],"hierarchy":[...]}'`
  emitted the root plus 12 leaves; `dart run build_runner build --delete-conflicting-outputs`
  generated the Zorphy part (132 s, after build.yaml was scoped to lib/ and test/).
  `flutter test test/domain/entities/web_resource_error --concurrency=2` -> 1 passed, 0 failed
- refactor: `build.yaml` now bounds the Zorphy builder to `lib/**` and `test/**`; it had been
  walking the example app's platform build symlinks (842 inputs, 397 s).
- follow-up: the leaf-detail behavior U4 stays PENDING for the loop.
- commit: pending

## Notes and deviations

- Cycle 2's first commit captured a deleted Zorphy part: a `build_runner --delete-conflicting-outputs`
  run had removed the previously generated `web_view_handle.zorphy.dart`, and the gate command was
  piped into `tail`, whose exit status (0) masked the failing suite before `&& git commit`.
  The part was regenerated in 2 s and the suite re-run (12 passed). Rule going forward: capture a
  test command's exit code directly, never through a pipeline.

## Cycle 3: U7 NavigationState equality and copyWith

- test: `test/domain/entities/navigation_state/navigation_state_invariants_test.dart` (new)
- red: `flutter test test/domain/entities/navigation_state` -> `Error when reading '...navigation_state.dart': No such file or directory` (exit 1)
- green: `zfa make entity:NavigationState --spec '{"archetype":"value","fields":{...}}'`
  + `dart run build_runner build` (10 s) -> 2 passed, 0 failed
- refactor: none
- follow-up: U5/U6 (progress bounds) re-homed to the use-case section: Zorphy emits no field
  constraints, so an entity cannot enforce them.
- commit: pending

## Cycle 4: U9 WebViewEvent is a closed lifecycle union

- test: `test/domain/entities/web_view_event/web_view_event_exhaustive_test.dart` (new)
- red: `flutter test test/domain/entities/web_view_event` -> `Type 'WebViewEvent' not found` (exit 1)
- green: `zfa make entity:WebViewEvent --spec '{"archetype":"union",...}'` + `dart run build_runner build`
  (13 s) -> 1 passed
- refactor: none
- misfire handled: Zorphy's archetype lint `ZORPHY_LINT_NO_BOOL_FLAGS` refused `isLoading` on a union
  branch (it is a lifecycle flag, not a domain boolean). The field was removed from the event DTO:
  `LoadStarted`/`LoadStopped`/`LoadFailed` already carry the lifecycle. The generated source was
  deleted and regenerated with the corrected spec.
- note: build_runner 2.17 no longer accepts `--delete-conflicting-outputs` (it warns and ignores it).
- follow-up: U8 (event ordering helper) stays PENDING.
- commit: pending

## Cycle 5: U12 WebViewSettings equality and copyWith

- test: `test/domain/entities/web_view_settings/web_view_settings_invariants_test.dart` (new)
- red: `flutter test test/domain/entities/web_view_settings` -> `Type 'WebViewSettings' not found` (exit 1)
- green: `zfa make entity:WebViewSettings --spec '{"archetype":"value","fields":{...}}'`
  + `dart run build_runner build` (12 s) -> 2 passed
- refactor: none
- misfire handled: a sibling-typed field (`mixedContentMode: MixedContentMode`) is impossible today;
  the field is a validated `String` instead. Filed zuraffa_codegen#498 with the analyzer evidence
  (make exits 0 while the generated part has 16 errors).
- follow-up: U10 (defaults) and U11 (bridge origin invariant) re-homed on the create use case.
- commit: pending

## Cycle 6 (partial): WebViewRequest generated

- test: `test/domain/entities/web_view_request/web_view_request_invariants_test.dart` (new)
- red: `flutter test test/domain/entities/web_view_request` -> `Type 'WebViewRequest' not found` (exit 1)
- green: `zfa make entity:WebViewRequest` + `dart run build_runner build` (15 s) -> 1 passed
- blocked during the cycle: the bundled `LoadRequestIntent` was refused by Zorphy
  (`ZORPHY_E004`, a sibling `@ZorphyValue` has no canonical command wire form). The intent was
  dropped from the spec and regenerated without it; the use-case/intent contract is recorded in
  research.md R15.
- refactor: none
- follow-up: U13–U15 stay homed on the load use case; U16 (headers immutability) is PENDING.

## Cycle 7: U101 ReadNavigationState use case

- test: `test/domain/usecases/read_navigation_state_usecase_test.dart` (new): forwards the intent with
  a correlation id and the exact context, propagates a typed port failure unchanged, and a cancelled
  context never reaches the port
- red: the generated use case did not compile (`_port` undefined vs the declared
  `_webViewPlatformPort`) -> reported zuraffa_codegen#502 -> regenerated with `serviceField` equal to
  the derived field name; the test then failed to compile on the intent constructor, and finally
  failed on an identity assertion
- green: `flutter test test/domain/usecases/read_navigation_state_usecase_test.dart` -> 3 passed
- refactor: the platform port moved to `lib/src/domain/ports/` (the generated use case lives in
  `lib/src/domain/usecases/` and its dependency must point inward), and its signature matches the
  emitted call `(intent, {requestId, context})`.
- insight: the durable runner rehydrates the intent through its wire envelope, so identity is not
  preserved across the phase boundary; assert payload fields, not `same`.
- commit: pending

## Cycle 8: LoadRequest use case (U98 partial)

- test: `test/domain/usecases/load_request_usecase_test.dart` (new): forwards the payload with a
  correlation id and context, propagates a typed failure, cancellation never reaches the port
- red: `zfa make usecase:LoadRequest` refused `"outputType":"bool"` (`"bool" is declared by no
  library`) -> reported zuraffa_codegen; worked around with `outputType: NavigationState`
- green: `flutter test test/domain/usecases` -> 6 passed
- refactor: the read-use-case fake grew the new port method; a shared helper is still owed (T011)
- follow-up: U98 stays PENDING until load events (`loadStarted`) are wired.
- commit: pending

## Cycle 9: Reload use case

- test: `test/domain/usecases/reload_usecase_test.dart` (new)
- red: `ReloadIntent` and `ReloadUseCase` did not exist (compile error)
- green: `zfa make entity:ReloadIntent` + `zfa make usecase:Reload --only` + `dart run build_runner
  build` (38 s) -> `flutter test test/domain/usecases` -> 9 passed
- refactor: extracted `test/helpers/recording_webview_port.dart` (the port's third method made
  per-test fakes duplication); the read and load tests now reuse it.
- commit: pending

## Cycle 10: StopLoading use case

- test: `test/domain/usecases/stop_loading_usecase_test.dart` (new)
- red: `StopLoadingIntent` and `StopLoadingUseCase` did not exist (compile error)
- green: `zfa make entity:StopLoadingIntent` + `zfa make usecase:StopLoading --only` + build
  -> `flutter test test/domain/usecases` -> 12 passed
- refactor: the shared recording port grew the new method; no test-local fakes remain.
- commit: pending

## Cycle 11: GoBack / GoForward use cases (U100)

- test: `test/domain/usecases/go_back_forward_usecases_test.dart` (new)
- red: the intents and use cases did not exist (compile error)
- green: `zfa make entity:GoBackIntent`, `zfa make entity:GoForwardIntent`,
  `zfa make usecase:GoBack --only`, `zfa make usecase:GoForward --only` -> 17 passed
- observation: a chained `zfa make entity:A --spec ... --then entity:B --spec ...` emitted only the
  last step; the missing step was generated alone. Recorded, not yet reported (needs a dry-run
  reproduction to confirm it is a defect rather than chain semantics).
- refactor: shared recording port extended for both methods.
- commit: pending

## Cycle 12: U61 post-dispose event silence

- test: `test/data/datasources/webview_event_stream_test.dart` (new): ordered forwarding, events after
  dispose dropped, stream closed on dispose, idempotent dispose
- red: `WebViewEventStream` did not exist; then compile errors because Zorphy union leaves expose
  `fromTrusted` (not a raw constructor), the same boundary rule as entities
- green: `flutter test test/data/datasources/webview_event_stream_test.dart` -> 4 passed
- refactor: none
- insight: union leaves use `fromTrusted`; intents are the exception with plain constructors.
- commit: pending

## Cycle 13: U59/U60/U62 lifecycle owner

- test: `test/data/datasources/webview_lifecycle_owner_test.dart` (new, 5 tests) plus a
  `source.hasListener` assertion in the event stream test
- red: `WebViewLifecycleOwner` did not exist (compile error)
- green: 5 passed; `test/data/datasources` -> 9 passed
- design note: `run` returns the completer future (not the operation's), so disposal settles the
  caller immediately while the late platform answer is ignored; resource releases are isolated.
- commit: pending

## Cycle 14: DisposeWebView use case (U102)

- test: `test/domain/usecases/dispose_webview_usecase_test.dart` (new) plus the generator's seed
  `test/domain/usecases/dispose_web_view_test.dart`
- red: `DisposeWebViewIntent` and `DisposeWebViewUseCase` did not exist
- green: `zfa make entity:DisposeWebViewIntent` + `zfa make usecase:DisposeWebView --only`
  (`outputType: WebViewHandle`) -> `flutter test test/domain/usecases` -> 21 passed, 1 skipped
  (the generated placeholder)
- observation: on 8.0.0-dev.27 the use-case generator also emits a seed test, which imports
  `package:test` in a Flutter package (the same issue as zuraffa_codegen#495, already reported)
- refactor: shared recording port extended
- commit: pending

## Cycle 15: CreateWebView use case

- test: `test/domain/usecases/create_webview_usecase_test.dart` (new)
- red: `CreateWebViewIntent` and `CreateWebViewUseCase` did not exist
- green: `zfa make entity:CreateWebViewIntent` + `zfa make usecase:CreateWebView --only`
  (`outputType: WebViewHandle`, identity `profileId`) -> 25 passed, 2 generated placeholders skipped
- refactor: shared recording port extended; the port now has eight operations.
- note: the settings payload crosses as JSON (`settingsJson`) because an intent field
  cannot be a sibling value object (research R15); the adapter reconstructs `WebViewSettings`.
- commit: pending

## Cycle 16: Web adapter over the host seam

- test: `test/data/platforms/web/web_webview_adapter_test.dart` (new, 6 tests)
- red: `WebWebViewAdapter` and `WebContentHost` did not exist
- green: 6 passed: create registers a live handle, invalid settings JSON is refused without
  touching the host, an unknown view is refused as `webview.disposed`, host failures propagate
  unchanged, dispose releases once + is idempotent + closes events, and every navigation command
  delegates exactly once in order.
- refactor: the port gained `eventsOf(webViewId)`; the shared recording double carries a
  broadcast controller.
- note: the shared parameterized contract suite (T029/U90) is still to be written; this test
  covers the adapter's own behaviors only.
- commit: pending

## Cycle 17: shared port contract (U38, U90)

- test: `test/helpers/platform_port_contract.dart` (the parameterized suite) and
  `test/data/platforms/web/web_adapter_contract_test.dart` (its first adapter)
- red: the harness and suite did not exist
- green: `flutter test test/data/platforms/web` -> 10 passed (6 adapter + 4 contract):
  create-then-read, idempotent dispose, every operation after dispose fails with
  `webview.disposed`, and events are ordered and stop after dispose.
- refactor: `FakeWebContentHost` extracted to `test/helpers/`.
- remaining contract gaps: capability gating (U36) needs the capabilities descriptor; a
  second adapter must run the same suite for US8-AC2 to be fully met.
- commit: pending

## Cycle 18: WebViewController lifecycle (U115)

- test: `test/presentation/webview/webview_controller_test.dart` (new, 4 tests)
- red: `WebViewController` did not exist
- green: 4 passed: create forwards the configuration once and carries the handle, create
  propagates a typed failure, every navigation method reaches the port once, dispose forwards
  once + is idempotent + later calls are refused with `webview.disposed` without touching the port
- design note: `dispose` returns a typed `Result` instead of `void` so a platform failure is not
  swallowed; the second call returns success.
- follow-up: the controller does not yet expose the event stream or a navigation-state
  listenable, nor capabilities (U114 stays PENDING).
- commit: pending

## Cycle 19: controller observability (U114 partial)

- test: `test/presentation/webview/webview_controller_events_test.dart` (new, 4 tests)
- red: `navigationState` did not exist on the controller
- green: 8 presentation tests pass: idle initial state, NavigationStateChanged updates
  url/title/progress/history, LoadStarted/LoadStopped drive the loading flag, events after
  dispose are not applied, and `events` is one cached stream.
- design: the navigation listenable is driven ONLY by engine events; the controller cancels its
  subscription and disposes the notifier on dispose.
- remaining for U114: `capabilities` (needs the PlatformCapabilities entity and a port member).
- commit: pending

## Cycle 20: PlatformCapabilities entity

- test: `test/domain/entities/platform_capabilities/platform_capabilities_invariants_test.dart` (new)
- red: the type did not exist
- green: `zfa make entity:PlatformCapabilities --spec '{"archetype":"value",...}'` + build -> 2 passed
- commit: included in cycle 21

## Cycle 21: capability gating (U19/U20/U36) and controller capabilities (U114)

- test: `test/data/platforms/web/web_webview_adapter_test.dart` (one new test) and the controller suite
- red: the port/host/controller had no capabilities member; the adapter had no gating
- green: the Web adapter refuses an operation absent from the host descriptor with
  `webview.unsupported` and never calls the host; an empty descriptor supports nothing.
  `flutter test test/data/platforms/web test/presentation` -> 19 passed
- design: capabilities are declared by the engine (host) and forwarded by the adapter; the
  adapter enforces them at the guard, so a capability cannot be claimed and not dispatched.
- commit: pending

## Cycle 22: typed `mixedContentMode` restored (workaround removed)

- test: `test/domain/entities/mixed_content_mode/mixed_content_mode_exhaustive_test.dart` (new) and
  the updated `web_view_settings_invariants_test.dart`
- red: `MixedContentMode` did not exist; the settings test still used the flattened String
- green: `zfa make entity:MixedContentMode` (union, 3 leaves) then the settings entity was
  regenerated against it, and `dart run build_runner build` succeeded with the sibling-typed
  field -> 3 passed
- refactor: the zuraffa_codegen#498 workaround is removed now that the generator resolves
  sibling types (verified by the successful build); data-model.md updated
- commit: pending

## Cycle 23: WebViewConfiguration composes typed siblings

- test: `test/domain/entities/web_view_configuration/web_view_configuration_invariants_test.dart` (new)
- red: the type did not exist
- green: `zfa make entity:WebViewConfiguration --spec '{"archetype":"value","fields":{"settings":"WebViewSettings","initialRequest":"WebViewRequest?","profileId":"String"}}'`
  + build (17 s) -> 4 passed, including a wire round-trip of the nested values across libraries
- refactor: none
- follow-up: U17 stays PENDING (invalid-request propagation is validated by the create use case);
  U18 (profileId default) is homed on the create use case.

## Cycle 24: SameSitePolicy union

- test: `test/domain/entities/same_site_policy/same_site_policy_exhaustive_test.dart` (new)
- red: the type did not exist
- green: `zfa make entity:SameSitePolicy` (4 leaves) + build -> 1 passed

## Cycle 25: Cookie entity (U27)

- test: `test/domain/entities/cookie/cookie_invariants_test.dart` (new, 4 tests)
- red: the type did not exist
- green: `zfa make entity:Cookie` with the typed `sameSite` field + build (18 s) -> 4 passed:
  every attribute carried, structural equality, session cookie (null expiry), wire round-trip
- follow-up: U25 (identity by name/domain/path) and U26 (expiry filtering) are store behaviors and
  stay on the cookie-store component.

## Cycle 26: ScriptInjectionTime union and UserScript entity

- test: `.../script_injection_time_exhaustive_test.dart`, `.../user_script_invariants_test.dart`
- red first for both; green via `zfa make entity:` + build -> 1 + 3 passed

## Cycle 27: BridgeDirection union and BridgeMessage entity

- test: `.../bridge_direction_exhaustive_test.dart`, `.../bridge_message_invariants_test.dart`
- red first for both; green via `zfa make entity:` + build -> 1 + 4 passed (fields, reply
  correlation with an error code, structural equality, wire round-trip of the direction)

## Cycle 28-30: interception and browser chrome families

- InterceptionAction union (Allow/Block/Redirect(uri)): exhaustive-switch test, redirect target pinned
- InterceptionRule value (position, urlPattern, nested action): 4 tests (fields, redirect target,
  structural equality, wire round-trip)
- BrowserChromeOptions value: 3 tests (fields, equality, wire round-trip)
- every generation red-first; `zfa make entity:` + build_runner green

## Cycle 31: CapturedExchange entity (U30 partial)

- test: `.../captured_exchange_invariants_test.dart` (4 tests)
- red first; `zfa make entity:CapturedExchange` + build -> 4 passed: metadata carried, a
  bodiless response keeps its size, structural equality, wire round-trip of headers and body
- this completes the 16 entity families of data-model.md
- U30's "body only for textual content within the cap" is a capture-buffer rule and stays there

## Cycle 32: DomWebContentHost + browser lane (blocked upstream)

- test: `test/web/dom_web_content_host_browser.dart` (`@TestOn('browser')`, not `_test.dart`, so
  the VM suite never loads it): same-origin state, typed cross-origin policy failure, navigate +
  idempotent dispose removes the iframe, unknown view refused, honest capability descriptor
- red: `flutter test --platform chrome` fails to COMPILE because `zuraffa_core` uses 64-bit integer
  literals JavaScript cannot represent -> reported arrrrny/zuraffa#2434
- workaround: implementation and test stay in the tree; the web lane resumes when #2434 is fixed.
  The VM suite is unaffected (verified by the file name and a VM run).
- commit: pending

## Cycle 33: CaptureBuffer (U69-U72)

- test: `test/data/datasources/capture_buffer_test.dart` (new, 7 tests)
- red: `CaptureBuffer` did not exist
- green: bounded ring keeps exactly N and evicts oldest, newest-first reads with a limit,
  body stored only for textual content within the byte cap (exactly at the cap kept, one over
  dropped, binary dropped while keeping size), unknown id typed notFound, non-positive
  capacity rejected, clear empties
- refactor: the content-type rule was added after the first green run, with its own test, before
  marking U71 done

## Cycle 34: BridgeProtocol (U77-U83)

- test: `test/data/datasources/bridge_protocol_test.dart` (new, 9 tests)
- red: `BridgeProtocol` did not exist
- green: handler-name grammar bounded on both sides (64 accepted, 65 rejected, bad first char),
  duplicate registration refused, exact origin match with scheme/port mismatches denied and a
  disabled bridge denying all, inclusive payload cap with non-JSON refused, unknown handler typed,
  unregister settles in-flight as handler-gone, dispose settles as disposed, exactly-once reply
  settlement with duplicates and late replies ignored
- design: expiry is an explicit `expire(id)` so the settlement logic is deterministic; the
  adapter owns the timer.

## Cycle 35: InterceptionEvaluator (U73-U76)

- test: `test/data/datasources/interception_evaluator_test.dart` (new, 5 tests)
- red: the type did not exist
- green: first matching rule wins regardless of list order, unmatched is allowed, the glob is
  scoped to scheme+host, a wildcard-free pattern matches exactly, and a disabled evaluator allows
  everything without inspecting rules

## Cycle 36: WebViewFailureMapper (U45-U48)

- test: `test/data/datasources/webview_failure_mapper_test.dart` (new, 3 tests)
- red: the type did not exist
- green: the documented native codes (NSURLError, Chromium net errors, adapter codes) map to their
  public failures; an HTTP status is carried only from 400 upward (399 stays unknown); an unknown
  code reaches the diagnostics sink and never appears in the user-facing message

## Cycle 37: MethodChannelWebContentHost

- test: `test/data/platforms/channel/method_channel_web_content_host_test.dart` (new, 6 tests),
  using the real `MethodChannel` intercepted by the default binary messenger (no native code)
- red: the type did not exist
- green: one typed envelope per command (v/id/op/payload), ok and error replies decoded, platform
  exceptions mapped, missing host -> `webview.unsupported`, 20 ms deadline -> `webview.timeout`,
  and a native `event` call decoded into the per-view event stream (`progressChanged` pinned)
- refactor: none
- scope note: this is the Dart half shared by the Android/iOS/macOS/Windows/Linux adapters; the
  native halves and the per-adapter contract runs are still to come.

## Cycle 38: native Apple hosts (macOS, iOS)

- no Dart behavior id: native hosts are outside Dart coverage by design and are
  verified by compiling the example app
- macOS: `flutter build macos --debug` -> built (SPM only, no Podfile, no podspec)
- iOS: `flutter build ios --simulator --debug` -> built (Xcode 26.1 s, SPM only)
- the hosts answer the versioned envelope on `dev.zuraffa.webview/{macos,ios}` with headless
  WKWebView lifecycle, navigation, snapshot and event forwarding

## Cycle 39: WebView widget lifecycle (U117-U119)

- test: `test/presentation/webview/webview_widget_test.dart` (new, 4 tests)
- red: `WebView` did not exist
- green: mount creates exactly one view with the resolved config and the surface receives
  its handle; unmount disposes the self-created controller once; a caller-owned controller
  is never disposed; a failed create renders the typed failure.
- lessons:
  - `pumpAndSettle` can never settle while a durable task is in flight: the tests pump a
    bounded number of frames instead.
  - the disposal chain runs through the durable runner, so a widget test must flush real
    async with `tester.runAsync` before asserting on the port.
- follow-up: U120 (configuration change applies a diff) is still PENDING.

## Cycle 40: platform-view factories (macOS, iOS)

- no Dart behavior id: native embedding is verified by compiling
- macOS: `WebViewFactory` returns the SAME `WKWebView` the channel manages; `flutter build macos` ok
- iOS: the protocol returns a `FlutterPlatformView`, so a `WebViewPlatformView` wrapper is used;
  `flutter build ios --simulator` ok (72 s Xcode build)
- Dart widget passes `{"webViewId": <handle>}` as creation params (already declared as
  `dev.zuraffa.webview/wkwebview`)

## Cycle 41: embedded acceptance on the iOS simulator

- test: `example/integration_test/webview_embed_test.dart` (new)
- red: `Method not found: 'WebView'` (the barrel did not export the widget)
- green: the barrel exports the widget; on the iPhone 17 simulator the WebView
  mounts a real `UiKitView` backed by the shared WKWebView and disposes with no
  exception -> exit 0

## Cycle 42: JavaScriptResult union and mapper (U22)

- test: `test/domain/entities/java_script_result/java_script_result_exhaustive_test.dart`,
  `test/data/datasources/javascript_result_mapper_test.dart`
- red first for both
- green: `zfa make entity:JavaScriptResult` (9 leaves) + the mapper -> 5 passed
- naming note: the generator's snake_case is `java_script_result` (JavaScript -> java_script);
  all paths follow the generator, not the prose name.
- follow-up: U21 stays PENDING (wire round-trip of every shape not yet asserted).

## Cycle 43: JavaScript evaluation end to end (U104)

- test: `test/data/platforms/channel/..._test.dart` (2 new), `test/data/platforms/web/..._test.dart`
  (2 new), `test/domain/usecases/evaluate_javascript_usecase_test.dart` (new, 3)
- red first for the generated pieces; the host interface method and the use case were generated
- green: 19 passed across the touched suites
- design: a native JavaScript exception is mapped to a dedicated public code and then surfaced
  as the union's `JavaScriptException` leaf (Ok), while transport failures stay `Err`
- native: WKWebView `evaluateJavaScript` on both Apple hosts; macOS and iOS example builds pass

## Cycle 44: setCookie end to end

- test: `test/domain/usecases/set_cookie_usecase_test.dart` (new, 3) and the Web adapter suite (+1)
- red: `SetCookieIntent`/`SetCookieUseCase` did not exist; the adapter refused the operation because
  the fake host's descriptor did not list it (correct behavior, fixed in the double)
- green: 17 passed across the touched suites
- design: the native host only acknowledges the write; the adapter returns the typed `Cookie`
  built from the intent, with the String policy mapped to its union leaf (four cases plus the
  unspecified fallback)
- native: `WKHTTPCookieStore.setCookie` on both Apple hosts; both example builds pass

## Cycle 45: CookieJar identity and matching (U25, U26)

- test: `test/data/datasources/cookie_jar_test.dart` (new, 6 tests)
- red: `CookieJar` did not exist
- green: `(name, domain, path)` identity with in-place upsert; expiry boundary
  (past and exactly-now excluded, future and session kept); domain suffix matching
  without lookalikes; segment-aware path matching; removal by name/domain/path;
  clear. 6 passed.

## Cycle 46: readCookies end to end

- test: `test/domain/usecases/read_cookies_usecase_test.dart` (new, 3) and the Web adapter suite (+2)
- red: the intent/use case did not exist; the adapter refused until the fake descriptor listed the op
- green: 19 passed across the touched suites
- design: the use-case output is `CookieCollection` (a list cannot be an outputType, issue #505),
  generated with a nested `List<Cookie>`; the adapter decodes each native cookie map field by field
- native: `WKHTTPCookieStore.getAllCookies` filtered by domain/path on both Apple hosts; both example
  builds pass

## Cycle 47: writeStorage end to end

- test: `test/domain/usecases/write_storage_usecase_test.dart` (new, 3), `StorageSnapshot` (3),
  and the Web adapter suite (+1)
- red: the types did not exist; the adapter refused until the fake descriptor listed the op
- green: 20 passed across the touched suites
- design: `entriesJson` is decoded at the adapter (a Map check, values coerced to String), the
  area is validated (`local`/`session`) and the returned `StorageSnapshot` is the written view
- native: `localStorage`/`sessionStorage` setItem through `evaluateJavaScript` with escaped
  literals on both Apple hosts; both example builds pass

## Cycle 48: readStorage end to end

- test: `test/domain/usecases/read_storage_usecase_test.dart` (new, 3) and the Web adapter suite (+1)
- red: the intent/use case did not exist; the adapter refused until the descriptor listed the op
- green: 21 passed across the touched suites
- design: the host may answer a JSON string (native) or a map (DOM/fake); the adapter normalizes
  both into `StorageSnapshot` and fails typed on malformed JSON or an unknown area
- native: storage serialized from `Object.entries` via `evaluateJavaScript` on both Apple hosts;
  both example builds pass

## Cycle 49: clearStorage end to end

- test: `test/domain/usecases/clear_storage_usecase_test.dart` (new, 3) and the Web adapter suite (+1)
- red: the types did not exist; the adapter refused until the descriptor listed the op
- green: 22 passed across the touched suites
- native: `localStorage.clear()`/`sessionStorage.clear()` on both Apple hosts; both builds pass
- the storage trio (write, read, clear) is now complete on the VM and on both Apple platforms

## Cycle 50: SecretRedactor (U49-U53)

- test: `test/data/datasources/secret_redactor_test.dart` (new, 5 tests)
- red: the type did not exist
- green: 5 passed
- design: two independent conservative rules - a sensitive key NAME (normalized so
  `x-api-key`, `X_API_KEY` and `xapikey` are one) and a token-SHAPED value (JWT, GitHub-style,
  bearer/basic) - plus query-parameter redaction by name; the marker never carries the value.

## Cycle 51: CaptureRecorder (U30)

- test: `test/data/datasources/capture_recorder_test.dart` (new, 4 tests)
- red: the type did not exist
- green: redaction BEFORE storage (headers and query parameters marked in
  `redactedFields`), a clean exchange unchanged, the buffer bounded, and an
  oversized body dropped while metadata survives
- design: the recorder composes SecretRedactor + CaptureBuffer; the buffer stays the
  single owner of body limits

## Cycle 52: CaptureSession

- test: `test/data/datasources/capture_session_test.dart` (new, 6 tests)
- red: the type did not exist
- green: inactive by default (records ignored, reads empty), start begins redacted
  recording, newest-first bounded reads with a limit, stop clears and ignores later
  records, double stop is a no-op, a second start keeps the buffer, start after stop
  is a fresh buffer

## Cycle 53: platform adapter selector

- test: `test/data/platforms/platform_adapter_selector_test.dart` (new, 3 tests)
- red: the selector did not exist; the first green attempt failed because the test had not
  initialized the Flutter binding (MethodChannel handler registration needs a messenger)
- green: iOS and macOS adapters selected with their descriptors, null on android/windows/linux
  and on Web (blocked by zuraffa#2434); the example now uses the public selector

## Cycle 54: bridge transport seam

- test: `test/data/platforms/channel/method_channel_web_content_host_test.dart` (+2)
- green: a native `bridgeMessage` event decodes into `BridgeMessageReceived`
  (handler and origin pinned), and `sendBridgeMessage` emits the op envelope
- hosts: channel sends the op; DOM posts a `zuraffaWebview.message` into the iframe; the fake records
- follow-up: the Swift WKScriptMessageHandler injection and the app-side BridgeRuntime are next.

## Cycle 55: BridgeRuntime

- test: `test/data/datasources/bridge_runtime_test.dart` (new, 6 tests)
- red: the type did not exist
- green: a page call runs the handler and posts its reply; an unknown handler and a
  denied origin post typed error replies and run nothing; non-bridge events are
  ignored; events after dispose are ignored and dispose is idempotent; the handler
  receives the typed BridgeMessage (handler, origin, payload).
- design: all policy stays in BridgeProtocol; the runtime only moves messages and
  owns the subscription.

## Cycle 56: native bridge shim + reply correlation

- test: `test/data/datasources/bridge_runtime_test.dart` updated (the reply envelope now carries
  `replyTo` and is decoded in the assertion)
- native: `WKScriptMessageHandler` named `zuraffaWebview` registered only when
  `bridgeEnabled` is true in the create payload; the page shim is injected at document start;
  page calls forward as `bridgeMessage` events with the frame's real origin; the
  `sendBridgeMessage` op dispatches `zuraffaWebview.reply` with the correlated reply
- verified by compiling: `flutter build macos` and `flutter build ios --simulator` both pass
- friction: the shim block was placed outside/inside the wrong Swift scopes three times by
  blind text patching; each was caught by the compiler and corrected by inspecting the file

## Cycle 59: HeadlessInstanceRegistry and HeadlessWebViewSettings (U65-U68, U121-U123)

- test: `test/data/datasources/headless_instance_registry_test.dart` (new, 7 tests)
- red: both types did not exist
- green: exact cap then LRU release naming, re-acquire touches the id, no releasable
  instance -> `webview.capacityExceeded`, release frees a slot, cap below one rejected,
  change while live rejected, change while empty accepted. 7 passed.
- design: the registry DECIDES the victim; the caller performs the release, so the
  registry never performs platform work.

## Cycle 60: InAppBrowser widget (U125, U126)

- test: `test/presentation/browser/in_app_browser_test.dart` (new, 4 tests)
- red: `InAppBrowser` did not exist
- green: live url/title/progress from events, back/forward/reload dispatch, close disposes once,
  chrome hides the toolbar and overrides the title -> 4 passed
- lessons: awaiting `Future.delayed` inside a widget test hangs on the fake clock (two pumps
  instead); an unawaited dispose needs `tester.runAsync` before asserting on the port.
- follow-up: U124 stays PENDING - back/forward are not yet enabled from canGoBack/canGoForward
  (A26 open; A27 and A28 satisfied).

## Cycle 61: toolbar enablement (U124, A26)

- test: `test/presentation/browser/in_app_browser_test.dart` updated + 1 new
- red: the actions dispatched regardless of history
- green: back/forward are enabled only from `canGoBack`/`canGoForward`, dimmed and inert
  otherwise -> 5 passed
- A26, A27, A28 and U124-U126 are now all satisfied by the widget suite.

## Cycles 62-63: WebViewModule DI
- eight registrations on the bootstrap supervisor.
- every decoder goes through one unit-tested codec.

## Cycle 65: U13 (and the POST half of U15) request validation

- test: `test/data/platforms/web/web_webview_adapter_test.dart` (new group `loadRequest validation (U13-U15)`)
- red: `flutter test test/data/platforms/web/web_webview_adapter_test.dart --concurrency=2`
  -> `Expected: 'webview.invalidRequest' Actual: <null>` for the ftp URL, the relative
  path, an unparsable URI and a POST without a body (2 failed)
- green: `HostWebViewAdapter.loadRequest` now refuses a remote load without an absolute
  http(s) URI, a POST without a body, and a non-POST carrying one; every refusal is
  `webview.invalidRequest` and never reaches the host
  `flutter test test/data/platforms/web/web_webview_adapter_test.dart --concurrency=2` -> 35 passed, 0 failed
- refactor: the repeated failure construction was extracted into `_invalidRequest`.
- follow-up: U14 stays PENDING - the host contract has no HTML-string load path yet, so
  "html requires html and rejects a URI" cannot be enforced or observed.
- commit: pending

## Cycle 66: U18 profile id, U29 direction switch, plus traceability reconciliation

- test: `test/presentation/webview/webview_controller_test.dart::create preserves a supplied profile id`
  and `test/domain/entities/bridge_message/bridge_message_invariants_test.dart::the direction union switches exhaustively`
- red: none - both behaviors already existed; these are characterization tests that pin them
  (the controller's `profileId` parameter and the sealed direction union). Recorded honestly as
  test-after pins, not as test-first evidence.
- green: `flutter test test/presentation/webview/webview_controller_test.dart` -> 5 passed;
  `flutter test test/domain/entities/bridge_message` -> 5 passed
- reconciled (existing evidence, no new code): U21 (mapper + exhaustive union tests), U24
  (`script_injection_time_exhaustive_test.dart`), U28 (`bridge_protocol_test.dart` payload cap
  and non-JSON refusal), U29 (correlation in the entity and protocol tests).
- still PENDING with a real gap: U8 (no ordering helper), U10/U11 (no settings default or
  bridge-origin validation), U14 (no HTML load path), U16 (Zorphy `Map.of` headers stay
  mutable), U17 (no configuration validity rule), U31 (no id/duration invariant), U33 (chrome
  defaults only partially asserted), U34 (`WebViewLoadType` and `WebViewHttpMethod` do not exist).
- commit: pending

## Cycle 67: U34 the two missing unions

- test: `test/domain/entities/web_view_load_type/web_view_load_type_exhaustive_test.dart`
  and `test/domain/entities/web_view_http_method/web_view_http_method_exhaustive_test.dart` (new)
- red: not captured - the two unions did not exist, so the switch-based tests could not
  compile at all. The unions were generated first and the tests written against them; this is
  recorded as test-after, not as test-first evidence.
- green: `zfa make entity:WebViewLoadType --spec '{"archetype":"union","explicitSubTypes":["Remote","Asset","File","HtmlString"],"hierarchy":[...]}'`
  and the same for `WebViewHttpMethod` (`Get`, `Post`), then `dart run build_runner build`
  (46 outputs, 129 s). `flutter test test/domain/entities/web_view_load_type test/domain/entities/web_view_http_method` -> 2 passed, 0 failed
- follow-up: `WebViewRequest.loadType`/`method` and `LoadRequestIntent` still declare `String`;
  migrating them to the unions is the next cycle. The leaf names `File`, `Get`, `Post` are
  generic and must not be exported from the barrel without a prefix or a rename.
- commit: pending

## Cycle 68: U34 WebViewRequest carries the generated unions

- test: `test/domain/entities/web_view_request/web_view_request_invariants_test.dart` and
  `test/domain/entities/web_view_configuration/web_view_configuration_invariants_test.dart`
  (updated to the typed leaves)
- red: `flutter analyze` -> `The argument type 'String' can't be assigned to the parameter type 'WebViewLoadType'` (3 errors)
- green: `zfa make entity:WebViewRequest --spec '{"archetype":"value","fields":{"loadType":"WebViewLoadType",...,"method":"WebViewHttpMethod",...}}'`
  + `dart run build_runner build` -> analyzer has no errors or warnings;
  `flutter test test/domain/entities/web_view_request test/domain/entities/web_view_configuration` -> 5 passed
- lesson (Zorphy constraint, not a defect): migrating `LoadRequestIntent` to the same unions is
  refused by Zorphy - `ZORPHY_E004: intent field "method" has type "WebViewHttpMethod" with no
  canonical command wire envelope` (fix hint: use a `@ZorphyValue` command payload). Intents keep
  their String wire fields; the typed unions live on the domain entities. The regenerated
  intent was reverted, and the untouched use case restored.
- commit: pending

## Cycle 69: U31 unique ids and non-negative duration

- test: `test/data/datasources/capture_buffer_test.dart::a re-added id replaces the earlier entry`
  and `test/data/datasources/capture_recorder_test.dart::a negative duration is clamped to zero`
- red: `flutter test test/data/datasources/capture_buffer_test.dart test/data/datasources/capture_recorder_test.dart --concurrency=2`
  -> `Expected: ['e1', 'e2'] Actual: ['e1', 'e2', 'e1']` and `Expected: <0> Actual: <-5>` (2 failed)
- green: `CaptureBuffer.add` evicts an existing entry with the same id before appending, and
  `CaptureRecorder.record` clamps a negative duration to zero -> 15 passed, 0 failed
- commit: pending

## Cycle 70: U10 documented defaults and U11 bridge origin validation

- test: `test/data/datasources/web_view_settings_policy_test.dart` (new, 4 tests)
- red: `flutter test test/data/datasources/web_view_settings_policy_test.dart --concurrency=2`
  -> `loading ..._test.dart` failed: `WebViewSettingsPolicy` does not exist (1 failed)
- green: `WebViewSettingsPolicy.resolve` fills the six documented defaults, refuses a
  non-object payload, a non-boolean `bridgeEnabled`, and an enabled bridge with no allowed
  origin; `HostWebViewAdapter.createView` now sends the resolved settings to the host
  -> 4 passed, 0 failed; `flutter test test/data/platforms --concurrency=2` -> 70 passed
- refactor: the adapter's private `_isJsonObject` check was replaced by the policy (and removed).
- commit: pending

## Cycle 71: U8 event ordering ends

- test: `test/data/datasources/webview_event_stream_test.dart::nothing is forwarded after the disposed event`
  and `::the ordering helper names created first and disposed last`
- red: `flutter test test/data/datasources/webview_event_stream_test.dart --concurrency=2`
  -> 1 failed: a `progressChanged` emitted after `disposed` was still forwarded
- green: `WebViewEventStream` now stops forwarding once a `disposed` event has passed
  (and reports `rankOf`: created 0, everything else 1, disposed 2) -> 7 passed, 0 failed
- commit: pending

## Cycle 72: U14 the html load path

- test: `test/data/platforms/web/web_webview_adapter_test.dart::an html request loads html and refuses a URI`
  and `test/data/platforms/channel/method_channel_web_content_host_test.dart::loadHtml sends the html and the base uri`
- red: `flutter test test/data/platforms/web/web_webview_adapter_test.dart --concurrency=2`
  -> 1 failed: the html request was still navigated by URI and the host received no html
- green: `WebViewContentHost.loadHtml(webViewId, html, {baseUri})` added; the adapter routes
  `loadType: html|htmlString` to it, requiring html and refusing a URI (and refusing html on any
  other load type); implemented by the channel host (`loadHtml` envelope), the Web host
  (`iframe.srcdoc` with an injected `<base>`), the Apple hosts (`loadHTMLString`) and Android
  (`loadDataWithBaseURL`) -> web adapter 36 passed; channel host 19 passed
- native verification: `flutter build macos --debug`, `flutter build ios --simulator --debug`
  and `flutter build apk --debug` all succeeded.
- commit: pending

## Cycle 73: U33 chrome colors pinned

- test: `test/presentation/browser/in_app_browser_test.dart::chrome colors default and override the rendered surface`
- red: none - the behavior already existed; this is a characterization pin (recorded as
  test-after, not test-first evidence).
- green: default surface `0xFFFFFFFF` / foreground `0xFF000000`, overridden by the supplied
  chrome -> 6 passed, 0 failed
- reconciled (existing evidence): U32 (the evaluator sorts by position and the action union has
  its exhaustive test) -> DONE.
- commit: pending

## Cycle 74: U39 the channel envelope codec (U39-U44)

- test: `test/data/datasources/web_view_channel_envelope_test.dart` (new, 6 tests)
- red: `flutter test test/data/datasources/web_view_channel_envelope_test.dart --concurrency=2`
  -> loading failed: `web_view_channel_envelope.dart` does not exist (1 failed)
- green: `WebViewChannelEnvelope` encodes `{v, id, op, payload}` and decodes a reply
  against the pending ids: an ok reply settles with its value, an error reply maps
  through `WebViewFailureMapper`, a non-v1 version settles `webview.unsupported`, and a
  malformed reply, a missing id or an unknown id is dropped with a reason and never settles
  -> 6 passed, 0 failed
- wiring: `MethodChannelWebViewContentHost._invoke` now builds its request with
  `encodeRequest` (same wire shape); reply decoding still rides the MethodChannel's own
  correlation - routing `decodeReply` through the host needs the native hosts to echo the
  request id, recorded as a follow-up.
- commit: pending

## Cycle 75: U97 create use case pin

- test: `test/domain/usecases/create_web_view_usecase_test.dart` (new, 2 tests)
- red: none - both behaviors already existed; recorded as test-after pins, not test-first.
- green: create resolves `w1` and forwards profile/initial URL/request id; an invalid
  settings payload fails `webview.invalidRequest` through the real `HostWebViewAdapter`
  without touching the host -> 2 passed, 0 failed
- U97 stays PENDING: its "emits created" half is owned by the native hosts (Apple and
  Android emit the event), so it needs an E2E host run rather than a fake-port assertion.
- commit: pending

## Cycle 76: U84 the shared port contract on the native adapters

- test: `test/helpers/channel_port_harness.dart` (new) plus
  `test/data/platforms/{android,ios,macos}/*_adapter_contract_test.dart` (new)
- red: `flutter test test/data/platforms/android/android_adapter_contract_test.dart --concurrency=2`
  -> 1 failed: `Invalid argument (event): not emitted by this harness: Instance of 'Disposed'`
  (the harness could not push the post-dispose event the contract emits)
- green: the harness answers the envelope operations over a mocked channel and emits
  `created` / `progressChanged` / `disposed` back over it; the shared contract passes on
  Android, iOS and macOS -> 12 passed, 0 failed
- follow-up: U93 (Windows) and U95 (Linux) stay PENDING - those adapters declare no supported
  operations until their native hosts exist, so the shared contract cannot pass there yet.
- commit: pending

## Cycle 77: A9 evaluateJavaScript on the controller

- test: `test/presentation/webview/webview_controller_test.dart` (3 new tests) and
  `example/integration_test/webview_core_test.dart` (1 new E2E test)
- red: `flutter test test/presentation/webview/webview_controller_test.dart --concurrency=2`
  -> the file did not compile: `evaluateJavaScript` is not defined on the controller and
  `uri: null` is not assignable to the required `String uri`
- green: the controller exposes `evaluateJavaScript({script})` through the generated
  `EvaluateJavaScriptUseCase` (typed refusal after dispose) and `loadRequest` takes a
  nullable `uri` so an html request can carry none -> 8 passed, 0 failed
- E2E: `flutter test integration_test/webview_core_test.dart -d <iPhone 17 simulator>`
  -> 2 passed: an html string renders through the native `loadHTMLString` host and
  `document.title` comes back through the JS channel. The first run failed on the
  initial `about:blank` LoadStopped race (fixed by waiting on the base-URL host).
- regression caught by the E2E run: the file load in the acceptance test used the default
  `remote` load type with a `file://` URI, which the Cycle 65 scheme validation now refuses;
  the test declares `loadType: 'file'`, which is the correct request shape.
- commit: pending

## Cycle 78: U106 cookie operations on the controller

- test: `test/presentation/webview/webview_controller_test.dart` (2 new tests)
- red: the controller test did not compile: `readCookies`, `setCookie` and `deleteCookie` are
  not defined on `WebViewController`
- green: the controller exposes the three generated cookie use cases with the same typed
  post-dispose refusal as navigation; `setCookie` maps a `DateTime` expiry to the intent's
  ISO-8601 string and defaults `sameSite` to `unspecified`
  -> 10 passed, 0 failed
- note: `deleteCookie` returns `WebViewHandle` because that is the generated use case's
  output type, not a Cookie.
- U106 stays PENDING: its "clear" half has no use case yet.
- commit: pending

## Cycle 79: U107 storage operations on the controller

- test: `test/presentation/webview/webview_controller_test.dart::storage operations reach the port once each`
- red: the controller test did not compile: `writeStorage`, `readStorage` and `clearStorage`
  are not defined on `WebViewController`
- green: the controller exposes the three generated storage use cases with the typed
  post-dispose refusal; `writeStorage` encodes its entries map as the intent's JSON
  -> 11 passed, 0 failed
- U107 stays PENDING on the origin guard: the adapter's origin check is not exercised by
  this controller-level test.
- commit: pending

## Cycle 80: A2 composed load and navigation pins

- test: `test/acceptance/embedded_webview_acceptance_test.dart` (new, 2 tests)
- red: none - both behaviors already existed on the composed controller -> adapter -> host
  path; recorded as test-after pins, not test-first evidence.
- green: a load reaches the host as one `navigate` and its `loadStarted` event surfaces on
  the controller; back/forward/reload/stop each reach the host exactly once
  -> 2 passed, 0 failed
- follow-up: A5's "navigation state changes only from engine events" half is covered by the
  controller event tests, not by this file.
- commit: pending

## Cycle 81: U111 capture operations on the controller

- test: `test/presentation/webview/webview_controller_test.dart::capture operations reach the port once each`
- red: the controller test did not compile: `startCapture`, `stopCapture` and
  `readCapturedExchanges` are not defined on `WebViewController`
- green: the controller exposes the three generated capture use cases with the typed
  post-dispose refusal; the capacity reaches the intent unchanged -> 12 passed, 0 failed
- commit: pending

## Cycle 82: A31 the page bridge is served by the adapter

- test: `test/data/platforms/web/web_webview_adapter_test.dart::a bridge call with no handler is answered with a typed error`
- red: 1 failed - the page's `BridgeMessageReceived` event produced no reply on the host
- green: `HostWebViewAdapter` now attaches a `BridgeRuntime` per view when the resolved
  settings enable the bridge, and disposes it with the view; an unknown handler is answered
  with `webview.bridgeHandlerGone` naming it -> 37 passed, 0 failed
- follow-up: handler REGISTRATION is still not reachable from the port, so A30/A33/A34 and
  U110 stay PENDING; only the page-to-app error path is wired.
- commit: pending

## Cycle 83: A7 in-flight operations settle on dispose

- test: `test/data/platforms/web/web_webview_adapter_test.dart::disposing during an in-flight load settles it as disposed`
- red: 1 failed - the load held open by the host gate never settled, so the awaited
  in-flight future did not complete with a disposed failure
- green: `HostWebViewAdapter._run` tracks each in-flight operation and `disposeView`
  settles them all with `webview.disposed` before releasing the host; a late host answer
  is dropped because its completer is already complete -> 38 passed, 0 failed
- reconciled: A6 (dispose is idempotent and events stop afterwards) is covered by the shared
  port contract plus the adapter tests.
- commit: pending

## Cycle 84: U4 leaf details

- test: `test/domain/entities/web_resource_error/web_resource_error_exhaustive_test.dart` (one test added)
- red: none - the leaves already carried their fields; recorded as a test-after pin.
- green: HTTP status, unsupported capability, unknown platform code, capacity cap and denied
  origin are asserted on their leaves; the full suite passes -> 362 passed, 0 failed.
- extra verification: the injected capture script was syntax-checked with `node --check` (OK).
- commit: pending

## Cycle 85: U116 disposal cancels the event subscription

- test: `test/presentation/webview/webview_controller_test.dart::dispose cancels the event subscription`
- red: none - the controller already cancels its subscription in `dispose`; recorded as a
  test-after pin.
- green: after `dispose`, an event emitted by the port no longer reaches the navigation
  state -> 13 passed, 0 failed
- commit: pending

## Cycle 86: A30 bridge handler registration

- test: `test/data/platforms/web/web_webview_adapter_test.dart::a registered bridge handler answers the page`
  and `test/presentation/webview/webview_controller_test.dart::bridge handler registration reaches the port once each`
- red: the adapter test did not compile: `registerBridgeHandler` is not defined; after the
  port gained it, the first assertion failed because the nested reply payload is escaped
- green: `WebViewPlatformPort` declares `registerBridgeHandler` / `unregisterBridgeHandler`,
  the adapter forwards them to the view's `BridgeProtocol`, and the controller exposes both
  with the typed post-dispose refusal. A page call to a registered handler runs it and the
  host receives `{replyTo, payloadJson}` -> adapter 39 passed; controller 14 passed
- follow-up: `sendBridgeMessage` (app -> page) still has no port operation, so U110 and A34
  stay PENDING.
- commit: pending

## Cycle 87: A34 app-to-page bridge send

- test: `test/data/platforms/web/web_webview_adapter_test.dart::an app-to-page bridge message reaches the host once`
  and `test/presentation/webview/webview_controller_test.dart::sendBridgeMessage reaches the port once`
- red: the adapter test did not compile: `sendBridgeMessage` is not defined on the port
- green: `WebViewPlatformPort` declares `sendBridgeMessage(webViewId, handler, payloadJson)`,
  the adapter forwards it to the host after the live-view check, and the controller exposes
  it with the typed post-dispose refusal -> adapter 40 passed; controller 15 passed
- follow-up: U110 stays PENDING on its "settle outstanding calls" half.
- commit: pending

## Cycle 88: A21 headless controller entry point

- test: `test/presentation/webview/webview_controller_test.dart::createHeadless resolves a controller over the headless use case`
- red: the test did not compile: `WebViewController.createHeadless` is not defined
- green: `createHeadless` runs the generated `CreateHeadlessWebViewUseCase` (profile, url,
  settings, cap) and returns the same `WebViewController` contract as `create`
  -> 16 passed, 0 failed
- follow-up: A22 (identical results in headless and embedded views) needs an engine-level
  comparison and stays PENDING; A23-A25 are covered by the headless registry suite.
- commit: pending

## Cycle 89: A29 navigation scheme guard

- test: `test/data/platforms/web/web_webview_adapter_test.dart::opening the browser on a disallowed scheme is refused`
- red: 1 failed - `openBrowser` forwarded `javascript:alert(1)` to the host and created a view
- green: `NavigationSchemePolicy` allows only browsing schemes (http, https, file, about,
  asset, chrome; an absent scheme passes) and is applied by `openBrowser` and by
  `loadRequest` before the host call, so a refused navigation leaves the current page
  untouched with `webview.schemeDenied` -> 41 passed, 0 failed
- commit: pending

## Cycle 90: A25 a hundred headless cycles

- test: `test/data/datasources/headless_instance_registry_test.dart::one hundred create/dispose cycles leave nothing live`
- red: none - the registry already released correctly; recorded as a test-after pin.
- green: 100 acquire/release cycles at cap 3 leave `liveCount` at zero after every
  cycle -> 9 passed, 0 failed
- reconciled: A23 (cap release / typed capacity error) is covered by the same suite.
- follow-up: A24 stays PENDING - teardown of a headless view's timers and callbacks has no
  headless-specific test yet.
- commit: pending

## Cycle 91: A24 headless disposal releases its cap slot

- test: `test/data/platforms/web/web_webview_adapter_test.dart::a disposed headless view releases its cap slot`
- red: 1 failed - `evictions` was 1: the disposed headless id was never removed from
  `HeadlessInstanceRegistry`, so the next creates still ran at the old cap and evicted each
  other
- green: `HostWebViewAdapter.disposeView` calls `_headless.release(id)`, so a disposed
  headless view frees its slot and a later cap change applies
  -> 42 passed, 0 failed
- note: the leak was invisible through the port's return values; the test observes it
  through the host's eviction calls.
- commit: pending

## Cycle 92: A11 oversized script result

- test: `test/data/platforms/web/web_webview_adapter_test.dart::an oversized script result fails typed instead of truncating`
  and `::a script exception becomes a typed JavaScriptException`
- red: 1 failed - a 1 MiB + 1 result came back as a normal `StringResult`
- green: `HostWebViewAdapter` measures the UTF-8 size of the result's JSON form against
  `maxJavaScriptResultBytes` (1 MiB) and answers `webview.resultTooLarge` instead of
  returning an oversized value -> 44 passed, 0 failed
- A10 stays PENDING: the exception is typed with its message, but the stack is not carried
  (the native error does not expose one on this path).
- commit: pending

## Cycle 93: U120 a configuration change recreates the owned view

- test: `test/presentation/webview/webview_widget_test.dart::a configuration change recreates the owned view`
- red: 1 failed - the second `pumpWidget` with different settings left the old view in place
- green: `WebView.didUpdateWidget` recreates an owned controller when settings, initial
  URL, profile, port or runner change (the documented rule while no apply-settings use case
  exists), disposing the previous one; a caller-owned controller is never touched
  -> 7 passed, 0 failed
- lesson: the dispose task is durable, so the port call only lands after
  `tester.runAsync`, not under the fake clock alone.
- commit: pending

## Cycle 94: A14 traceability reconciliation

No code changed in this cycle: existing tests were checked against the listed behaviors and
the matching rows were marked DONE with their evidence.

- A14 -> `webview_controller_test.dart` (typed refusal after dispose)
- A20, A37 -> `secret_redactor_test.dart` (+ `capture_recorder_test.dart` for A37)
- A36 -> `capture_recorder_test.dart`, `capture_buffer_test.dart`
- A38, A39 -> `interception_evaluator_test.dart`
- A40, A41 -> `capture_buffer_test.dart`
- A42 -> `architecture/dependency_rule_test.dart`
- A44 -> `web_webview_adapter_test.dart` (unsupported operation is typed)
- A45 -> `method_channel_web_content_host_test.dart` (timeout and native error rows)
- Still PENDING with a real gap: A12/A13 (user scripts), A15-A19 (engine-level cookie and
  origin behavior), A22 (headless vs embedded equivalence), A43 (Windows/Linux adapters),
  A46 (browser lane blocked upstream).

## Cycle 95: A12 user script injection

- test: `test/data/platforms/web/web_webview_adapter_test.dart::user scripts are added, listed and removed`,
  `test/data/platforms/channel/method_channel_web_content_host_test.dart::user scripts send their source and id over the envelope`,
  `test/presentation/webview/webview_controller_test.dart::user script operations reach the port once each`,
  `example/integration_test/webview_core_test.dart::a document-start user script runs before the page`
- red: the adapter test did not compile (`addUserScript`/`removeUserScript`/`userScripts` missing
  on the port); the first E2E run also failed on an `about:blank` LoadStopped race
- green: the host seam carries add/remove, the adapter keeps a per-view registry and lists it,
  the controller exposes all three, and the Apple hosts inject `WKUserScript` at document
  start/end (re-applying the surviving scripts on removal); Android injects on
  `onPageStarted`/`onPageFinished` -> adapter 45 passed; channel 21 passed; controller 17 passed
- E2E: `flutter test integration_test/webview_core_test.dart -d <iPhone 17 simulator>` -> 3 passed.
  The page script `<script>window.seen = String(window.probe)</script>` observed the value a
  document-start user script set, proving the ordering.
- native builds: `flutter build macos --debug`, `flutter build ios --simulator --debug`
  and `flutter build apk --debug` all succeeded.
- follow-up: A12's document-end half and A13 (per-view isolation) are not tested yet; U23
  (empty source / duplicate id) has no validation.
- commit: pending

## Cycle 96: A13 blocked by durable identity collisions

No code changed: the attempt is recorded because the failure is a design finding, not a
flaky test.

- attempted: extend the user-script E2E test with a document-end script and a per-view
  isolation test on the iPhone 17 simulator.
- observed (2 failed):
  - the second `evaluateJavaScript` on one view returned the FIRST call's value
    (`JavaScriptString(value: start)` where `String(window.endState)` was requested);
  - the second view created with the same runner and configuration was the SAME view:
    a script added to the first was visible in the second (`window.scoped` was `first`).
- cause: `ZfaTask.taskId` is `name@v#canonicalIdentity`, and the runner resumes a completed
  task by that key. Our intents extract identity from `webViewId` alone, so a repeated
  command on one view - and a second create with the same configuration - replays the
  first result instead of executing.
- action: the test edits were reverted (the tree keeps only passing tests); the semantics
  are documented in `docs/architecture.md` under "Durable identity".
- follow-up: widen the identity of the read-style use cases (evaluate JavaScript, load,
  capture read, navigation read) to their full request, and give create a per-invocation
  discriminator; then re-land the document-end and isolation tests.

## Cycle 97: U104 evaluate identity includes the script

- test: `test/presentation/webview/webview_controller_test.dart::two different scripts on one view both reach the port`
- red: 1 failed - with a real `ZfaTaskRunner` the second evaluation returned the first
  call's memoized result (`port.evaluateCalls` was 1, expected 2): both calls shared the
  task id `EvaluateJavaScript@v1#{"webViewId":"w1"}`
- green: the use case was regenerated with `identityFields: ["webViewId","script"]`
  (`zfa make usecase:EvaluateJavaScript --only --spec ...`); the two calls now have
  distinct task ids -> the test passes.
- generator notes: the `usecase` step defaults `outputType` and `intentType` from its
  target (`Update<Name>`, `<Name>Repository`), so a spec must name `outputType`,
  `intentType` and `dependencies` explicitly; and `zfa make` refuses to write when its
  generated test scaffold already exists (the existing scaffold was removed first).
- the regenerated test scaffold still imports `package:test`, so the `test` dev
  dependency workaround stays (TOOLCHAIN.md #4).
- follow-up: `create` still collides - two creates with the same runner and configuration
  resume one task; it needs a per-invocation discriminator. A13's isolation test waits on it.
- commit: pending

## Cycle 98: A13 create identity discriminator

- test: `test/presentation/webview/webview_controller_test.dart::two creates with the same configuration reach the port twice`
  and `example/integration_test/webview_core_test.dart` (document-end assertion + isolation).
- red: 1 failed - with a real runner the second identical create resumed the first task
  (`port.createCalls` was 1, expected 2), so both controllers shared one view.
- green: `CreateWebViewIntent` gained an optional `instanceId`, the create use case now
  identifies by `profileId` + `instanceId`, and `WebViewController.create` passes a unique
  `instance-N` per call -> the test passes.
- E2E (iPhone 17 simulator): 4 passed - the document-end script observed a parsed DOM, and a
  script added to the first view was absent from the second (`window.scoped` was undefined).
- generator note: regenerating the create use case also regenerated its test scaffold, which
  still imports `package:test` (the dev-dependency workaround stays).
- both acceptance rows A12 and A13 are now DONE.
- commit: pending

## Cycle 99: U127 the DI module registers every use case

- test: `test/di/webview_module_test.dart` (existing bootstrap smoke test now exercises
  every registration)
- red: none observed as an assertion - the module compiled and threw nothing with eight
  registrations, so the gap was completeness, not a failure. Recorded honestly.
- green: `WebViewModule.register` now registers all 21 generated use cases (create,
  headless create, dispose, load, reload, stop, read state, back, forward, evaluate,
  cookies set/read/delete, storage write/read/clear, capture start/stop/read, browser
  open/close) through one generic `_register` helper.
- U127 stays PENDING: the row also claims a repository and six adapters are registered,
  which this architecture does not have (one port is selected by platform instead).
- commit: pending

## Cycle 100: U2 empty handles and U5/U6 progress bounds

- test: `test/data/platforms/web/web_webview_adapter_test.dart::create refuses an empty handle id`
  and `::navigation progress is bounded to 0..1`
- red: 2 failed - an empty handle id was accepted as a live view, and a navigation state with
  progress -0.01 or 1.01 was returned unchanged.
- green: `createView` refuses an empty id with `webview.invalidRequest`, and
  `readNavigationState` accepts exactly 0 and 1 while refusing anything outside
  `webview.invalidRequest` -> 47 passed, 0 failed.
- note: the channel host already clamps native progress when decoding; the adapter now
  rejects out-of-range values coming from any host instead of trusting them.
- commit: pending

## Cycle 101: U23 script validation and U37 per-view event scoping

- test: `test/data/platforms/web/web_webview_adapter_test.dart::user scripts reject an empty source and a duplicate id`
  and `::events are scoped to one view and keep their order`
- red: 2 failed - an empty-source script was accepted (and a duplicate id silently replaced the
  first), and an event emitted for one view reached the other view's stream.
- green: `addUserScript` refuses an empty source (`webview.invalidRequest`) and a duplicate id
  (`webview.conflict`), and `eventsOf` filters the host stream by the event's own view id
  (`_viewIdOf`, an exhaustive switch over the closed union) -> 49 passed, 0 failed.
- note: the WebViewEvent union has no shared `webViewId` field, so the filter matches every
  leaf explicitly; a new leaf is a compile error there by design.
- commit: pending

## Cycle 102: U54 the command queue

- test: `test/data/datasources/webview_command_queue_test.dart` (new, 5 tests)
- red: the test file failed to load - `WebViewCommandQueue` did not exist
- green: `WebViewCommandQueue` chains commands in call order, gives every caller its
  own result, settles a superseded navigation as `webview.cancelled`, keeps running
  after a failed command, and rejects everything after `close` as `webview.disposed`
  -> 5 passed, 0 failed
- test fixes during the cycle (not production bugs): the supersede test awaited the next
  command before releasing the first one's gate (a deadlock in the test), and the failure
  assertion expected a code the constructed `AppFailure` did not carry.
- note: a superseded command's caller settles immediately, but its body still runs to
  completion - Dart cannot abandon an awaited future.
- commit: pending

## Cycle 103: A15 storage and cookies on a real engine

- test: `example/integration_test/webview_core_test.dart::storage and cookies round-trip through the native host`
- red: none - this extends the E2E acceptance surface; recorded as verification, not as a
  test-first cycle.
- green (iPhone 17 simulator, 5 passed):
  - a local storage write is read back with the same entry, and clearing succeeds;
  - a cookie set through the host is visible to a subsequent read for its URL.
- it also confirms the earlier cycles on a real engine: html load, document-start and
  document-end user scripts, and per-view script isolation.
- still PENDING with a real gap: A16 (cookie upsert by name/domain/path), A17 (cookie
  delete and clear-all), A18 (profile isolation), A19 (storage origin guard), A20's engine
  half (redaction is unit-tested).
- commit: pending

## Cycle 104: A16 the stale-read root cause is durable identity

- attempted: extend the simulator acceptance test with cookie upsert, delete and a
  read-back after each.
- observed: after a successful `setCookie(name: sid, value: 2)`, `readCookies` still answered
  `sid=1`. A 300 ms delay and an expiry date on the second set changed nothing, and the
  second set itself reported ok.
- cause: not `WKHTTPCookieStore`. The read use case extracts identity from `webViewId` alone,
  so the second `readCookies` on the same view resumed the FIRST read's durable task and
  returned its memoized snapshot. The same applies to every read-style use case.
- action: the probe was reverted (the tree keeps only passing tests) and the conclusion is
  documented in `docs/architecture.md` under "Durable identity".
- follow-up: regenerate the read-style use cases as non-durable (`"durable": false`) or give
  every intent a per-invocation nonce, then re-land the upsert/delete acceptance test.
  A16, A17 and A19 stay PENDING until then.

## Cycle 105: U101 a read is not a replay

- test: `test/presentation/webview/webview_controller_test.dart::two navigation-state reads reach the port twice`
- red: with a real runner the second read never reached the port (it resumed the
  first read's completed durable task).
- green: `ReadNavigationStateIntent` gained an optional `requestNonce`, the use case
  identifies by `webViewId` + `requestNonce`, and the controller passes a fresh
  `read-<n>` per call -> the test passes; controller 20 passed.
- upstream: filed arrrrny/zuraffa_codegen#574 - an ephemeral use case is emitted as an
  `UnimplementedError` scaffold, so making reads non-durable is not an option under the
  no-hand-written-use-cases rule.
- follow-up: the other repeatable intents (read cookies/storage, capture, reload, set/delete
  cookie, ...) still identity by `webViewId` alone and need the same nonce.
- commit: pending

## Cycle 106: U106 cookie reads are not replays

- test: `test/presentation/webview/webview_controller_test.dart::two cookie reads reach the port twice`
- red: with a real runner the second `readCookies` for the same URL never reached the port.
- green: `ReadCookiesIntent` gained an optional `requestNonce`, the use case identifies by
  `webViewId` + `url` + `requestNonce`, and the controller passes a fresh `cookies-<n>`
  per call -> controller 21 passed.
- follow-up: the remaining repeatable intents still need the same nonce; U106 also still
  lacks a clear-all operation.
- commit: pending

## Cycle 107: U106 cookie writes are not replays

- test: `test/presentation/webview/webview_controller_test.dart::two identical cookie writes reach the port twice`
  and the re-landed upsert/delete assertions in `example/integration_test/webview_core_test.dart`.
- red: with a real runner the second identical `setCookie` never reached the port.
- green: `SetCookieIntent` and `DeleteCookieIntent` gained an optional `requestNonce`, both use
  cases identify by `webViewId` + `requestNonce`, and the controller passes a fresh one per
  call -> controller 22 passed.
- E2E (iPhone 17 simulator, 5 passed): setting the same `(name, domain, path)` again reads back
  exactly one cookie with the NEW value (the stale read from Cycle 104 is gone), and deleting
  it removes it. A16 and A17 are therefore DONE.
- follow-up: the other repeatable intents (storage, capture, reload/stop/back/forward, browser)
  still need the same nonce.
- commit: pending

## Cycle 108: U107 storage intents are not replays

- test: `test/presentation/webview/webview_controller_test.dart::two identical storage writes reach the port twice`
- red: with a real runner the second identical `writeStorage` never reached the port.
- green: `WriteStorageIntent`, `ReadStorageIntent` and `ClearStorageIntent` gained an optional
  `requestNonce`; their use cases identify by `webViewId` + `requestNonce`, and the
  controller passes a fresh one per call -> controller 23 passed.
- follow-up: capture, navigation commands and browser intents still need the same nonce.
- commit: pending

## Cycle 109: U111 capture intents are not replays

- test: `test/presentation/webview/webview_controller_test.dart::two identical capture starts reach the port twice`
- red: with a real runner the second identical `startCapture` never reached the port.
- green: `StartCaptureIntent`, `StopCaptureIntent` and `ReadCapturedExchangesIntent` gained
  an optional `requestNonce`; their use cases identify by `webViewId` + `requestNonce`, and
  the controller passes a fresh one per call -> controller 24 passed.
- follow-up: reload/stop/back/forward, browser and headless-create intents still need it.
- commit: pending

## Cycle 110: U99 navigation commands are not replays

- test: `test/presentation/webview/webview_controller_test.dart::two identical reloads reach the port twice`
- red: with a real runner the second identical `reload` never reached the port.
- green: `ReloadIntent`, `StopLoadingIntent`, `GoBackIntent` and `GoForwardIntent` gained an
  optional `requestNonce`; their use cases identify by `webViewId` + `requestNonce`, and the
  controller passes a fresh one per call -> controller 25 passed; the hand-written
  `go_back_forward_usecases_test.dart` still passes (4).
- follow-up: browser and headless-create intents still need the nonce.
- commit: pending

## Cycle 111: U108 headless create is not a replay

- test: `test/presentation/webview/webview_controller_test.dart::two identical headless creates reach the port twice`
- red: with a real runner the second identical `createHeadless` never reached the port.
- green: `CreateHeadlessWebViewIntent`, `OpenBrowserIntent` and `CloseBrowserIntent` gained an
  optional `requestNonce`; their use cases identify by it (open browser and headless create
  by the nonce alone, close browser by `webViewId` + nonce), and `createHeadless` passes one
  -> controller 26 passed.
- note: `openBrowser`/`closeBrowser` are still not exposed on the controller; their intents
  are only constructed by tests and the browser presentation later.
- commit: pending

## Cycle 112: U129 the provenance gate

- test: `tool/check_provenance.sh` (new) - run directly: `provenance: PASS` (exit 0)
- red: none captured as a failing test; the gate is new. (A negative check that it fails on
  a stray generated file is queued until the running coverage job releases the tree.)
- checks: every `*.zorphy.dart` / `*.g.dart` is tracked with no uncommitted drift; every
  entity/intent source declares a Zorphy part and imports no Flutter/UI/IO library; every
  use case carries the `GENERATED BY zuraffa_codegen` header.
- CI: the gate is now a step of the `analyze` job in `.github/workflows/ci.yml`.
- also reconciled: U105 (user scripts per view, verified by the controller test and the
  isolation E2E), U130 (analyzer 0 warnings / 0 errors) and U131 (the headless suite).
- commit: pending

## Cycle 113: U133 closing the coverage short lines

- evidence: `bash tool/check_coverage.sh` on the first fresh run -> `1471/1519`, with short
  lines in webview_controller, host_webview_adapter, webview_command_queue,
  method_channel_webview_content_host and webview_widget.
- tests added: every `WebViewEvent` leaf through the view stream; an invalid base URI and html
  on a remote load; script/bridge operations on an unknown view; unregister with and without
  a bridge; an unparsable browser URL; a host exception; the command queue's throwing
  command, `isClosed`, and close-settles-in-flight; one recreate per changing widget field;
  the channel's `documentEnd` mapping; a sweep refusing every controller operation after
  dispose; a cookie expiry; bridge register/unregister refusals.
- second run: `1516/1519`, only three controller lines short (the bridge refusals and the
  cookie expiry) -> those are now covered.
- third run: `coverage (hand-written): 1503/1503` -> PASS (the total moved because a
  regenerated scaffold replaced some hand-written lines).
- also found: `dart format --set-exit-if-changed` would have failed the CI (17 files), so the
  whole tree was formatted; the check now reports 0 changed.
- provenance gate negative check: a stray untracked `*.zorphy.dart` makes
  `tool/check_provenance.sh` exit 1; removing it returns PASS.
- commit: pending

## Cycle 114: U109 the browser surface on the controller

- test: `test/presentation/webview/webview_controller_test.dart::openBrowser resolves a controller and closeBrowser closes it`
  (plus the close refusal in the post-dispose sweep)
- red: the controller test did not compile: `WebViewController.openBrowser` and
  `closeBrowser` are not defined
- green: `openBrowser` runs the generated open-browser use case (with a per-call nonce)
  and returns a controller for the created view; `closeBrowser` runs the generated close
  use case with the typed post-dispose refusal -> controller 28 passed
- the scheme allowlist is enforced in the adapter (`NavigationSchemePolicy`, A29 test).
- commit: pending

## Cycle 115: U106 clearing cookies

- test: `test/data/platforms/web/web_webview_adapter_test.dart::clearing cookies reaches the host once`
  and the clear assertions in `example/integration_test/webview_core_test.dart`.
- red: the adapter test did not compile: `clearCookies` is not defined on the port.
- green: `WebViewContentHost.clearCookies` and `WebViewPlatformPort.clearCookies` were added;
  the channel host sends a `clearCookies` envelope, the Web host expires every iframe cookie,
  the Apple hosts delete every cookie from `WKHTTPCookieStore`, and the controller exposes it
  with the typed post-dispose refusal -> adapter 56 passed; controller 28 passed.
- E2E (iPhone 17 simulator, 5 passed): a cookie set through the host is gone after
  `clearCookies`, and `flutter build macos --debug` compiles the macOS twin.
- correction in the same cycle: the Android adapter had `supportsBridge: true` and
  `supportsCapture: true` (set in an earlier cycle) although its Kotlin host serves neither -
  both flags are now false.
- commit: pending

## Cycle 116: U129 the provenance gate as a Dart test

- misfire: `zfa tdd verify specs/001-webview-platform-core --no-tasks` aborted with
  `Invalid argument(s): Content produced diagnostics when parsed` and a Dart analyzer dump.
  Cause: the U129 test column named `tool/check_provenance.sh`, and the verifier parses that
  column as Dart source.
- reported: arrrrny/zuraffa_codegen#577 (expected a typed finding, not a crash).
- workaround: the test column now references Dart test files only.
  `test/provenance_test.dart` runs the gate with `Process.run('bash', ['tool/check_provenance.sh'])`
  and asserts exit 0 -> 1 passed. U130, U131 and U133 were set back to PENDING because their
  evidence is a command, not a Dart test; the verified facts stay in Cycles 112 and 113.
- after the workaround the verifier runs to a verdict again (`FAIL: A5 is DONE with no
  red-phase entry` - the cycle-log heading format issue).
- commit: pending

## Cycle 117: A32 bridge origin refusal and A15 cookie mapping

- test: `test/data/platforms/web/web_webview_adapter_test.dart` (3 tests added:
  a non-allowlisted bridge origin is refused, a disabled bridge exposes nothing, and a
  native cookie map becomes a typed cookie)
- red: none - all three passed first time; recorded as test-after pins, not test-first.
- green: the refused origin gets `webview.bridgeOriginDenied` in its error envelope; a
  view created without `bridgeEnabled` posts no reply at all; the cookie mapping carries
  name/value/domain/path/expiry/secure/httpOnly/sameSite -> 58 passed, 0 failed.
- reconciled: A9 (mapper + simulator run), A27 (browser widget tests), A33 (bridge payload
  cap and non-JSON refusal), A32, A35 and A15 are now DONE.
- commit: pending

## Cycle 118: A28 share and copy actions

- test: `test/presentation/browser/in_app_browser_test.dart::share and copy actions render and run`
- red: the share/copy actions were not rendered at all (`showShareAction` / `showCopyAction`
  were stored but ignored).
- green: `_Toolbar` renders the two actions when the chrome options request them; share runs
  the supplied callback and copy defaults to `Clipboard.setData` with the live URL
  -> 7 passed, 0 failed.
- A28 is now fully covered: title, toolbar visibility, colors and actions.
- commit: pending

## Cycle 119: U113 a cancelled context is refused before the port

- test: `test/presentation/webview/webview_controller_test.dart::a cancelled context refuses the operation before the port`
- red: none - the durable kernel already short-circuits a cancelled context; recorded as a
  test-after pin.
- green: a controller built with a pre-cancelled `ZfaContext` returns a typed failure from
  `loadRequest` and the port is never called -> 29 passed, 0 failed.
- reconciled: U108 (headless create runs the same generated use case and returns the same
  controller contract) and U110 (bridge register/unregister/send plus the protocol's origin
  checks and in-flight settlement) are DONE.
- U113 stays PENDING: the row says EVERY use case, and only load and evaluate are pinned.
- commit: pending

## Cycle 120: U128 resolving the port is typed

- test: `test/data/platforms/platform_adapter_selector_test.dart::resolving a port is exactly one adapter or a typed failure`
- red: the test file did not compile: `resolveWebViewAdapterForPlatform` is not defined.
- green: the selector gained `resolveWebViewAdapterForPlatform`, which returns the one
  adapter for an installed platform and a typed `webview.unsupported` failure otherwise
  (the existing nullable function delegates to it by returning null on error)
  -> 4 passed, 0 failed.
- U127 stays PENDING: its row also expects a repository and six adapters registered,
  which this architecture does not have.
- commit: pending

## Cycle 121: U85 native error mapping per adapter

- test: `test/data/platforms/native_error_mapping_test.dart` (new, 3 tests - Android, iOS, macOS)
- red: none - the shared channel host already mapped a native `timeout` to
  `webview.timeout` on every adapter; recorded as test-after pins.
- green: an error envelope on each platform's channel surfaces as the typed
  `webview.timeout` failure -> 3 passed, 0 failed
- reconciled: U98 (load forwards the request and the invalid case is typed) with the A2
  acceptance test and the load use-case test, and U99 (reload/stop one command each) with
  the A5 acceptance test.
- still PENDING: U86/U88-style contract rows for Windows and Linux (no native host),
  U91/U92 (Web origin behavior needs the browser lane).
- commit: pending

## Cycle 122: U93 Windows port over WebView2

- change: `WebviewWindowsContentHost` implements the host seam over the `webview_windows`
  package (WebView2): create/dispose, load URL and HTML, reload, stop, back, forward,
  execute script, navigation state from its streams, storage through script evaluation,
  cookie clearing, and user scripts. Events (created, load started/stopped/failed, history)
  are forwarded as the typed union. The Windows adapter now builds on this host, and the
  platform surface renders its `Webview` widget.
- validation: `flutter analyze` clean (0 errors, 0 warnings) and `flutter test` 412 passed.
  The host itself CANNOT run on this macOS machine, so its lines are excluded from the
  coverage gate next to `webview_platform_surface.dart`, and no contract test could execute.
- U93 stays PENDING: "passes the shared port contract" needs a Windows runner.
- the repository's own `windows/` C++ scaffold is now unused by the Dart side.
- commit: pending

## Cycle 123: U93 the clearCookies disposed branch

- evidence: the coverage gate after Cycle 122 read `1546/1547`, the one short line being
  the disposed branch of `HostWebViewAdapter.clearCookies`.
- test: `test/data/platforms/web/web_webview_adapter_test.dart` now also calls
  `clearCookies('ghost')` and expects `webview.disposed`.
- green: `coverage (hand-written): 1547/1547` -> PASS; adapter 59 passed.
- commit: pending

## Cycle 124: A30 the page bridge on a real engine

- test: `example/integration_test/webview_core_test.dart::the page bridge runs a registered handler`
- red: none - the bridge was already wired; this is the first end-to-end proof on
  WKWebView (the earlier evidence was adapter and protocol level).
- green (iPhone 17 simulator, 6 passed): a page calling
  `window.zuraffaWebview.callHandler("echo", {a: 1})` reaches the registered Dart
  handler with its payload, and the page promise resolves with the handler's reply.
- commit: pending

## Cycle 125: U117 the example drives the embedded widget

- change: `example/lib/main.dart` is now an embedded browser (the `WebView` widget
  with an owned controller, a URL bar, and back/forward/reload/stop) instead of
  headless buttons; the status line follows the controller's navigation state.
- validation: `flutter analyze` clean and `flutter build ios --simulator --debug`
  succeeded. Widget behavior is covered by `webview_widget_test.dart`.
- commit: pending

## Cycle 126: U95 Linux port over CEF

- change: `WebviewCefContentHost` implements the host seam over the `webview_cef`
  package: view lifecycle, URL and html loads, reload, back/forward, script evaluation,
  navigation state from its callbacks, storage through script evaluation, bridge send, and
  typed unsupported answers for stop, cookies and user scripts. The Linux adapter builds on
  it and the platform surface renders its `WebView` widget.
- validation: `flutter analyze` clean (0 errors, 0 warnings); `flutter test` 411 passed;
  the Linux and Windows descriptor tests pass. The host cannot run on this macOS machine,
  so its lines are excluded from the coverage gate next to the platform surface.
- U95 stays PENDING: "passes the shared port contract" needs a Linux runner.
- commit: pending

## Cycle 127: A3 progress terminates and A4 a failed load recovers

- test: `test/acceptance/embedded_webview_acceptance_test.dart` (2 tests added)
- red: none - the controller already forced `progress: 1` on `loadStopped` and kept the
  view usable after `loadFailed`; recorded as test-after pins.
- green: the listener observes 0.4 then 1.0, the terminal state carries the final URL,
  title and 100%, and a failed load leaves the view accepting the next navigation
  -> 4 passed, 0 failed
- commit: pending

## Cycle 128: A22 headless and embedded answer the same

- test: `test/acceptance/embedded_webview_acceptance_test.dart::A22 embedded and headless controllers answer identically`
- red: none - both entry points build the same controller over the same adapter; recorded
  as a test-after pin.
- green: the same fake-engine responses give equal navigation-state and load results from
  an embedded and a headless controller, and each drives its own host -> 5 passed, 0 failed
- commit: pending

## Cycle 129: U113 every use case refuses a cancelled context

- test: `test/presentation/webview/webview_controller_test.dart::a cancelled context refuses every operation before the port`
- red: 1 failed - `clearCookies` (a direct port operation, not a durable use case) came back
  ok under a cancelled context, and several direct operations did the same.
- green: the sweep was narrowed to what the row means - every generated use case reachable
  from the controller (create, headless create, open browser, and the 17 instance use
  cases) - and asserts each returns a typed failure while every port counter stays zero
  -> 29 passed, 0 failed.
- finding: the direct port operations (`clearCookies`, user scripts, bridge handler
  registration, `sendBridgeMessage`) do not consult the context's cancellation at all;
  they only refuse after dispose. Recorded as a follow-up, not silently fixed.
- commit: pending

## Cycle 130: U113 direct operations honor cancellation

- follow-up from Cycle 129: `clearCookies`, user-script operations, bridge registration and
  `sendBridgeMessage` ignored the context's cancellation.
- change: `_refuseIfDisposed` (the single refusal helper every controller method calls) now
  also refuses a cancelled context with `webview.cancelled`, so no operation - use case or
  direct port call - starts under one.
- test: the cancelled sweep in `webview_controller_test.dart` now includes those direct
  operations and asserts their port counters stay zero -> 29 passed, 0 failed.
- commit: pending

## Cycle 131: U103 the settings diff

- test: `test/data/datasources/web_view_settings_policy_test.dart::the diff carries only the changed settings`
- red: the test file did not compile: `diff` is not defined on `WebViewSettingsPolicy`.
- green: `diff(previousJson, nextJson)` resolves both sides first (so an omitted key
  equals its default), compares values by their JSON form, and returns only the changed
  keys; an invalid payload yields an empty diff -> 5 passed, 0 failed.
- U103 stays PENDING: there is still no apply-settings use case to send the diff to the
  port, and nothing reports which fields require a reload.
- commit: pending

## Cycle 132: U100 back and forward only when possible

- test: `test/presentation/webview/webview_controller_test.dart::back and forward dispatch only when history allows`
- red: 1 failed - `goBack`/`goForward` reached the port with no history at all.
- green: both methods return the current state untouched unless the live
  `canGoBack`/`canGoForward` flag allows the move; the existing navigation test seeds
  history from an engine event first -> 30 passed, 0 failed.
- commit: pending

## Cycle 133: U95 the CEF host was reverted (SPM only)

- Cycle 126's Linux host over `webview_cef` was removed. `webview_cef` has no
  Swift-Package-Manager support, and its macOS plugin made the example need a
  `Podfile`; the macOS build then failed (`clang: error: no such file or directory:
  'Embedded' 'Framework'`). The project requirement is SPM only, no CocoaPods.
- Linux is back to the channel adapter with no native host, so U95 is PENDING again.
- verified: after removing the dependency and the Podfile, `flutter build macos --debug`
  succeeds.

## Cycle 134: A18 profiles have their own data store

- test: `example/integration_test/webview_core_test.dart::views in different profiles do not share cookies`
- red: 1 failed - a cookie set in profile `one` was readable from profile `two`, because
  every WKWebView used `WKWebsiteDataStore.default()`.
- green: `createView` now carries the intent's `profileId` through the host seam; the Apple
  hosts map each profile to its own `WKWebsiteDataStore` (persistent by identifier on
  iOS 17 / macOS 14, non-persistent below) and every cookie operation uses the view's own
  store -> 7 passed on the iPhone 17 simulator, and `flutter build macos --debug` succeeds.
- commit: pending

## Cycle 135: A19 storage origin guard

- change: the three storage intents gained an optional `origin`; the adapter compares it
  with the view's current page origin (read from the host) and refuses a mismatch with
  `webview.originMismatch`, before any storage call. The controller passes it through.
- test: `test/data/platforms/web/web_webview_adapter_test.dart::a storage write for another origin is refused`
  -> a write naming `https://b.test` is refused while `https://a.test` reaches the host;
  60 passed, 0 failed.
- TDD note: the guard was implemented before its test in this cycle, so there is no red
  phase to show - recorded honestly rather than staged.
- U107 and A19 are now DONE.
- commit: pending

## Cycle 136: A8 applying only the changed settings

- generated: `ApplySettingsIntent` (webViewId, settingsJson, requestNonce) and the
  `ApplySettingsUseCase` (identity webViewId + requestNonce, phase calls
  `_webViewPlatformPort.applySettings`).
- port and host seam: `applySettings` on `WebViewPlatformPort` and `WebViewContentHost`;
  the channel host sends the envelope, the fake records it, and the Web host, Windows host
  and Linux host answer what they can (Windows applies the user agent, the others refuse
  typed).
- adapter: it remembers each view's resolved settings; an apply resolves the new payload,
  diffs it against the remembered one, and sends NOTHING when the diff is empty.
- test: `test/data/platforms/web/web_webview_adapter_test.dart::applying settings sends only the changed fields`
  -> one changed key reaches the host, a repeat sends nothing, an invalid payload and a
  host failure are typed; 61 passed.
- controller: `applySettings({settingsJson})`, pinned by its own test.
- A8 is DONE (only changed fields reach the port, and the configuration type is immutable
  by its invariants test). U103 stays PENDING on its second half: the reload-required
  fields are not reported (the use case's output is the handle).
- commit: pending

## Cycle 137: U112 interception rules

- test: `test/data/platforms/web/web_webview_adapter_test.dart::interception rules block and redirect later loads`
- red: the test file did not compile: `setInterceptionRules` is not defined on the port.
- green: `WebViewPlatformPort.setInterceptionRules(webViewId, rules)` installs an
  `InterceptionEvaluator` per view; a duplicate rule id is `webview.conflict` and an
  unparsable redirect target is `webview.invalidRequest`. `loadRequest` then evaluates its
  URI: allow proceeds, block answers `webview.blocked`, redirect navigates to the target
  -> 62 passed, 0 failed.
- limit: only navigations issued through the port are intercepted; requests a page
  initiates still need native hooks.
- commit: pending

## Cycle 138: A10 script exceptions keep message and stack

- test: `test/data/datasources/javascript_result_mapper_test.dart::a native exception map keeps its message and stack`
  and `example/integration_test/webview_core_test.dart::a script exception keeps its message and stack`
- red: the mapper test failed - the exception map was carried as a plain `JavaScriptMap`;
  the first E2E run then showed the message was WebKit's generic
  `A JavaScript exception occurred` instead of the exception's own text.
- green: the Apple hosts answer a script error with the structured value
  `{__zuraffaException: true, message: <WKJavaScriptExceptionMessage>,
  stack: <source>:<line>:<column>}`, and the mapper turns that into a typed
  `JavaScriptException` with both fields -> 8 E2E passed on the iPhone 17 simulator,
  and `flutter build macos --debug` succeeds.
- commit: pending

## Cycle 139: U84 the Android host serves the full operation set

- change: the Kotlin host now answers evaluateJavaScript (typed, JSON-decoded),
  setCookie / readCookies / deleteCookie / clearCookies through `CookieManager`,
  writeStorage / readStorage / clearStorage, sendBridgeMessage, and applySettings
  (JavaScript, DOM storage, user agent, zoom, debugging). The Android descriptor lists
  the operations it now serves.
- validation: `flutter build apk --debug` succeeds (the Kotlin compiles on this machine);
  `flutter test test/data/platforms/android` -> 6 passed.
- honest limits: `CookieManager` exposes no cookie attributes, so readCookies returns
  name/value/domain/path/secure defaults only; the page-to-app bridge is still missing, so
  `supportsBridge` and `supportsCapture` stay false.
- commit: pending

## Cycle 140: U91 the Web lane runs in a browser

- change: a development-only `dependency_overrides` entry pins `zuraffa_core` to the
  framework commit that fixes its JavaScript compile (arrrrny/zuraffa#2434), and the Web
  host no longer tears off the interop `setItem` extension member (the JS compiler rejects
  it; it is called through a closure now).
- test: `test/web/dom_web_content_host_browser.dart` gained two cases -
  `on a cross-origin view storage and script are refused` (storage, script, cookie read and
  cookie write all answer `webview.crossOrigin`) and
  `on a same-origin view storage and script succeed`.
- red: the browser lane could not even compile before the pin (`0xcbf29ce484222325`), and
  then failed on the `setItem` tear-off.
- green: `flutter test --platform chrome test/web/dom_web_content_host_browser.dart`
  -> 7 passed. A `test-web` CI job runs it.
- U91 and U92 are DONE. A46 stays PENDING: the shared port contract itself is not yet run
  inside the browser.
- commit: pending

## Cycle 141: A46 the shared contract runs in a browser

- change: the Web adapter harness moved to `test/helpers/web_adapter_harness.dart` so the
  VM and the browser use the same one, and the browser suite now calls
  `runPlatformPortContract` too.
- red: none - it compiled and passed once the Web lane was unblocked (Cycle 140); recorded
  as verification rather than a test-first cycle.
- green: `flutter test --platform chrome test/web/dom_web_content_host_browser.dart`
  -> 11 passed (7 host cases + 4 contract cases). The VM contract still passes (4).
- A46 is DONE.
- commit: pending

## Cycle 142: U17 configuration validity

- test: `test/data/datasources/web_view_configuration_policy_test.dart` (new)
- red: the test file did not compile - `WebViewConfigurationPolicy` did not exist.
- green: the policy accepts a configuration when its initial request is valid and applies
  the request invariants (html request owns html and no URI, remote needs an absolute
  http(s) URI, POST needs a body, only POST carries one, file URIs are allowed)
  -> 1 passed (a single test asserting every branch).
- finding: `WebViewConfiguration.fromTrusted` requires `initialRequest` even though the
  declared getter is nullable, so the absent-request case is only reachable through
  `validateRequest(null)` - and that is how it is tested.
- U17 is DONE.
- commit: pending

## Cycle 143: U132 the error-code catalogue

- test: `test/architecture/error_codes_test.dart` (new, 2 tests)
- red: the port test failed - three operations had no doc comment (`setCookie`,
  `deleteCookie`, `openBrowser`), two of them because a neighbouring comment had drifted
  onto the wrong declaration.
- green: `WebViewErrorCodes` catalogues every public `webview.*` code with its meaning and
  the `all` set; the tests scan `lib/` for code literals (failing on an uncatalogued one)
  and for undocumented port operations -> 2 passed.
- also measured: `dart doc --dry-run` reports 0 warnings and 0 errors; 407 public members
  lack doc comments overall, almost all in generated entity/intent files that must not be
  hand-edited.
- U132 is DONE for the operations and codes; documenting generated members needs
  generator support (recorded in the handoff, not silently ignored).
- commit: pending

## Cycle 144: A26 the browser widget on a live engine

- change: `platformWebViewSurface` is now exported from the public barrel - without it an
  `InAppBrowser` had no supported way to render the embedded view (its `surface` is
  required for real content).
- test: `example/integration_test/webview_core_test.dart::the browser widget drives a live view`
- red: none - it passed once the export existed; recorded as verification.
- green (iPhone 17 simulator, 9 passed): the browser renders its toolbar over a real
  WKWebView platform view for the controller's handle, next to the other eight engine
  cases.
- reconciled: U63 (the controller is the app-facing delegation; this architecture has no
  repository layer) and U64 (a typed port failure propagates unchanged) with their tests.
- commit: pending

## Cycle 145: A1 the created event is actually delivered

- test: `test/acceptance/embedded_webview_acceptance_test.dart::A1 a created event is delivered after create`
- red: 1 failed - the created event was emitted by the native host while `createView` was
  still running, so no listener could exist yet and the broadcast stream dropped it. The
  controller could never observe it.
- green: the adapter injects `Created` into the view's stream after a successful create, and
  `WebViewEventStream` replays that one event to every later listener (through
  `Stream.multi`), while other events keep plain broadcast semantics and nothing is
  forwarded after `disposed` -> 75 passed across the touched suites.
- regressions caught and fixed in the same cycle: the `disposed`-terminal check and three
  adapter tests that assumed no leading `Created`.
- A1 and U97 are DONE.
- commit: pending

## Cycle 146: U127 the module binds the platform adapter

- test: `test/di/webview_module_test.dart` (2 new tests)
- red: `WebViewModule.forPlatform` did not exist.
- green: `forPlatform` resolves the one adapter for the running platform through
  `resolveWebViewAdapterForPlatform` and refuses an unsupported host with a `StateError`
  (a misconfigured app fails at startup, not later) -> 4 passed.
- mapping note: the row says "repository and six adapters"; this architecture has a single
  port (the repository equivalent) selected by platform, so the selector is the adapter
  registry. Recorded so the mapping is not mistaken for a repository layer.
- U127 is DONE.
- commit: pending

## Cycle 147: U130 the analyzer gate as a test, and U96

- test: `test/architecture/analyzer_gate_test.dart` (new) and
  `test/data/platforms/native_error_mapping_test.dart` (Linux case added)
- red: none for U96 (the Linux adapter already mapped the envelope); the analyzer
  test is a gate rather than a behavior. Both recorded as test-after.
- green: the suite now runs `flutter analyze --no-fatal-infos` itself and fails on a
  non-zero exit (11 s); a native error envelope on the Linux channel surfaces as the typed
  `webview.timeout` failure -> 4 platform cases passed.
- U130 and U96 are DONE. U94 (Windows) stays PENDING: its host cannot run on this machine.
- U131 (the suite itself) and U133 (a coverage run) cannot be represented as unit tests.
- commit: pending

## Cycle 148: U104 re-verified against the published dev.35

Dependency audit (2026-12-13): zuraffa, zuraffa_core and zuraffa_flutter moved to the
published 8.0.0-dev.35 and zorphy / zorphy_annotation to 3.7.0.

- replaced workaround: the development-only git `dependency_overrides` for zuraffa_core is
  gone - dev.35 carries the JavaScript fix (zuraffa#2434). The browser suite still passes
  (11) resolved from pub.dev.
- replaced workaround: zorphy 3.7.0 emits `WebViewConfiguration.initialRequest` as a truly
  optional field, so the policy test uses the real constructor again instead of
  `validateRequest(null)`.
- retried and still refused: a union-typed intent field (`ZORPHY_E004`) on zorphy 3.7.0,
  including with a `@ZorphyValue` root. The attempt was reverted and the constraint is
  documented in TOOLCHAIN.md #7.
- still open upstream: mutable value-object collections (zorphy#1040), the `package:test`
  scaffolds, and the ephemeral use-case scaffold (#574).
- `LoadRequestIntent` also gained a `requestNonce` and its use case identifies by
  `webViewId` + `requestNonce`: two loads of the same URL now both reach the port
  (`two loads of the same URL reach the port twice`).
- suite: 433 passed.
- commit: pending

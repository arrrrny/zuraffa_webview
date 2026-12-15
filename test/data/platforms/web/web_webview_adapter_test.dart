import 'dart:async';
import 'dart:convert';

import 'package:zuraffa_webview/src/domain/intents/apply_settings_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/close_browser_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/open_browser_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_captured_exchanges_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_capture_intent.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/settings_report/settings_report.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/datasources/headless_instance_registry.dart';
import 'package:zuraffa_webview/src/domain/intents/create_headless_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/entities/java_script_result/java_script_result.dart';
import 'package:zuraffa_webview/src/domain/entities/interception_action/interception_action.dart';
import 'package:zuraffa_webview/src/domain/entities/interception_rule/interception_rule.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script/user_script.dart';
import 'package:zuraffa_webview/src/domain/entities/same_site_policy/same_site_policy.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/delete_cookie_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/evaluate_javascript_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_cookies_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/set_cookie_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/clear_storage_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_storage_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/write_storage_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_back_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_forward_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/load_request_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_navigation_state_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_loading_intent.dart';

import '../../../helpers/fake_webview_content_host.dart';

void main() {
  late FakeWebViewContentHost host;
  late HostWebViewAdapter adapter;
  late ZfaContext context;

  setUp(() {
    host = FakeWebViewContentHost();
    adapter = HostWebViewAdapter(host);
    context = ZfaContext.root(traceId: 'web-test');
  });

  tearDown(() => host.close());

  CreateWebViewIntent create({
    String settingsJson = '{"javaScriptEnabled":true}',
  }) => CreateWebViewIntent(
    profileId: 'default',
    initialUrl: 'https://a.test/',
    settingsJson: settingsJson,
  );

  test(
    'createView returns a live handle and delegates the initial request',
    () async {
      final created = await adapter.createView(
        create(),
        requestId: 'r1',
        context: context,
      );

      expect(created.valueOrNull?.id, 'w1');
      expect(host.calls.single, startsWith('create(https://a.test/'));

      final read = await adapter.readNavigationState(
        ReadNavigationStateIntent(webViewId: 'w1'),
        requestId: 'r2',
        context: context,
      );
      expect(read.valueOrNull?.title, 'A');
      expect(host.calls.last, 'read(w1)');
    },
  );

  test(
    'createView refuses a settings payload that is not a JSON object',
    () async {
      final created = await adapter.createView(
        create(settingsJson: 'not json'),
        requestId: 'r1',
        context: context,
      );

      expect(created.isErr, isTrue);
      expect(created.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.calls, isEmpty);
    },
  );

  test(
    'an operation on an unknown view is refused without touching the host',
    () async {
      final read = await adapter.readNavigationState(
        ReadNavigationStateIntent(webViewId: 'ghost'),
        requestId: 'r1',
        context: context,
      );

      expect(read.isErr, isTrue);
      expect(read.errorOrNull?.code, 'webview.disposed');
      expect(host.calls, isEmpty);
    },
  );

  test('a host failure propagates unchanged', () async {
    final failure = AppFailure.network(
      message: 'offline',
      code: 'webview.loadFailed',
    );
    host.createResult = Result.err(failure);

    final created = await adapter.createView(
      create(),
      requestId: 'r1',
      context: context,
    );

    expect(created.errorOrNull, same(failure));
  });

  test('dispose releases the host, is idempotent and closes events', () async {
    var done = false;
    final received = <WebViewEvent>[];
    await adapter.createView(create(), requestId: 'r1', context: context);
    adapter.eventsOf('w1').listen(received.add, onDone: () => done = true);
    await Future<void>.delayed(Duration.zero);

    final first = await adapter.disposeView(
      DisposeWebViewIntent(webViewId: 'w1'),
      requestId: 'r2',
      context: context,
    );
    final second = await adapter.disposeView(
      DisposeWebViewIntent(webViewId: 'w1'),
      requestId: 'r3',
      context: context,
    );
    host.emit(Disposed.fromTrusted(webViewId: 'w1'));
    await Future<void>.delayed(Duration.zero);

    expect(first.isOk, isTrue);
    expect(second.isOk, isTrue);
    expect(host.calls.where((c) => c.startsWith('dispose')), hasLength(1));
    expect(received, hasLength(1));
    expect(done, isTrue);
  });

  test('every navigation command delegates exactly once, in order', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);

    await adapter.loadRequest(
      LoadRequestIntent(
        webViewId: 'w1',
        loadType: 'remote',
        uri: 'https://b.test/',
        method: 'get',
        headersJson: '{}',
        body: null,
        html: null,
        baseUri: null,
      ),
      requestId: 'r1',
      context: context,
    );
    await adapter.reload(
      ReloadIntent(webViewId: 'w1'),
      requestId: 'r2',
      context: context,
    );
    await adapter.stopLoading(
      StopLoadingIntent(webViewId: 'w1'),
      requestId: 'r3',
      context: context,
    );
    await adapter.goBack(
      GoBackIntent(webViewId: 'w1'),
      requestId: 'r4',
      context: context,
    );
    await adapter.goForward(
      GoForwardIntent(webViewId: 'w1'),
      requestId: 'r5',
      context: context,
    );

    expect(
      host.calls.where((c) => !c.startsWith('create')),
      containsAllInOrder([
        'navigate(w1,https://b.test/)',
        'reload(w1)',
        'stop(w1)',
        'back(w1)',
        'forward(w1)',
      ]),
    );
  });

  test('an operation the platform does not support fails typed', () async {
    host.capabilities = host.capabilities.copyWith(
      supportedOperations: const [],
    );
    await adapter.createView(create(), requestId: 'r0', context: context);

    final reload = await adapter.reload(
      ReloadIntent(webViewId: 'w1'),
      requestId: 'r1',
      context: context,
    );

    expect(reload.isErr, isTrue);
    expect(reload.errorOrNull?.code, 'webview.unsupported');
    expect(host.calls.where((c) => c.startsWith('reload')), isEmpty);
  });

  test('evaluateJavaScript maps the host value into the typed union', () async {
    host.javaScriptResult = Result.ok(41);
    await adapter.createView(create(), requestId: 'r0', context: context);

    final result = await adapter.evaluateJavaScript(
      EvaluateJavaScriptIntent(webViewId: 'w1', script: '21*2'),
      requestId: 'r1',
      context: context,
    );

    expect(result.valueOrNull, equals(JavaScriptNumber.fromTrusted(value: 41)));
    expect(host.evaluatedScripts.single, ('w1', '21*2'));
  });

  test('a JavaScript exception becomes the typed union leaf', () async {
    host.javaScriptResult = Result.err(
      AppFailure.unexpected(
        message: 'boom',
        code: 'webview.javascriptException',
      ),
    );
    await adapter.createView(create(), requestId: 'r0', context: context);

    final result = await adapter.evaluateJavaScript(
      EvaluateJavaScriptIntent(webViewId: 'w1', script: 'throw 1'),
      requestId: 'r1',
      context: context,
    );

    expect(result.isOk, isTrue);
    expect((result.valueOrNull as JavaScriptException).message, 'boom');
  });

  test('setCookie forwards every field and maps the policy', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    const cases = <(String, Type)>[
      ('none', NonePolicy),
      ('lax', LaxPolicy),
      ('strict', StrictPolicy),
      ('mystery', UnspecifiedPolicy),
    ];

    for (final (raw, expected) in cases) {
      final result = await adapter.setCookie(
        SetCookieIntent(
          webViewId: 'w1',
          name: 'session',
          value: 'v1',
          domain: 'example.com',
          path: '/',
          expiresAt: null,
          secure: true,
          httpOnly: true,
          sameSite: raw,
        ),
        requestId: 'r-$raw',
        context: context,
      );

      expect(result.valueOrNull?.sameSite.runtimeType, expected, reason: raw);
    }
    final stored = host.storedCookies.first.$2;
    expect(stored['name'], 'session');
    expect(stored['secure'], true);
    expect(host.storedCookies, hasLength(4));
  });

  test('readCookies maps the native cookie list', () async {
    host.cookiesResult = Result.ok([
      {
        'name': 'session',
        'value': 'v1',
        'domain': 'example.com',
        'path': '/',
        'secure': true,
        'httpOnly': true,
        'sameSite': 'lax',
        'expiresAt': '2030-01-01T00:00:00.000Z',
      },
      {'name': 'other', 'value': 'v2', 'domain': 'example.com', 'path': '/app'},
    ]);
    await adapter.createView(create(), requestId: 'r0', context: context);

    final result = await adapter.readCookies(
      ReadCookiesIntent(webViewId: 'w1', url: 'https://example.com/'),
      requestId: 'r1',
      context: context,
    );

    final cookies = result.valueOrNull!.cookies;
    expect(cookies, hasLength(2));
    expect(cookies.first.secure, isTrue);
    expect(cookies.first.httpOnly, isTrue);
    expect(cookies.first.sameSite, isA<LaxPolicy>());
    expect(cookies.first.expiresAt, DateTime.utc(2030));
    expect(cookies.last.path, '/app');
    expect(cookies.last.sameSite, isA<UnspecifiedPolicy>());
    expect(host.cookieReads.single.$2, Uri.parse('https://example.com/'));
  });

  test('readCookies refuses a malformed url and maps an empty list', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);

    final malformed = await adapter.readCookies(
      ReadCookiesIntent(webViewId: 'w1', url: 'http://[::1'),
      requestId: 'r1',
      context: context,
    );
    final empty = await adapter.readCookies(
      ReadCookiesIntent(webViewId: 'w1', url: 'https://example.com/'),
      requestId: 'r2',
      context: context,
    );

    expect(malformed.isErr, isTrue);
    expect(empty.valueOrNull?.cookies, isEmpty);
  });

  test('writeStorage validates the payload and forwards entries', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);

    final ok = await adapter.writeStorage(
      WriteStorageIntent(
        webViewId: 'w1',
        area: 'session',
        entriesJson: '{"k":"v","n":1}',
      ),
      requestId: 'r1',
      context: context,
    );
    expect(ok.valueOrNull?.area, 'session');
    expect(ok.valueOrNull?.entries, {'k': 'v', 'n': '1'});
    expect(host.storageWrites.single.$2, 'session');
    expect(host.storageWrites.single.$3, {'k': 'v', 'n': '1'});

    final badJson = await adapter.writeStorage(
      WriteStorageIntent(webViewId: 'w1', area: 'local', entriesJson: 'nope'),
      requestId: 'r2',
      context: context,
    );
    expect(badJson.errorOrNull?.code, 'webview.invalidRequest');

    final badArea = await adapter.writeStorage(
      WriteStorageIntent(webViewId: 'w1', area: 'weird', entriesJson: '{}'),
      requestId: 'r3',
      context: context,
    );
    expect(badArea.errorOrNull?.code, 'webview.invalidRequest');
  });

  test('readStorage decodes a JSON string or a map', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    host.storageReadResult = Result.ok('{"k":"v"}');
    final fromString = await adapter.readStorage(
      ReadStorageIntent(webViewId: 'w1', area: 'local'),
      requestId: 'r1',
      context: context,
    );
    host.storageReadResult = Result.ok({'n': 2});
    final fromMap = await adapter.readStorage(
      ReadStorageIntent(webViewId: 'w1', area: 'session'),
      requestId: 'r2',
      context: context,
    );
    host.storageReadResult = Result.ok('not json');
    final malformed = await adapter.readStorage(
      ReadStorageIntent(webViewId: 'w1', area: 'local'),
      requestId: 'r3',
      context: context,
    );
    final badArea = await adapter.readStorage(
      ReadStorageIntent(webViewId: 'w1', area: 'weird'),
      requestId: 'r4',
      context: context,
    );

    expect(fromString.valueOrNull?.entries, {'k': 'v'});
    expect(fromMap.valueOrNull?.entries, {'n': '2'});
    expect(malformed.isErr, isTrue);
    expect(badArea.isErr, isTrue);
    expect(host.storageReads, hasLength(3));
  });

  test(
    'clearStorage forwards the area and returns an empty snapshot',
    () async {
      await adapter.createView(create(), requestId: 'r0', context: context);

      final cleared = await adapter.clearStorage(
        ClearStorageIntent(webViewId: 'w1', area: 'session'),
        requestId: 'r1',
        context: context,
      );
      final badArea = await adapter.clearStorage(
        ClearStorageIntent(webViewId: 'w1', area: 'weird'),
        requestId: 'r2',
        context: context,
      );

      expect(cleared.valueOrNull?.entries, isEmpty);
      expect(cleared.valueOrNull?.area, 'session');
      expect(host.storageClears.single, ('w1', 'session'));
      expect(badArea.isErr, isTrue);
    },
  );
  test('platform mirrors the host descriptor', () {
    expect(adapter.platform, 'web');

    host.capabilities = host.capabilities.copyWith(platform: 'android');

    expect(adapter.platform, 'android');
  });

  test('each navigation operation checks its own capability', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    host.capabilities = host.capabilities.copyWith(
      supportedOperations: const ['reload'],
    );

    final reload = await adapter.reload(
      ReloadIntent(webViewId: 'w1'),
      requestId: 'r1',
      context: context,
    );
    final back = await adapter.goBack(
      GoBackIntent(webViewId: 'w1'),
      requestId: 'r2',
      context: context,
    );

    expect(reload.isOk, isTrue);
    expect(back.errorOrNull?.code, 'webview.unsupported');
    expect(back.errorOrNull?.message, contains('goBack'));
  });

  test('platform is web and an invalid uri is refused', () async {
    expect(adapter.platform, 'web');
    await adapter.createView(create(), requestId: 'r0', context: context);

    final result = await adapter.loadRequest(
      LoadRequestIntent(
        webViewId: 'w1',
        loadType: 'remote',
        uri: 'http://[::1',
        method: 'get',
        headersJson: '{}',
        body: null,
        html: null,
        baseUri: null,
      ),
      requestId: 'r1',
      context: context,
    );

    expect(result.errorOrNull?.code, 'webview.invalidRequest');
  });

  test('a data operation refuses a disposed view', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    await adapter.disposeView(
      DisposeWebViewIntent(webViewId: 'w1'),
      requestId: 'd',
      context: context,
    );

    final result = await adapter.evaluateJavaScript(
      EvaluateJavaScriptIntent(webViewId: 'w1', script: '1'),
      requestId: 'a',
      context: context,
    );

    expect(result.errorOrNull?.code, 'webview.disposed');
  });

  test('an operation outside the descriptor is refused', () async {
    host.capabilities = host.capabilities.copyWith(
      supportedOperations: const ['createView'],
    );
    await adapter.createView(create(), requestId: 'r0', context: context);

    final result = await adapter.readStorage(
      ReadStorageIntent(webViewId: 'w1', area: 'local'),
      requestId: 'r1',
      context: context,
    );

    expect(result.errorOrNull?.code, 'webview.unsupported');
  });

  test('a dated cookie keeps its expiry', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);

    final cookie = await adapter.setCookie(
      SetCookieIntent(
        webViewId: 'w1',
        name: 'n',
        value: 'v',
        domain: 'a.test',
        path: '/',
        expiresAt: '2030-01-01T00:00:00.000Z',
        secure: false,
        httpOnly: false,
        sameSite: 'lax',
      ),
      requestId: 'r1',
      context: context,
    );

    expect(cookie.valueOrNull?.expiresAt, DateTime.utc(2030));
  });

  test('host error paths stay typed', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);

    host.voidResult = Result.err(
      AppFailure.storage(message: 'disk', code: 'webview.storageUnavailable'),
    );
    final reload = await adapter.reload(
      ReloadIntent(webViewId: 'w1'),
      requestId: 'r1',
      context: context,
    );

    host.javaScriptResult = Result.err(
      AppFailure.network(message: 'offline', code: 'webview.loadFailed'),
    );
    final eval = await adapter.evaluateJavaScript(
      EvaluateJavaScriptIntent(webViewId: 'w1', script: '1'),
      requestId: 'r2',
      context: context,
    );

    final bad = await adapter.writeStorage(
      WriteStorageIntent(webViewId: 'w1', area: 'local', entriesJson: '[]'),
      requestId: 'r3',
      context: context,
    );

    final dispose = await adapter.disposeView(
      DisposeWebViewIntent(webViewId: 'w1'),
      requestId: 'r4',
      context: context,
    );

    expect(reload.errorOrNull?.code, 'webview.storageUnavailable');
    expect(eval.errorOrNull?.code, 'webview.loadFailed');
    expect(bad.errorOrNull?.code, 'webview.invalidRequest');
    expect(dispose.errorOrNull?.code, 'webview.storageUnavailable');
  });
  test('headless create over the cap queues the excess view', () async {
    final registry = HeadlessInstanceRegistry(maxLiveInstances: 1);
    final capped = HostWebViewAdapter(host, headless: registry);
    final intent = CreateHeadlessWebViewIntent(
      profileId: 'default',
      initialUrl: null,
      settingsJson: '{}',
      maxLiveInstances: null,
    );
    host.viewId = 'w1';
    await capped.createHeadlessView(intent, requestId: 'r1', context: context);
    host.viewId = 'w2';
    final second = await capped.createHeadlessView(
      intent,
      requestId: 'r2',
      context: context,
    );

    expect(second.valueOrNull?.id, 'w2');
    expect(registry.liveIds, ['w1']);
    expect(registry.queuedIds, ['w2']);
    expect(host.calls.where((c) => c == 'dispose(w1)'), isEmpty);
  });

  test('headless create above the cap succeeds as queued', () async {
    final registry = HeadlessInstanceRegistry(maxLiveInstances: 1);
    final capped = HostWebViewAdapter(host, headless: registry);
    final intent = CreateHeadlessWebViewIntent(
      profileId: 'default',
      initialUrl: null,
      settingsJson: '{}',
      maxLiveInstances: null,
    );
    host.viewId = 'w1';
    await capped.createHeadlessView(intent, requestId: 'r1', context: context);
    host.viewId = 'w2';
    final second = await capped.createHeadlessView(
      intent,
      requestId: 'r2',
      context: context,
    );

    expect(second.isOk, isTrue);
    expect(registry.queuedIds, ['w2']);
    expect(host.calls, isNot(contains('dispose(w2)')));
  });

  test(
    'headless create applies a valid cap and rejects an invalid one',
    () async {
      final registry = HeadlessInstanceRegistry();
      final capped = HostWebViewAdapter(host, headless: registry);
      CreateHeadlessWebViewIntent withCap(int? cap) =>
          CreateHeadlessWebViewIntent(
            profileId: 'default',
            initialUrl: null,
            settingsJson: '{}',
            maxLiveInstances: cap,
          );

      final invalid = await capped.createHeadlessView(
        withCap(0),
        requestId: 'r1',
        context: context,
      );
      final valid = await capped.createHeadlessView(
        withCap(4),
        requestId: 'r2',
        context: context,
      );

      expect(invalid.errorOrNull?.code, 'webview.invalidRequest');
      expect(valid.isOk, isTrue);
      expect(registry.maxLiveInstances, 4);
    },
  );

  test('deleteCookie forwards the scope and returns the handle', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);

    final result = await adapter.deleteCookie(
      DeleteCookieIntent(
        webViewId: 'w1',
        name: 'session',
        domain: 'example.com',
        path: '/',
      ),
      requestId: 'r1',
      context: context,
    );

    expect(result.valueOrNull?.id, 'w1');
    expect(host.deletedCookies.single, ('w1', 'session', 'example.com', '/'));
  });

  test('capture and browser operations compose over the host', () async {
    host.capabilities = host.capabilities.copyWith(supportsCapture: true);
    // Capture posts through the page bridge, so the bridge is part of the setup.
    await adapter.createView(
      create(
        settingsJson:
            '{"javaScriptEnabled":true,"bridgeEnabled":true,'
            '"bridgeAllowedOrigins":["https://a.test"]}',
      ),
      requestId: 'r0',
      context: context,
    );
    final started = await adapter.startCapture(
      StartCaptureIntent(webViewId: 'w1', capacity: null, bodyByteLimit: null),
      requestId: 'r1',
      context: context,
    );
    final read = await adapter.readCapturedExchanges(
      ReadCapturedExchangesIntent(webViewId: 'w1', limit: null),
      requestId: 'r2',
      context: context,
    );
    final stopped = await adapter.stopCapture(
      StopCaptureIntent(webViewId: 'w1'),
      requestId: 'r3',
      context: context,
    );
    final opened = await adapter.openBrowser(
      OpenBrowserIntent(url: 'https://a.test/', chromeJson: null),
      requestId: 'r4',
      context: context,
    );
    final closed = await adapter.closeBrowser(
      CloseBrowserIntent(webViewId: 'w1'),
      requestId: 'r5',
      context: context,
    );
    expect(started.isOk, isTrue);
    expect(read.isOk, isTrue);
    expect(stopped.isOk, isTrue);
    expect(opened.isOk, isTrue);
    expect(closed.isOk, isTrue);
  });

  test('capture is refused until a host can emit captured exchanges', () async {
    host.capabilities = FakeWebViewContentHost.capabilitiesWithout([
      'startCapture',
      'readCapturedExchanges',
    ]);
    await adapter.createView(create(), requestId: 'r0', context: context);

    final start = await adapter.startCapture(
      StartCaptureIntent(webViewId: 'w1', capacity: null, bodyByteLimit: null),
      requestId: 'r1',
      context: context,
    );
    final read = await adapter.readCapturedExchanges(
      ReadCapturedExchangesIntent(webViewId: 'w1', limit: null),
      requestId: 'r2',
      context: context,
    );

    expect(start.errorOrNull?.code, 'webview.unsupported');
    expect(read.errorOrNull?.code, 'webview.unsupported');
    expect(read.errorOrNull?.message, contains('readCapturedExchanges'));
  });

  test('disposed guards', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    await adapter.disposeView(
      DisposeWebViewIntent(webViewId: 'w1'),
      requestId: 'd',
      context: context,
    );
    final start = await adapter.startCapture(
      StartCaptureIntent(webViewId: 'w1', capacity: null, bodyByteLimit: null),
      requestId: 's',
      context: context,
    );
    final delete = await adapter.deleteCookie(
      DeleteCookieIntent(webViewId: 'w1', name: 'n', domain: null, path: null),
      requestId: 'c',
      context: context,
    );
    expect(start.errorOrNull?.code, 'webview.disposed');
    expect(delete.errorOrNull?.code, 'webview.disposed');
  });

  test('deleteCookie outside the descriptor is refused', () async {
    host.capabilities = host.capabilities.copyWith(
      supportedOperations: const ['createView'],
    );
    await adapter.createView(create(), requestId: 'r0', context: context);
    final r = await adapter.deleteCookie(
      DeleteCookieIntent(webViewId: 'w1', name: 'n', domain: null, path: null),
      requestId: 'c',
      context: context,
    );
    expect(r.errorOrNull?.code, 'webview.unsupported');
  });

  test('stopping capture without a session is an empty success', () async {
    final result = await adapter.stopCapture(
      StopCaptureIntent(webViewId: 'none'),
      requestId: 'r',
      context: context,
    );
    expect(result.valueOrNull?.exchanges, isEmpty);
  });

  test('a bridge call with no handler is answered with a typed error', () async {
    await adapter.createView(
      create(
        settingsJson:
            '{"bridgeEnabled":true,"bridgeAllowedOrigins":["https://a.test"]}',
      ),
      requestId: 'r0',
      context: context,
    );

    host.emit(
      BridgeMessageReceived.fromTrusted(
        webViewId: 'w1',
        messageId: 'm1',
        handler: 'missing',
        payloadJson: '{"a":1}',
        origin: 'https://a.test',
      ),
    );
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);

    final reply = host.bridgeMessages.single;
    expect(reply.$2, 'missing');
    expect(reply.$3, contains('webview.bridgeHandlerGone'));
  });

  test('create refuses an empty handle id', () async {
    host.createResult = Result.ok('');

    final created = await adapter.createView(
      create(),
      requestId: 'r1',
      context: context,
    );

    expect(created.errorOrNull?.code, 'webview.invalidRequest');
  });

  test('navigation progress is bounded to 0..1', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    NavigationState state(double progress) => NavigationState.fromTrusted(
      url: Uri.parse('https://a.test/'),
      title: null,
      isLoading: false,
      progress: progress,
      canGoBack: false,
      canGoForward: false,
    );

    for (final progress in <double>[0, 1]) {
      host.stateResult = Result.ok(state(progress));
      final read = await adapter.readNavigationState(
        ReadNavigationStateIntent(webViewId: 'w1'),
        requestId: 'r-$progress',
        context: context,
      );
      expect(read.isOk, isTrue, reason: '$progress');
    }
    for (final progress in <double>[-0.01, 1.01]) {
      host.stateResult = Result.ok(state(progress));
      final read = await adapter.readNavigationState(
        ReadNavigationStateIntent(webViewId: 'w1'),
        requestId: 'r-$progress',
        context: context,
      );
      expect(
        read.errorOrNull?.code,
        'webview.invalidRequest',
        reason: '$progress',
      );
    }
  });

  test('user scripts reject an empty source and a duplicate id', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    UserScript script(String id, String source) => UserScript.fromTrusted(
      id: id,
      source: source,
      injectionTime: const DocumentStart(),
      allowList: const [],
      blockList: const [],
    );

    final empty = await adapter.addUserScript('w1', script('s1', ''));
    final first = await adapter.addUserScript('w1', script('s1', 'a'));
    final duplicate = await adapter.addUserScript('w1', script('s1', 'b'));

    expect(empty.errorOrNull?.code, 'webview.invalidRequest');
    expect(first.isOk, isTrue);
    expect(duplicate.errorOrNull?.code, 'webview.conflict');
    expect(host.addedUserScripts.single.source, 'a');
  });

  test('events are scoped to one view and keep their order', () async {
    host.viewId = 'w1';
    await adapter.createView(create(), requestId: 'r0', context: context);
    host.viewId = 'w2';
    await adapter.createView(create(), requestId: 'r1', context: context);

    final first = <double>[];
    final second = <double>[];
    adapter.eventsOf('w1').listen((event) {
      if (event is ProgressChanged) first.add(event.progress);
    });
    adapter.eventsOf('w2').listen((event) {
      if (event is ProgressChanged) second.add(event.progress);
    });

    host.emit(ProgressChanged.fromTrusted(webViewId: 'w1', progress: 0.1));
    host.emit(ProgressChanged.fromTrusted(webViewId: 'w1', progress: 0.2));
    host.emit(ProgressChanged.fromTrusted(webViewId: 'w2', progress: 0.9));
    await Future<void>.delayed(Duration.zero);

    expect(first, [0.1, 0.2]);
    expect(second, [0.9]);
  });

  test('a native cookie map becomes a typed cookie', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    host.cookiesResult = Result.ok([
      <String, Object?>{
        'name': 'sid',
        'value': 'v',
        'domain': 'a.test',
        'path': '/',
        'expiresAt': '2027-01-01T00:00:00.000Z',
        'secure': true,
        'httpOnly': true,
        'sameSite': 'lax',
      },
    ]);

    final read = await adapter.readCookies(
      ReadCookiesIntent(
        webViewId: 'w1',
        url: 'https://a.test/',
        requestNonce: 'n1',
      ),
      requestId: 'r1',
      context: context,
    );

    final cookie = read.valueOrNull!.cookies.single;
    expect(cookie.name, 'sid');
    expect(cookie.value, 'v');
    expect(cookie.domain, 'a.test');
    expect(cookie.path, '/');
    expect(cookie.expiresAt, DateTime.utc(2027));
    expect(cookie.secure, isTrue);
    expect(cookie.httpOnly, isTrue);
    expect(cookie.sameSite, isA<LaxPolicy>());
  });

  test('interception rules block and redirect later loads', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    InterceptionRule rule(
      String id,
      int position,
      String pattern,
      InterceptionAction action,
    ) => InterceptionRule.fromTrusted(
      id: id,
      position: position,
      urlPattern: pattern,
      action: action,
    );
    LoadRequestIntent load(String uri) => LoadRequestIntent(
      webViewId: 'w1',
      loadType: 'remote',
      uri: uri,
      method: 'get',
      headersJson: '{}',
      body: null,
      html: null,
      baseUri: null,
    );

    final set = await adapter.setInterceptionRules('w1', [
      rule('r1', 1, 'https://blocked.test/*', const Block()),
      rule(
        'r2',
        2,
        'https://old.test/*',
        Redirect.fromTrusted(uri: 'https://new.test/'),
      ),
    ]);
    expect(set.isOk, isTrue);

    final blocked = await adapter.loadRequest(
      load('https://blocked.test/x'),
      requestId: 'r1',
      context: context,
    );
    final redirected = await adapter.loadRequest(
      load('https://old.test/y'),
      requestId: 'r2',
      context: context,
    );

    expect(blocked.errorOrNull?.code, 'webview.blocked');
    expect(redirected.isOk, isTrue, reason: '${redirected.errorOrNull}');
    expect(host.calls, contains('navigate(w1,https://new.test/)'));

    final duplicate = await adapter.setInterceptionRules('w1', [
      rule('r1', 1, 'https://a.test/*', const Allow()),
      rule('r1', 2, 'https://b.test/*', const Allow()),
    ]);
    expect(duplicate.errorOrNull?.code, 'webview.conflict');

    final invalid = await adapter.setInterceptionRules('w1', [
      rule(
        'r3',
        3,
        'https://x.test/*',
        Redirect.fromTrusted(uri: 'http://[::1'),
      ),
    ]);
    expect(invalid.errorOrNull?.code, 'webview.invalidRequest');

    final allowedRule = await adapter.setInterceptionRules('w1', [
      rule('r4', 1, 'https://allowed.test/*', const Allow()),
    ]);
    expect(allowedRule.isOk, isTrue);
    final allowed = await adapter.loadRequest(
      load('https://allowed.test/x'),
      requestId: 'r4',
      context: context,
    );
    expect(allowed.isOk, isTrue, reason: '${allowed.errorOrNull}');

    final missing = await adapter.setInterceptionRules('ghost', const []);
    expect(missing.errorOrNull?.code, 'webview.disposed');
  });

  test('applying settings sends only the changed fields', () async {
    await adapter.createView(
      create(settingsJson: '{"javaScriptEnabled":true}'),
      requestId: 'r0',
      context: context,
    );

    final applied = await adapter.applySettings(
      ApplySettingsIntent(
        webViewId: 'w1',
        settingsJson: '{"javaScriptEnabled":false}',
        requestNonce: 'n1',
      ),
      requestId: 'r1',
      context: context,
    );
    final noop = await adapter.applySettings(
      ApplySettingsIntent(
        webViewId: 'w1',
        settingsJson: '{"javaScriptEnabled":false}',
        requestNonce: 'n2',
      ),
      requestId: 'r2',
      context: context,
    );
    final invalid = await adapter.applySettings(
      ApplySettingsIntent(
        webViewId: 'w1',
        settingsJson: 'not json',
        requestNonce: 'n3',
      ),
      requestId: 'r3',
      context: context,
    );
    host.voidResult = Result.err(
      AppFailure.network(message: 'offline', code: 'webview.network'),
    );
    final failed = await adapter.applySettings(
      ApplySettingsIntent(
        webViewId: 'w1',
        settingsJson: '{"debuggingEnabled":true}',
        requestNonce: 'n4',
      ),
      requestId: 'r4',
      context: context,
    );

    expect(invalid.errorOrNull?.code, 'webview.invalidRequest');
    expect(failed.errorOrNull?.code, 'webview.network');
    expect(applied.valueOrNull?.id, 'w1');
    expect(noop.isOk, isTrue);
    final (_, changed) = host.appliedSettings.first;
    expect(jsonDecode(changed), {'javaScriptEnabled': false});
    expect(host.appliedSettings, hasLength(2));
  });

  test('a storage write for another origin is refused', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    host.stateResult = Result.ok(
      NavigationState.fromTrusted(
        url: Uri.parse('https://a.test/page'),
        title: null,
        isLoading: false,
        progress: 1,
        canGoBack: false,
        canGoForward: false,
      ),
    );

    final refused = await adapter.writeStorage(
      WriteStorageIntent(
        webViewId: 'w1',
        area: 'local',
        entriesJson: '{"k":"v"}',
        requestNonce: 'n1',
        origin: 'https://b.test',
      ),
      requestId: 'r1',
      context: context,
    );
    final allowed = await adapter.writeStorage(
      WriteStorageIntent(
        webViewId: 'w1',
        area: 'local',
        entriesJson: '{"k":"v"}',
        requestNonce: 'n2',
        origin: 'https://a.test',
      ),
      requestId: 'r2',
      context: context,
    );

    expect(refused.errorOrNull?.code, 'webview.originMismatch');
    expect(allowed.isOk, isTrue, reason: '${allowed.errorOrNull}');
    expect(host.storageWrites, hasLength(1));
  });

  test('clearing cookies reaches the host once', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);

    final cleared = await adapter.clearCookies('w1');
    final missing = await adapter.clearCookies('ghost');

    expect(cleared.isOk, isTrue, reason: '${cleared.errorOrNull}');
    expect(missing.errorOrNull?.code, 'webview.disposed');
    expect(host.clearCookiesCalls, 1);
  });

  test('opening the browser on a disallowed scheme is refused', () async {
    final refused = await adapter.openBrowser(
      OpenBrowserIntent(url: 'javascript:alert(1)', chromeJson: null),
      requestId: 'b1',
      context: context,
    );

    expect(refused.errorOrNull?.code, 'webview.schemeDenied');
    expect(host.calls, isEmpty);
  });

  test('an app-to-page bridge message reaches the host once', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);

    final sent = await adapter.sendBridgeMessage(
      'w1',
      'session.changed',
      '{"a":1}',
    );

    expect(sent.isOk, isTrue);
    expect(host.bridgeMessages.single, ('w1', 'session.changed', '{"a":1}'));
  });

  test('a bridge call from a non-allowlisted origin is refused', () async {
    await adapter.createView(
      create(
        settingsJson:
            '{"bridgeEnabled":true,"bridgeAllowedOrigins":["https://a.test"]}',
      ),
      requestId: 'r0',
      context: context,
    );

    host.emit(
      BridgeMessageReceived.fromTrusted(
        webViewId: 'w1',
        messageId: 'm1',
        handler: 'echo',
        payloadJson: '{"a":1}',
        origin: 'https://evil.test',
      ),
    );
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);

    final envelope =
        jsonDecode(host.bridgeMessages.single.$3) as Map<String, Object?>;
    expect((envelope['error']! as Map)['code'], 'webview.bridgeOriginDenied');
  });

  test('a disabled bridge exposes nothing', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);

    host.emit(
      BridgeMessageReceived.fromTrusted(
        webViewId: 'w1',
        messageId: 'm1',
        handler: 'echo',
        payloadJson: '{}',
        origin: 'https://a.test',
      ),
    );
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);

    expect(host.bridgeMessages, isEmpty);
  });

  test('a registered bridge handler answers the page', () async {
    await adapter.createView(
      create(
        settingsJson:
            '{"bridgeEnabled":true,"bridgeAllowedOrigins":["https://a.test"]}',
      ),
      requestId: 'r0',
      context: context,
    );

    final registered = await adapter.registerBridgeHandler(
      'w1',
      'echo',
      (payloadJson) async => '{"echo":$payloadJson}',
    );
    expect(registered.isOk, isTrue);

    host.emit(
      BridgeMessageReceived.fromTrusted(
        webViewId: 'w1',
        messageId: 'm1',
        handler: 'echo',
        payloadJson: '{"a":1}',
        origin: 'https://a.test',
      ),
    );
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);

    final reply = host.bridgeMessages.single;
    expect(reply.$2, 'echo');
    final envelope = jsonDecode(reply.$3) as Map<String, Object?>;
    expect(envelope['replyTo'], 'm1');
    expect(jsonDecode(envelope['payloadJson'] as String), {
      'echo': {'a': 1},
    });
  });

  test('disposing during an in-flight load settles it as disposed', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    final gate = Completer<void>();
    host.navigateGate = gate;

    final inFlight = adapter.loadRequest(
      LoadRequestIntent(
        webViewId: 'w1',
        loadType: 'remote',
        uri: 'https://a.test/slow',
        method: 'get',
        headersJson: '{}',
        body: null,
        html: null,
        baseUri: null,
      ),
      requestId: 'r1',
      context: context,
    );
    await Future<void>.delayed(Duration.zero);

    final disposed = await adapter.disposeView(
      DisposeWebViewIntent(webViewId: 'w1'),
      requestId: 'r2',
      context: context,
    );
    expect(disposed.isOk, isTrue);

    final settled = await inFlight;
    expect(settled.errorOrNull?.code, 'webview.disposed');
    gate.complete();
  });

  SettingsReport? reportOf(String? settingsReportJson) {
    if (settingsReportJson == null) return null;
    return SettingsReport.fromWire(
      (jsonDecode(settingsReportJson) as Map).cast<String, Object?>(),
      mode: ZorphyWireMode.tolerant,
    ).getOrThrow();
  }

  test('create forwards settings the macOS matrix marks unsupported', () async {
    final created = await adapter.createView(
      create(
        settingsJson: '{"javaScriptEnabled":false,"builtInZoomControls":true}',
      ),
      requestId: 'r1',
      context: context,
    );

    final report = reportOf(created.valueOrNull?.settingsReportJson);
    expect(report, isNotNull);
    expect(report!.platform, 'web');
    expect(
      report.applied,
      containsAll(<String>['javaScriptEnabled', 'builtInZoomControls']),
    );
    expect(report.unsupported, isEmpty);
    expect(report.ignored, isEmpty);
  });

  test('an unknown setting is still reported by name', () async {
    final created = await adapter.createView(
      create(settingsJson: '{"futureSetting":true}'),
      requestId: 'r1',
      context: context,
    );

    final report = reportOf(created.valueOrNull?.settingsReportJson);
    expect(report!.unsupported, contains('futureSetting'));
  });

  test('a runtime change is forwarded on a host without a matrix', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    host.appliedSettings.clear();

    final applied = await adapter.applySettings(
      ApplySettingsIntent(
        webViewId: 'w1',
        settingsJson: '{"allowsInlineMediaPlayback":true}',
        requestNonce: 'n1',
      ),
      requestId: 'r1',
      context: context,
    );

    expect(applied.isOk, isTrue);
    final report = reportOf(applied.valueOrNull?.settingsReportJson);
    expect(report!.ignored, isEmpty);
    expect(report.applied, contains('allowsInlineMediaPlayback'));
    expect(host.appliedSettings, hasLength(1));
  });

  test('a settings change does not cancel an in-flight load', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    final gate = Completer<void>();
    host.navigateGate = gate;

    final inFlight = adapter.loadRequest(
      LoadRequestIntent(
        webViewId: 'w1',
        loadType: 'remote',
        uri: 'https://a.test/slow',
        method: 'get',
        headersJson: '{}',
        body: null,
        html: null,
        baseUri: null,
      ),
      requestId: 'r1',
      context: context,
    );
    await Future<void>.delayed(Duration.zero);

    final applied = await adapter.applySettings(
      ApplySettingsIntent(
        webViewId: 'w1',
        settingsJson: '{"pageZoom":2.0}',
        requestNonce: 'n1',
      ),
      requestId: 'r2',
      context: context,
    );
    expect(applied.isOk, isTrue);
    expect(host.calls.any((call) => call.startsWith('stop(')), isFalse);

    gate.complete();
    expect((await inFlight).isOk, isTrue);
  });

  test('a disposed headless view releases its cap slot', () async {
    final first = await adapter.createHeadlessView(
      CreateHeadlessWebViewIntent(
        profileId: 'default',
        initialUrl: null,
        settingsJson: '{}',
        maxLiveInstances: 1,
      ),
      requestId: 'h0',
      context: context,
    );
    await adapter.disposeView(
      DisposeWebViewIntent(webViewId: first.valueOrNull!.id),
      requestId: 'd0',
      context: context,
    );
    final baseline = host.calls.where((c) => c.startsWith('dispose(')).length;

    for (var i = 1; i <= 5; i++) {
      host.viewId = 'h$i';
      final created = await adapter.createHeadlessView(
        CreateHeadlessWebViewIntent(
          profileId: 'default',
          initialUrl: null,
          settingsJson: '{}',
          maxLiveInstances: 5,
        ),
        requestId: 'h$i',
        context: context,
      );
      expect(created.isOk, isTrue);
    }

    final evictions =
        host.calls.where((c) => c.startsWith('dispose(')).length - baseline;
    expect(evictions, 0);
  });

  test('a script exception becomes a typed JavaScriptException', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    host.javaScriptResult = Result.err(
      AppFailure.unexpected(
        message: 'boom',
        code: 'webview.javascriptException',
      ),
    );

    final result = await adapter.evaluateJavaScript(
      EvaluateJavaScriptIntent(webViewId: 'w1', script: 'throw 1'),
      requestId: 'r1',
      context: context,
    );

    expect(result.valueOrNull, isA<JavaScriptException>());
    expect((result.valueOrNull! as JavaScriptException).message, 'boom');
  });

  test(
    'an oversized script result fails typed instead of truncating',
    () async {
      await adapter.createView(create(), requestId: 'r0', context: context);
      host.javaScriptResult = Result.ok('x' * (1024 * 1024 + 1));

      final result = await adapter.evaluateJavaScript(
        EvaluateJavaScriptIntent(webViewId: 'w1', script: 'big()'),
        requestId: 'r1',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.resultTooLarge');
    },
  );

  test('user scripts are added, listed and removed', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    final script = UserScript.fromTrusted(
      id: 's1',
      source: 'window.x = 1;',
      injectionTime: const DocumentStart(),
      allowList: const [],
      blockList: const [],
    );

    final added = await adapter.addUserScript('w1', script);
    final listed = await adapter.userScripts('w1');
    final removed = await adapter.removeUserScript('w1', 's1');

    expect(added.isOk, isTrue);
    expect(host.addedUserScripts.single.id, 's1');
    expect(listed.valueOrNull!.single.id, 's1');
    expect(removed.isOk, isTrue);
    expect(host.removedUserScripts.single, ('w1', 's1'));
    expect((await adapter.userScripts('w1')).valueOrNull, isEmpty);
  });

  test('every event leaf reaches its view stream', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    final received = <String>[];
    adapter
        .eventsOf('w1')
        .listen((event) => received.add(event.runtimeType.toString()));
    final events = <WebViewEvent>[
      Created.fromTrusted(webViewId: 'w1'),
      LoadStarted.fromTrusted(
        webViewId: 'w1',
        url: Uri.parse('https://a.test/'),
      ),
      ProgressChanged.fromTrusted(webViewId: 'w1', progress: 0.5),
      LoadStopped.fromTrusted(webViewId: 'w1', url: null, title: null),
      LoadFailed.fromTrusted(webViewId: 'w1', code: 'c', message: 'm'),
      NavigationStateChanged.fromTrusted(
        webViewId: 'w1',
        url: null,
        title: null,
        progress: 1,
        canGoBack: false,
        canGoForward: false,
      ),
      BridgeMessageReceived.fromTrusted(
        webViewId: 'w1',
        messageId: 'm',
        handler: 'h',
        payloadJson: '{}',
        origin: 'o',
      ),
      CaptureRecorded.fromTrusted(webViewId: 'w1', exchangeId: 'e'),
      Disposed.fromTrusted(webViewId: 'w1'),
    ];
    for (final event in events) {
      host.emit(event);
    }
    await Future<void>.delayed(Duration.zero);

    expect(received, [
      'Created',
      ...events.map((event) => event.runtimeType.toString()),
    ]);
  });

  test('an invalid base uri and html on a remote load are refused', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    LoadRequestIntent request({
      String? uri,
      String loadType = 'remote',
      String? html,
      String? baseUri,
    }) => LoadRequestIntent(
      webViewId: 'w1',
      loadType: loadType,
      uri: uri,
      method: 'get',
      headersJson: '{}',
      body: null,
      html: html,
      baseUri: baseUri,
    );

    final badBase = await adapter.loadRequest(
      request(loadType: 'html', html: 'x', baseUri: 'http://[::1'),
      requestId: 'r1',
      context: context,
    );
    final htmlOnRemote = await adapter.loadRequest(
      request(uri: 'https://a.test/', html: 'x'),
      requestId: 'r2',
      context: context,
    );

    expect(badBase.errorOrNull?.code, 'webview.invalidRequest');
    expect(htmlOnRemote.errorOrNull?.code, 'webview.invalidRequest');
  });

  test('user script and bridge operations refuse an unknown view', () async {
    final script = UserScript.fromTrusted(
      id: 's1',
      source: 'x',
      injectionTime: const DocumentStart(),
      allowList: const [],
      blockList: const [],
    );

    final add = await adapter.addUserScript('ghost', script);
    final remove = await adapter.removeUserScript('ghost', 's1');
    final list = await adapter.userScripts('ghost');
    final bridge = await adapter.registerBridgeHandler(
      'ghost',
      'h',
      (payload) async => payload,
    );
    final send = await adapter.sendBridgeMessage('ghost', 'h', '{}');

    expect(add.errorOrNull?.code, 'webview.disposed');
    expect(remove.errorOrNull?.code, 'webview.disposed');
    expect(list.errorOrNull?.code, 'webview.disposed');
    expect(bridge.errorOrNull?.code, 'webview.unsupported');
    expect(send.errorOrNull?.code, 'webview.disposed');
  });

  test('bridge handlers unregister only where a bridge exists', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    final withoutBridge = await adapter.unregisterBridgeHandler('w1', 'h');
    expect(withoutBridge.errorOrNull?.code, 'webview.unsupported');

    host.viewId = 'w2';
    await adapter.createView(
      create(
        settingsJson:
            '{"bridgeEnabled":true,"bridgeAllowedOrigins":["https://a.test"]}',
      ),
      requestId: 'r1',
      context: context,
    );
    await adapter.registerBridgeHandler('w2', 'echo', (p) async => p);
    final removed = await adapter.unregisterBridgeHandler('w2', 'echo');
    expect(removed.isOk, isTrue);
  });

  test('opening a browser with an unparsable url is refused', () async {
    final result = await adapter.openBrowser(
      OpenBrowserIntent(url: 'http://[::1', chromeJson: null),
      requestId: 'b1',
      context: context,
    );

    expect(result.errorOrNull?.code, 'webview.invalidRequest');
    expect(host.calls, isEmpty);
  });

  test('a host exception becomes a typed failure', () async {
    await adapter.createView(create(), requestId: 'r0', context: context);
    host.navigateError = StateError('boom');

    final result = await adapter.loadRequest(
      LoadRequestIntent(
        webViewId: 'w1',
        loadType: 'remote',
        uri: 'https://a.test/',
        method: 'get',
        headersJson: '{}',
        body: null,
        html: null,
        baseUri: null,
      ),
      requestId: 'r1',
      context: context,
    );

    expect(result.isErr, isTrue);
  });

  group('loadRequest validation (U13-U15)', () {
    setUp(
      () => adapter.createView(create(), requestId: 'r0', context: context),
    );

    Future<Result<NavigationState, AppFailure>> load({
      String uri = 'https://b.test/',
      String loadType = 'remote',
      String method = 'get',
      String? body,
    }) => adapter.loadRequest(
      LoadRequestIntent(
        webViewId: 'w1',
        loadType: loadType,
        uri: uri,
        method: method,
        headersJson: '{}',
        body: body,
        html: null,
        baseUri: null,
      ),
      requestId: 'r1',
      context: context,
    );

    List<String> navigations() =>
        host.calls.where((call) => call.startsWith('navigate')).toList();

    test('a remote request requires an absolute http(s) URI', () async {
      for (final uri in <String>[
        'ftp://b.test/file',
        'file:///tmp/x.html',
        '/relative/path',
        'not a uri',
      ]) {
        final result = await load(uri: uri);
        expect(result.errorOrNull?.code, 'webview.invalidRequest', reason: uri);
      }
      expect(navigations(), isEmpty);
    });

    test('a POST requires a body', () async {
      final missing = await load(method: 'post');
      expect(missing.errorOrNull?.code, 'webview.invalidRequest');

      final present = await load(method: 'post', body: 'a=1');
      expect(present.isOk, isTrue);
      expect(navigations(), hasLength(1));
    });

    test('a GET never carries a body', () async {
      final result = await load(body: 'a=1');
      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(navigations(), isEmpty);
    });

    test('a valid remote request navigates exactly once', () async {
      final result = await load(uri: 'https://b.test/page');
      expect(result.isOk, isTrue);
      expect(navigations().single, 'navigate(w1,https://b.test/page)');
    });

    test('an html request loads html and refuses a URI', () async {
      LoadRequestIntent html({String? uri}) => LoadRequestIntent(
        webViewId: 'w1',
        loadType: 'html',
        uri: uri,
        method: 'get',
        headersJson: '{}',
        body: null,
        html: '<h1>hi</h1>',
        baseUri: 'https://a.test/',
      );

      final withUri = await adapter.loadRequest(
        html(uri: 'https://a.test/'),
        requestId: 'r2',
        context: context,
      );
      expect(withUri.errorOrNull?.code, 'webview.invalidRequest');

      final ok = await adapter.loadRequest(
        html(uri: null),
        requestId: 'r3',
        context: context,
      );
      expect(ok.isOk, isTrue);
      expect(host.htmlLoads.single, (
        'w1',
        '<h1>hi</h1>',
        Uri.parse('https://a.test/'),
      ));
    });
  });
}

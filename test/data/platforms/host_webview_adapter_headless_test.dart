import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/datasources/headless_view_pool.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/java_script_result/java_script_result.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';
import 'package:zuraffa_webview/src/domain/intents/close_browser_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/create_headless_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/evaluate_javascript_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/open_browser_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/set_cookie_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 't');

CreateHeadlessWebViewIntent headless({int? cap, String nonce = 'n'}) =>
    CreateHeadlessWebViewIntent(
      profileId: 'default',
      initialUrl: 'https://a.test/',
      settingsJson: '{}',
      maxLiveInstances: cap,
    );

Future<Result<WebViewHandle, AppFailure>> createHeadless(
  HostWebViewAdapter adapter, {
  int? cap,
  String nonce = 'n',
}) => adapter.createHeadlessView(
  headless(cap: cap, nonce: nonce),
  requestId: 'r-$nonce',
  context: context,
);

Future<Result<JavaScriptResult, AppFailure>> evaluate(
  HostWebViewAdapter adapter,
  String id,
) => adapter.evaluateJavaScript(
  EvaluateJavaScriptIntent(webViewId: id, script: '1+1'),
  requestId: 'eval-$id',
  context: context,
);

void main() {
  group('HostWebViewAdapter headless views (FR-005..FR-008)', () {
    test('a view above the cap is queued, never destroyed', () async {
      final host = FakeWebViewContentHost();
      final registry = HeadlessViewPool(maxLiveInstances: 1);
      final adapter = HostWebViewAdapter(host, headless: registry);

      final first = await createHeadless(adapter, cap: 1, nonce: 'a');
      host.viewId = 'w2';
      final second = await createHeadless(adapter, nonce: 'b');

      expect(first.isOk, isTrue);
      expect(second.isOk, isTrue);
      expect(
        adapter.headlessStateOf(first.valueOrNull!.id),
        HeadlessViewState.live,
      );
      expect(
        adapter.headlessStateOf(second.valueOrNull!.id),
        HeadlessViewState.queued,
      );
      expect(host.calls.where((c) => c.startsWith('dispose')), isEmpty);
    });

    test('a queued view refuses operations until a slot frees', () async {
      final host = FakeWebViewContentHost();
      final registry = HeadlessViewPool(maxLiveInstances: 1);
      final adapter = HostWebViewAdapter(host, headless: registry);

      final first = await createHeadless(adapter, cap: 1, nonce: 'a');
      host.viewId = 'w2';
      final second = await createHeadless(adapter, nonce: 'b');

      final refused = await evaluate(adapter, second.valueOrNull!.id);

      expect(refused.errorOrNull?.code, 'webview.queued');

      await adapter.disposeView(
        DisposeWebViewIntent(webViewId: first.valueOrNull!.id),
        requestId: 'dispose',
        context: context,
      );

      expect(
        adapter.headlessStateOf(second.valueOrNull!.id),
        HeadlessViewState.live,
      );
      expect((await evaluate(adapter, second.valueOrNull!.id)).isOk, isTrue);
    });

    test(
      'every view-scoped path refuses a queued view, not only _run',
      () async {
        final host = FakeWebViewContentHost();
        final registry = HeadlessViewPool(maxLiveInstances: 1);
        final adapter = HostWebViewAdapter(host, headless: registry);

        final first = await createHeadless(adapter, cap: 1, nonce: 'a');
        host.viewId = 'w2';
        final second = await createHeadless(adapter, nonce: 'b');
        final firstId = first.valueOrNull!.id;
        final secondId = second.valueOrNull!.id;

        // A method that checks liveness itself instead of routing through _run.
        final origins = await adapter.listStorageOrigins(secondId);
        expect(origins.errorOrNull?.code, 'webview.queued');

        // Another direct-liveness path, on a different port family.
        final scripts = await adapter.userScripts(secondId);
        expect(scripts.errorOrNull?.code, 'webview.queued');

        await adapter.disposeView(
          DisposeWebViewIntent(webViewId: firstId),
          requestId: 'dispose',
          context: context,
        );

        expect((await adapter.listStorageOrigins(secondId)).isOk, isTrue);
      },
    );

    test('resumption is reported on the adapter stream', () async {
      final host = FakeWebViewContentHost();
      final registry = HeadlessViewPool(maxLiveInstances: 1);
      final adapter = HostWebViewAdapter(host, headless: registry);

      final first = await createHeadless(adapter, cap: 1, nonce: 'a');
      host.viewId = 'w2';
      final second = await createHeadless(adapter, nonce: 'b');
      final resumed = <String>[];
      final subscription = adapter.headlessResumed.listen(resumed.add);

      await adapter.disposeView(
        DisposeWebViewIntent(webViewId: first.valueOrNull!.id),
        requestId: 'dispose',
        context: context,
      );
      await Future<void>.delayed(Duration.zero);

      expect(resumed, [second.valueOrNull!.id]);
      await subscription.cancel();
    });

    test('a headless view serves navigation and cookies like a view', () async {
      final host = FakeWebViewContentHost();
      final adapter = HostWebViewAdapter(host);
      final created = await createHeadless(adapter, cap: 1, nonce: 'a');
      final id = created.valueOrNull!.id;

      final reload = await adapter.reload(
        ReloadIntent(webViewId: id),
        requestId: 'reload',
        context: context,
      );
      final cookie = await adapter.setCookie(
        SetCookieIntent(
          webViewId: id,
          name: 'session',
          value: 'v',
          domain: 'a.test',
          path: '/',
          secure: true,
          httpOnly: true,
          sameSite: 'lax',
        ),
        requestId: 'cookie',
        context: context,
      );

      expect(reload.isOk, isTrue);
      expect(host.calls, contains('reload($id)'));
      expect(cookie.isOk, isTrue);
      expect(host.storedCookies.single.$1, id);
    });

    test('a disposed headless view refuses with a typed failure', () async {
      final host = FakeWebViewContentHost();
      final adapter = HostWebViewAdapter(host);

      final created = await createHeadless(adapter, cap: 1, nonce: 'a');
      final id = created.valueOrNull!.id;

      await adapter.disposeView(
        DisposeWebViewIntent(webViewId: id),
        requestId: 'dispose',
        context: context,
      );

      final result = await evaluate(adapter, id);

      expect(result.errorOrNull?.code, 'webview.disposed');
    });

    test('a cap below one is a typed validation error', () async {
      final adapter = HostWebViewAdapter(FakeWebViewContentHost());

      final result = await createHeadless(adapter, cap: 0, nonce: 'z');

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });
  });

  group('HostWebViewAdapter browser surfaces (FR-001..FR-004)', () {
    test('browsers are independent and close independently', () async {
      final host = FakeWebViewContentHost();
      final adapter = HostWebViewAdapter(host);

      host.viewId = 'b1';
      final first = await adapter.openBrowser(
        OpenBrowserIntent(url: 'https://a.test/'),
        requestId: 'r1',
        context: context,
      );
      host.viewId = 'b2';
      final second = await adapter.openBrowser(
        OpenBrowserIntent(url: 'https://b.test/'),
        requestId: 'r2',
        context: context,
      );

      await adapter.closeBrowser(
        CloseBrowserIntent(webViewId: first.valueOrNull!.id),
        requestId: 'r3',
        context: context,
      );

      expect((await evaluate(adapter, second.valueOrNull!.id)).isOk, isTrue);
      expect(
        (await evaluate(adapter, first.valueOrNull!.id)).errorOrNull?.code,
        'webview.disposed',
      );
    });

    test('a refused URL never opens a browser', () async {
      final host = FakeWebViewContentHost();
      final adapter = HostWebViewAdapter(host);

      final result = await adapter.openBrowser(
        OpenBrowserIntent(url: 'javascript:alert(1)'),
        requestId: 'r1',
        context: context,
      );

      expect(result.isErr, isTrue);
      expect(host.calls, isEmpty);
    });

    test('closing a browser ends its event stream with no orphans', () async {
      final host = FakeWebViewContentHost();
      final adapter = HostWebViewAdapter(host);
      final browser = await adapter.openBrowser(
        OpenBrowserIntent(url: 'https://a.test/'),
        requestId: 'r1',
        context: context,
      );
      final id = browser.valueOrNull!.id;
      final events = <WebViewEvent>[];
      final done = Completer<void>();
      adapter.eventsOf(id).listen(events.add, onDone: done.complete);

      await adapter.closeBrowser(
        CloseBrowserIntent(webViewId: id),
        requestId: 'r2',
        context: context,
      );
      await done.future.timeout(const Duration(seconds: 2));
      final count = events.length;
      await Future<void>.delayed(Duration.zero);

      expect(events.length, count);
    });

    test('a cap change is skipped while a view waits in the queue', () async {
      final host = FakeWebViewContentHost();
      final underlying = ZfaPool(1);
      final registry = HeadlessViewPool(pool: underlying);
      final adapter = HostWebViewAdapter(host, headless: registry);
      final external = Completer<void>();
      final externalHold = underlying.withResource(() => external.future);

      final first = await createHeadless(adapter, nonce: 'a');
      expect(first.isOk, isTrue);
      expect(registry.queuedCount, 1);

      host.viewId = 'w2';
      final second = await createHeadless(adapter, cap: 2, nonce: 'b');

      expect(second.isOk, isTrue);
      expect(registry.maxLiveInstances, 1);
      expect(registry.queuedCount, 2);

      external.complete();
      await externalHold;
      await registry.dispose();
      await underlying.close();
    });

    test(
      'a queued view whose context ends is disposed, not promoted',
      () async {
        final host = FakeWebViewContentHost();
        final pool = HeadlessViewPool(maxLiveInstances: 1);
        final adapter = HostWebViewAdapter(host, headless: pool);

        final first = await createHeadless(adapter, cap: 1, nonce: 'a');
        host.viewId = 'w2';
        final token = CancellationToken();
        final second = await adapter.createHeadlessView(
          headless(nonce: 'b'),
          requestId: 'r-b',
          context: ZfaContext.root(cancellation: token),
        );
        final secondId = second.valueOrNull!.id;

        token.cancel('the caller is gone');
        await adapter.disposeView(
          DisposeWebViewIntent(webViewId: first.valueOrNull!.id),
          requestId: 'dispose',
          context: context,
        );
        await pumpEventQueue();

        expect(adapter.headlessStateOf(secondId), isNull);
        expect(
          host.calls.where((call) => call.startsWith('dispose')),
          isNotEmpty,
        );
      },
    );
  });
}

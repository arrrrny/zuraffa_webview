import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/java_script_result/java_script_result.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

/// End-to-end acceptance on a real engine (iOS simulator or macOS).
///
/// It creates a headless WKWebView through the generated use cases, loads a
/// local page, observes the lifecycle events, reads the navigation snapshot and
/// disposes the view. No network is used.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'headless WKWebView loads a local page, reports state, disposes',
    (tester) async {
      final directory = await Directory.systemTemp.createTemp(
        'zuraffa_webview',
      );
      final page = File('${directory.path}/probe.html')
        ..writeAsStringSync(
          '<!doctype html><html><head><title>Probe</title></head>'
          '<body><h1>hello</h1></body></html>',
        );

      final adapter = defaultTargetPlatform == TargetPlatform.iOS
          ? createIosWebViewAdapter()
          : createMacosWebViewAdapter();
      final runner = ZfaTaskRunner(
        storage: InMemoryTaskStorage(),
        ownerId: 'acceptance',
      );

      final created = await WebViewController.create(
        port: adapter,
        runner: runner,
      );
      expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
      final controller = created.valueOrNull!;

      // A fresh WKWebView also finishes an initial about:blank document, so
      // wait for the load of the page this test actually navigates to.
      final loaded = controller.events
          .firstWhere(
            (event) =>
                event is LoadStopped &&
                event.url?.path.endsWith('probe.html') == true,
          )
          .timeout(const Duration(seconds: 30));
      final dispatched = await controller.loadRequest(
        uri: Uri.file(page.path).toString(),
        loadType: 'file',
      );
      expect(dispatched.isOk, isTrue, reason: '${dispatched.errorOrNull}');
      final stopped = await loaded;

      // The URL is deterministic at didFinish; the document title is set
      // asynchronously by the engine and is not a reliable signal here.
      expect((stopped as LoadStopped).url?.path, endsWith('probe.html'));

      final state = await controller.readNavigationState();
      expect(state.valueOrNull?.url?.toString(), startsWith('file://'));

      final disposed = await controller.dispose();
      expect(disposed.isOk, isTrue);
      await directory.delete(recursive: true);
    },
  );

  testWidgets('headless WKWebView loads an html string and evaluates script', (
    tester,
  ) async {
    final adapter = defaultTargetPlatform == TargetPlatform.iOS
        ? createIosWebViewAdapter()
        : createMacosWebViewAdapter();
    final runner = ZfaTaskRunner(
      storage: InMemoryTaskStorage(),
      ownerId: 'acceptance-html',
    );

    final created = await WebViewController.create(
      port: adapter,
      runner: runner,
    );
    expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
    final controller = created.valueOrNull!;

    // A fresh WKWebView also finishes an initial about:blank document, so wait
    // for the load of the html document, which carries the base URL host.
    final loaded = controller.events
        .firstWhere(
          (event) => event is LoadStopped && event.url?.host == 'a.test',
        )
        .timeout(const Duration(seconds: 30));
    final dispatched = await controller.loadRequest(
      uri: null,
      loadType: 'html',
      html:
          '<!doctype html><html><head><title>Inline</title></head>'
          '<body><h1>inline</h1></body></html>',
      baseUri: 'https://a.test/',
    );
    expect(dispatched.isOk, isTrue, reason: '${dispatched.errorOrNull}');
    await loaded;

    final evaluated = await controller.evaluateJavaScript(
      script: 'document.title',
    );
    expect(evaluated.isOk, isTrue, reason: '${evaluated.errorOrNull}');
    expect(evaluated.valueOrNull.toString(), contains('Inline'));

    final disposed = await controller.dispose();
    expect(disposed.isOk, isTrue);
  });

  testWidgets('a document-start user script runs before the page', (
    tester,
  ) async {
    final adapter = defaultTargetPlatform == TargetPlatform.iOS
        ? createIosWebViewAdapter()
        : createMacosWebViewAdapter();
    final runner = ZfaTaskRunner(
      storage: InMemoryTaskStorage(),
      ownerId: 'acceptance-script',
    );

    final created = await WebViewController.create(
      port: adapter,
      runner: runner,
    );
    expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
    final controller = created.valueOrNull!;

    final added = await controller.addUserScript(
      UserScript.fromTrusted(
        id: 'probe',
        source: 'window.probe = "start";',
        injectionTime: const DocumentStart(),
        allowList: const [],
        blockList: const [],
      ),
    );
    expect(added.isOk, isTrue, reason: '${added.errorOrNull}');
    final addedEnd = await controller.addUserScript(
      UserScript.fromTrusted(
        id: 'probe-end',
        source: 'window.endState = document.readyState;',
        injectionTime: const DocumentEnd(),
        allowList: const [],
        blockList: const [],
      ),
    );
    expect(addedEnd.isOk, isTrue, reason: '${addedEnd.errorOrNull}');

    final loaded = controller.events
        .firstWhere(
          (event) => event is LoadStopped && event.url?.host == 'a.test',
        )
        .timeout(const Duration(seconds: 30));
    final dispatched = await controller.loadRequest(
      uri: null,
      loadType: 'html',
      html:
          '<html><body><script>window.seen = String(window.probe);</script>'
          '</body></html>',
      baseUri: 'https://a.test/',
    );
    expect(dispatched.isOk, isTrue, reason: '${dispatched.errorOrNull}');
    await loaded;

    // The page script ran after the user script, so it must have observed it.
    final seen = await controller.evaluateJavaScript(script: 'window.seen');
    expect(seen.valueOrNull.toString(), contains('start'));

    // A document-end script runs once the DOM is parsed.
    final endState = await controller.evaluateJavaScript(
      script: 'String(window.endState)',
    );
    expect(
      endState.valueOrNull.toString(),
      anyOf(contains('interactive'), contains('complete')),
    );

    final disposed = await controller.dispose();
    expect(disposed.isOk, isTrue);
  });

  testWidgets('a script exception keeps its message and stack', (tester) async {
    final adapter = defaultTargetPlatform == TargetPlatform.iOS
        ? createIosWebViewAdapter()
        : createMacosWebViewAdapter();
    final runner = ZfaTaskRunner(
      storage: InMemoryTaskStorage(),
      ownerId: 'acceptance-exception',
    );
    final controller = (await WebViewController.create(
      port: adapter,
      runner: runner,
    )).valueOrNull!;

    final result = await controller.evaluateJavaScript(
      script: 'throw new Error("boom")',
    );

    expect(result.valueOrNull, isA<JavaScriptException>());
    final exception = result.valueOrNull! as JavaScriptException;
    expect(exception.message, contains('boom'));
    expect(exception.stack, isNotNull);
    expect(exception.stack, isNotEmpty);
    await controller.dispose();
  });

  testWidgets('the page bridge runs a registered handler', (tester) async {
    final adapter = defaultTargetPlatform == TargetPlatform.iOS
        ? createIosWebViewAdapter()
        : createMacosWebViewAdapter();
    final runner = ZfaTaskRunner(
      storage: InMemoryTaskStorage(),
      ownerId: 'acceptance-bridge',
    );
    final controller = (await WebViewController.create(
      port: adapter,
      runner: runner,
      settingsJson:
          '{"bridgeEnabled":true,"bridgeAllowedOrigins":["https://a.test"]}',
    )).valueOrNull!;

    String? received;
    final registered = await controller.registerBridgeHandler(
      handler: 'echo',
      onCall: (payload) async {
        received = payload;
        return '{"ok":true}';
      },
    );
    expect(registered.isOk, isTrue, reason: '${registered.errorOrNull}');

    final loaded = controller.events
        .firstWhere(
          (event) => event is LoadStopped && event.url?.host == 'a.test',
        )
        .timeout(const Duration(seconds: 30));
    await controller.loadRequest(
      uri: null,
      loadType: 'html',
      html:
          '<html><body><script>'
          'window.zuraffaWebview.callHandler("echo", {a: 1})'
          '.then(function (reply) { window.reply = reply; });'
          '</script></body></html>',
      baseUri: 'https://a.test/',
    );
    await loaded;
    await Future<void>.delayed(const Duration(milliseconds: 500));

    expect(received, contains('"a":1'));
    final reply = await controller.evaluateJavaScript(
      script: 'String(window.reply)',
    );
    expect(reply.valueOrNull.toString(), contains('ok'));
    await controller.dispose();
  });

  testWidgets('a user script is scoped to its own view', (tester) async {
    final adapter = defaultTargetPlatform == TargetPlatform.iOS
        ? createIosWebViewAdapter()
        : createMacosWebViewAdapter();
    final runner = ZfaTaskRunner(
      storage: InMemoryTaskStorage(),
      ownerId: 'acceptance-scope',
    );
    final first = (await WebViewController.create(
      port: adapter,
      runner: runner,
    )).valueOrNull!;
    final second = (await WebViewController.create(
      port: adapter,
      runner: runner,
    )).valueOrNull!;

    final added = await first.addUserScript(
      UserScript.fromTrusted(
        id: 'scoped',
        source: 'window.scoped = "first";',
        injectionTime: const DocumentStart(),
        allowList: const [],
        blockList: const [],
      ),
    );
    expect(added.isOk, isTrue, reason: '${added.errorOrNull}');

    final loaded = second.events
        .firstWhere(
          (event) => event is LoadStopped && event.url?.host == 'a.test',
        )
        .timeout(const Duration(seconds: 30));
    final dispatched = await second.loadRequest(
      uri: null,
      loadType: 'html',
      html: '<html><body>second</body></html>',
      baseUri: 'https://a.test/',
    );
    expect(dispatched.isOk, isTrue, reason: '${dispatched.errorOrNull}');
    await loaded;

    final probe = await second.evaluateJavaScript(
      script: 'String(window.scoped)',
    );
    expect(probe.valueOrNull.toString(), contains('undefined'));

    await first.dispose();
    await second.dispose();
  });

  testWidgets('storage and cookies round-trip through the native host', (
    tester,
  ) async {
    final adapter = defaultTargetPlatform == TargetPlatform.iOS
        ? createIosWebViewAdapter()
        : createMacosWebViewAdapter();
    final runner = ZfaTaskRunner(
      storage: InMemoryTaskStorage(),
      ownerId: 'acceptance-storage',
    );
    final controller = (await WebViewController.create(
      port: adapter,
      runner: runner,
    )).valueOrNull!;

    final loaded = controller.events
        .firstWhere(
          (event) => event is LoadStopped && event.url?.host == 'a.test',
        )
        .timeout(const Duration(seconds: 30));
    await controller.loadRequest(
      uri: null,
      loadType: 'html',
      html: '<html><body>storage</body></html>',
      baseUri: 'https://a.test/',
    );
    await loaded;

    final wrote = await controller.writeStorage(
      area: 'local',
      entries: {'k': 'v'},
    );
    expect(wrote.isOk, isTrue, reason: '${wrote.errorOrNull}');
    final read = await controller.readStorage(area: 'local');
    expect(read.valueOrNull?.entries['k'], 'v');
    final cleared = await controller.clearStorage(area: 'local');
    expect(cleared.isOk, isTrue, reason: '${cleared.errorOrNull}');

    final set = await controller.setCookie(
      name: 'sid',
      value: '1',
      domain: 'a.test',
      path: '/',
    );
    expect(set.isOk, isTrue, reason: '${set.errorOrNull}');
    final cookies = await controller.readCookies(
      url: Uri.parse('https://a.test/'),
    );
    expect(
      cookies.valueOrNull?.cookies.map((cookie) => cookie.name),
      contains('sid'),
    );

    // The same (name, domain, path) updates in place instead of duplicating.
    final replaced = await controller.setCookie(
      name: 'sid',
      value: '2',
      domain: 'a.test',
      path: '/',
    );
    expect(replaced.isOk, isTrue, reason: '${replaced.errorOrNull}');
    final updated = await controller.readCookies(
      url: Uri.parse('https://a.test/'),
    );
    final sids = updated.valueOrNull?.cookies.where((c) => c.name == 'sid');
    expect(sids, hasLength(1));
    expect(sids!.single.value, '2');

    await controller.setCookie(
      name: 'tmp',
      value: '1',
      domain: 'a.test',
      path: '/',
    );
    final cookiesCleared = await controller.clearCookies();
    expect(
      cookiesCleared.isOk,
      isTrue,
      reason: '${cookiesCleared.errorOrNull}',
    );
    final afterClear = await controller.readCookies(
      url: Uri.parse('https://a.test/'),
    );
    expect(
      afterClear.valueOrNull?.cookies.map((cookie) => cookie.name),
      isNot(contains('tmp')),
    );

    final deleted = await controller.deleteCookie(
      name: 'sid',
      domain: 'a.test',
      path: '/',
    );
    expect(deleted.isOk, isTrue, reason: '${deleted.errorOrNull}');
    final afterDelete = await controller.readCookies(
      url: Uri.parse('https://a.test/'),
    );
    expect(
      afterDelete.valueOrNull?.cookies.map((cookie) => cookie.name),
      isNot(contains('sid')),
    );

    await controller.dispose();
  });

  testWidgets('views in different profiles do not share cookies', (
    tester,
  ) async {
    final adapter = defaultTargetPlatform == TargetPlatform.iOS
        ? createIosWebViewAdapter()
        : createMacosWebViewAdapter();
    final runner = ZfaTaskRunner(
      storage: InMemoryTaskStorage(),
      ownerId: 'acceptance-profiles',
    );
    final first = (await WebViewController.create(
      port: adapter,
      runner: runner,
      profileId: 'one',
    )).valueOrNull!;
    final second = (await WebViewController.create(
      port: adapter,
      runner: runner,
      profileId: 'two',
    )).valueOrNull!;

    for (final controller in [first, second]) {
      final loaded = controller.events
          .firstWhere(
            (event) => event is LoadStopped && event.url?.host == 'a.test',
          )
          .timeout(const Duration(seconds: 30));
      await controller.loadRequest(
        uri: null,
        loadType: 'html',
        html: '<html><body>profile</body></html>',
        baseUri: 'https://a.test/',
      );
      await loaded;
    }

    await first.setCookie(name: 'iso', value: '1', domain: 'a.test', path: '/');
    final inFirst = await first.readCookies(url: Uri.parse('https://a.test/'));
    final inSecond = await second.readCookies(
      url: Uri.parse('https://a.test/'),
    );

    expect(
      inFirst.valueOrNull?.cookies.map((cookie) => cookie.name),
      contains('iso'),
    );
    expect(
      inSecond.valueOrNull?.cookies.map((cookie) => cookie.name),
      isNot(contains('iso')),
    );
    await first.dispose();
    await second.dispose();
  });

  testWidgets('the browser widget drives a live view', (tester) async {
    final adapter = defaultTargetPlatform == TargetPlatform.iOS
        ? createIosWebViewAdapter()
        : createMacosWebViewAdapter();
    final runner = ZfaTaskRunner(
      storage: InMemoryTaskStorage(),
      ownerId: 'acceptance-browser-widget',
    );
    final controller = (await WebViewController.create(
      port: adapter,
      runner: runner,
    )).valueOrNull!;

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: InAppBrowser(
          controller: controller,
          surface: platformWebViewSurface(controller.handle),
        ),
      ),
    );
    await tester.pump();

    expect(find.byKey(const ValueKey('browser-back')), findsOneWidget);
    expect(find.byKey(const ValueKey('browser-close')), findsOneWidget);

    await controller.dispose();
  });
}

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

/// End-to-end acceptance on a real engine (iOS simulator or macOS).
///
/// It creates a headless WKWebView through the generated use cases, loads a
/// local page, observes the lifecycle events, reads the navigation snapshot and
/// disposes the view. No network is used.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('headless WKWebView loads a local page, reports state, disposes',
      (tester) async {
    final directory = await Directory.systemTemp.createTemp('zuraffa_webview');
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

    final created = await WebViewController.create(port: adapter, runner: runner);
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
  });

  testWidgets('headless WKWebView loads an html string and evaluates script',
      (tester) async {
    final adapter = defaultTargetPlatform == TargetPlatform.iOS
        ? createIosWebViewAdapter()
        : createMacosWebViewAdapter();
    final runner = ZfaTaskRunner(
      storage: InMemoryTaskStorage(),
      ownerId: 'acceptance-html',
    );

    final created = await WebViewController.create(port: adapter, runner: runner);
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
      html: '<!doctype html><html><head><title>Inline</title></head>'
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

  testWidgets('a document-start user script runs before the page',
      (tester) async {
    final adapter = defaultTargetPlatform == TargetPlatform.iOS
        ? createIosWebViewAdapter()
        : createMacosWebViewAdapter();
    final runner = ZfaTaskRunner(
      storage: InMemoryTaskStorage(),
      ownerId: 'acceptance-script',
    );

    final created = await WebViewController.create(port: adapter, runner: runner);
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

    final loaded = controller.events
        .firstWhere(
          (event) => event is LoadStopped && event.url?.host == 'a.test',
        )
        .timeout(const Duration(seconds: 30));
    final dispatched = await controller.loadRequest(
      uri: null,
      loadType: 'html',
      html: '<html><body><script>window.seen = String(window.probe);</script>'
          '</body></html>',
      baseUri: 'https://a.test/',
    );
    expect(dispatched.isOk, isTrue, reason: '${dispatched.errorOrNull}');
    await loaded;

    // The page script ran after the user script, so it must have observed it.
    final seen = await controller.evaluateJavaScript(script: 'window.seen');
    expect(seen.valueOrNull.toString(), contains('start'));

    final disposed = await controller.dispose();
    expect(disposed.isOk, isTrue);
  });
}

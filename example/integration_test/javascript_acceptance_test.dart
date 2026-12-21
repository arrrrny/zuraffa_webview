// Device acceptance for issue #210 (follow-up of #206/#207): the composed
// async-IIFE script must be awaited by the iOS and Android hosts, so an
// evaluation answers the settled value with its real type.
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter/services.dart';
import 'package:zuraffa_webview/src/data/platforms/channel/method_channel_webview_content_host.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

/// The native port of the platform this test runs on, or `null` where the
/// plugin has no host (the acceptance items are iOS and Android).
///
/// Android builds its channel host with a 60s per-op budget: the default 10s
/// (`MethodChannelWebViewContentHost.timeout`) cannot cover the first
/// `createView` on a cold emulator (measured `webview.timeout` twice in a
/// row on a freshly booted AVD, issue #210 run log).
WebViewPlatformPort? _adapter() {
  switch (defaultTargetPlatform) {
    case TargetPlatform.iOS:
      return createIosWebViewAdapter();
    case TargetPlatform.android:
      return HostWebViewAdapter(
        MethodChannelWebViewContentHost(
          channel: const MethodChannel(androidWebViewChannelName),
          capabilities: androidWebViewCapabilities(),
          timeout: const Duration(seconds: 60),
        ),
      );
    case TargetPlatform.macOS:
      return createMacosWebViewAdapter();
    default:
      return null;
  }
}

const String _pageHtml =
    '<!doctype html><html><head><title>Acceptance</title></head>'
    '<body><h1 id="probe">hello</h1></body></html>';

Future<WebViewController> _createLoadedController() async {
  final adapter = _adapter();
  if (adapter == null) {
    fail('no webview host for $defaultTargetPlatform');
  }
  // The first native view on a cold Android emulator can exceed the host's
  // create budget: one retry after a warm-up covers the cold start.
  var created = await WebViewController.create(port: adapter);
  if (!created.isOk && defaultTargetPlatform == TargetPlatform.android) {
    // ignore: avoid_print
    print('cold create failed (${created.errorOrNull}); retrying once');
    await Future<void>.delayed(const Duration(seconds: 2));
    created = await WebViewController.create(port: adapter);
  }
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  final controller = created.valueOrNull!;

  // WORKAROUND for arrrrrny/zuraffa_webview#220 (spelled #220): Android's
  // evaluation endpoint is a JS interface added at first evaluation, and a
  // JS interface is visible only to documents loaded AFTER it was added.
  // One warm-up evaluation on the initial document installs it; the probe
  // page is loaded afterwards and sees the endpoint. The warm-up answer
  // itself always times out (issue #220), so its result is ignored.
  if (defaultTargetPlatform == TargetPlatform.android) {
    await controller.evaluateJavaScript(script: '1');
  }

  // Android reports about:blank (not the base URL) as the finished data
  // load's URL, so only the Apple hosts can filter on the a.test host;
  // Android waits for the first LoadStopped after the dispatch.
  final wantHost = defaultTargetPlatform != TargetPlatform.android;
  final loaded = controller.events
      .firstWhere(
        (event) =>
            event is LoadStopped && (!wantHost || event.url?.host == 'a.test'),
      )
      .timeout(const Duration(seconds: 60));
  final dispatched = await controller.loadRequest(
    uri: null,
    loadType: 'html',
    html: _pageHtml,
    baseUri: 'https://a.test/',
  );
  expect(dispatched.isOk, isTrue, reason: '${dispatched.errorOrNull}');
  await loaded;
  return controller;
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  final supported =
      TargetPlatform.iOS == defaultTargetPlatform ||
      TargetPlatform.android == defaultTargetPlatform ||
      TargetPlatform.macOS == defaultTargetPlatform;

  testWidgets('evaluating 1+1 answers a JavaScriptNumber 2', (tester) async {
    final controller = await _createLoadedController();

    final evaluated = await controller.evaluateJavaScript(script: '1+1');
    expect(evaluated.isOk, isTrue, reason: '${evaluated.errorOrNull}');
    final value = evaluated.valueOrNull;
    expect(
      value,
      isA<JavaScriptNumber>(),
      reason: 'expected JavaScriptNumber, got $value',
    );
    expect((value! as JavaScriptNumber).value, 2);

    await controller.dispose();
  }, skip: !supported);

  testWidgets('document.documentElement.outerHTML answers a JavaScriptString', (
    tester,
  ) async {
    final controller = await _createLoadedController();

    final evaluated = await controller.evaluateJavaScript(
      script: 'document.documentElement.outerHTML',
    );
    expect(evaluated.isOk, isTrue, reason: '${evaluated.errorOrNull}');
    final value = evaluated.valueOrNull;
    expect(
      value,
      isA<JavaScriptString>(),
      reason: 'expected JavaScriptString, got $value',
    );
    final html = (value! as JavaScriptString).value;
    expect(html, contains('<h1 id="probe">hello</h1>'));
    expect(html, contains('<html'));

    await controller.dispose();
  }, skip: !supported);
}

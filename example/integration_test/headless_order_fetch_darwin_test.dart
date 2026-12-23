// Device acceptance for the Darwin-only row of issue #243 (follow-up of
// #239): "headless order fetch extracts the orders/items on the iOS
// simulator, matching macOS."
//
// The parity tour that originally owned this row lives in the
// `flutter_intercept_app` app repo and that exact tour is not available in
// the fleet. This test reproduces the row's substance against THIS plugin:
// a headless WKWebView fetches an orders document over HTTP and the orders /
// items are extracted from the rendered page. The fixture is the tour's
// recorded macOS measurement (orders=2 items=1), so the iOS simulator run is
// directly comparable with the macOS run.
//
// Run on both Darwin devices and compare the printed DARWIN_ROW lines:
//   flutter test integration_test/headless_order_fetch_darwin_test.dart -d macos
//   flutter test integration_test/headless_order_fetch_darwin_test.dart -d <ios-simulator-id>
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

/// The orders fixture: two orders, one of which carries an item. These are
/// the counts the macOS parity tour measured (`orders=2 items=1`).
const List<Map<String, Object?>> _orders = <Map<String, Object?>>[
  <String, Object?>{'id': 101, 'item': 'widget'},
  <String, Object?>{'id': 102, 'item': null},
];

WebViewPlatformPort? _adapter() {
  switch (defaultTargetPlatform) {
    case TargetPlatform.iOS:
      return createIosWebViewAdapter();
    case TargetPlatform.macOS:
      return createMacosWebViewAdapter();
    default:
      return null;
  }
}

/// The plain Dart value behind a [JavaScriptResult] union leaf, so a JSON
/// string result can be decoded instead of reading its `toString()` wrapper.
Object? _plain(JavaScriptResult result) {
  switch (result) {
    case JavaScriptString(:final value):
      return value;
    case JavaScriptNumber(:final value):
      return value;
    case JavaScriptBoolean(:final value):
      return value;
    case JavaScriptNull():
      return null;
    case JavaScriptException(:final message, :final stack):
      // The bridge reports a page throw as an ok Result carrying this leaf:
      // fail with the JS message/stack instead of an opaque `jsonDecode`
      // FormatException from the caller's `as String` cast.
      fail('JavaScriptException: $message${stack == null ? '' : '\n$stack'}');
    default:
      return result.toString();
  }
}

String _platformName() {
  switch (defaultTargetPlatform) {
    case TargetPlatform.iOS:
      return 'ios';
    case TargetPlatform.macOS:
      return 'macos';
    default:
      return defaultTargetPlatform.name;
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // Darwin-only acceptance: the WKWebView hosts are the iOS and macOS ones.
  final supported =
      TargetPlatform.iOS == defaultTargetPlatform ||
      TargetPlatform.macOS == defaultTargetPlatform;

  late HttpServer server;

  setUpAll(() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((HttpRequest request) async {
      final response = request.response;
      if (request.uri.path == '/api/orders') {
        response.headers.contentType = ContentType.json;
        response.write(jsonEncode(<String, Object?>{'orders': _orders}));
      } else {
        response.headers.contentType = ContentType.html;
        response.write('''
<!doctype html>
<html><head><title>Orders</title></head><body>
<h1>Orders</h1>
<ul id="orders"></ul>
<script>
  fetch('/api/orders')
    .then((r) => r.json())
    .then((data) => {
      const list = document.getElementById('orders');
      for (const order of data.orders) {
        const li = document.createElement('li');
        li.dataset.orderId = String(order.id);
        li.textContent = order.item ? order.item : 'no-item';
        list.appendChild(li);
      }
      window.__orderCount = data.orders.length;
      window.__itemCount = data.orders.filter((o) => o.item).length;
    })
    .catch((e) => { window.__fetchError = String(e); });
</script>
</body></html>
''');
      }
      await response.close();
    });
  });

  tearDownAll(() async {
    await server.close(force: true);
  });

  testWidgets(
    'headless order fetch extracts the orders/items on this Darwin host',
    (tester) async {
      final adapter = _adapter();
      if (adapter == null) {
        fail('no webview host for $defaultTargetPlatform');
      }

      final created = await WebViewController.createHeadless(port: adapter);
      expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
      final controller = created.valueOrNull!;
      addTearDown(() async {
        final disposed = await controller.dispose();
        expect(disposed.isOk, isTrue, reason: '${disposed.errorOrNull}');
      });

      final loaded = controller.events
          .firstWhere(
            (event) => event is LoadStopped && event.url?.host == '127.0.0.1',
          )
          .timeout(const Duration(seconds: 30));
      final dispatched = await controller.loadRequest(
        uri: 'http://127.0.0.1:${server.port}/',
      );
      expect(dispatched.isOk, isTrue, reason: '${dispatched.errorOrNull}');
      await loaded;

      // The page's fetch is asynchronous: poll the extraction until the
      // orders render (or the deadline passes, leaving the last value for
      // the assertions below to report).
      Map<String, Object?> extracted = const <String, Object?>{};
      final deadline = DateTime.now().add(const Duration(seconds: 30));
      while (DateTime.now().isBefore(deadline)) {
        final evaluated = await controller.evaluateJavaScript(
          script: '''
            (() => JSON.stringify({
              orders: window.__orderCount ?? -1,
              items: window.__itemCount ?? -1,
              rows: document.querySelectorAll('#orders li').length,
              texts: [...document.querySelectorAll('#orders li')].map(
                (li) => li.textContent,
              ),
              error: window.__fetchError ?? null,
            }))()
          ''',
        );
        expect(evaluated.isOk, isTrue, reason: '${evaluated.errorOrNull}');
        final raw = _plain(evaluated.valueOrNull!);
        if (raw is! String) {
          fail('evaluateJavaScript answered ${raw.runtimeType}: $raw');
        }
        extracted = jsonDecode(raw) as Map<String, Object?>;
        if (extracted['orders'] == _orders.length) break;
        await Future<void>.delayed(const Duration(milliseconds: 200));
      }

      debugPrint(
        'DARWIN_ROW platform=${_platformName()} '
        'orders=${extracted['orders']} items=${extracted['items']} '
        'rows=${extracted['rows']} error=${extracted['error']}',
      );

      expect(extracted['orders'], _orders.length);
      expect(
        extracted['items'],
        _orders.where((order) => order['item'] != null).length,
      );
      expect(extracted['rows'], _orders.length);
      // `items` is the page's own counter, computed from the fetch payload:
      // assert the rendered item text too, or a render regression passes.
      expect(
        extracted['texts'],
        _orders.map((order) => order['item'] ?? 'no-item').toList(),
      );
      expect(extracted['error'], isNull);
    },
    skip: !supported,
  );
}

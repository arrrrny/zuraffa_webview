import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/webview_event_stream.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';

void main() {
  group('WebViewEventStream (FR-006, FR-008)', () {
    late StreamController<WebViewEvent> source;
    late WebViewEventStream events;

    setUp(() {
      source = StreamController<WebViewEvent>();
      events = WebViewEventStream(source.stream);
    });

    tearDown(() async {
      await events.dispose();
      await source.close();
    });

    test('forwards events in emission order', () async {
      final received = <WebViewEvent>[];
      final subscription = events.stream.listen(received.add);

      source.add(Created.fromTrusted(webViewId: 'w1'));
      source.add(Disposed.fromTrusted(webViewId: 'w1'));
      await Future<void>.delayed(Duration.zero);

      expect(received, [
        Created.fromTrusted(webViewId: 'w1'),
        Disposed.fromTrusted(webViewId: 'w1'),
      ]);
      await subscription.cancel();
    });

    test('drops events emitted after dispose', () async {
      final received = <WebViewEvent>[];
      final subscription = events.stream.listen(received.add);

      source.add(Created.fromTrusted(webViewId: 'w1'));
      await Future<void>.delayed(Duration.zero);
      await events.dispose();
      source.add(Disposed.fromTrusted(webViewId: 'w1'));
      await Future<void>.delayed(Duration.zero);

      expect(received, [Created.fromTrusted(webViewId: 'w1')]);
      await subscription.cancel();
    });

    test('closes the exposed stream on dispose', () async {
      var done = false;
      events.stream.listen((_) {}, onDone: () => done = true);

      expect(source.hasListener, isTrue);
      await events.dispose();
      await Future<void>.delayed(Duration.zero);

      expect(done, isTrue);
      expect(source.hasListener, isFalse);
    });

    test('dispose is idempotent', () async {
      await events.dispose();
      await events.dispose();
    });
  });
}

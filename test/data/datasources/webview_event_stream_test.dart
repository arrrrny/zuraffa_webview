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

  test('reports disposal state and forwards source errors', () async {
    final source = StreamController<WebViewEvent>();
    final stream = WebViewEventStream(source.stream);
    final errors = <Object>[];
    stream.stream.listen((_) {}, onError: errors.add);

    expect(stream.isDisposed, isFalse);
    source.addError(StateError('boom'));
    await Future<void>.delayed(Duration.zero);
    await stream.dispose();
    source.addError(StateError('late'));
    await Future<void>.delayed(Duration.zero);
    await source.close();

    expect(stream.isDisposed, isTrue);
    expect(errors, hasLength(1));
  });

  test('the ordering helper names created first and disposed last', () {
    expect(WebViewEventStream.rankOf(Created.fromTrusted(webViewId: 'w1')), 0);
    expect(
      WebViewEventStream.rankOf(
        ProgressChanged.fromTrusted(webViewId: 'w1', progress: 0.5),
      ),
      1,
    );
    expect(WebViewEventStream.rankOf(Disposed.fromTrusted(webViewId: 'w1')), 2);
  });

  test('nothing is forwarded after the disposed event', () async {
    final source = StreamController<WebViewEvent>();
    final events = WebViewEventStream(source.stream);
    final received = <WebViewEvent>[];
    final subscription = events.stream.listen(received.add);

    source.add(Created.fromTrusted(webViewId: 'w1'));
    source.add(Disposed.fromTrusted(webViewId: 'w1'));
    source.add(ProgressChanged.fromTrusted(webViewId: 'w1', progress: 0.5));
    await Future<void>.delayed(Duration.zero);

    expect(received.map((event) => event.runtimeType), [
      Created,
      Disposed,
    ]);
    await subscription.cancel();
    await events.dispose();
    await source.close();
  });
}

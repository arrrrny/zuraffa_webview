import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/web/dom/dom_view_teardown.dart';

void main() {
  group('DOM view teardown', () {
    test('removes the listener, detaches, then closes the events', () async {
      final calls = <String>[];

      await tearDownDomView(
        removeListener: () => calls.add('listener'),
        detach: () => calls.add('detach'),
        closeEvents: () async => calls.add('close'),
      );

      expect(calls, ['listener', 'detach', 'close']);
    });

    test('closes the events when detachment throws, and rethrows', () async {
      var closed = false;

      await expectLater(
        tearDownDomView(
          removeListener: () {},
          detach: () => throw StateError('detach failed'),
          closeEvents: () async => closed = true,
        ),
        throwsStateError,
      );

      expect(closed, isTrue);
    });

    test('closes the events when listener removal throws', () async {
      var closed = false;

      await expectLater(
        tearDownDomView(
          removeListener: () => throw StateError('listener failed'),
          detach: () {},
          closeEvents: () async => closed = true,
        ),
        throwsStateError,
      );

      expect(closed, isTrue);
    });
  });
}

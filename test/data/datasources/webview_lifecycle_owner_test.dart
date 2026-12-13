import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/datasources/webview_lifecycle_owner.dart';

void main() {
  group('WebViewLifecycleOwner (FR-007, FR-008)', () {
    test(
      'dispose settles a pending operation with a typed disposed failure',
      () async {
        final owner = WebViewLifecycleOwner();
        final gate = Completer<Result<String, AppFailure>>();

        final pending = owner.run(() => gate.future);
        await owner.dispose();
        final result = await pending;

        expect(result.isErr, isTrue);
        expect(result.errorOrNull?.code, 'webview.disposed');
      },
    );

    test(
      'an operation that completed before dispose keeps its result',
      () async {
        final owner = WebViewLifecycleOwner();

        final result = await owner.run(() async => Result.ok('done'));
        await owner.dispose();

        expect(result.valueOrNull, 'done');
      },
    );

    test('a second dispose is a no-op and releases resources once', () async {
      final owner = WebViewLifecycleOwner();
      var releases = 0;
      owner.addResource(() => releases++);

      await owner.dispose();
      await owner.dispose();

      expect(releases, 1);
      expect(owner.isDisposed, isTrue);
    });

    test(
      'run after dispose returns the typed failure without running',
      () async {
        final owner = WebViewLifecycleOwner();
        await owner.dispose();
        var ran = false;

        final result = await owner.run(() async {
          ran = true;
          return Result.ok('never');
        });

        expect(ran, isFalse);
        expect(result.isErr, isTrue);
        expect(result.errorOrNull?.code, 'webview.disposed');
      },
    );

    test(
      'a failing resource release does not prevent the remaining releases',
      () async {
        final owner = WebViewLifecycleOwner();
        final released = <String>[];
        owner.addResource(() {
          released.add('first');
          throw StateError('boom');
        });
        owner.addResource(() => released.add('second'));

        await expectLater(owner.dispose(), completes);
        expect(released, ['first', 'second']);
      },
    );
  });
  test(
    'a resource added after dispose runs immediately and isolates errors',
    () async {
      final owner = WebViewLifecycleOwner();
      await owner.dispose();
      var ran = false;

      owner.addResource(() {
        ran = true;
        throw StateError('ignored');
      });
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(ran, isTrue);
    },
  );
  test('a throwing operation becomes a typed failure', () async {
    final owner = WebViewLifecycleOwner();

    final result = await owner.run<String>(
      () => Future<Result<String, AppFailure>>.error(StateError('boom')),
    );

    expect(result.isErr, isTrue);
  });
}

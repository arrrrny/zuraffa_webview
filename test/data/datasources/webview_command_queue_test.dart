import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/datasources/webview_command_queue.dart';

void main() {
  group('WebViewCommandQueue (FR-044)', () {
    test('commands execute in call order', () async {
      final queue = WebViewCommandQueue();
      final log = <String>[];

      final futures = <Future<Result<int, AppFailure>>>[
        for (final name in <String>['a', 'b', 'c'])
          queue.run(() async {
            log.add(name);
            return Result.ok(1);
          }),
      ];
      await Future.wait(futures);

      expect(log, ['a', 'b', 'c']);
    });

    test('concurrent calls resolve to their own callers', () async {
      final queue = WebViewCommandQueue();

      final first = queue.run(() async => Result.ok(1));
      final second = queue.run(() async => Result.ok(2));

      expect((await first).valueOrNull, 1);
      expect((await second).valueOrNull, 2);
    });

    test('a newer navigation supersedes an in-flight load', () async {
      final queue = WebViewCommandQueue();
      final gate = Completer<void>();

      final load = queue.run(() async {
        await gate.future;
        return Result.ok('loaded');
      }, supersedable: true);
      await Future<void>.delayed(Duration.zero);
      final next = queue.run(() async => Result.ok('next'), supersedable: true);

      final superseded = await load;
      expect(superseded.errorOrNull?.code, 'webview.cancelled');
      gate.complete();
      expect((await next).valueOrNull, 'next');
    });

    test('one failed command does not poison later commands', () async {
      final queue = WebViewCommandQueue();

      final failed = queue.run(
        () async => Result.err(
          AppFailure.network(message: 'offline', code: 'webview.network'),
        ),
      );
      final after = queue.run(() async => Result.ok(2));

      expect((await failed).errorOrNull?.code, 'webview.network');
      expect((await after).valueOrNull, 2);
    });

    test('after close later commands fail typed', () async {
      final queue = WebViewCommandQueue()..close();

      final result = await queue.run(() async => Result.ok(1));

      expect(result.errorOrNull?.code, 'webview.disposed');
      expect(queue.isClosed, isTrue);
    });

    test(
      'a throwing command resolves typed without poisoning the queue',
      () async {
        final queue = WebViewCommandQueue();

        final failed = queue.run<int>(() async => throw StateError('boom'));
        final after = queue.run(() async => Result.ok(2));

        expect((await failed).isErr, isTrue);
        expect((await after).valueOrNull, 2);
      },
    );

    test('close settles an in-flight navigation as disposed', () async {
      final queue = WebViewCommandQueue();
      final gate = Completer<void>();
      final inFlight = queue.run(() async {
        await gate.future;
        return Result.ok(1);
      }, supersedable: true);
      await Future<void>.delayed(Duration.zero);

      queue.close();

      expect((await inFlight).errorOrNull?.code, 'webview.disposed');
      gate.complete();
    });
  });
}

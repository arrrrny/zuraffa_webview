import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/datasources/webview_command_queue.dart';

/// Every test is bounded: a mutant that drops a completion leaves the
/// awaiting test pending forever, and a pending test hangs the runner instead
/// of failing it. A bounded body turns that into a plain test failure.
void boundedTest(String name, Future<void> Function() body) {
  test(name, () => body().timeout(const Duration(seconds: 10)));
}

void main() {
  group('WebViewCommandQueue (FR-044)', () {
    boundedTest('commands execute in call order', () async {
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

    boundedTest('concurrent calls resolve to their own callers', () async {
      final queue = WebViewCommandQueue();

      final first = queue.run(() async => Result.ok(1));
      final second = queue.run(() async => Result.ok(2));

      expect((await first).valueOrNull, 1);
      expect((await second).valueOrNull, 2);
    });

    boundedTest('a newer navigation supersedes an in-flight load', () async {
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

    boundedTest('one failed command does not poison later commands', () async {
      final queue = WebViewCommandQueue();

      final failed = queue.run(
        () async => Result<void, AppFailure>.err(
          AppFailure.network(message: 'offline', code: 'webview.network'),
        ),
      );
      final after = queue.run(() async => Result.ok(2));

      expect((await failed).errorOrNull?.code, 'webview.network');
      expect((await after).valueOrNull, 2);
    });

    boundedTest('after close later commands fail typed', () async {
      final queue = WebViewCommandQueue()..close();

      final result = await queue.run(() async => Result.ok(1));

      expect(result.errorOrNull?.code, 'webview.disposed');
      expect(queue.isClosed, isTrue);
    });

    boundedTest(
      'a throwing command resolves typed without poisoning the queue',
      () async {
        final queue = WebViewCommandQueue();

        final failed = queue.run<int>(() async => throw StateError('boom'));
        final after = queue.run(() async => Result.ok(2));

        expect((await failed).isErr, isTrue);
        expect((await after).valueOrNull, 2);
      },
    );

    boundedTest('close rejects commands that are still queued', () async {
      final queue = WebViewCommandQueue();
      final gate = Completer<void>();
      final running = queue.run(() async {
        await gate.future;
        return Result.ok('running');
      });
      var ranQueued = false;
      final queued = queue.run(() async {
        ranQueued = true;
        return Result.ok('queued');
      });
      await Future<void>.delayed(Duration.zero);

      queue.close();
      gate.complete();

      expect((await running).valueOrNull, 'running');
      expect(ranQueued, isFalse);
      expect((await queued).errorOrNull?.code, 'webview.disposed');
    });

    boundedTest('close settles an in-flight navigation as disposed', () async {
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

    boundedTest('an already-done context never runs its command', () async {
      final queue = WebViewCommandQueue();
      var ran = false;
      final token = CancellationToken()..cancel('operator stopped');

      final result = await queue.run(() async {
        ran = true;
        return Result.ok(1);
      }, context: ZfaContext.root(cancellation: token));

      expect(ran, isFalse);
      expect(result.errorOrNull?.code, isNull);
      expect(result.errorOrNull, isA<CancelledFailure>());
      expect(result.errorOrNull!.message, contains('operator stopped'));
    });

    boundedTest('an expired context is refused as a timeout', () async {
      final queue = WebViewCommandQueue();
      var ran = false;

      final result = await queue.run(
        () async {
          ran = true;
          return Result.ok(1);
        },
        context: ZfaContext.root(
          deadline: DateTime.now().subtract(const Duration(seconds: 1)),
        ),
      );

      expect(ran, isFalse);
      expect(result.errorOrNull, isA<TimeoutFailure>());
    });

    boundedTest(
      'a context cancelled while queued never runs the command',
      () async {
        final queue = WebViewCommandQueue();
        final gate = Completer<void>();
        final token = CancellationToken();
        final first = queue.run(() async {
          await gate.future;
          return Result.ok('first');
        });
        var ranSecond = false;
        final second = queue.run(() async {
          ranSecond = true;
          return Result.ok('second');
        }, context: ZfaContext.root(cancellation: token));

        token.cancel('no longer needed');
        gate.complete();

        expect((await first).valueOrNull, 'first');
        expect((await second).errorOrNull, isA<CancelledFailure>());
        expect(ranSecond, isFalse);
      },
    );

    boundedTest(
      'a context that ends during the command rejects its success',
      () async {
        final queue = WebViewCommandQueue();
        final token = CancellationToken();

        final result = await queue.run(() async {
          token.cancel('finished meanwhile');
          return Result.ok(1);
        }, context: ZfaContext.root(cancellation: token));

        expect(result.isErr, isTrue);
        expect(result.errorOrNull, isA<CancelledFailure>());
      },
    );

    boundedTest('a live context leaves the command result untouched', () async {
      final queue = WebViewCommandQueue();

      final result = await queue.run(
        () async => Result.ok(7),
        context: ZfaContext.root(),
      );

      expect(result.valueOrNull, 7);
      expect(
        (await queue.run(
          () async => Result<void, AppFailure>.err(
            AppFailure.network(message: 'offline'),
          ),
          context: ZfaContext.root(),
        )).errorOrNull?.message,
        'offline',
      );
    });
  });
}

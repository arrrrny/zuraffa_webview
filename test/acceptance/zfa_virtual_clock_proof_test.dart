import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa/zuraffa.dart';
import 'package:zuraffa_core/testing.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/di/webview_module.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_intent.dart';

import '../helpers/recording_webview_port.dart';

/// A use case whose first [failures] calls throw [failure] and then succeed.
///
/// It scripts the retry path the [WebViewModule] onion wraps without touching a
/// platform: the module's own `compose` decides the attempt budget and the
/// backoff schedule under proof.
final class _ScriptedReload extends ZfaUseCase<ReloadIntent, String> {
  _ScriptedReload({required this.failures, required this.failure});

  final int failures;
  final AppFailure failure;
  int calls = 0;

  @override
  Future<String> execute(ReloadIntent intent, ZfaContext ctx) async {
    calls++;
    if (calls <= failures) throw failure;
    return 'reloaded:${intent.webViewId}';
  }
}

WebViewModule _module() => WebViewModule(
  port: RecordingWebViewPort(),
  retryPolicy: ZfaTaskRetryPolicy.linear(
    maxAttempts: 3,
    retryBackoff: const Duration(seconds: 5),
  ),
);

void main() {
  group('ZfaVirtualClock (ZFC-016) over the module retry schedule', () {
    test('backoff advances virtual time with zero real waits', () async {
      final scripted = _ScriptedReload(
        failures: 2,
        failure: AppFailure.timeout(message: 'the host did not answer'),
      );
      final composed = _module().compose(scripted);
      final clock = ZfaVirtualClock(11);
      final context = ZfaContext.root(
        clock: clock,
        traceId: 'zfa-virtual-clock-proof',
      );

      final real = Stopwatch()..start();
      final result = await composed.call(
        ReloadIntent(webViewId: 'webview-1'),
        context,
      );
      real.stop();

      expect(result.isOk, isTrue, reason: '$result');
      expect(scripted.calls, 3);
      // linear over attempts 1 and 2: 5s + 10s, all simulated.
      expect(clock.elapsed, const Duration(seconds: 15));
      // A generous bound: it still proves the 15s of backoff never really
      // slept, without flaking when a shared host stalls the scheduler.
      expect(real.elapsed, lessThan(const Duration(seconds: 10)));
    });

    test('an exhausted retry budget settles the last failure', () async {
      final scripted = _ScriptedReload(
        failures: 99,
        failure: AppFailure.timeout(message: 'still no answer'),
      );
      final composed = _module().compose(scripted);
      final clock = ZfaVirtualClock(3);
      final context = ZfaContext.root(clock: clock);

      final real = Stopwatch()..start();
      final result = await composed.call(
        ReloadIntent(webViewId: 'webview-2'),
        context,
      );
      real.stop();

      expect(result.isErr, isTrue);
      expect(scripted.calls, 3);
      expect(clock.elapsed, const Duration(seconds: 15));
      expect(real.elapsed, lessThan(const Duration(seconds: 10)));
    });

    test('a terminal failure is not retried and waits nothing', () async {
      final scripted = _ScriptedReload(
        failures: 99,
        failure: AppFailure.unexpected(message: 'not retryable'),
      );
      final composed = _module().compose(scripted);
      final clock = ZfaVirtualClock(5);
      final context = ZfaContext.root(clock: clock);

      final result = await composed.call(
        ReloadIntent(webViewId: 'webview-3'),
        context,
      );

      expect(result.isErr, isTrue);
      expect(scripted.calls, 1);
      expect(clock.elapsed, Duration.zero);
    });

    test('a virtual deadline aborts the retry loop mid-schedule', () async {
      final scripted = _ScriptedReload(
        failures: 99,
        failure: AppFailure.timeout(message: 'no answer before the deadline'),
      );
      final composed = _module().compose(scripted);
      final clock = ZfaVirtualClock(7);
      final context = ZfaContext.root(
        clock: clock,
        deadline: clock.now.add(const Duration(seconds: 7)),
      );

      final result = await composed.call(
        ReloadIntent(webViewId: 'webview-4'),
        context,
      );

      expect(result.isErr, isTrue);
      // Attempt 1 waits 5s, attempt 2 waits the remaining 2s of the deadline,
      // then the third checkpoint aborts before another call.
      expect(scripted.calls, 2);
      expect(clock.elapsed, const Duration(seconds: 7));
    });
  });
}

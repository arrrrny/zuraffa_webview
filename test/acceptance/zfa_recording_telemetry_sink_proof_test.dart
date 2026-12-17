import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa/zuraffa.dart';
import 'package:zuraffa_core/testing.dart';
import 'package:zuraffa_webview/src/di/webview_module.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_intent.dart';

import '../helpers/recording_webview_port.dart';

/// A use case that spends [cost] of simulated time and then answers.
///
/// The telemetry span measures its pass on [ZfaContext.clock], so a
/// [ZfaVirtualClock] makes the recorded duration an exact number instead of a
/// wall-time guess.
final class _TimedReload extends ZfaUseCase<ReloadIntent, String> {
  _TimedReload({this.cost = Duration.zero, this.failure});

  final Duration cost;
  final AppFailure? failure;

  @override
  Future<String> execute(ReloadIntent intent, ZfaContext ctx) async {
    await ctx.clock.sleep(cost);
    final failure = this.failure;
    if (failure != null) throw failure;
    return 'reloaded:${intent.webViewId}';
  }
}

WebViewModule _module(
  RecordingTelemetrySink sink, {
  int maxAttempts = 2,
  Duration retryBackoff = Duration.zero,
}) => WebViewModule(
  port: RecordingWebViewPort(),
  telemetrySink: sink,
  retryPolicy: ZfaTaskRetryPolicy.linear(
    maxAttempts: maxAttempts,
    retryBackoff: retryBackoff,
  ),
);

void main() {
  group('RecordingTelemetrySink (ZFC-020) over the module pipeline', () {
    test('an ok pass records one span with the measured duration', () async {
      final sink = RecordingTelemetrySink();
      final clock = ZfaVirtualClock(13);
      final context = ZfaContext.root(clock: clock, traceId: 'telemetry-proof');

      final result = await _module(sink)
          .compose(_TimedReload(cost: const Duration(milliseconds: 250)))
          .call(ReloadIntent(webViewId: 'w1'), context);

      expect(result.isOk, isTrue, reason: '$result');
      final record = sink.records.single;
      expect(record.name, 'zfa.pipeline');
      expect(record.kind, TelemetrySignalKind.span);
      expect(record.status, TelemetryStatus.ok);
      expect(record.severity, TelemetrySeverity.info);
      expect(record.traceId, 'telemetry-proof');
      expect(record.spanId, context.spanId);
      expect(record.parentSpanId, isNull);
      expect(record.durationMicros, 250000);
      expect(record.timestamp, clock.now);
      expect(record.attributes, <String, Object?>{
        'middleware': 'pipeline',
        'outcome': 'ok',
      });
      expect(record.metrics, isEmpty);
    });

    test('an error pass records the span with error status', () async {
      final sink = RecordingTelemetrySink();
      final clock = ZfaVirtualClock(17);
      final context = ZfaContext.root(clock: clock);

      final result = await _module(sink)
          .compose(
            _TimedReload(
              cost: const Duration(milliseconds: 125),
              failure: AppFailure.notFound(message: 'the view is gone'),
            ),
          )
          .call(ReloadIntent(webViewId: 'w2'), context);

      expect(result.isErr, isTrue);
      final record = sink.records.single;
      expect(record.status, TelemetryStatus.error);
      expect(record.severity, TelemetrySeverity.error);
      expect(record.durationMicros, 125000);
      expect(record.attributes['outcome'], 'error');
      expect(record.traceId, context.traceId);
    });

    test('a retried pass records one span for the whole onion', () async {
      final sink = RecordingTelemetrySink();
      final clock = ZfaVirtualClock(19);
      final context = ZfaContext.root(clock: clock);

      final result =
          await _module(
                sink,
                maxAttempts: 3,
                retryBackoff: const Duration(seconds: 5),
              )
              .compose(
                _TimedReload(
                  failure: AppFailure.timeout(
                    message: 'the host did not answer',
                  ),
                ),
              )
              .call(ReloadIntent(webViewId: 'w3'), context);

      expect(result.isErr, isTrue);
      // One span for the call, not one per attempt: the sink sits outermost,
      // so the measured duration is the retry schedule itself (5s + 10s).
      final record = sink.records.single;
      expect(record.status, TelemetryStatus.error);
      expect(record.durationMicros, const Duration(seconds: 15).inMicroseconds);
    });

    test(
      'flush answers the context typed failure instead of throwing',
      () async {
        final sink = RecordingTelemetrySink();
        final live = ZfaContext.root();

        final flushed = await sink.flush(context: live);

        expect(flushed.isOk, isTrue);
        final cancelled = ZfaContext.root(
          cancellation: CancellationToken()..cancel(),
        );
        final aborted = await sink.flush(context: cancelled);

        expect(aborted.isErr, isTrue);
        expect(aborted.errorOrNull, isA<CancelledFailure>());
        expect(aborted.errorOrNull?.message, cancelled.abortFailure?.message);
      },
    );
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_core/testing.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';

void main() {
  group('RecordingTelemetrySink over WebViewHandle persistence (ZFC-020)', () {
    late ZfaVirtualClock clock;
    late RecordingTelemetrySink sink;
    late ZfaStore store;
    late InMemoryZfaStore<WebViewHandle> adapter;

    setUp(() {
      clock = ZfaVirtualClock(11);
      sink = RecordingTelemetrySink();
      store = ZfaStore(
        registry: ZfaTypeRegistry(<ZorphyEntityDescriptor>[
          WebViewHandle.descriptor,
        ]),
        clock: clock,
        telemetry: sink,
      );
      adapter = InMemoryZfaStore<WebViewHandle>(
        store: store,
        descriptor: WebViewHandle.descriptor,
      );
    });

    test('every mutation records one deterministic store metric', () async {
      final handle = WebViewHandle.fromTrusted(id: 'w1');

      final upsert = await adapter.upsert(handle);
      clock.advance(const Duration(seconds: 5));
      final delete = await adapter.delete('w1');

      expect(upsert.isOk, isTrue);
      expect(delete.isOk, isTrue);
      expect(delete.valueOrNull, isTrue);

      final records = sink.records;

      expect(records, hasLength(2));
      for (final record in records) {
        expect(record.name, 'zfa.store.mutation');
        expect(record.kind, TelemetrySignalKind.metric);
        expect(record.traceId, 'zfa.store');
        expect(record.severity, TelemetrySeverity.info);
        expect(record.attributes, <String, Object?>{
          'type': 'WebViewHandle',
          'keyField': 'id',
        });
        expect(record.metrics, <String, double>{'zfa.store.mutation': 1.0});
      }
      expect(records.first.timestamp, clock.epoch);
      expect(
        records.last.timestamp,
        clock.epoch.add(const Duration(seconds: 5)),
      );
    });

    test('records is an unmodifiable view', () async {
      await adapter.upsert(WebViewHandle.fromTrusted(id: 'w1'));

      expect(sink.records, hasLength(1));
      expect(sink.records.clear, throwsUnsupportedError);
      expect(sink.records, hasLength(1));
    });

    test('flush answers the context outcome and keeps the evidence', () async {
      await adapter.upsert(WebViewHandle.fromTrusted(id: 'w1'));

      final ok = await sink.flush(context: ZfaContext.root());

      expect(ok.isOk, isTrue);
      expect(sink.records, hasLength(1));

      final token = CancellationToken();
      final cancelledContext = ZfaContext.root(cancellation: token);
      token.cancel();

      final cancelled = await sink.flush(context: cancelledContext);

      expect(cancelled.isErr, isTrue);
      expect(cancelled.errorOrNull, isA<CancelledFailure>());
      expect(
        sink.records,
        hasLength(1),
        reason: 'flush hands off, it never drops the recorded evidence',
      );
    });
  });
}

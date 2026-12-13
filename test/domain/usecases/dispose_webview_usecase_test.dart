import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/dispose_web_view.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('DisposeWebViewUseCase (FR-007)', () {
    test('forwards exactly one dispose and returns the handle', () async {
      final handle = WebViewHandle.fromTrusted(id: 'w1');
      final port = RecordingWebViewPort(disposeResult: Result.ok(handle));
      final useCase = DisposeWebViewUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        DisposeWebViewIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 'd1'),
      );

      expect(result.isOk, isTrue);
      expect(result.valueOrNull, equals(handle));
      expect(port.disposeCalls, 1);
      expect(port.disposeIntent?.webViewId, 'w1');
      expect(port.requestIds.single, isNotEmpty);
    });

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.conflict(message: 'already gone');
      final port = RecordingWebViewPort(disposeResult: Result.err(failure));
      final useCase = DisposeWebViewUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        DisposeWebViewIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 'd2'),
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = DisposeWebViewUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        DisposeWebViewIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 'd3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.disposeCalls, 0);
    });
  });
}

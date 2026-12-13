import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/java_script_result/java_script_result.dart';
import 'package:zuraffa_webview/src/domain/intents/evaluate_javascript_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/evaluate_java_script.dart';

import '../../helpers/recording_webview_port.dart';

EvaluateJavaScriptIntent intent() =>
    EvaluateJavaScriptIntent(webViewId: 'w1', script: 'document.title');

void main() {
  group('EvaluateJavaScriptUseCase (FR-013)', () {
    test('forwards the script and returns the typed result', () async {
      final port = RecordingWebViewPort();
      port.evaluateResult = Result.ok(
        JavaScriptBoolean.fromTrusted(value: true),
      );
      final useCase = EvaluateJavaScriptUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 'j1'),
      );

      expect(result.valueOrNull, isA<JavaScriptBoolean>());
      expect(port.evaluateCalls, 1);
      expect(port.evaluateIntent?.script, 'document.title');
      expect(port.requestIds.single, isNotEmpty);
    });

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.timeout(message: 'slow');
      final port = RecordingWebViewPort();
      port.evaluateResult = Result.err(failure);
      final useCase = EvaluateJavaScriptUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 'j2'),
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = EvaluateJavaScriptUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 'j3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.evaluateCalls, 0);
    });
  });
}

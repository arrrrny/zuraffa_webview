import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/start_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/start_capture.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  test('forwards the capture request', () async {
    final port = RecordingWebViewPort();
    final result = await StartCaptureUseCase(testTaskRunner(), port).call(
      StartCaptureIntent(webViewId: 'w1', capacity: null, bodyByteLimit: null),
      ZfaContext.root(traceId: 'c1'),
    );

    expect(result.isOk, isTrue);
    expect(port.startCaptureCalls, 1);
    expect(port.startCaptureIntent?.webViewId, 'w1');
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/stop_capture.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  test('forwards the stop request', () async {
    final port = RecordingWebViewPort();

    final result = await StopCaptureUseCase(
      testTaskRunner(),
      port,
    ).call(StopCaptureIntent(webViewId: 'w1'), ZfaContext.root(traceId: 's1'));

    expect(result.isOk, isTrue);
    expect(port.stopCaptureCalls, 1);
    expect(port.stopCaptureIntent?.webViewId, 'w1');
  });
}

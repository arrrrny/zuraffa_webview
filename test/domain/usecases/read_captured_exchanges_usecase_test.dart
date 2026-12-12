import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/read_captured_exchanges_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/read_captured_exchanges.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  test('forwards the capture read', () async {
    final port = RecordingWebViewPort();
    final result = await ReadCapturedExchangesUseCase(testTaskRunner(), port)
        .call(
          ReadCapturedExchangesIntent(webViewId: 'w1', limit: 5),
          ZfaContext.root(traceId: 'r1'),
        );
    expect(result.isOk, isTrue);
    expect(port.readCapturedExchangesCalls, 1);
    expect(port.readCapturedExchangesIntent?.limit, 5);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/close_browser_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/open_browser_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/close_browser.dart';
import 'package:zuraffa_webview/src/domain/usecases/open_browser.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  test('browser use cases forward once each', () async {
    final port = RecordingWebViewPort();

    await OpenBrowserUseCase(testTaskRunner(), port).call(
      OpenBrowserIntent(url: 'https://a.test/', chromeJson: null),
      ZfaContext.root(traceId: 'o1'),
    );
    await CloseBrowserUseCase(
      testTaskRunner(),
      port,
    ).call(CloseBrowserIntent(webViewId: 'w1'), ZfaContext.root(traceId: 'o2'));

    expect(port.openBrowserCalls, 1);
    expect(port.openBrowserIntent?.url, 'https://a.test/');
    expect(port.closeBrowserCalls, 1);
    expect(port.closeBrowserIntent?.webViewId, 'w1');
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/windows/windows_webview_adapter.dart';

void main() {
  test('the descriptor declares what the WebView2 host serves', () {
    final capabilities = createWindowsWebViewAdapter().capabilities;

    expect(capabilities.platform, 'windows');
    expect(capabilities.supportedOperations, contains('createView'));
    expect(capabilities.supportedOperations, contains('evaluateJavaScript'));
    expect(capabilities.supportsEmbedded, isTrue);
    expect(capabilities.supportsCapture, isFalse);
  });
}

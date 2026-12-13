import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/linux/linux_webview_adapter.dart';

void main() {
  test('the descriptor declares what the CEF host serves', () {
    final capabilities = createLinuxWebViewAdapter().capabilities;

    expect(capabilities.platform, 'linux');
    expect(capabilities.supportedOperations, contains('createView'));
    expect(capabilities.supportedOperations, contains('evaluateJavaScript'));
    expect(capabilities.supportsEmbedded, isTrue);
    expect(capabilities.supportsCapture, isFalse);
  });
}

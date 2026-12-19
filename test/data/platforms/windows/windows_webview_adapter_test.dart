import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/windows/webview_windows_content_host.dart';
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

  test(
    'navigate answers a disposed view before a request it cannot honor',
    () async {
      final host = WebviewWindowsContentHost();
      final uri = Uri.parse('https://a.test/');

      final post = await host.navigate('w1', uri, method: 'POST', body: 'a=1');
      final headers = await host.navigate('w1', uri, headers: {'x': 'y'});

      expect(post.errorOrNull?.code, 'webview.disposed');
      expect(headers.errorOrNull?.code, 'webview.disposed');
    },
  );
}

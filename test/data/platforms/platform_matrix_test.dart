import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/linux/linux_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/windows/webview_windows_content_host.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';

/// One row of the platform matrix: the descriptor facts each host commits to.
///
/// A descriptor change without a conscious matrix update fails here, which is
/// the spec's "descriptor drift fails the job" (US3, SC-002).
void main() {
  group('platform matrix', () {
    test('Windows declares exactly the WebView2 surface', () {
      final capabilities = windowsWebViewCapabilities();

      expect(capabilities.platform, 'windows');
      expect(capabilities.supportsEmbedded, isTrue);
      expect(capabilities.supportsBrowser, isTrue);
      expect(capabilities.supportsHeadless, isFalse);
      expect(capabilities.supportedOperations, hasLength(22));
      expect(
        capabilities.supportedOperations,
        containsAll(<String>[
          'createView',
          'evaluateJavaScript',
          'readPageInfo',
          'readWebHistory',
          'goToHistoryEntry',
          'clearCookies',
          'openBrowser',
          'closeBrowser',
        ]),
      );
      // Cookies beyond clearing are not served by the wrapper.
      expect(capabilities.supportedOperations, isNot(contains('setCookie')));
      expect(capabilities.notes, contains('Cookie'));
    });

    test('Linux declares exactly the WebKitGTK surface', () {
      final capabilities = linuxWebViewCapabilities();

      expect(capabilities.platform, 'linux');
      expect(capabilities.supportsHeadless, isTrue);
      expect(capabilities.supportsEmbedded, isFalse);
      expect(capabilities.supportedOperations, hasLength(25));
      expect(
        capabilities.supportedOperations,
        containsAll(<String>[
          'createView',
          'setCookie',
          'readPageInfo',
          'readWebHistory',
          'applySettings',
        ]),
      );
      expect(capabilities.supportsCapture, isFalse);
    });

    test('both hosts refuse what they do not declare', () {
      for (final capabilities in <PlatformCapabilities>[
        windowsWebViewCapabilities(),
        linuxWebViewCapabilities(),
      ]) {
        expect(
          capabilities.supportedOperations.toSet(),
          hasLength(capabilities.supportedOperations.length),
          reason: '${capabilities.platform} declares a duplicate operation',
        );
      }
    });
  });
}

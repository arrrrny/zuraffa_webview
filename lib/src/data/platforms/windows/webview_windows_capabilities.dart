part of 'webview_windows_content_host.dart';

/// What the WebView2 host serves.
///
/// Every declared operation is implemented by the host; an operation the
/// wrapper cannot serve is absent and the adapter answers
/// `webview.unsupported`.
PlatformCapabilities windowsWebViewCapabilities() =>
    PlatformCapabilities.fromTrusted(
      platform: 'windows',
      supportedOperations: const [
        'createView',
        'disposeView',
        'readNavigationState',
        'loadRequest',
        'reload',
        'stopLoading',
        'goBack',
        'goForward',
        'evaluateJavaScript',
        'writeStorage',
        'readStorage',
        'clearStorage',
        'clearCookies',
        'openBrowser',
        'closeBrowser',
        'applySettings',
        'addUserScript',
        'removeUserScript',
        'sendBridgeMessage',
        'goToHistoryEntry',
        'readWebHistory',
        'readPageInfo',
      ],
      supportsEmbedded: true,
      supportsHeadless: false,
      supportsBrowser: true,
      supportsBridge: false,
      supportsCapture: false,
      supportsInterception: false,
      supportsFileAccess: false,
      notes:
          'Cookie reads and writes are not exposed by the webview_windows '
          '0.4.0 wrapper (it exposes no CookieManager/'
          'CoreWebView2Controller cookie surface); only clearing is, and '
          'cookie read/write/delete are not declared (current wrapper '
          'limitation). Headless creation and bridge/capture are likewise '
          'not exposed by the wrapper and are not declared. History is '
          'recorded from the navigation stream, so repeated URLs resolve to '
          'the nearest entry. Page progress is derived (1 loaded, 0 loading). '
          'Storage is served through script evaluation. These are formally '
          'scoped as the exact OS/wrapper limitation documented here so this '
          'file is authoritative; they would become planned parity only if a '
          'wrapper version exposes the WebView2 APIs.',
    );

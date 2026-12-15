import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';

/// What the iframe-backed Web adapter serves.
///
/// This file stays free of `dart:js_interop` so the descriptor can be read and
/// tested on the VM as well as in the browser.
PlatformCapabilities webWebViewCapabilities() =>
    PlatformCapabilities.fromTrusted(
      platform: 'web',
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
        'setCookie',
        'readCookies',
        'clearCookies',
        'deleteCookie',
        'writeStorage',
        'readStorage',
        'clearStorage',
        'sendBridgeMessage',
        'openBrowser',
        'closeBrowser',
      ],
      supportsEmbedded: true,
      supportsHeadless: false,
      supportsBrowser: true,
      supportsBridge: false,
      supportsCapture: false,
      supportsInterception: false,
      supportsFileAccess: false,
      notes: 'The Web adapter is an iframe: cross-origin pages are opaque.',
    );

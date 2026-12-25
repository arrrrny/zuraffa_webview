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
      notes:
          'The Web adapter is an iframe: cross-origin pages are opaque under '
          'the browser Same-Origin Policy, so cross-origin operations are '
          'PERMANENTLY unservable and are not declared (they answer '
          'webview.unsupported): settings/scripts/interception, headless '
          'creation, capture/bridge, history, proxy, credentials, localhost '
          'server, service workers, tracing, web-auth, printing, injection, '
          'storage enumeration, web messages, pull-to-refresh, dropped files, '
          'context menu, view size, text insertion, every '
          'respond/permission/window/navigation/file-chooser/download/'
          'context-menu delegate, content blockers, notifications, '
          'printing/PDF/screenshot/archives, find, media capture and '
          'effective-settings reads in the cross-origin case. Same-origin '
          'in-page operations the DOM can perform remain declared. Planned '
          'parity: none scheduled for cross-origin iframe operations — '
          'permanent browser limitations, not planned work.',
    );

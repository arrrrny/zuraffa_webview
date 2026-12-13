/// The public error codes a WebView operation can answer with.
///
/// A code is stable API: callers may branch on it, so it is never reused for a
/// different failure. `test/architecture/error_codes_test.dart` fails when a
/// literal `webview.*` code in `lib/` is missing from [all], or when a port
/// operation has no documentation.
abstract final class WebViewErrorCodes {
  /// A navigation was refused by an interception rule.
  static const String blocked = 'webview.blocked';

  /// The page bridge is disabled, so a bridge call cannot be served.
  static const String bridgeDisabled = 'webview.bridgeDisabled';

  /// A bridge handler with that name is already registered.
  static const String bridgeHandlerExists = 'webview.bridgeHandlerExists';

  /// The bridge handler is gone, so its request cannot be answered.
  static const String bridgeHandlerGone = 'webview.bridgeHandlerGone';

  /// The calling page's origin is not on the bridge allowlist.
  static const String bridgeOriginDenied = 'webview.bridgeOriginDenied';

  /// The operation was cancelled (its context was cancelled or superseded).
  static const String cancelled = 'webview.cancelled';

  /// The headless instance cap is reached and nothing can be released.
  static const String capacityExceeded = 'webview.capacityExceeded';

  /// No captured exchange has that id.
  static const String captureEntryNotFound = 'webview.captureEntryNotFound';

  /// The requested change conflicts with the current state.
  static const String conflict = 'webview.conflict';

  /// The page is cross-origin, so the browser refuses access.
  static const String crossOrigin = 'webview.crossOrigin';

  /// The view was disposed; no operation may run on it.
  static const String disposed = 'webview.disposed';

  /// The request is malformed or violates an invariant.
  static const String invalidRequest = 'webview.invalidRequest';

  /// The page script threw.
  static const String javascriptException = 'webview.javascriptException';

  /// A page load failed.
  static const String loadFailed = 'webview.loadFailed';

  /// A storage operation named a different origin than the page's.
  static const String originMismatch = 'webview.originMismatch';

  /// A script result exceeded the configured ceiling.
  static const String resultTooLarge = 'webview.resultTooLarge';

  /// A URL scheme is not navigable inside a WebView.
  static const String schemeDenied = 'webview.schemeDenied';

  /// The platform's storage area is unavailable.
  static const String storageUnavailable = 'webview.storageUnavailable';

  /// The native host did not answer in time.
  static const String timeout = 'webview.timeout';

  /// The platform reported a failure with no known classification.
  static const String unknown = 'webview.unknown';

  /// The platform does not support the operation.
  static const String unsupported = 'webview.unsupported';

  /// The platform's web content process terminated mid-operation.
  static const String webContentProcessTerminated =
      'webview.webContentProcessTerminated';

  /// Every catalogued code.
  static const Set<String> all = <String>{
    blocked,
    bridgeDisabled,
    bridgeHandlerExists,
    bridgeHandlerGone,
    bridgeOriginDenied,
    cancelled,
    capacityExceeded,
    captureEntryNotFound,
    conflict,
    crossOrigin,
    disposed,
    invalidRequest,
    javascriptException,
    loadFailed,
    originMismatch,
    resultTooLarge,
    schemeDenied,
    storageUnavailable,
    timeout,
    unknown,
    unsupported,
    webContentProcessTerminated,
  };
}

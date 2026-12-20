/// The public error codes a WebView operation can answer with.
///
/// A code is stable API: callers may branch on it, so it is never reused for a
/// different failure. `test/architecture/error_codes_test.dart` fails when a
/// literal `webview.*` code in `lib/` is missing from [all], or when a port
/// operation has no documentation.
abstract final class WebViewErrorCodes {
  /// The arguments passed to a script exceeded the configured ceiling.
  static const String argumentsTooLarge = 'webview.argumentsTooLarge';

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

  /// The message channel is closed, so nothing is delivered.
  static const String channelClosed = 'webview.channelClosed';

  /// The asset named by an injection does not exist or cannot be read.
  static const String injectionAssetMissing = 'webview.injectionAssetMissing';

  /// Fetching the URL of an injection failed.
  static const String injectionFetchFailed = 'webview.injectionFetchFailed';

  /// No URL fetcher is configured on this host.
  static const String injectionFetchUnavailable =
      'webview.injectionFetchUnavailable';

  /// The fetched or injected content could not be decoded.
  static const String injectionParseFailed = 'webview.injectionParseFailed';

  /// Fetching the URL of an injection timed out.
  static const String injectionTimeout = 'webview.injectionTimeout';

  /// One injection exceeded the documented size ceiling.
  static const String injectionTooLarge = 'webview.injectionTooLarge';

  /// The named resource does not exist.
  static const String notFound = 'webview.notFound';

  /// Notification permission was not granted, so nothing was displayed.
  static const String notificationDenied = 'webview.notificationDenied';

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

  /// The platform host's reply could not be read as the expected shape.
  static const String platformFailure = 'webview.platformFailure';

  /// A PDF export failed in the platform host.
  static const String pdfExportFailed = 'webview.pdfExportFailed';

  /// The headless view is queued until a live slot frees.
  static const String queued = 'webview.queued';

  /// A script result exceeded the configured ceiling.
  static const String resultTooLarge = 'webview.resultTooLarge';

  /// A URL scheme is not navigable inside a WebView.
  static const String schemeDenied = 'webview.schemeDenied';

  /// The platform's storage area is unavailable.
  static const String storageUnavailable = 'webview.storageUnavailable';

  /// The challenge was superseded, never delivered, or already answered.
  static const String staleChallenge = 'webview.staleChallenge';

  /// The native host did not answer in time.
  static const String timeout = 'webview.timeout';

  /// The platform reported a failure with no known classification.
  static const String unknown = 'webview.unknown';

  /// The platform does not support the operation.
  static const String unsupported = 'webview.unsupported';

  /// A dropped file's type is not accepted.
  static const String unsupportedFileType = 'webview.unsupportedFileType';

  /// Every catalogued code.
  static const Set<String> all = <String>{
    argumentsTooLarge,
    blocked,
    bridgeDisabled,
    bridgeHandlerExists,
    bridgeHandlerGone,
    bridgeOriginDenied,
    cancelled,
    capacityExceeded,
    captureEntryNotFound,
    channelClosed,
    conflict,
    crossOrigin,
    disposed,
    injectionAssetMissing,
    injectionFetchFailed,
    injectionFetchUnavailable,
    injectionParseFailed,
    injectionTimeout,
    injectionTooLarge,
    invalidRequest,
    javascriptException,
    loadFailed,
    notFound,
    notificationDenied,
    originMismatch,
    platformFailure,
    pdfExportFailed,
    queued,
    resultTooLarge,
    schemeDenied,
    staleChallenge,
    storageUnavailable,
    timeout,
    unknown,
    unsupported,
    unsupportedFileType,
  };
}

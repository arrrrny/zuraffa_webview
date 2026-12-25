part of '../webview_platform_port.dart';

/// Platform services: settings, proxy, credentials, localhost server, service workers, tracing, web auth, print jobs, PDF/screenshot/archive outputs, find and orphaned-store sweep.
abstract interface class _ServicesPort {
  /// Applies a settings change to [ApplySettingsIntent.webViewId].
  ///
  /// Only the fields that changed are sent to the host (FR-012).
  Future<Result<WebViewHandle, AppFailure>> applySettings(
    ApplySettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads one atomic page snapshot of [ReadPageInfoIntent.webViewId].
  Future<Result<PageInfo, AppFailure>> readPageInfo(
    ReadPageInfoIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the effective settings and the last apply report of
  /// [ReadEffectiveSettingsIntent.webViewId].
  Future<Result<EffectiveSettings, AppFailure>> readEffectiveSettings(
    ReadEffectiveSettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Sets the proxy route of the profile named by
  /// [SetProxyIntent.profileId] (the process default profile when null) and
  /// returns it.
  ///
  /// A missing host clears that profile's proxy; an out-of-range port is a
  /// typed validation failure (FR-001, FR-009).
  ///
  /// Routes are kept per profile: setting one profile's route never
  /// overwrites another profile's route, and a tab created for a background
  /// profile receives that profile's route. A host that cannot keep routes
  /// apart answers with a typed `webview.unsupported` failure instead of
  /// reporting a route as applied.
  ///
  /// The Darwin hosts (macOS, iOS) honor only a plaintext HTTP CONNECT
  /// endpoint described by a bare [SetProxyIntent.host] and port. WebKit's
  /// `ProxyConfiguration` carries no proxy credentials, bypass list or TLS
  /// proxy leg, so a configuration carrying any of those (or a URL-shaped
  /// host with a scheme or userinfo) is refused with a typed
  /// `webview.unsupported` failure instead of being silently applied as a
  /// different route. Route such traffic through your own loopback proxy.
  Future<Result<ProxySettings, AppFailure>> setProxy(
    SetProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the proxy configuration of [ReadProxyIntent.profileId] (the
  /// process default profile when null) (FR-001).
  ///
  /// It never reports a configuration the engine could not honor: an
  /// unhonorable [setProxy] was refused, not stored.
  Future<Result<ProxySettings, AppFailure>> readProxy(
    ReadProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Clears the proxy of [ClearProxyIntent.profileId] (the process default
  /// profile when null) and returns the empty configuration (FR-001).
  Future<Result<ProxySettings, AppFailure>> clearProxy(
    ClearProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Stores [StoreCredentialsIntent] in the persistent credentials database
  /// (FR-003).
  Future<Result<AuthCredentials, AppFailure>> storeCredentials(
    StoreCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the credentials of a host and realm (FR-003).
  Future<Result<AuthCredentials, AppFailure>> readCredentials(
    ReadCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Deletes the credentials of a host and realm (FR-003).
  Future<Result<AuthCredentials, AppFailure>> deleteCredentials(
    DeleteCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Starts the localhost server rooted at a directory and port (FR-004).
  Future<Result<LocalhostServer, AppFailure>> startLocalhostServer(
    StartLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Stops the localhost server and releases its port (FR-004, FR-011).
  Future<Result<LocalhostServer, AppFailure>> stopLocalhostServer(
    StopLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Lists the profile's service workers (FR-005).
  Future<Result<ServiceWorkerList, AppFailure>> listServiceWorkers(
    ListServiceWorkersIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Unregisters the service worker registered at a scope (FR-005).
  Future<Result<ServiceWorkerList, AppFailure>> unregisterServiceWorker(
    UnregisterServiceWorkerIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Configures the tracing categories and destination (FR-006).
  Future<Result<TracingSettings, AppFailure>> configureTracing(
    ConfigureTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Starts tracing and returns the active settings (FR-006).
  Future<Result<TracingSettings, AppFailure>> startTracing(
    StartTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Stops tracing; the trace event stream ends (FR-006, FR-011).
  Future<Result<TracingSettings, AppFailure>> stopTracing(
    StopTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// The trace events of the running trace (FR-006).
  Stream<TraceEvent> get traceEvents;

  /// Opens a web authentication session and resolves with its callback
  /// result (FR-007).
  Future<Result<WebAuthSessionResult, AppFailure>> startWebAuthSession(
    StartWebAuthSessionIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Lists the print jobs of the platform (FR-008).
  Future<Result<PrintJobList, AppFailure>> listPrintJobs(
    ListPrintJobsIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Cancels one print job and returns the remaining jobs (FR-008).
  Future<Result<PrintJobList, AppFailure>> cancelPrintJob(
    CancelPrintJobIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Prints [PrintPageIntent.webViewId]'s page (or its named frame) with
  /// [PrintPageIntent.jobName] and [PrintPageIntent] settings.
  ///
  /// The returned job is observed through [WebViewEvent] `printJobStateChanged`
  /// leaves until it reaches a terminal state.
  Future<Result<PrintJob, AppFailure>> printPage(
    PrintPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Creates a PDF of [CreatePdfIntent.webViewId]'s page.
  ///
  /// The bytes of every page are returned in document order. The platform
  /// decides how many pages a very long document produces and reports it in
  /// [PdfDocument.pageCount].
  Future<Result<PdfDocument, AppFailure>> createPdf(
    CreatePdfIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Captures the visible viewport of [CaptureScreenshotIntent.webViewId],
  /// or its requested region.
  ///
  /// The capture is of the current rendered content: an in-flight load is not
  /// awaited, so the behavior is the same whether or not a load is running.
  Future<Result<Screenshot, AppFailure>> captureScreenshot(
    CaptureScreenshotIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Saves [SaveWebArchiveIntent.webViewId]'s page as a web archive.
  Future<Result<WebArchive, AppFailure>> saveWebArchive(
    SaveWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Opens [OpenWebArchiveIntent.data] in its view without network access
  /// and returns the view's handle.
  Future<Result<WebViewHandle, AppFailure>> openWebArchive(
    OpenWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Finds [FindInPageIntent.query] in its page and returns the session.
  ///
  /// An empty query clears the session.
  Future<Result<FindSession, AppFailure>> findInPage(
    FindInPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Moves the active find match of [FindNextIntent.webViewId] forward.
  Future<Result<FindSession, AppFailure>> findNext(
    FindNextIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Moves the active find match of [FindPreviousIntent.webViewId] back.
  Future<Result<FindSession, AppFailure>> findPrevious(
    FindPreviousIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Clears the find session of [ClearFindIntent.webViewId].
  Future<Result<FindSession, AppFailure>> clearFind(
    ClearFindIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Removes the OS profile data stores that no profile in
  /// [SweepOrphanedStoresIntent.activeProfileIds] owns.
  ///
  /// The store of `default` and of every active profile survives; a platform
  /// without per-profile OS stores answers `webview.unsupported`.
  Future<Result<SweptStoresResult, AppFailure>> sweepOrphanedStores(
    SweepOrphanedStoresIntent intent, {
    required String requestId,
    required ZfaContext context,
  });
}

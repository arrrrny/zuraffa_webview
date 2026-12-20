part of '../webview_controller.dart';

/// Delegate facet: UI/dialog/permission responses, print/PDF/screenshot/
/// media and the remaining UX operations.
base mixin _WebViewControllerDelegates {
  WebViewHandle get handle;
  WebViewPlatformPort get _port;
  ZfaContext get _context;
  Result<T, AppFailure>? _refuseIfDisposed<T>();
  PrintJobRegistry get _printJobs;
  MediaCaptureState? get _mediaCaptureState;
  set _mediaCaptureState(MediaCaptureState? value);
  Stream<WebViewEvent> get events;

  /// The print jobs started by this view, in creation order.
  List<PrintJob> get printJobs => _printJobs.jobs;

  /// Every print-job state change (queued, printing, completed, failed).
  Stream<PrintJob> get printJobChanges => _printJobs.changes;

  /// The latest media capture state the page reported.
  MediaCaptureState? get mediaCaptureState => _mediaCaptureState;

  /// Passkey ceremonies the page asked for, as typed requests (FR-001).
  Stream<PasskeyRequest> get passkeyRequests => events
      .where((event) => event is PasskeyRequested)
      .map((event) => event as PasskeyRequested)
      .map((event) => event.request);

  /// Notification permission requests from the page (FR-004).
  Stream<NotificationPermissionRequested> get notificationPermissionRequests =>
      events.where((event) => event is NotificationPermissionRequested).cast();

  /// HTTP authentication challenges, with host, realm, scheme and the
  /// previous-failure flag (FR-001).
  Stream<HttpAuthRequested> get httpAuthRequests =>
      events.where((event) => event is HttpAuthRequested).cast();

  /// Client-certificate challenges (FR-004).
  Stream<ClientCertRequested> get clientCertRequests =>
      events.where((event) => event is ClientCertRequested).cast();

  /// Server-trust challenges carrying the certificate details (FR-005,
  /// FR-009).
  Stream<ServerTrustRequested> get serverTrustRequests =>
      events.where((event) => event is ServerTrustRequested).cast();

  /// SSL errors the app may proceed past or cancel (FR-006).
  Stream<SslErrorOccurred> get sslErrors =>
      events.where((event) => event is SslErrorOccurred).cast();

  /// Safe-browsing hits the app may allow or block (FR-007).
  Stream<SafeBrowsingHitOccurred> get safeBrowsingHits =>
      events.where((event) => event is SafeBrowsingHitOccurred).cast();

  /// Notification clicks delivered with their payload (FR-006).
  Stream<WebNotification> get notificationClicks => events
      .where((event) => event is NotificationClicked)
      .map((event) => event as NotificationClicked)
      .map((event) => event.notification);

  /// Answers the passkey ceremony [requestId] with [result] (FR-002).
  ///
  /// A cancelled flow answers [PasskeyCancelled]; the page's promise rejects
  /// with a cancellation error instead of hanging (SC-002).
  Future<Result<void, AppFailure>> respondToPasskey({
    required String requestId,
    required PasskeyResult result,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToPasskey(handle.id, requestId, result);
  }

  /// Answers the authentication challenge [challengeId] with [response].
  ///
  /// A challenge that is stale or already answered is refused with
  /// `webview.staleChallenge` (FR-010); a disposed view with
  /// `webview.disposed` (FR-012).
  Future<Result<void, AppFailure>> respondToAuthChallenge({
    required String challengeId,
    required AuthChallengeResponse response,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToAuthChallenge(handle.id, challengeId, response);
  }

  /// Answers the notification permission request [requestId] (FR-004).
  ///
  /// The decision is remembered for the session (SC-003).
  Future<Result<void, AppFailure>> respondToNotificationPermission({
    required String requestId,
    required NotificationPermission permission,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToNotificationPermission(
      handle.id,
      requestId,
      permission,
    );
  }

  /// Answers the JavaScript dialog [requestId] (FR-001).
  ///
  /// A request that was never delivered, or was already answered, is refused
  /// typed by the adapter (FR-013).
  Future<Result<void, AppFailure>> respondToJavaScriptDialog({
    required String requestId,
    required JavaScriptDialogResponse response,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToJavaScriptDialog(handle.id, requestId, response);
  }

  /// Answers the permission request [requestId] (FR-006).
  Future<Result<void, AppFailure>> respondToPermission({
    required String requestId,
    required bool granted,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToPermission(handle.id, requestId, granted);
  }

  /// Answers the new-window request [requestId] (FR-007).
  ///
  /// An allowed window returns the controller of the child view the platform
  /// host created for it (host it with [EmbeddedWebView]), or null when the
  /// platform has no child view (the window loads in this view instead).
  Future<Result<WebViewController?, AppFailure>> respondToWindow({
    required String requestId,
    required bool allow,
  }) async {
    final refusal = _refuseIfDisposed<WebViewController?>();
    if (refusal != null) return refusal;
    final result = await _port.respondToWindow(handle.id, requestId, allow);
    if (result.isErr) return Result.err(result.errorOrNull!);
    final child = result.valueOrNull;
    if (child == null) return Result.ok(null);
    return Result.ok(WebViewController(handle: child, port: _port));
  }

  /// The navigation decisions the page asked for, main frame or not.
  Stream<NavigationRequested> get navigationRequests =>
      events.where((event) => event is NavigationRequested).cast();

  /// Answers the navigation decision [requestId]: keep it or cancel it, and
  /// [download] to save the content instead of loading it.
  Future<Result<void, AppFailure>> respondToNavigation({
    required String requestId,
    required bool allow,
    bool download = false,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToNavigation(
      handle.id,
      requestId,
      allow,
      download: download,
    );
  }

  /// Answers the file-chooser request [requestId]; empty [paths] cancels
  /// (FR-008).
  Future<Result<void, AppFailure>> respondToFileChooser({
    required String requestId,
    required List<String> paths,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToFileChooser(handle.id, requestId, paths);
  }

  /// Answers the download request [requestId] (FR-010).
  Future<Result<void, AppFailure>> respondToDownload({
    required String requestId,
    required bool allow,
    String? destinationPath,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToDownload(
      handle.id,
      requestId,
      allow,
      destinationPath: destinationPath,
    );
  }

  /// Dismisses the context-menu request [requestId] (FR-011).
  Future<Result<void, AppFailure>> respondToContextMenu({
    required String requestId,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToContextMenu(handle.id, requestId);
  }

  /// Displays [notification]; it must have been granted first (FR-005).
  Future<Result<void, AppFailure>> showNotification(
    WebNotification notification,
  ) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.showNotification(handle.id, notification);
  }

  /// Enables or disables pull-to-refresh on this view.
  Future<Result<void, AppFailure>> setPullToRefresh(bool enabled) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.setPullToRefresh(handle.id, enabled);
  }

  /// Takes the files dropped on this view since the previous call.
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles() {
    final refusal = _refuseIfDisposed<List<DroppedFile>>();
    if (refusal != null) return Future.value(refusal);
    return _port.takeDroppedFiles(handle.id);
  }

  /// Sets the app-defined context-menu entries of this view.
  Future<Result<void, AppFailure>> setContextMenuEntries(
    List<({String id, String label})> entries,
  ) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.setContextMenuEntries(handle.id, entries);
  }

  /// Reports the embedded view's logical size to the page.
  Future<Result<void, AppFailure>> reportViewSize({
    required int width,
    required int height,
    required double devicePixelRatio,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.reportViewSize(
      handle.id,
      width: width,
      height: height,
      devicePixelRatio: devicePixelRatio,
    );
  }

  /// Inserts [text] into the focused page element.
  Future<Result<void, AppFailure>> insertText(String text) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.insertText(handle.id, text);
  }

  /// Prints the page (or [frameName]) as [jobName] with [settings].
  Future<Result<PrintJob, AppFailure>> printPage({
    required String jobName,
    String? frameName,
    required PrintSettings settings,
  }) {
    final refusal = _refuseIfDisposed<PrintJob>();
    if (refusal != null) return Future.value(refusal);
    return PrintPageUseCase(_port)
        .call(
          PrintPageIntent(
            webViewId: handle.id,
            jobName: jobName,
            frameName: frameName,
            pageWidth: settings.options.pageSize.width,
            pageHeight: settings.options.pageSize.height,
            marginTop: settings.options.margins.top,
            marginRight: settings.options.margins.right,
            marginBottom: settings.options.margins.bottom,
            marginLeft: settings.options.margins.left,
            background: settings.options.background,
            copies: settings.copies,
          ),
          _context,
        )
        .then((result) {
          if (result.isOk) {
            final tracked = _printJobs.register(result.valueOrNull!);
            if (tracked.isErr) return Result.err(tracked.errorOrNull!);
          }
          return result;
        });
  }

  /// Creates a PDF of the page with [options].
  Future<Result<PdfDocument, AppFailure>> createPdf(PdfOptions options) {
    final refusal = _refuseIfDisposed<PdfDocument>();
    if (refusal != null) return Future.value(refusal);
    return CreatePdfUseCase(_port).call(
      CreatePdfIntent(
        webViewId: handle.id,
        pageWidth: options.pageSize.width,
        pageHeight: options.pageSize.height,
        marginTop: options.margins.top,
        marginRight: options.margins.right,
        marginBottom: options.margins.bottom,
        marginLeft: options.margins.left,
        background: options.background,
      ),
      _context,
    );
  }

  /// Captures the viewport, or the [x],[y],[width],[height] region.
  Future<Result<Screenshot, AppFailure>> captureScreenshot({
    int? x,
    int? y,
    int? width,
    int? height,
  }) {
    final refusal = _refuseIfDisposed<Screenshot>();
    if (refusal != null) return Future.value(refusal);
    return CaptureScreenshotUseCase(_port).call(
      CaptureScreenshotIntent(
        webViewId: handle.id,
        x: x,
        y: y,
        width: width,
        height: height,
      ),
      _context,
    );
  }

  /// Stops the active media capture and updates [mediaCaptureState].
  Future<Result<MediaCaptureState, AppFailure>> stopMediaCapture() {
    final refusal = _refuseIfDisposed<MediaCaptureState>();
    if (refusal != null) return Future.value(refusal);
    return StopMediaCaptureUseCase(_port)
        .call(StopMediaCaptureIntent(webViewId: handle.id), _context)
        .then((result) {
          if (result.isOk) _mediaCaptureState = result.valueOrNull;
          return result;
        });
  }
}

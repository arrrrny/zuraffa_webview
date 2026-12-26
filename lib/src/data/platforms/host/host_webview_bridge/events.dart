part of '../../host_webview_adapter.dart';

/// Event ingestion for the host bridge: the per-view event stream and the
/// per-event filter that decides which engine events a view accepts and what
/// state each accepted event implies.
extension _HostWebViewEvents on HostWebViewAdapter {
  WebViewEventStream _eventStream(String webViewId) => _events.putIfAbsent(
    webViewId,
    () => WebViewEventStream(
      _host
          .eventsOf(webViewId)
          .map((event) => _acceptEvent(webViewId, event))
          .where((event) => event != null)
          .cast<WebViewEvent>(),
    ),
  );

  /// Filters one engine event for [webViewId] and records the state it implies.
  ///
  /// A passkey request is validated before the app can show anything for it
  /// (FR-003) and remembered as answerable; a permission request is remembered
  /// the same way; a notification click is delivered exactly once (SC-004).
  /// Anything malformed or foreign is dropped.
  WebViewEvent? _acceptEvent(String webViewId, WebViewEvent event) {
    if (_viewIdOf(event) != webViewId) return null;
    switch (event) {
      case PasskeyRequested(:final request):
        if (!_isValidPasskeyRequest(
          requestKind: request.kind,
          relyingParty: request.relyingParty,
          challenge: request.challenge,
          optionsJson: request.optionsJson,
        )) {
          return null;
        }
        _credentialChallenges.track(
          webViewId,
          CredentialChallengeRegistry.passkeyFamily,
          request.requestId,
          CredentialChallengeRegistry.passkeyFamily,
        );
        return event;
      case NotificationPermissionRequested(:final requestId):
        (_pendingPermissionRequests[webViewId] ??= <String>{}).add(requestId);
        return event;
      case NotificationClicked(:final notification):
        final delivered = _deliveredClicks[webViewId] ??= <String>{};
        if (!delivered.add(notification.id)) return null;
        // A notification id is released once it is shown again; the bound
        // keeps one-shot ids from growing for the life of the view.
        if (delivered.length > 128) delivered.remove(delivered.first);
        return event;
      case JavaScriptDialogRequested(:final requestId, :final dialogKind):
        if (requestId.isEmpty) return null;
        if (dialogKind != 'alert' &&
            dialogKind != 'confirm' &&
            dialogKind != 'prompt') {
          return null;
        }
        _rememberEvent(webViewId, requestId, _pendingDialog);
        return event;
      case PermissionRequested(:final requestId):
        if (requestId.isEmpty) return null;
        _rememberEvent(webViewId, requestId, _pendingPermission);
        return event;
      case WindowRequested(:final requestId):
        if (requestId.isEmpty) return null;
        _rememberEvent(webViewId, requestId, _pendingWindow);
        return event;
      case NavigationRequested(
        :final requestId,
        :final isResponse,
        :final canShowMIMEType,
        :final shouldPerformDownload,
      ):
        if (requestId.isEmpty) return null;
        _rememberEvent(
          webViewId,
          requestId,
          _pendingNavigation,
          allowDefault: isResponse ? canShowMIMEType : true,
          downloadDefault: isResponse
              ? !canShowMIMEType
              : shouldPerformDownload,
          timeout: _navigationResponseTimeout,
        );
        return event;
      case FileChooserRequested(:final requestId):
        if (requestId.isEmpty) return null;
        _rememberEvent(webViewId, requestId, _pendingFileChooser);
        return event;
      case DownloadRequested(:final requestId):
        if (requestId.isEmpty) return null;
        _rememberEvent(webViewId, requestId, _pendingDownload);
        return event;
      case ContextMenuRequested(:final requestId):
        if (requestId.isEmpty) return null;
        _rememberEvent(webViewId, requestId, _pendingContextMenu);
        return event;
      case ContextMenuEntrySelected(:final entryId):
        if (entryId.isEmpty) return null;
        return event;
      case HttpAuthRequested(:final challengeId, :final host, :final scheme):
        if (host.isEmpty || scheme.isEmpty) return null;
        if (!_trackChallenge(
          webViewId,
          challengeId,
          _AuthChallengeKind.httpAuth,
        )) {
          return null;
        }
        return event;
      case ClientCertRequested(
        :final challengeId,
        :final protectedSpace,
        :final certificateAuthoritiesJson,
      ):
        if (protectedSpace.isEmpty || !_isJson(certificateAuthoritiesJson)) {
          return null;
        }
        if (!_trackChallenge(
          webViewId,
          challengeId,
          _AuthChallengeKind.clientCert,
        )) {
          return null;
        }
        return event;
      case ServerTrustRequested(
        :final challengeId,
        :final protectedSpace,
        :final certificateJson,
      ):
        if (protectedSpace.isEmpty || !_isJson(certificateJson)) return null;
        if (!_trackChallenge(
          webViewId,
          challengeId,
          _AuthChallengeKind.serverTrust,
        )) {
          return null;
        }
        return event;
      case SslErrorOccurred(
        :final challengeId,
        :final url,
        :final certificateJson,
      ):
        if (url.isEmpty || !_isJson(certificateJson)) return null;
        if (!_trackChallenge(
          webViewId,
          challengeId,
          _AuthChallengeKind.sslError,
        )) {
          return null;
        }
        return event;
      case SafeBrowsingHitOccurred(
        :final challengeId,
        :final threatenedUrl,
        :final threatType,
      ):
        if (threatenedUrl.isEmpty || threatType.isEmpty) return null;
        if (!_trackChallenge(
          webViewId,
          challengeId,
          _AuthChallengeKind.safeBrowsing,
        )) {
          return null;
        }
        return event;
      default:
        return event;
    }
  }

  /// The view an event belongs to.
  ///
  /// The union has no shared field, so each leaf is matched explicitly; the
  /// switch is exhaustive and a new leaf is a compile error here.
  String? _viewIdOf(WebViewEvent event) => switch (event) {
    Created(:final webViewId) => webViewId,
    LoadStarted(:final webViewId) => webViewId,
    ProgressChanged(:final webViewId) => webViewId,
    LoadStopped(:final webViewId) => webViewId,
    LoadFailed(:final webViewId) => webViewId,
    BridgeMessageReceived(:final webViewId) => webViewId,
    NavigationStateChanged(:final webViewId) => webViewId,
    CaptureRecorded(:final webViewId) => webViewId,
    PageTitleChanged(:final webViewId) => webViewId,
    PageUrlChanged(:final webViewId) => webViewId,
    HistoryChanged(:final webViewId) => webViewId,
    WebMessageReceived(:final webViewId) => webViewId,
    PrintJobStateChanged(:final webViewId) => webViewId,
    MediaCaptureStateChanged(:final webViewId) => webViewId,
    PasskeyRequested(:final webViewId) => webViewId,
    NotificationPermissionRequested(:final webViewId) => webViewId,
    NotificationClicked(:final webViewId) => webViewId,
    JavaScriptDialogRequested(:final webViewId) => webViewId,
    ConsoleMessageLogged(:final webViewId) => webViewId,
    HttpErrorReceived(:final webViewId) => webViewId,
    NetworkErrorReceived(:final webViewId) => webViewId,
    ProcessTerminated(:final webViewId) => webViewId,
    ProcessUnresponsive(:final webViewId) => webViewId,
    PermissionRequested(:final webViewId) => webViewId,
    WindowRequested(:final webViewId) => webViewId,
    NavigationRequested(:final webViewId) => webViewId,
    FileChooserRequested(:final webViewId) => webViewId,
    FullscreenChanged(:final webViewId) => webViewId,
    DownloadRequested(:final webViewId) => webViewId,
    DownloadProgressChanged(:final webViewId) => webViewId,
    ContextMenuRequested(:final webViewId) => webViewId,
    ContextMenuEntrySelected(:final webViewId) => webViewId,
    HttpAuthRequested(:final webViewId) => webViewId,
    ClientCertRequested(:final webViewId) => webViewId,
    ServerTrustRequested(:final webViewId) => webViewId,
    SslErrorOccurred(:final webViewId) => webViewId,
    SafeBrowsingHitOccurred(:final webViewId) => webViewId,
    Disposed(:final webViewId) => webViewId,
  };
}

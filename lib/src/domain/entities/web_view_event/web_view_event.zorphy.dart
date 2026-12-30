// dart format width=80
part of 'web_view_event.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

sealed class WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const WebViewEvent();

  static const String webViewIdPointer = '/webViewId';

  static const String urlPointer = '/url';

  static const String progressPointer = '/progress';

  static const String titlePointer = '/title';

  static const String codePointer = '/code';

  static const String messagePointer = '/message';

  static const String statusCodePointer = '/statusCode';

  static const String isMainFramePointer = '/isMainFrame';

  static const String statePointer = '/state';

  static const String messageIdPointer = '/messageId';

  static const String handlerPointer = '/handler';

  static const String payloadJsonPointer = '/payloadJson';

  static const String originPointer = '/origin';

  static const String exchangeIdPointer = '/exchangeId';

  static const String canGoBackPointer = '/canGoBack';

  static const String canGoForwardPointer = '/canGoForward';

  static const String jobIdPointer = '/jobId';

  static const String requestPointer = '/request';

  static const String requestIdPointer = '/requestId';

  static const String notificationPointer = '/notification';

  static const String dialogKindPointer = '/dialogKind';

  static const String defaultTextPointer = '/defaultText';

  static const String levelPointer = '/level';

  static const String textPointer = '/text';

  static const String sourcePointer = '/source';

  static const String descriptionPointer = '/description';

  static const String reasonPointer = '/reason';

  static const String resourcePointer = '/resource';

  static const String targetUrlPointer = '/targetUrl';

  static const String windowFeaturesJsonPointer = '/windowFeaturesJson';

  static const String navigationTypePointer = '/navigationType';

  static const String isResponsePointer = '/isResponse';

  static const String mimeTypePointer = '/mimeType';

  static const String canShowMIMETypePointer = '/canShowMIMEType';

  static const String shouldPerformDownloadPointer = '/shouldPerformDownload';

  static const String acceptTypesJsonPointer = '/acceptTypesJson';

  static const String allowsMultiplePointer = '/allowsMultiple';

  static const String isFullscreenPointer = '/isFullscreen';

  static const String filenamePointer = '/filename';

  static const String dispositionPointer = '/disposition';

  static const String downloadIdPointer = '/downloadId';

  static const String receivedBytesPointer = '/receivedBytes';

  static const String totalBytesPointer = '/totalBytes';

  static const String donePointer = '/done';

  static const String linkUrlPointer = '/linkUrl';

  static const String imageUrlPointer = '/imageUrl';

  static const String selectionTextPointer = '/selectionText';

  static const String isEditablePointer = '/isEditable';

  static const String pageUrlPointer = '/pageUrl';

  static const String entryIdPointer = '/entryId';

  static const String challengeIdPointer = '/challengeId';

  static const String hostPointer = '/host';

  static const String realmPointer = '/realm';

  static const String schemePointer = '/scheme';

  static const String previousFailurePointer = '/previousFailure';

  static const String protectedSpacePointer = '/protectedSpace';

  static const String certificateAuthoritiesJsonPointer =
      '/certificateAuthoritiesJson';

  static const String certificateJsonPointer = '/certificateJson';

  static const String threatenedUrlPointer = '/threatenedUrl';

  static const String threatTypePointer = '/threatType';

  static ZorphyBoundaryResult<WebViewEvent> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'created':
          return Created.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'load_started':
          return LoadStarted.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'progress_changed':
          return ProgressChanged.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'load_stopped':
          return LoadStopped.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'load_failed':
          return LoadFailed.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'navigation_state_changed':
          return NavigationStateChanged.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'bridge_message_received':
          return BridgeMessageReceived.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'capture_recorded':
          return CaptureRecorded.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'disposed':
          return Disposed.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'page_title_changed':
          return PageTitleChanged.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'page_url_changed':
          return PageUrlChanged.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'history_changed':
          return HistoryChanged.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'web_message_received':
          return WebMessageReceived.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'print_job_state_changed':
          return PrintJobStateChanged.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'media_capture_state_changed':
          return MediaCaptureStateChanged.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'passkey_requested':
          return PasskeyRequested.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'notification_permission_requested':
          return NotificationPermissionRequested.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'notification_clicked':
          return NotificationClicked.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'java_script_dialog_requested':
          return JavaScriptDialogRequested.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'console_message_logged':
          return ConsoleMessageLogged.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'http_error_received':
          return HttpErrorReceived.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'network_error_received':
          return NetworkErrorReceived.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'process_terminated':
          return ProcessTerminated.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'process_unresponsive':
          return ProcessUnresponsive.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'permission_requested':
          return PermissionRequested.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'window_requested':
          return WindowRequested.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'navigation_requested':
          return NavigationRequested.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'file_chooser_requested':
          return FileChooserRequested.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'fullscreen_changed':
          return FullscreenChanged.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'download_requested':
          return DownloadRequested.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'download_progress_changed':
          return DownloadProgressChanged.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'context_menu_requested':
          return ContextMenuRequested.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'context_menu_entry_selected':
          return ContextMenuEntrySelected.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'http_auth_requested':
          return HttpAuthRequested.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'client_cert_requested':
          return ClientCertRequested.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'server_trust_requested':
          return ServerTrustRequested.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'ssl_error_occurred':
          return SslErrorOccurred.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'safe_browsing_hit_occurred':
          return SafeBrowsingHitOccurred.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewEvent>>(
            (value) => BoundaryOk<WebViewEvent>(value),
            (error) => BoundaryErr<WebViewEvent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<WebViewEvent>(
      targetType: 'WebViewEvent',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: created, load_started, progress_changed, load_stopped, load_failed, navigation_state_changed, bridge_message_received, capture_recorded, disposed, page_title_changed, page_url_changed, history_changed, web_message_received, print_job_state_changed, media_capture_state_changed, passkey_requested, notification_permission_requested, notification_clicked, java_script_dialog_requested, console_message_logged, http_error_received, network_error_received, process_terminated, process_unresponsive, permission_requested, window_requested, navigation_requested, file_chooser_requested, fullscreen_changed, download_requested, download_progress_changed, context_menu_requested, context_menu_entry_selected, http_auth_requested, client_cert_requested, server_trust_requested, ssl_error_occurred, safe_browsing_hit_occurred)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<WebViewEvent> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebViewEvent.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebViewEvent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebViewEvent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<WebViewEvent, Object?>(
        path: webViewIdPointer,
        get: (root) => switch (root) {
          Created _node => _node.webViewId,
          LoadStarted _node => _node.webViewId,
          ProgressChanged _node => _node.webViewId,
          LoadStopped _node => _node.webViewId,
          LoadFailed _node => _node.webViewId,
          NavigationStateChanged _node => _node.webViewId,
          BridgeMessageReceived _node => _node.webViewId,
          CaptureRecorded _node => _node.webViewId,
          Disposed _node => _node.webViewId,
          PageTitleChanged _node => _node.webViewId,
          PageUrlChanged _node => _node.webViewId,
          HistoryChanged _node => _node.webViewId,
          WebMessageReceived _node => _node.webViewId,
          PrintJobStateChanged _node => _node.webViewId,
          MediaCaptureStateChanged _node => _node.webViewId,
          PasskeyRequested _node => _node.webViewId,
          NotificationPermissionRequested _node => _node.webViewId,
          NotificationClicked _node => _node.webViewId,
          JavaScriptDialogRequested _node => _node.webViewId,
          ConsoleMessageLogged _node => _node.webViewId,
          HttpErrorReceived _node => _node.webViewId,
          NetworkErrorReceived _node => _node.webViewId,
          ProcessTerminated _node => _node.webViewId,
          ProcessUnresponsive _node => _node.webViewId,
          PermissionRequested _node => _node.webViewId,
          WindowRequested _node => _node.webViewId,
          NavigationRequested _node => _node.webViewId,
          FileChooserRequested _node => _node.webViewId,
          FullscreenChanged _node => _node.webViewId,
          DownloadRequested _node => _node.webViewId,
          DownloadProgressChanged _node => _node.webViewId,
          ContextMenuRequested _node => _node.webViewId,
          ContextMenuEntrySelected _node => _node.webViewId,
          HttpAuthRequested _node => _node.webViewId,
          ClientCertRequested _node => _node.webViewId,
          ServerTrustRequested _node => _node.webViewId,
          SslErrorOccurred _node => _node.webViewId,
          SafeBrowsingHitOccurred _node => _node.webViewId,
        },
        set: (root, value) => switch (root) {
          Created _node => _node.copyWith(webViewId: value as String),
          LoadStarted _node => _node.copyWith(webViewId: value as String),
          ProgressChanged _node => _node.copyWith(webViewId: value as String),
          LoadStopped _node => _node.copyWith(webViewId: value as String),
          LoadFailed _node => _node.copyWith(webViewId: value as String),
          NavigationStateChanged _node => _node.copyWith(
            webViewId: value as String,
          ),
          BridgeMessageReceived _node => _node.copyWith(
            webViewId: value as String,
          ),
          CaptureRecorded _node => _node.copyWith(webViewId: value as String),
          Disposed _node => _node.copyWith(webViewId: value as String),
          PageTitleChanged _node => _node.copyWith(webViewId: value as String),
          PageUrlChanged _node => _node.copyWith(webViewId: value as String),
          HistoryChanged _node => _node.copyWith(webViewId: value as String),
          WebMessageReceived _node => _node.copyWith(
            webViewId: value as String,
          ),
          PrintJobStateChanged _node => _node.copyWith(
            webViewId: value as String,
          ),
          MediaCaptureStateChanged _node => _node.copyWith(
            webViewId: value as String,
          ),
          PasskeyRequested _node => _node.copyWith(webViewId: value as String),
          NotificationPermissionRequested _node => _node.copyWith(
            webViewId: value as String,
          ),
          NotificationClicked _node => _node.copyWith(
            webViewId: value as String,
          ),
          JavaScriptDialogRequested _node => _node.copyWith(
            webViewId: value as String,
          ),
          ConsoleMessageLogged _node => _node.copyWith(
            webViewId: value as String,
          ),
          HttpErrorReceived _node => _node.copyWith(webViewId: value as String),
          NetworkErrorReceived _node => _node.copyWith(
            webViewId: value as String,
          ),
          ProcessTerminated _node => _node.copyWith(webViewId: value as String),
          ProcessUnresponsive _node => _node.copyWith(
            webViewId: value as String,
          ),
          PermissionRequested _node => _node.copyWith(
            webViewId: value as String,
          ),
          WindowRequested _node => _node.copyWith(webViewId: value as String),
          NavigationRequested _node => _node.copyWith(
            webViewId: value as String,
          ),
          FileChooserRequested _node => _node.copyWith(
            webViewId: value as String,
          ),
          FullscreenChanged _node => _node.copyWith(webViewId: value as String),
          DownloadRequested _node => _node.copyWith(webViewId: value as String),
          DownloadProgressChanged _node => _node.copyWith(
            webViewId: value as String,
          ),
          ContextMenuRequested _node => _node.copyWith(
            webViewId: value as String,
          ),
          ContextMenuEntrySelected _node => _node.copyWith(
            webViewId: value as String,
          ),
          HttpAuthRequested _node => _node.copyWith(webViewId: value as String),
          ClientCertRequested _node => _node.copyWith(
            webViewId: value as String,
          ),
          ServerTrustRequested _node => _node.copyWith(
            webViewId: value as String,
          ),
          SslErrorOccurred _node => _node.copyWith(webViewId: value as String),
          SafeBrowsingHitOccurred _node => _node.copyWith(
            webViewId: value as String,
          ),
        },
      ),
      urlPointer => ZorphyLens<WebViewEvent, Object?>(
        path: urlPointer,
        get: (root) => switch (root) {
          LoadStarted _node => _node.url,
          LoadStopped _node => _node.url,
          PageUrlChanged _node => _node.url,
          HttpErrorReceived _node => _node.url,
          NetworkErrorReceived _node => _node.url,
          NavigationRequested _node => _node.url,
          DownloadRequested _node => _node.url,
          SslErrorOccurred _node => _node.url,
          _ => null,
        },
        set: (root, value) => switch (root) {
          LoadStarted _node => _node.copyWith(url: value as Uri),
          LoadStopped _node => _node.copyWith(url: value as Uri?),
          PageUrlChanged _node => _node.copyWith(url: value as Uri),
          HttpErrorReceived _node => _node.copyWith(url: value as Uri),
          NetworkErrorReceived _node => _node.copyWith(url: value as Uri?),
          NavigationRequested _node => _node.copyWith(url: value as String),
          DownloadRequested _node => _node.copyWith(url: value as String),
          SslErrorOccurred _node => _node.copyWith(url: value as String),
          _ => root,
        },
      ),
      progressPointer => ZorphyLens<WebViewEvent, Object?>(
        path: progressPointer,
        get: (root) => switch (root) {
          ProgressChanged _node => _node.progress,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ProgressChanged _node => _node.copyWith(progress: value as double),
          _ => root,
        },
      ),
      titlePointer => ZorphyLens<WebViewEvent, Object?>(
        path: titlePointer,
        get: (root) => switch (root) {
          LoadStopped _node => _node.title,
          PageTitleChanged _node => _node.title,
          _ => null,
        },
        set: (root, value) => switch (root) {
          LoadStopped _node => _node.copyWith(title: value as String?),
          PageTitleChanged _node => _node.copyWith(title: value as String),
          _ => root,
        },
      ),
      codePointer => ZorphyLens<WebViewEvent, Object?>(
        path: codePointer,
        get: (root) => switch (root) {
          LoadFailed _node => _node.code,
          NetworkErrorReceived _node => _node.code,
          _ => null,
        },
        set: (root, value) => switch (root) {
          LoadFailed _node => _node.copyWith(code: value as String),
          NetworkErrorReceived _node => _node.copyWith(code: value as String),
          _ => root,
        },
      ),
      messagePointer => ZorphyLens<WebViewEvent, Object?>(
        path: messagePointer,
        get: (root) => switch (root) {
          LoadFailed _node => _node.message,
          WebMessageReceived _node => _node.message,
          JavaScriptDialogRequested _node => _node.message,
          _ => null,
        },
        set: (root, value) => switch (root) {
          LoadFailed _node => _node.copyWith(message: value as String),
          WebMessageReceived _node => _node.copyWith(
            message: value as WebMessage,
          ),
          JavaScriptDialogRequested _node => _node.copyWith(
            message: value as String,
          ),
          _ => root,
        },
      ),
      statusCodePointer => ZorphyLens<WebViewEvent, Object?>(
        path: statusCodePointer,
        get: (root) => switch (root) {
          LoadFailed _node => _node.statusCode,
          HttpErrorReceived _node => _node.statusCode,
          _ => null,
        },
        set: (root, value) => switch (root) {
          LoadFailed _node => _node.copyWith(statusCode: value as int?),
          HttpErrorReceived _node => _node.copyWith(statusCode: value as int),
          _ => root,
        },
      ),
      isMainFramePointer => ZorphyLens<WebViewEvent, Object?>(
        path: isMainFramePointer,
        get: (root) => switch (root) {
          LoadFailed _node => _node.isMainFrame,
          NavigationRequested _node => _node.isMainFrame,
          _ => null,
        },
        set: (root, value) => switch (root) {
          LoadFailed _node => _node.copyWith(isMainFrame: value as bool?),
          NavigationRequested _node => _node.copyWith(
            isMainFrame: value as bool,
          ),
          _ => root,
        },
      ),
      statePointer => ZorphyLens<WebViewEvent, Object?>(
        path: statePointer,
        get: (root) => switch (root) {
          NavigationStateChanged _node => _node.state,
          PrintJobStateChanged _node => _node.state,
          MediaCaptureStateChanged _node => _node.state,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NavigationStateChanged _node => _node.copyWith(
            state: value as NavigationState,
          ),
          PrintJobStateChanged _node => _node.copyWith(
            state: value as PrintJobState,
          ),
          MediaCaptureStateChanged _node => _node.copyWith(
            state: value as MediaCaptureState,
          ),
          _ => root,
        },
      ),
      messageIdPointer => ZorphyLens<WebViewEvent, Object?>(
        path: messageIdPointer,
        get: (root) => switch (root) {
          BridgeMessageReceived _node => _node.messageId,
          _ => null,
        },
        set: (root, value) => switch (root) {
          BridgeMessageReceived _node => _node.copyWith(
            messageId: value as String,
          ),
          _ => root,
        },
      ),
      handlerPointer => ZorphyLens<WebViewEvent, Object?>(
        path: handlerPointer,
        get: (root) => switch (root) {
          BridgeMessageReceived _node => _node.handler,
          _ => null,
        },
        set: (root, value) => switch (root) {
          BridgeMessageReceived _node => _node.copyWith(
            handler: value as String,
          ),
          _ => root,
        },
      ),
      payloadJsonPointer => ZorphyLens<WebViewEvent, Object?>(
        path: payloadJsonPointer,
        get: (root) => switch (root) {
          BridgeMessageReceived _node => _node.payloadJson,
          _ => null,
        },
        set: (root, value) => switch (root) {
          BridgeMessageReceived _node => _node.copyWith(
            payloadJson: value as String,
          ),
          _ => root,
        },
      ),
      originPointer => ZorphyLens<WebViewEvent, Object?>(
        path: originPointer,
        get: (root) => switch (root) {
          BridgeMessageReceived _node => _node.origin,
          PermissionRequested _node => _node.origin,
          _ => null,
        },
        set: (root, value) => switch (root) {
          BridgeMessageReceived _node => _node.copyWith(
            origin: value as String,
          ),
          PermissionRequested _node => _node.copyWith(origin: value as String),
          _ => root,
        },
      ),
      exchangeIdPointer => ZorphyLens<WebViewEvent, Object?>(
        path: exchangeIdPointer,
        get: (root) => switch (root) {
          CaptureRecorded _node => _node.exchangeId,
          _ => null,
        },
        set: (root, value) => switch (root) {
          CaptureRecorded _node => _node.copyWith(exchangeId: value as String),
          _ => root,
        },
      ),
      canGoBackPointer => ZorphyLens<WebViewEvent, Object?>(
        path: canGoBackPointer,
        get: (root) => switch (root) {
          HistoryChanged _node => _node.canGoBack,
          _ => null,
        },
        set: (root, value) => switch (root) {
          HistoryChanged _node => _node.copyWith(canGoBack: value as bool),
          _ => root,
        },
      ),
      canGoForwardPointer => ZorphyLens<WebViewEvent, Object?>(
        path: canGoForwardPointer,
        get: (root) => switch (root) {
          HistoryChanged _node => _node.canGoForward,
          _ => null,
        },
        set: (root, value) => switch (root) {
          HistoryChanged _node => _node.copyWith(canGoForward: value as bool),
          _ => root,
        },
      ),
      jobIdPointer => ZorphyLens<WebViewEvent, Object?>(
        path: jobIdPointer,
        get: (root) => switch (root) {
          PrintJobStateChanged _node => _node.jobId,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PrintJobStateChanged _node => _node.copyWith(jobId: value as String),
          _ => root,
        },
      ),
      requestPointer => ZorphyLens<WebViewEvent, Object?>(
        path: requestPointer,
        get: (root) => switch (root) {
          PasskeyRequested _node => _node.request,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PasskeyRequested _node => _node.copyWith(
            request: value as PasskeyRequest,
          ),
          _ => root,
        },
      ),
      requestIdPointer => ZorphyLens<WebViewEvent, Object?>(
        path: requestIdPointer,
        get: (root) => switch (root) {
          NotificationPermissionRequested _node => _node.requestId,
          JavaScriptDialogRequested _node => _node.requestId,
          PermissionRequested _node => _node.requestId,
          WindowRequested _node => _node.requestId,
          NavigationRequested _node => _node.requestId,
          FileChooserRequested _node => _node.requestId,
          DownloadRequested _node => _node.requestId,
          ContextMenuRequested _node => _node.requestId,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NotificationPermissionRequested _node => _node.copyWith(
            requestId: value as String,
          ),
          JavaScriptDialogRequested _node => _node.copyWith(
            requestId: value as String,
          ),
          PermissionRequested _node => _node.copyWith(
            requestId: value as String,
          ),
          WindowRequested _node => _node.copyWith(requestId: value as String),
          NavigationRequested _node => _node.copyWith(
            requestId: value as String,
          ),
          FileChooserRequested _node => _node.copyWith(
            requestId: value as String,
          ),
          DownloadRequested _node => _node.copyWith(requestId: value as String),
          ContextMenuRequested _node => _node.copyWith(
            requestId: value as String,
          ),
          _ => root,
        },
      ),
      notificationPointer => ZorphyLens<WebViewEvent, Object?>(
        path: notificationPointer,
        get: (root) => switch (root) {
          NotificationClicked _node => _node.notification,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NotificationClicked _node => _node.copyWith(
            notification: value as WebNotification,
          ),
          _ => root,
        },
      ),
      dialogKindPointer => ZorphyLens<WebViewEvent, Object?>(
        path: dialogKindPointer,
        get: (root) => switch (root) {
          JavaScriptDialogRequested _node => _node.dialogKind,
          _ => null,
        },
        set: (root, value) => switch (root) {
          JavaScriptDialogRequested _node => _node.copyWith(
            dialogKind: value as String,
          ),
          _ => root,
        },
      ),
      defaultTextPointer => ZorphyLens<WebViewEvent, Object?>(
        path: defaultTextPointer,
        get: (root) => switch (root) {
          JavaScriptDialogRequested _node => _node.defaultText,
          _ => null,
        },
        set: (root, value) => switch (root) {
          JavaScriptDialogRequested _node => _node.copyWith(
            defaultText: value as String,
          ),
          _ => root,
        },
      ),
      levelPointer => ZorphyLens<WebViewEvent, Object?>(
        path: levelPointer,
        get: (root) => switch (root) {
          ConsoleMessageLogged _node => _node.level,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ConsoleMessageLogged _node => _node.copyWith(level: value as String),
          _ => root,
        },
      ),
      textPointer => ZorphyLens<WebViewEvent, Object?>(
        path: textPointer,
        get: (root) => switch (root) {
          ConsoleMessageLogged _node => _node.text,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ConsoleMessageLogged _node => _node.copyWith(text: value as String),
          _ => root,
        },
      ),
      sourcePointer => ZorphyLens<WebViewEvent, Object?>(
        path: sourcePointer,
        get: (root) => switch (root) {
          ConsoleMessageLogged _node => _node.source,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ConsoleMessageLogged _node => _node.copyWith(source: value as String),
          _ => root,
        },
      ),
      descriptionPointer => ZorphyLens<WebViewEvent, Object?>(
        path: descriptionPointer,
        get: (root) => switch (root) {
          NetworkErrorReceived _node => _node.description,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NetworkErrorReceived _node => _node.copyWith(
            description: value as String,
          ),
          _ => root,
        },
      ),
      reasonPointer => ZorphyLens<WebViewEvent, Object?>(
        path: reasonPointer,
        get: (root) => switch (root) {
          ProcessTerminated _node => _node.reason,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ProcessTerminated _node => _node.copyWith(reason: value as String),
          _ => root,
        },
      ),
      resourcePointer => ZorphyLens<WebViewEvent, Object?>(
        path: resourcePointer,
        get: (root) => switch (root) {
          PermissionRequested _node => _node.resource,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PermissionRequested _node => _node.copyWith(
            resource: value as String,
          ),
          _ => root,
        },
      ),
      targetUrlPointer => ZorphyLens<WebViewEvent, Object?>(
        path: targetUrlPointer,
        get: (root) => switch (root) {
          WindowRequested _node => _node.targetUrl,
          _ => null,
        },
        set: (root, value) => switch (root) {
          WindowRequested _node => _node.copyWith(targetUrl: value as String),
          _ => root,
        },
      ),
      windowFeaturesJsonPointer => ZorphyLens<WebViewEvent, Object?>(
        path: windowFeaturesJsonPointer,
        get: (root) => switch (root) {
          WindowRequested _node => _node.windowFeaturesJson,
          _ => null,
        },
        set: (root, value) => switch (root) {
          WindowRequested _node => _node.copyWith(
            windowFeaturesJson: value as String,
          ),
          _ => root,
        },
      ),
      navigationTypePointer => ZorphyLens<WebViewEvent, Object?>(
        path: navigationTypePointer,
        get: (root) => switch (root) {
          NavigationRequested _node => _node.navigationType,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NavigationRequested _node => _node.copyWith(
            navigationType: value as String,
          ),
          _ => root,
        },
      ),
      isResponsePointer => ZorphyLens<WebViewEvent, Object?>(
        path: isResponsePointer,
        get: (root) => switch (root) {
          NavigationRequested _node => _node.isResponse,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NavigationRequested _node => _node.copyWith(
            isResponse: value as bool,
          ),
          _ => root,
        },
      ),
      mimeTypePointer => ZorphyLens<WebViewEvent, Object?>(
        path: mimeTypePointer,
        get: (root) => switch (root) {
          NavigationRequested _node => _node.mimeType,
          DownloadRequested _node => _node.mimeType,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NavigationRequested _node => _node.copyWith(
            mimeType: value as String,
          ),
          DownloadRequested _node => _node.copyWith(mimeType: value as String),
          _ => root,
        },
      ),
      canShowMIMETypePointer => ZorphyLens<WebViewEvent, Object?>(
        path: canShowMIMETypePointer,
        get: (root) => switch (root) {
          NavigationRequested _node => _node.canShowMIMEType,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NavigationRequested _node => _node.copyWith(
            canShowMIMEType: value as bool,
          ),
          _ => root,
        },
      ),
      shouldPerformDownloadPointer => ZorphyLens<WebViewEvent, Object?>(
        path: shouldPerformDownloadPointer,
        get: (root) => switch (root) {
          NavigationRequested _node => _node.shouldPerformDownload,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NavigationRequested _node => _node.copyWith(
            shouldPerformDownload: value as bool,
          ),
          _ => root,
        },
      ),
      acceptTypesJsonPointer => ZorphyLens<WebViewEvent, Object?>(
        path: acceptTypesJsonPointer,
        get: (root) => switch (root) {
          FileChooserRequested _node => _node.acceptTypesJson,
          _ => null,
        },
        set: (root, value) => switch (root) {
          FileChooserRequested _node => _node.copyWith(
            acceptTypesJson: value as String,
          ),
          _ => root,
        },
      ),
      allowsMultiplePointer => ZorphyLens<WebViewEvent, Object?>(
        path: allowsMultiplePointer,
        get: (root) => switch (root) {
          FileChooserRequested _node => _node.allowsMultiple,
          _ => null,
        },
        set: (root, value) => switch (root) {
          FileChooserRequested _node => _node.copyWith(
            allowsMultiple: value as bool,
          ),
          _ => root,
        },
      ),
      isFullscreenPointer => ZorphyLens<WebViewEvent, Object?>(
        path: isFullscreenPointer,
        get: (root) => switch (root) {
          FullscreenChanged _node => _node.isFullscreen,
          _ => null,
        },
        set: (root, value) => switch (root) {
          FullscreenChanged _node => _node.copyWith(
            isFullscreen: value as bool,
          ),
          _ => root,
        },
      ),
      filenamePointer => ZorphyLens<WebViewEvent, Object?>(
        path: filenamePointer,
        get: (root) => switch (root) {
          DownloadRequested _node => _node.filename,
          _ => null,
        },
        set: (root, value) => switch (root) {
          DownloadRequested _node => _node.copyWith(filename: value as String),
          _ => root,
        },
      ),
      dispositionPointer => ZorphyLens<WebViewEvent, Object?>(
        path: dispositionPointer,
        get: (root) => switch (root) {
          DownloadRequested _node => _node.disposition,
          _ => null,
        },
        set: (root, value) => switch (root) {
          DownloadRequested _node => _node.copyWith(
            disposition: value as String,
          ),
          _ => root,
        },
      ),
      downloadIdPointer => ZorphyLens<WebViewEvent, Object?>(
        path: downloadIdPointer,
        get: (root) => switch (root) {
          DownloadProgressChanged _node => _node.downloadId,
          _ => null,
        },
        set: (root, value) => switch (root) {
          DownloadProgressChanged _node => _node.copyWith(
            downloadId: value as String,
          ),
          _ => root,
        },
      ),
      receivedBytesPointer => ZorphyLens<WebViewEvent, Object?>(
        path: receivedBytesPointer,
        get: (root) => switch (root) {
          DownloadProgressChanged _node => _node.receivedBytes,
          _ => null,
        },
        set: (root, value) => switch (root) {
          DownloadProgressChanged _node => _node.copyWith(
            receivedBytes: value as int,
          ),
          _ => root,
        },
      ),
      totalBytesPointer => ZorphyLens<WebViewEvent, Object?>(
        path: totalBytesPointer,
        get: (root) => switch (root) {
          DownloadProgressChanged _node => _node.totalBytes,
          _ => null,
        },
        set: (root, value) => switch (root) {
          DownloadProgressChanged _node => _node.copyWith(
            totalBytes: value as int,
          ),
          _ => root,
        },
      ),
      donePointer => ZorphyLens<WebViewEvent, Object?>(
        path: donePointer,
        get: (root) => switch (root) {
          DownloadProgressChanged _node => _node.done,
          _ => null,
        },
        set: (root, value) => switch (root) {
          DownloadProgressChanged _node => _node.copyWith(done: value as bool),
          _ => root,
        },
      ),
      linkUrlPointer => ZorphyLens<WebViewEvent, Object?>(
        path: linkUrlPointer,
        get: (root) => switch (root) {
          ContextMenuRequested _node => _node.linkUrl,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ContextMenuRequested _node => _node.copyWith(
            linkUrl: value as String,
          ),
          _ => root,
        },
      ),
      imageUrlPointer => ZorphyLens<WebViewEvent, Object?>(
        path: imageUrlPointer,
        get: (root) => switch (root) {
          ContextMenuRequested _node => _node.imageUrl,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ContextMenuRequested _node => _node.copyWith(
            imageUrl: value as String,
          ),
          _ => root,
        },
      ),
      selectionTextPointer => ZorphyLens<WebViewEvent, Object?>(
        path: selectionTextPointer,
        get: (root) => switch (root) {
          ContextMenuRequested _node => _node.selectionText,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ContextMenuRequested _node => _node.copyWith(
            selectionText: value as String,
          ),
          _ => root,
        },
      ),
      isEditablePointer => ZorphyLens<WebViewEvent, Object?>(
        path: isEditablePointer,
        get: (root) => switch (root) {
          ContextMenuRequested _node => _node.isEditable,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ContextMenuRequested _node => _node.copyWith(
            isEditable: value as bool,
          ),
          _ => root,
        },
      ),
      pageUrlPointer => ZorphyLens<WebViewEvent, Object?>(
        path: pageUrlPointer,
        get: (root) => switch (root) {
          ContextMenuRequested _node => _node.pageUrl,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ContextMenuRequested _node => _node.copyWith(
            pageUrl: value as String,
          ),
          _ => root,
        },
      ),
      entryIdPointer => ZorphyLens<WebViewEvent, Object?>(
        path: entryIdPointer,
        get: (root) => switch (root) {
          ContextMenuEntrySelected _node => _node.entryId,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ContextMenuEntrySelected _node => _node.copyWith(
            entryId: value as String,
          ),
          _ => root,
        },
      ),
      challengeIdPointer => ZorphyLens<WebViewEvent, Object?>(
        path: challengeIdPointer,
        get: (root) => switch (root) {
          HttpAuthRequested _node => _node.challengeId,
          ClientCertRequested _node => _node.challengeId,
          ServerTrustRequested _node => _node.challengeId,
          SslErrorOccurred _node => _node.challengeId,
          SafeBrowsingHitOccurred _node => _node.challengeId,
          _ => null,
        },
        set: (root, value) => switch (root) {
          HttpAuthRequested _node => _node.copyWith(
            challengeId: value as String,
          ),
          ClientCertRequested _node => _node.copyWith(
            challengeId: value as String,
          ),
          ServerTrustRequested _node => _node.copyWith(
            challengeId: value as String,
          ),
          SslErrorOccurred _node => _node.copyWith(
            challengeId: value as String,
          ),
          SafeBrowsingHitOccurred _node => _node.copyWith(
            challengeId: value as String,
          ),
          _ => root,
        },
      ),
      hostPointer => ZorphyLens<WebViewEvent, Object?>(
        path: hostPointer,
        get: (root) => switch (root) {
          HttpAuthRequested _node => _node.host,
          _ => null,
        },
        set: (root, value) => switch (root) {
          HttpAuthRequested _node => _node.copyWith(host: value as String),
          _ => root,
        },
      ),
      realmPointer => ZorphyLens<WebViewEvent, Object?>(
        path: realmPointer,
        get: (root) => switch (root) {
          HttpAuthRequested _node => _node.realm,
          _ => null,
        },
        set: (root, value) => switch (root) {
          HttpAuthRequested _node => _node.copyWith(realm: value as String),
          _ => root,
        },
      ),
      schemePointer => ZorphyLens<WebViewEvent, Object?>(
        path: schemePointer,
        get: (root) => switch (root) {
          HttpAuthRequested _node => _node.scheme,
          _ => null,
        },
        set: (root, value) => switch (root) {
          HttpAuthRequested _node => _node.copyWith(scheme: value as String),
          _ => root,
        },
      ),
      previousFailurePointer => ZorphyLens<WebViewEvent, Object?>(
        path: previousFailurePointer,
        get: (root) => switch (root) {
          HttpAuthRequested _node => _node.previousFailure,
          _ => null,
        },
        set: (root, value) => switch (root) {
          HttpAuthRequested _node => _node.copyWith(
            previousFailure: value as bool,
          ),
          _ => root,
        },
      ),
      protectedSpacePointer => ZorphyLens<WebViewEvent, Object?>(
        path: protectedSpacePointer,
        get: (root) => switch (root) {
          ClientCertRequested _node => _node.protectedSpace,
          ServerTrustRequested _node => _node.protectedSpace,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ClientCertRequested _node => _node.copyWith(
            protectedSpace: value as String,
          ),
          ServerTrustRequested _node => _node.copyWith(
            protectedSpace: value as String,
          ),
          _ => root,
        },
      ),
      certificateAuthoritiesJsonPointer => ZorphyLens<WebViewEvent, Object?>(
        path: certificateAuthoritiesJsonPointer,
        get: (root) => switch (root) {
          ClientCertRequested _node => _node.certificateAuthoritiesJson,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ClientCertRequested _node => _node.copyWith(
            certificateAuthoritiesJson: value as String,
          ),
          _ => root,
        },
      ),
      certificateJsonPointer => ZorphyLens<WebViewEvent, Object?>(
        path: certificateJsonPointer,
        get: (root) => switch (root) {
          ServerTrustRequested _node => _node.certificateJson,
          SslErrorOccurred _node => _node.certificateJson,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ServerTrustRequested _node => _node.copyWith(
            certificateJson: value as String,
          ),
          SslErrorOccurred _node => _node.copyWith(
            certificateJson: value as String,
          ),
          _ => root,
        },
      ),
      threatenedUrlPointer => ZorphyLens<WebViewEvent, Object?>(
        path: threatenedUrlPointer,
        get: (root) => switch (root) {
          SafeBrowsingHitOccurred _node => _node.threatenedUrl,
          _ => null,
        },
        set: (root, value) => switch (root) {
          SafeBrowsingHitOccurred _node => _node.copyWith(
            threatenedUrl: value as String,
          ),
          _ => root,
        },
      ),
      threatTypePointer => ZorphyLens<WebViewEvent, Object?>(
        path: threatTypePointer,
        get: (root) => switch (root) {
          SafeBrowsingHitOccurred _node => _node.threatType,
          _ => null,
        },
        set: (root, value) => switch (root) {
          SafeBrowsingHitOccurred _node => _node.copyWith(
            threatType: value as String,
          ),
          _ => root,
        },
      ),
      _ => null,
    };
  }
}

final class Created extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const Created.fromTrusted({required this.webViewId});

  final String webViewId;

  static const CreatedLenses lenses = CreatedLenses();

  static const String webViewIdPointer = '/webViewId';

  CreatedCopyWith get copyWith => _CreatedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Created && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  @override
  String toString() => 'Created(webViewId: ${webViewId})';

  static ZorphyBoundaryResult<Created> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<Created>(
        targetType: 'Created',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<Created>(
        targetType: 'Created',
        violations: violations,
      );
    }
    return BoundaryOk<Created>(Created.fromTrusted(webViewId: _webViewId!));
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Created',
      );
    }
    final map = <String, Object?>{'kind': 'created'};
    map['webViewId'] = this.webViewId;
    return map;
  }

  static ZorphyBoundaryResult<Created> fromJson(Map<String, dynamic> json) {
    return Created.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Created].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Created, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<Created, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class CreatedCopyWith {
  Created call({String? webViewId});
}

final class _CreatedCopyWith implements CreatedCopyWith {
  const _CreatedCopyWith(this._value);

  final Created _value;

  @override
  Created call({Object? webViewId}) {
    _value;
    return Created.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

final class LoadStarted extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const LoadStarted.fromTrusted({required this.webViewId, required this.url});

  final String webViewId;

  final Uri url;

  static const LoadStartedLenses lenses = LoadStartedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String urlPointer = '/url';

  LoadStartedCopyWith get copyWith => _LoadStartedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LoadStarted &&
        this.webViewId == other.webViewId &&
        this.url == other.url;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, url]);

  @override
  String toString() => 'LoadStarted(webViewId: ${webViewId}, url: ${url})';

  static ZorphyBoundaryResult<LoadStarted> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<LoadStarted>(
        targetType: 'LoadStarted',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'url', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_url = rawMap['url'];
    final Uri? _url = _boundaryUri(raw_url, urlPointer, violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<LoadStarted>(
        targetType: 'LoadStarted',
        violations: violations,
      );
    }
    return BoundaryOk<LoadStarted>(
      LoadStarted.fromTrusted(webViewId: _webViewId!, url: _url!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding LoadStarted',
      );
    }
    final map = <String, Object?>{'kind': 'load_started'};
    map['webViewId'] = this.webViewId;
    map['url'] = this.url.toString();
    return map;
  }

  static ZorphyBoundaryResult<LoadStarted> fromJson(Map<String, dynamic> json) {
    return LoadStarted.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [LoadStarted].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<LoadStarted, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<LoadStarted, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      urlPointer => ZorphyLens<LoadStarted, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as Uri),
      ),
      _ => null,
    };
  }
}

abstract interface class LoadStartedCopyWith {
  LoadStarted call({String? webViewId, Uri? url});
}

final class _LoadStartedCopyWith implements LoadStartedCopyWith {
  const _LoadStartedCopyWith(this._value);

  final LoadStarted _value;

  @override
  LoadStarted call({Object? webViewId, Object? url}) {
    _value;
    return LoadStarted.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      url: url == null ? _value.url : url as Uri,
    );
  }
}

final class ProgressChanged extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ProgressChanged.fromTrusted({
    required this.webViewId,
    required this.progress,
  });

  final String webViewId;

  final double progress;

  static const ProgressChangedLenses lenses = ProgressChangedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String progressPointer = '/progress';

  ProgressChangedCopyWith get copyWith => _ProgressChangedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProgressChanged &&
        this.webViewId == other.webViewId &&
        this.progress == other.progress;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, progress]);

  @override
  String toString() =>
      'ProgressChanged(webViewId: ${webViewId}, progress: ${progress})';

  static ZorphyBoundaryResult<ProgressChanged> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<ProgressChanged>(
        targetType: 'ProgressChanged',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'progress', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_progress = rawMap['progress'];
    final double? _progress = _boundaryDouble(
      raw_progress,
      progressPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ProgressChanged>(
        targetType: 'ProgressChanged',
        violations: violations,
      );
    }
    return BoundaryOk<ProgressChanged>(
      ProgressChanged.fromTrusted(webViewId: _webViewId!, progress: _progress!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ProgressChanged',
      );
    }
    final map = <String, Object?>{'kind': 'progress_changed'};
    map['webViewId'] = this.webViewId;
    map['progress'] = this.progress;
    return map;
  }

  static ZorphyBoundaryResult<ProgressChanged> fromJson(
    Map<String, dynamic> json,
  ) {
    return ProgressChanged.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ProgressChanged].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ProgressChanged, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ProgressChanged, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      progressPointer => ZorphyLens<ProgressChanged, Object?>(
        path: progressPointer,
        get: (root) => root.progress,
        set: (root, value) => root.copyWith(progress: value as double),
      ),
      _ => null,
    };
  }
}

abstract interface class ProgressChangedCopyWith {
  ProgressChanged call({String? webViewId, double? progress});
}

final class _ProgressChangedCopyWith implements ProgressChangedCopyWith {
  const _ProgressChangedCopyWith(this._value);

  final ProgressChanged _value;

  @override
  ProgressChanged call({Object? webViewId, Object? progress}) {
    _value;
    return ProgressChanged.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      progress: progress == null ? _value.progress : progress as double,
    );
  }
}

final class LoadStopped extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const LoadStopped.fromTrusted({
    required this.webViewId,
    this.url,
    this.title,
  });

  final String webViewId;

  final Uri? url;

  final String? title;

  static const LoadStoppedLenses lenses = LoadStoppedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String urlPointer = '/url';

  static const String titlePointer = '/title';

  LoadStoppedCopyWith get copyWith => _LoadStoppedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LoadStopped &&
        this.webViewId == other.webViewId &&
        this.url == other.url &&
        this.title == other.title;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, url, title]);

  @override
  String toString() =>
      'LoadStopped(webViewId: ${webViewId}, url: ${url}, title: ${title})';

  static ZorphyBoundaryResult<LoadStopped> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<LoadStopped>(
        targetType: 'LoadStopped',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'url', 'title', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_url = rawMap['url'];
    Uri? _url;
    if (raw_url != null) {
      _url = _boundaryUri(raw_url, urlPointer, violations);
    }
    final Object? raw_title = rawMap['title'];
    String? _title;
    if (raw_title != null) {
      _title = _boundaryAs<String>(raw_title, titlePointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<LoadStopped>(
        targetType: 'LoadStopped',
        violations: violations,
      );
    }
    return BoundaryOk<LoadStopped>(
      LoadStopped.fromTrusted(webViewId: _webViewId!, url: _url, title: _title),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding LoadStopped',
      );
    }
    final map = <String, Object?>{'kind': 'load_stopped'};
    map['webViewId'] = this.webViewId;
    final _url = this.url;
    if (_url != null) {
      map['url'] = _url.toString();
    }
    final _title = this.title;
    if (_title != null) {
      map['title'] = _title;
    }
    return map;
  }

  static ZorphyBoundaryResult<LoadStopped> fromJson(Map<String, dynamic> json) {
    return LoadStopped.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [LoadStopped].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<LoadStopped, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<LoadStopped, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      urlPointer => ZorphyLens<LoadStopped, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as Uri?),
      ),
      titlePointer => ZorphyLens<LoadStopped, Object?>(
        path: titlePointer,
        get: (root) => root.title,
        set: (root, value) => root.copyWith(title: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class LoadStoppedCopyWith {
  LoadStopped call({
    String? webViewId,
    Object? url = _sentinel,
    Object? title = _sentinel,
  });
}

final class _LoadStoppedCopyWith implements LoadStoppedCopyWith {
  const _LoadStoppedCopyWith(this._value);

  final LoadStopped _value;

  @override
  LoadStopped call({
    Object? webViewId,
    Object? url = _sentinel,
    Object? title = _sentinel,
  }) {
    _value;
    return LoadStopped.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      url: _zorphyCopyWithIdentical(url, _sentinel) ? _value.url : url as Uri?,
      title: _zorphyCopyWithIdentical(title, _sentinel)
          ? _value.title
          : title as String?,
    );
  }
}

final class LoadFailed extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const LoadFailed.fromTrusted({
    required this.webViewId,
    required this.code,
    required this.message,
    this.statusCode,
    this.isMainFrame,
  });

  final String webViewId;

  final String code;

  final String message;

  final int? statusCode;

  final bool? isMainFrame;

  static const LoadFailedLenses lenses = LoadFailedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String codePointer = '/code';

  static const String messagePointer = '/message';

  static const String statusCodePointer = '/statusCode';

  static const String isMainFramePointer = '/isMainFrame';

  LoadFailedCopyWith get copyWith => _LoadFailedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LoadFailed &&
        this.webViewId == other.webViewId &&
        this.code == other.code &&
        this.message == other.message &&
        this.statusCode == other.statusCode &&
        this.isMainFrame == other.isMainFrame;
  }

  @override
  int get hashCode =>
      Object.hashAll([webViewId, code, message, statusCode, isMainFrame]);

  @override
  String toString() =>
      'LoadFailed(webViewId: ${webViewId}, code: ${code}, message: ${message}, statusCode: ${statusCode}, isMainFrame: ${isMainFrame})';

  static ZorphyBoundaryResult<LoadFailed> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<LoadFailed>(
        targetType: 'LoadFailed',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'code',
          'message',
          'statusCode',
          'isMainFrame',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_code = rawMap['code'];
    final String? _code = _boundaryAs<String>(
      raw_code,
      codePointer,
      violations,
    );
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    final Object? raw_statusCode = rawMap['statusCode'];
    int? _statusCode;
    if (raw_statusCode != null) {
      _statusCode = _boundaryAs<int>(
        raw_statusCode,
        statusCodePointer,
        violations,
      );
    }
    final Object? raw_isMainFrame = rawMap['isMainFrame'];
    bool? _isMainFrame;
    if (raw_isMainFrame != null) {
      _isMainFrame = _boundaryAs<bool>(
        raw_isMainFrame,
        isMainFramePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<LoadFailed>(
        targetType: 'LoadFailed',
        violations: violations,
      );
    }
    return BoundaryOk<LoadFailed>(
      LoadFailed.fromTrusted(
        webViewId: _webViewId!,
        code: _code!,
        message: _message!,
        statusCode: _statusCode,
        isMainFrame: _isMainFrame,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding LoadFailed',
      );
    }
    final map = <String, Object?>{'kind': 'load_failed'};
    map['webViewId'] = this.webViewId;
    map['code'] = this.code;
    map['message'] = this.message;
    final _statusCode = this.statusCode;
    if (_statusCode != null) {
      map['statusCode'] = _statusCode;
    }
    final _isMainFrame = this.isMainFrame;
    if (_isMainFrame != null) {
      map['isMainFrame'] = _isMainFrame;
    }
    return map;
  }

  static ZorphyBoundaryResult<LoadFailed> fromJson(Map<String, dynamic> json) {
    return LoadFailed.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [LoadFailed].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<LoadFailed, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<LoadFailed, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      codePointer => ZorphyLens<LoadFailed, Object?>(
        path: codePointer,
        get: (root) => root.code,
        set: (root, value) => root.copyWith(code: value as String),
      ),
      messagePointer => ZorphyLens<LoadFailed, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      statusCodePointer => ZorphyLens<LoadFailed, Object?>(
        path: statusCodePointer,
        get: (root) => root.statusCode,
        set: (root, value) => root.copyWith(statusCode: value as int?),
      ),
      isMainFramePointer => ZorphyLens<LoadFailed, Object?>(
        path: isMainFramePointer,
        get: (root) => root.isMainFrame,
        set: (root, value) => root.copyWith(isMainFrame: value as bool?),
      ),
      _ => null,
    };
  }
}

abstract interface class LoadFailedCopyWith {
  LoadFailed call({
    String? webViewId,
    String? code,
    String? message,
    Object? statusCode = _sentinel,
    Object? isMainFrame = _sentinel,
  });
}

final class _LoadFailedCopyWith implements LoadFailedCopyWith {
  const _LoadFailedCopyWith(this._value);

  final LoadFailed _value;

  @override
  LoadFailed call({
    Object? webViewId,
    Object? code,
    Object? message,
    Object? statusCode = _sentinel,
    Object? isMainFrame = _sentinel,
  }) {
    _value;
    return LoadFailed.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      code: code == null ? _value.code : code as String,
      message: message == null ? _value.message : message as String,
      statusCode: _zorphyCopyWithIdentical(statusCode, _sentinel)
          ? _value.statusCode
          : statusCode as int?,
      isMainFrame: _zorphyCopyWithIdentical(isMainFrame, _sentinel)
          ? _value.isMainFrame
          : isMainFrame as bool?,
    );
  }
}

final class NavigationStateChanged extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const NavigationStateChanged.fromTrusted({
    required this.webViewId,
    required this.state,
  });

  final String webViewId;

  final NavigationState state;

  static const NavigationStateChangedLenses lenses =
      NavigationStateChangedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String statePointer = '/state';

  NavigationStateChangedCopyWith get copyWith =>
      _NavigationStateChangedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NavigationStateChanged &&
        this.webViewId == other.webViewId &&
        this.state == other.state;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, state]);

  @override
  String toString() =>
      'NavigationStateChanged(webViewId: ${webViewId}, state: ${state})';

  static ZorphyBoundaryResult<NavigationStateChanged> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<NavigationStateChanged>(
        targetType: 'NavigationStateChanged',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'state', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_state = rawMap['state'];
    NavigationState? _state;
    final map_state = _boundaryObject(raw_state, statePointer, violations);
    if (map_state != null) {
      NavigationState.fromWire(
        map_state,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _state = value;
        },
        (error) =>
            violations.addAll(_boundaryPrefix(error.violations, statePointer)),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<NavigationStateChanged>(
        targetType: 'NavigationStateChanged',
        violations: violations,
      );
    }
    return BoundaryOk<NavigationStateChanged>(
      NavigationStateChanged.fromTrusted(
        webViewId: _webViewId!,
        state: _state!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NavigationStateChanged',
      );
    }
    final map = <String, Object?>{'kind': 'navigation_state_changed'};
    map['webViewId'] = this.webViewId;
    map['state'] = this.state.toWire(depth: depth + 1, maxDepth: maxDepth);
    return map;
  }

  static ZorphyBoundaryResult<NavigationStateChanged> fromJson(
    Map<String, dynamic> json,
  ) {
    return NavigationStateChanged.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NavigationStateChanged].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NavigationStateChanged, Object?>? resolvePath(
    String pointer,
  ) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/state/')) {
        final nested = NavigationState.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<NavigationStateChanged, NavigationState>(
          path: statePointer,
          get: (root) => root.state,
          set: (root, value) => root.copyWith(state: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<NavigationStateChanged, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      statePointer => ZorphyLens<NavigationStateChanged, Object?>(
        path: statePointer,
        get: (root) => root.state,
        set: (root, value) => root.copyWith(state: value as NavigationState),
      ),
      _ => null,
    };
  }
}

abstract interface class NavigationStateChangedCopyWith {
  NavigationStateChanged call({String? webViewId, NavigationState? state});
}

final class _NavigationStateChangedCopyWith
    implements NavigationStateChangedCopyWith {
  const _NavigationStateChangedCopyWith(this._value);

  final NavigationStateChanged _value;

  @override
  NavigationStateChanged call({Object? webViewId, Object? state}) {
    _value;
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      state: state == null ? _value.state : state as NavigationState,
    );
  }
}

final class BridgeMessageReceived extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const BridgeMessageReceived.fromTrusted({
    required this.webViewId,
    required this.messageId,
    required this.handler,
    required this.payloadJson,
    required this.origin,
  });

  final String webViewId;

  final String messageId;

  final String handler;

  final String payloadJson;

  final String origin;

  static const BridgeMessageReceivedLenses lenses =
      BridgeMessageReceivedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String messageIdPointer = '/messageId';

  static const String handlerPointer = '/handler';

  static const String payloadJsonPointer = '/payloadJson';

  static const String originPointer = '/origin';

  BridgeMessageReceivedCopyWith get copyWith =>
      _BridgeMessageReceivedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BridgeMessageReceived &&
        this.webViewId == other.webViewId &&
        this.messageId == other.messageId &&
        this.handler == other.handler &&
        this.payloadJson == other.payloadJson &&
        this.origin == other.origin;
  }

  @override
  int get hashCode =>
      Object.hashAll([webViewId, messageId, handler, payloadJson, origin]);

  @override
  String toString() =>
      'BridgeMessageReceived(webViewId: ${webViewId}, messageId: ${messageId}, handler: ${handler}, payloadJson: ${payloadJson}, origin: ${origin})';

  static ZorphyBoundaryResult<BridgeMessageReceived> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<BridgeMessageReceived>(
        targetType: 'BridgeMessageReceived',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'messageId',
          'handler',
          'payloadJson',
          'origin',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_messageId = rawMap['messageId'];
    final String? _messageId = _boundaryAs<String>(
      raw_messageId,
      messageIdPointer,
      violations,
    );
    final Object? raw_handler = rawMap['handler'];
    final String? _handler = _boundaryAs<String>(
      raw_handler,
      handlerPointer,
      violations,
    );
    final Object? raw_payloadJson = rawMap['payloadJson'];
    final String? _payloadJson = _boundaryAs<String>(
      raw_payloadJson,
      payloadJsonPointer,
      violations,
    );
    final Object? raw_origin = rawMap['origin'];
    final String? _origin = _boundaryAs<String>(
      raw_origin,
      originPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<BridgeMessageReceived>(
        targetType: 'BridgeMessageReceived',
        violations: violations,
      );
    }
    return BoundaryOk<BridgeMessageReceived>(
      BridgeMessageReceived.fromTrusted(
        webViewId: _webViewId!,
        messageId: _messageId!,
        handler: _handler!,
        payloadJson: _payloadJson!,
        origin: _origin!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding BridgeMessageReceived',
      );
    }
    final map = <String, Object?>{'kind': 'bridge_message_received'};
    map['webViewId'] = this.webViewId;
    map['messageId'] = this.messageId;
    map['handler'] = this.handler;
    map['payloadJson'] = this.payloadJson;
    map['origin'] = this.origin;
    return map;
  }

  static ZorphyBoundaryResult<BridgeMessageReceived> fromJson(
    Map<String, dynamic> json,
  ) {
    return BridgeMessageReceived.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [BridgeMessageReceived].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<BridgeMessageReceived, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<BridgeMessageReceived, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      messageIdPointer => ZorphyLens<BridgeMessageReceived, Object?>(
        path: messageIdPointer,
        get: (root) => root.messageId,
        set: (root, value) => root.copyWith(messageId: value as String),
      ),
      handlerPointer => ZorphyLens<BridgeMessageReceived, Object?>(
        path: handlerPointer,
        get: (root) => root.handler,
        set: (root, value) => root.copyWith(handler: value as String),
      ),
      payloadJsonPointer => ZorphyLens<BridgeMessageReceived, Object?>(
        path: payloadJsonPointer,
        get: (root) => root.payloadJson,
        set: (root, value) => root.copyWith(payloadJson: value as String),
      ),
      originPointer => ZorphyLens<BridgeMessageReceived, Object?>(
        path: originPointer,
        get: (root) => root.origin,
        set: (root, value) => root.copyWith(origin: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class BridgeMessageReceivedCopyWith {
  BridgeMessageReceived call({
    String? webViewId,
    String? messageId,
    String? handler,
    String? payloadJson,
    String? origin,
  });
}

final class _BridgeMessageReceivedCopyWith
    implements BridgeMessageReceivedCopyWith {
  const _BridgeMessageReceivedCopyWith(this._value);

  final BridgeMessageReceived _value;

  @override
  BridgeMessageReceived call({
    Object? webViewId,
    Object? messageId,
    Object? handler,
    Object? payloadJson,
    Object? origin,
  }) {
    _value;
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      messageId: messageId == null ? _value.messageId : messageId as String,
      handler: handler == null ? _value.handler : handler as String,
      payloadJson: payloadJson == null
          ? _value.payloadJson
          : payloadJson as String,
      origin: origin == null ? _value.origin : origin as String,
    );
  }
}

final class CaptureRecorded extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const CaptureRecorded.fromTrusted({
    required this.webViewId,
    required this.exchangeId,
  });

  final String webViewId;

  final String exchangeId;

  static const CaptureRecordedLenses lenses = CaptureRecordedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String exchangeIdPointer = '/exchangeId';

  CaptureRecordedCopyWith get copyWith => _CaptureRecordedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CaptureRecorded &&
        this.webViewId == other.webViewId &&
        this.exchangeId == other.exchangeId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, exchangeId]);

  @override
  String toString() =>
      'CaptureRecorded(webViewId: ${webViewId}, exchangeId: ${exchangeId})';

  static ZorphyBoundaryResult<CaptureRecorded> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<CaptureRecorded>(
        targetType: 'CaptureRecorded',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'exchangeId', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_exchangeId = rawMap['exchangeId'];
    final String? _exchangeId = _boundaryAs<String>(
      raw_exchangeId,
      exchangeIdPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<CaptureRecorded>(
        targetType: 'CaptureRecorded',
        violations: violations,
      );
    }
    return BoundaryOk<CaptureRecorded>(
      CaptureRecorded.fromTrusted(
        webViewId: _webViewId!,
        exchangeId: _exchangeId!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding CaptureRecorded',
      );
    }
    final map = <String, Object?>{'kind': 'capture_recorded'};
    map['webViewId'] = this.webViewId;
    map['exchangeId'] = this.exchangeId;
    return map;
  }

  static ZorphyBoundaryResult<CaptureRecorded> fromJson(
    Map<String, dynamic> json,
  ) {
    return CaptureRecorded.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CaptureRecorded].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CaptureRecorded, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<CaptureRecorded, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      exchangeIdPointer => ZorphyLens<CaptureRecorded, Object?>(
        path: exchangeIdPointer,
        get: (root) => root.exchangeId,
        set: (root, value) => root.copyWith(exchangeId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class CaptureRecordedCopyWith {
  CaptureRecorded call({String? webViewId, String? exchangeId});
}

final class _CaptureRecordedCopyWith implements CaptureRecordedCopyWith {
  const _CaptureRecordedCopyWith(this._value);

  final CaptureRecorded _value;

  @override
  CaptureRecorded call({Object? webViewId, Object? exchangeId}) {
    _value;
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      exchangeId: exchangeId == null ? _value.exchangeId : exchangeId as String,
    );
  }
}

final class Disposed extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const Disposed.fromTrusted({required this.webViewId});

  final String webViewId;

  static const DisposedLenses lenses = DisposedLenses();

  static const String webViewIdPointer = '/webViewId';

  DisposedCopyWith get copyWith => _DisposedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Disposed && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  @override
  String toString() => 'Disposed(webViewId: ${webViewId})';

  static ZorphyBoundaryResult<Disposed> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<Disposed>(
        targetType: 'Disposed',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<Disposed>(
        targetType: 'Disposed',
        violations: violations,
      );
    }
    return BoundaryOk<Disposed>(Disposed.fromTrusted(webViewId: _webViewId!));
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Disposed',
      );
    }
    final map = <String, Object?>{'kind': 'disposed'};
    map['webViewId'] = this.webViewId;
    return map;
  }

  static ZorphyBoundaryResult<Disposed> fromJson(Map<String, dynamic> json) {
    return Disposed.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Disposed].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Disposed, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<Disposed, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class DisposedCopyWith {
  Disposed call({String? webViewId});
}

final class _DisposedCopyWith implements DisposedCopyWith {
  const _DisposedCopyWith(this._value);

  final Disposed _value;

  @override
  Disposed call({Object? webViewId}) {
    _value;
    return Disposed.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

final class PageTitleChanged extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PageTitleChanged.fromTrusted({
    required this.webViewId,
    required this.title,
  });

  final String webViewId;

  final String title;

  static const PageTitleChangedLenses lenses = PageTitleChangedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String titlePointer = '/title';

  PageTitleChangedCopyWith get copyWith => _PageTitleChangedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PageTitleChanged &&
        this.webViewId == other.webViewId &&
        this.title == other.title;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, title]);

  @override
  String toString() =>
      'PageTitleChanged(webViewId: ${webViewId}, title: ${title})';

  static ZorphyBoundaryResult<PageTitleChanged> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<PageTitleChanged>(
        targetType: 'PageTitleChanged',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'title', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_title = rawMap['title'];
    final String? _title = _boundaryAs<String>(
      raw_title,
      titlePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PageTitleChanged>(
        targetType: 'PageTitleChanged',
        violations: violations,
      );
    }
    return BoundaryOk<PageTitleChanged>(
      PageTitleChanged.fromTrusted(webViewId: _webViewId!, title: _title!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PageTitleChanged',
      );
    }
    final map = <String, Object?>{'kind': 'page_title_changed'};
    map['webViewId'] = this.webViewId;
    map['title'] = this.title;
    return map;
  }

  static ZorphyBoundaryResult<PageTitleChanged> fromJson(
    Map<String, dynamic> json,
  ) {
    return PageTitleChanged.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PageTitleChanged].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PageTitleChanged, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<PageTitleChanged, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      titlePointer => ZorphyLens<PageTitleChanged, Object?>(
        path: titlePointer,
        get: (root) => root.title,
        set: (root, value) => root.copyWith(title: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class PageTitleChangedCopyWith {
  PageTitleChanged call({String? webViewId, String? title});
}

final class _PageTitleChangedCopyWith implements PageTitleChangedCopyWith {
  const _PageTitleChangedCopyWith(this._value);

  final PageTitleChanged _value;

  @override
  PageTitleChanged call({Object? webViewId, Object? title}) {
    _value;
    return PageTitleChanged.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      title: title == null ? _value.title : title as String,
    );
  }
}

final class PageUrlChanged extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PageUrlChanged.fromTrusted({
    required this.webViewId,
    required this.url,
  });

  final String webViewId;

  final Uri url;

  static const PageUrlChangedLenses lenses = PageUrlChangedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String urlPointer = '/url';

  PageUrlChangedCopyWith get copyWith => _PageUrlChangedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PageUrlChanged &&
        this.webViewId == other.webViewId &&
        this.url == other.url;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, url]);

  @override
  String toString() => 'PageUrlChanged(webViewId: ${webViewId}, url: ${url})';

  static ZorphyBoundaryResult<PageUrlChanged> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<PageUrlChanged>(
        targetType: 'PageUrlChanged',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'url', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_url = rawMap['url'];
    final Uri? _url = _boundaryUri(raw_url, urlPointer, violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<PageUrlChanged>(
        targetType: 'PageUrlChanged',
        violations: violations,
      );
    }
    return BoundaryOk<PageUrlChanged>(
      PageUrlChanged.fromTrusted(webViewId: _webViewId!, url: _url!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PageUrlChanged',
      );
    }
    final map = <String, Object?>{'kind': 'page_url_changed'};
    map['webViewId'] = this.webViewId;
    map['url'] = this.url.toString();
    return map;
  }

  static ZorphyBoundaryResult<PageUrlChanged> fromJson(
    Map<String, dynamic> json,
  ) {
    return PageUrlChanged.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PageUrlChanged].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PageUrlChanged, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<PageUrlChanged, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      urlPointer => ZorphyLens<PageUrlChanged, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as Uri),
      ),
      _ => null,
    };
  }
}

abstract interface class PageUrlChangedCopyWith {
  PageUrlChanged call({String? webViewId, Uri? url});
}

final class _PageUrlChangedCopyWith implements PageUrlChangedCopyWith {
  const _PageUrlChangedCopyWith(this._value);

  final PageUrlChanged _value;

  @override
  PageUrlChanged call({Object? webViewId, Object? url}) {
    _value;
    return PageUrlChanged.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      url: url == null ? _value.url : url as Uri,
    );
  }
}

final class HistoryChanged extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const HistoryChanged.fromTrusted({
    required this.webViewId,
    required this.canGoBack,
    required this.canGoForward,
  });

  final String webViewId;

  final bool canGoBack;

  final bool canGoForward;

  static const HistoryChangedLenses lenses = HistoryChangedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String canGoBackPointer = '/canGoBack';

  static const String canGoForwardPointer = '/canGoForward';

  HistoryChangedCopyWith get copyWith => _HistoryChangedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HistoryChanged &&
        this.webViewId == other.webViewId &&
        this.canGoBack == other.canGoBack &&
        this.canGoForward == other.canGoForward;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, canGoBack, canGoForward]);

  @override
  String toString() =>
      'HistoryChanged(webViewId: ${webViewId}, canGoBack: ${canGoBack}, canGoForward: ${canGoForward})';

  static ZorphyBoundaryResult<HistoryChanged> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<HistoryChanged>(
        targetType: 'HistoryChanged',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'canGoBack',
          'canGoForward',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_canGoBack = rawMap['canGoBack'];
    final bool? _canGoBack = _boundaryAs<bool>(
      raw_canGoBack,
      canGoBackPointer,
      violations,
    );
    final Object? raw_canGoForward = rawMap['canGoForward'];
    final bool? _canGoForward = _boundaryAs<bool>(
      raw_canGoForward,
      canGoForwardPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<HistoryChanged>(
        targetType: 'HistoryChanged',
        violations: violations,
      );
    }
    return BoundaryOk<HistoryChanged>(
      HistoryChanged.fromTrusted(
        webViewId: _webViewId!,
        canGoBack: _canGoBack!,
        canGoForward: _canGoForward!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding HistoryChanged',
      );
    }
    final map = <String, Object?>{'kind': 'history_changed'};
    map['webViewId'] = this.webViewId;
    map['canGoBack'] = this.canGoBack;
    map['canGoForward'] = this.canGoForward;
    return map;
  }

  static ZorphyBoundaryResult<HistoryChanged> fromJson(
    Map<String, dynamic> json,
  ) {
    return HistoryChanged.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [HistoryChanged].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<HistoryChanged, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<HistoryChanged, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      canGoBackPointer => ZorphyLens<HistoryChanged, Object?>(
        path: canGoBackPointer,
        get: (root) => root.canGoBack,
        set: (root, value) => root.copyWith(canGoBack: value as bool),
      ),
      canGoForwardPointer => ZorphyLens<HistoryChanged, Object?>(
        path: canGoForwardPointer,
        get: (root) => root.canGoForward,
        set: (root, value) => root.copyWith(canGoForward: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class HistoryChangedCopyWith {
  HistoryChanged call({String? webViewId, bool? canGoBack, bool? canGoForward});
}

final class _HistoryChangedCopyWith implements HistoryChangedCopyWith {
  const _HistoryChangedCopyWith(this._value);

  final HistoryChanged _value;

  @override
  HistoryChanged call({
    Object? webViewId,
    Object? canGoBack,
    Object? canGoForward,
  }) {
    _value;
    return HistoryChanged.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      canGoBack: canGoBack == null ? _value.canGoBack : canGoBack as bool,
      canGoForward: canGoForward == null
          ? _value.canGoForward
          : canGoForward as bool,
    );
  }
}

final class WebMessageReceived extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const WebMessageReceived.fromTrusted({
    required this.webViewId,
    required this.message,
  });

  final String webViewId;

  final WebMessage message;

  static const WebMessageReceivedLenses lenses = WebMessageReceivedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String messagePointer = '/message';

  WebMessageReceivedCopyWith get copyWith => _WebMessageReceivedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebMessageReceived &&
        this.webViewId == other.webViewId &&
        this.message == other.message;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, message]);

  @override
  String toString() =>
      'WebMessageReceived(webViewId: ${webViewId}, message: ${message})';

  static ZorphyBoundaryResult<WebMessageReceived> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<WebMessageReceived>(
        targetType: 'WebMessageReceived',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'message', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_message = rawMap['message'];
    WebMessage? _message;
    final map_message = _boundaryObject(
      raw_message,
      messagePointer,
      violations,
    );
    if (map_message != null) {
      WebMessage.fromWire(
        map_message,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _message = value;
        },
        (error) => violations.addAll(
          _boundaryPrefix(error.violations, messagePointer),
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebMessageReceived>(
        targetType: 'WebMessageReceived',
        violations: violations,
      );
    }
    return BoundaryOk<WebMessageReceived>(
      WebMessageReceived.fromTrusted(
        webViewId: _webViewId!,
        message: _message!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebMessageReceived',
      );
    }
    final map = <String, Object?>{'kind': 'web_message_received'};
    map['webViewId'] = this.webViewId;
    map['message'] = this.message.toWire(depth: depth + 1, maxDepth: maxDepth);
    return map;
  }

  static ZorphyBoundaryResult<WebMessageReceived> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebMessageReceived.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebMessageReceived].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebMessageReceived, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/message/')) {
        final nested = WebMessage.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<WebMessageReceived, WebMessage>(
          path: messagePointer,
          get: (root) => root.message,
          set: (root, value) => root.copyWith(message: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<WebMessageReceived, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      messagePointer => ZorphyLens<WebMessageReceived, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as WebMessage),
      ),
      _ => null,
    };
  }
}

abstract interface class WebMessageReceivedCopyWith {
  WebMessageReceived call({String? webViewId, WebMessage? message});
}

final class _WebMessageReceivedCopyWith implements WebMessageReceivedCopyWith {
  const _WebMessageReceivedCopyWith(this._value);

  final WebMessageReceived _value;

  @override
  WebMessageReceived call({Object? webViewId, Object? message}) {
    _value;
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      message: message == null ? _value.message : message as WebMessage,
    );
  }
}

final class PrintJobStateChanged extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PrintJobStateChanged.fromTrusted({
    required this.webViewId,
    required this.jobId,
    required this.state,
  });

  final String webViewId;

  final String jobId;

  final PrintJobState state;

  static const PrintJobStateChangedLenses lenses = PrintJobStateChangedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String jobIdPointer = '/jobId';

  static const String statePointer = '/state';

  PrintJobStateChangedCopyWith get copyWith =>
      _PrintJobStateChangedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJobStateChanged &&
        this.webViewId == other.webViewId &&
        this.jobId == other.jobId &&
        this.state == other.state;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, jobId, state]);

  @override
  String toString() =>
      'PrintJobStateChanged(webViewId: ${webViewId}, jobId: ${jobId}, state: ${state})';

  static ZorphyBoundaryResult<PrintJobStateChanged> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<PrintJobStateChanged>(
        targetType: 'PrintJobStateChanged',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'jobId', 'state', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_jobId = rawMap['jobId'];
    final String? _jobId = _boundaryAs<String>(
      raw_jobId,
      jobIdPointer,
      violations,
    );
    final Object? raw_state = rawMap['state'];
    PrintJobState? _state;
    final map_state = _boundaryObject(raw_state, statePointer, violations);
    if (map_state != null) {
      PrintJobState.fromWire(
        map_state,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _state = value;
        },
        (error) =>
            violations.addAll(_boundaryPrefix(error.violations, statePointer)),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobStateChanged>(
        targetType: 'PrintJobStateChanged',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobStateChanged>(
      PrintJobStateChanged.fromTrusted(
        webViewId: _webViewId!,
        jobId: _jobId!,
        state: _state!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJobStateChanged',
      );
    }
    final map = <String, Object?>{'kind': 'print_job_state_changed'};
    map['webViewId'] = this.webViewId;
    map['jobId'] = this.jobId;
    map['state'] = this.state.toWire(depth: depth + 1, maxDepth: maxDepth);
    return map;
  }

  static ZorphyBoundaryResult<PrintJobStateChanged> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintJobStateChanged.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJobStateChanged].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJobStateChanged, Object?>? resolvePath(
    String pointer,
  ) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/state/')) {
        final nested = PrintJobState.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<PrintJobStateChanged, PrintJobState>(
          path: statePointer,
          get: (root) => root.state,
          set: (root, value) => root.copyWith(state: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<PrintJobStateChanged, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      jobIdPointer => ZorphyLens<PrintJobStateChanged, Object?>(
        path: jobIdPointer,
        get: (root) => root.jobId,
        set: (root, value) => root.copyWith(jobId: value as String),
      ),
      statePointer => ZorphyLens<PrintJobStateChanged, Object?>(
        path: statePointer,
        get: (root) => root.state,
        set: (root, value) => root.copyWith(state: value as PrintJobState),
      ),
      _ => null,
    };
  }
}

abstract interface class PrintJobStateChangedCopyWith {
  PrintJobStateChanged call({
    String? webViewId,
    String? jobId,
    PrintJobState? state,
  });
}

final class _PrintJobStateChangedCopyWith
    implements PrintJobStateChangedCopyWith {
  const _PrintJobStateChangedCopyWith(this._value);

  final PrintJobStateChanged _value;

  @override
  PrintJobStateChanged call({Object? webViewId, Object? jobId, Object? state}) {
    _value;
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      jobId: jobId == null ? _value.jobId : jobId as String,
      state: state == null ? _value.state : state as PrintJobState,
    );
  }
}

final class MediaCaptureStateChanged extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const MediaCaptureStateChanged.fromTrusted({
    required this.webViewId,
    required this.state,
  });

  final String webViewId;

  final MediaCaptureState state;

  static const MediaCaptureStateChangedLenses lenses =
      MediaCaptureStateChangedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String statePointer = '/state';

  MediaCaptureStateChangedCopyWith get copyWith =>
      _MediaCaptureStateChangedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MediaCaptureStateChanged &&
        this.webViewId == other.webViewId &&
        this.state == other.state;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, state]);

  @override
  String toString() =>
      'MediaCaptureStateChanged(webViewId: ${webViewId}, state: ${state})';

  static ZorphyBoundaryResult<MediaCaptureStateChanged> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<MediaCaptureStateChanged>(
        targetType: 'MediaCaptureStateChanged',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'state', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_state = rawMap['state'];
    MediaCaptureState? _state;
    final map_state = _boundaryObject(raw_state, statePointer, violations);
    if (map_state != null) {
      MediaCaptureState.fromWire(
        map_state,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _state = value;
        },
        (error) =>
            violations.addAll(_boundaryPrefix(error.violations, statePointer)),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<MediaCaptureStateChanged>(
        targetType: 'MediaCaptureStateChanged',
        violations: violations,
      );
    }
    return BoundaryOk<MediaCaptureStateChanged>(
      MediaCaptureStateChanged.fromTrusted(
        webViewId: _webViewId!,
        state: _state!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding MediaCaptureStateChanged',
      );
    }
    final map = <String, Object?>{'kind': 'media_capture_state_changed'};
    map['webViewId'] = this.webViewId;
    map['state'] = this.state.toWire(depth: depth + 1, maxDepth: maxDepth);
    return map;
  }

  static ZorphyBoundaryResult<MediaCaptureStateChanged> fromJson(
    Map<String, dynamic> json,
  ) {
    return MediaCaptureStateChanged.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [MediaCaptureStateChanged].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<MediaCaptureStateChanged, Object?>? resolvePath(
    String pointer,
  ) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/state/')) {
        final nested = MediaCaptureState.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<MediaCaptureStateChanged, MediaCaptureState>(
          path: statePointer,
          get: (root) => root.state,
          set: (root, value) => root.copyWith(state: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<MediaCaptureStateChanged, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      statePointer => ZorphyLens<MediaCaptureStateChanged, Object?>(
        path: statePointer,
        get: (root) => root.state,
        set: (root, value) => root.copyWith(state: value as MediaCaptureState),
      ),
      _ => null,
    };
  }
}

abstract interface class MediaCaptureStateChangedCopyWith {
  MediaCaptureStateChanged call({String? webViewId, MediaCaptureState? state});
}

final class _MediaCaptureStateChangedCopyWith
    implements MediaCaptureStateChangedCopyWith {
  const _MediaCaptureStateChangedCopyWith(this._value);

  final MediaCaptureStateChanged _value;

  @override
  MediaCaptureStateChanged call({Object? webViewId, Object? state}) {
    _value;
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      state: state == null ? _value.state : state as MediaCaptureState,
    );
  }
}

final class PasskeyRequested extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PasskeyRequested.fromTrusted({
    required this.webViewId,
    required this.request,
  });

  final String webViewId;

  final PasskeyRequest request;

  static const PasskeyRequestedLenses lenses = PasskeyRequestedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String requestPointer = '/request';

  PasskeyRequestedCopyWith get copyWith => _PasskeyRequestedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PasskeyRequested &&
        this.webViewId == other.webViewId &&
        this.request == other.request;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, request]);

  @override
  String toString() =>
      'PasskeyRequested(webViewId: ${webViewId}, request: ${request})';

  static ZorphyBoundaryResult<PasskeyRequested> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<PasskeyRequested>(
        targetType: 'PasskeyRequested',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'request', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_request = rawMap['request'];
    PasskeyRequest? _request;
    final map_request = _boundaryObject(
      raw_request,
      requestPointer,
      violations,
    );
    if (map_request != null) {
      PasskeyRequest.fromWire(
        map_request,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _request = value;
        },
        (error) => violations.addAll(
          _boundaryPrefix(error.violations, requestPointer),
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PasskeyRequested>(
        targetType: 'PasskeyRequested',
        violations: violations,
      );
    }
    return BoundaryOk<PasskeyRequested>(
      PasskeyRequested.fromTrusted(webViewId: _webViewId!, request: _request!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PasskeyRequested',
      );
    }
    final map = <String, Object?>{'kind': 'passkey_requested'};
    map['webViewId'] = this.webViewId;
    map['request'] = this.request.toWire(depth: depth + 1, maxDepth: maxDepth);
    return map;
  }

  static ZorphyBoundaryResult<PasskeyRequested> fromJson(
    Map<String, dynamic> json,
  ) {
    return PasskeyRequested.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PasskeyRequested].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PasskeyRequested, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/request/')) {
        final nested = PasskeyRequest.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<PasskeyRequested, PasskeyRequest>(
          path: requestPointer,
          get: (root) => root.request,
          set: (root, value) => root.copyWith(request: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<PasskeyRequested, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      requestPointer => ZorphyLens<PasskeyRequested, Object?>(
        path: requestPointer,
        get: (root) => root.request,
        set: (root, value) => root.copyWith(request: value as PasskeyRequest),
      ),
      _ => null,
    };
  }
}

abstract interface class PasskeyRequestedCopyWith {
  PasskeyRequested call({String? webViewId, PasskeyRequest? request});
}

final class _PasskeyRequestedCopyWith implements PasskeyRequestedCopyWith {
  const _PasskeyRequestedCopyWith(this._value);

  final PasskeyRequested _value;

  @override
  PasskeyRequested call({Object? webViewId, Object? request}) {
    _value;
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      request: request == null ? _value.request : request as PasskeyRequest,
    );
  }
}

final class NotificationPermissionRequested extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const NotificationPermissionRequested.fromTrusted({
    required this.webViewId,
    required this.requestId,
  });

  final String webViewId;

  final String requestId;

  static const NotificationPermissionRequestedLenses lenses =
      NotificationPermissionRequestedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String requestIdPointer = '/requestId';

  NotificationPermissionRequestedCopyWith get copyWith =>
      _NotificationPermissionRequestedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NotificationPermissionRequested &&
        this.webViewId == other.webViewId &&
        this.requestId == other.requestId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, requestId]);

  @override
  String toString() =>
      'NotificationPermissionRequested(webViewId: ${webViewId}, requestId: ${requestId})';

  static ZorphyBoundaryResult<NotificationPermissionRequested> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<NotificationPermissionRequested>(
        targetType: 'NotificationPermissionRequested',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'requestId', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_requestId = rawMap['requestId'];
    final String? _requestId = _boundaryAs<String>(
      raw_requestId,
      requestIdPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<NotificationPermissionRequested>(
        targetType: 'NotificationPermissionRequested',
        violations: violations,
      );
    }
    return BoundaryOk<NotificationPermissionRequested>(
      NotificationPermissionRequested.fromTrusted(
        webViewId: _webViewId!,
        requestId: _requestId!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NotificationPermissionRequested',
      );
    }
    final map = <String, Object?>{'kind': 'notification_permission_requested'};
    map['webViewId'] = this.webViewId;
    map['requestId'] = this.requestId;
    return map;
  }

  static ZorphyBoundaryResult<NotificationPermissionRequested> fromJson(
    Map<String, dynamic> json,
  ) {
    return NotificationPermissionRequested.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NotificationPermissionRequested].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NotificationPermissionRequested, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<NotificationPermissionRequested, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      requestIdPointer => ZorphyLens<NotificationPermissionRequested, Object?>(
        path: requestIdPointer,
        get: (root) => root.requestId,
        set: (root, value) => root.copyWith(requestId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class NotificationPermissionRequestedCopyWith {
  NotificationPermissionRequested call({String? webViewId, String? requestId});
}

final class _NotificationPermissionRequestedCopyWith
    implements NotificationPermissionRequestedCopyWith {
  const _NotificationPermissionRequestedCopyWith(this._value);

  final NotificationPermissionRequested _value;

  @override
  NotificationPermissionRequested call({Object? webViewId, Object? requestId}) {
    _value;
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      requestId: requestId == null ? _value.requestId : requestId as String,
    );
  }
}

final class NotificationClicked extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const NotificationClicked.fromTrusted({
    required this.webViewId,
    required this.notification,
  });

  final String webViewId;

  final WebNotification notification;

  static const NotificationClickedLenses lenses = NotificationClickedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String notificationPointer = '/notification';

  NotificationClickedCopyWith get copyWith =>
      _NotificationClickedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NotificationClicked &&
        this.webViewId == other.webViewId &&
        this.notification == other.notification;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, notification]);

  @override
  String toString() =>
      'NotificationClicked(webViewId: ${webViewId}, notification: ${notification})';

  static ZorphyBoundaryResult<NotificationClicked> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<NotificationClicked>(
        targetType: 'NotificationClicked',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'notification', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_notification = rawMap['notification'];
    WebNotification? _notification;
    final map_notification = _boundaryObject(
      raw_notification,
      notificationPointer,
      violations,
    );
    if (map_notification != null) {
      WebNotification.fromWire(
        map_notification,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _notification = value;
        },
        (error) => violations.addAll(
          _boundaryPrefix(error.violations, notificationPointer),
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<NotificationClicked>(
        targetType: 'NotificationClicked',
        violations: violations,
      );
    }
    return BoundaryOk<NotificationClicked>(
      NotificationClicked.fromTrusted(
        webViewId: _webViewId!,
        notification: _notification!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NotificationClicked',
      );
    }
    final map = <String, Object?>{'kind': 'notification_clicked'};
    map['webViewId'] = this.webViewId;
    map['notification'] = this.notification.toWire(
      depth: depth + 1,
      maxDepth: maxDepth,
    );
    return map;
  }

  static ZorphyBoundaryResult<NotificationClicked> fromJson(
    Map<String, dynamic> json,
  ) {
    return NotificationClicked.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NotificationClicked].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NotificationClicked, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/notification/')) {
        final nested = WebNotification.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<NotificationClicked, WebNotification>(
          path: notificationPointer,
          get: (root) => root.notification,
          set: (root, value) => root.copyWith(notification: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<NotificationClicked, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      notificationPointer => ZorphyLens<NotificationClicked, Object?>(
        path: notificationPointer,
        get: (root) => root.notification,
        set: (root, value) =>
            root.copyWith(notification: value as WebNotification),
      ),
      _ => null,
    };
  }
}

abstract interface class NotificationClickedCopyWith {
  NotificationClicked call({String? webViewId, WebNotification? notification});
}

final class _NotificationClickedCopyWith
    implements NotificationClickedCopyWith {
  const _NotificationClickedCopyWith(this._value);

  final NotificationClicked _value;

  @override
  NotificationClicked call({Object? webViewId, Object? notification}) {
    _value;
    return NotificationClicked.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      notification: notification == null
          ? _value.notification
          : notification as WebNotification,
    );
  }
}

final class JavaScriptDialogRequested extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const JavaScriptDialogRequested.fromTrusted({
    required this.webViewId,
    required this.requestId,
    required this.dialogKind,
    required this.message,
    required this.defaultText,
  });

  final String webViewId;

  final String requestId;

  final String dialogKind;

  final String message;

  final String defaultText;

  static const JavaScriptDialogRequestedLenses lenses =
      JavaScriptDialogRequestedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String requestIdPointer = '/requestId';

  static const String dialogKindPointer = '/dialogKind';

  static const String messagePointer = '/message';

  static const String defaultTextPointer = '/defaultText';

  JavaScriptDialogRequestedCopyWith get copyWith =>
      _JavaScriptDialogRequestedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JavaScriptDialogRequested &&
        this.webViewId == other.webViewId &&
        this.requestId == other.requestId &&
        this.dialogKind == other.dialogKind &&
        this.message == other.message &&
        this.defaultText == other.defaultText;
  }

  @override
  int get hashCode =>
      Object.hashAll([webViewId, requestId, dialogKind, message, defaultText]);

  @override
  String toString() =>
      'JavaScriptDialogRequested(webViewId: ${webViewId}, requestId: ${requestId}, dialogKind: ${dialogKind}, message: ${message}, defaultText: ${defaultText})';

  static ZorphyBoundaryResult<JavaScriptDialogRequested> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<JavaScriptDialogRequested>(
        targetType: 'JavaScriptDialogRequested',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'requestId',
          'dialogKind',
          'message',
          'defaultText',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_requestId = rawMap['requestId'];
    final String? _requestId = _boundaryAs<String>(
      raw_requestId,
      requestIdPointer,
      violations,
    );
    final Object? raw_dialogKind = rawMap['dialogKind'];
    final String? _dialogKind = _boundaryAs<String>(
      raw_dialogKind,
      dialogKindPointer,
      violations,
    );
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    final Object? raw_defaultText = rawMap['defaultText'];
    final String? _defaultText = _boundaryAs<String>(
      raw_defaultText,
      defaultTextPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<JavaScriptDialogRequested>(
        targetType: 'JavaScriptDialogRequested',
        violations: violations,
      );
    }
    return BoundaryOk<JavaScriptDialogRequested>(
      JavaScriptDialogRequested.fromTrusted(
        webViewId: _webViewId!,
        requestId: _requestId!,
        dialogKind: _dialogKind!,
        message: _message!,
        defaultText: _defaultText!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JavaScriptDialogRequested',
      );
    }
    final map = <String, Object?>{'kind': 'java_script_dialog_requested'};
    map['webViewId'] = this.webViewId;
    map['requestId'] = this.requestId;
    map['dialogKind'] = this.dialogKind;
    map['message'] = this.message;
    map['defaultText'] = this.defaultText;
    return map;
  }

  static ZorphyBoundaryResult<JavaScriptDialogRequested> fromJson(
    Map<String, dynamic> json,
  ) {
    return JavaScriptDialogRequested.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JavaScriptDialogRequested].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JavaScriptDialogRequested, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<JavaScriptDialogRequested, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      requestIdPointer => ZorphyLens<JavaScriptDialogRequested, Object?>(
        path: requestIdPointer,
        get: (root) => root.requestId,
        set: (root, value) => root.copyWith(requestId: value as String),
      ),
      dialogKindPointer => ZorphyLens<JavaScriptDialogRequested, Object?>(
        path: dialogKindPointer,
        get: (root) => root.dialogKind,
        set: (root, value) => root.copyWith(dialogKind: value as String),
      ),
      messagePointer => ZorphyLens<JavaScriptDialogRequested, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      defaultTextPointer => ZorphyLens<JavaScriptDialogRequested, Object?>(
        path: defaultTextPointer,
        get: (root) => root.defaultText,
        set: (root, value) => root.copyWith(defaultText: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class JavaScriptDialogRequestedCopyWith {
  JavaScriptDialogRequested call({
    String? webViewId,
    String? requestId,
    String? dialogKind,
    String? message,
    String? defaultText,
  });
}

final class _JavaScriptDialogRequestedCopyWith
    implements JavaScriptDialogRequestedCopyWith {
  const _JavaScriptDialogRequestedCopyWith(this._value);

  final JavaScriptDialogRequested _value;

  @override
  JavaScriptDialogRequested call({
    Object? webViewId,
    Object? requestId,
    Object? dialogKind,
    Object? message,
    Object? defaultText,
  }) {
    _value;
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      requestId: requestId == null ? _value.requestId : requestId as String,
      dialogKind: dialogKind == null ? _value.dialogKind : dialogKind as String,
      message: message == null ? _value.message : message as String,
      defaultText: defaultText == null
          ? _value.defaultText
          : defaultText as String,
    );
  }
}

final class ConsoleMessageLogged extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ConsoleMessageLogged.fromTrusted({
    required this.webViewId,
    required this.level,
    required this.text,
    required this.source,
  });

  final String webViewId;

  final String level;

  final String text;

  final String source;

  static const ConsoleMessageLoggedLenses lenses = ConsoleMessageLoggedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String levelPointer = '/level';

  static const String textPointer = '/text';

  static const String sourcePointer = '/source';

  ConsoleMessageLoggedCopyWith get copyWith =>
      _ConsoleMessageLoggedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ConsoleMessageLogged &&
        this.webViewId == other.webViewId &&
        this.level == other.level &&
        this.text == other.text &&
        this.source == other.source;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, level, text, source]);

  @override
  String toString() =>
      'ConsoleMessageLogged(webViewId: ${webViewId}, level: ${level}, text: ${text}, source: ${source})';

  static ZorphyBoundaryResult<ConsoleMessageLogged> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<ConsoleMessageLogged>(
        targetType: 'ConsoleMessageLogged',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'level',
          'text',
          'source',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_level = rawMap['level'];
    final String? _level = _boundaryAs<String>(
      raw_level,
      levelPointer,
      violations,
    );
    final Object? raw_text = rawMap['text'];
    final String? _text = _boundaryAs<String>(
      raw_text,
      textPointer,
      violations,
    );
    final Object? raw_source = rawMap['source'];
    final String? _source = _boundaryAs<String>(
      raw_source,
      sourcePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ConsoleMessageLogged>(
        targetType: 'ConsoleMessageLogged',
        violations: violations,
      );
    }
    return BoundaryOk<ConsoleMessageLogged>(
      ConsoleMessageLogged.fromTrusted(
        webViewId: _webViewId!,
        level: _level!,
        text: _text!,
        source: _source!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ConsoleMessageLogged',
      );
    }
    final map = <String, Object?>{'kind': 'console_message_logged'};
    map['webViewId'] = this.webViewId;
    map['level'] = this.level;
    map['text'] = this.text;
    map['source'] = this.source;
    return map;
  }

  static ZorphyBoundaryResult<ConsoleMessageLogged> fromJson(
    Map<String, dynamic> json,
  ) {
    return ConsoleMessageLogged.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ConsoleMessageLogged].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ConsoleMessageLogged, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ConsoleMessageLogged, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      levelPointer => ZorphyLens<ConsoleMessageLogged, Object?>(
        path: levelPointer,
        get: (root) => root.level,
        set: (root, value) => root.copyWith(level: value as String),
      ),
      textPointer => ZorphyLens<ConsoleMessageLogged, Object?>(
        path: textPointer,
        get: (root) => root.text,
        set: (root, value) => root.copyWith(text: value as String),
      ),
      sourcePointer => ZorphyLens<ConsoleMessageLogged, Object?>(
        path: sourcePointer,
        get: (root) => root.source,
        set: (root, value) => root.copyWith(source: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ConsoleMessageLoggedCopyWith {
  ConsoleMessageLogged call({
    String? webViewId,
    String? level,
    String? text,
    String? source,
  });
}

final class _ConsoleMessageLoggedCopyWith
    implements ConsoleMessageLoggedCopyWith {
  const _ConsoleMessageLoggedCopyWith(this._value);

  final ConsoleMessageLogged _value;

  @override
  ConsoleMessageLogged call({
    Object? webViewId,
    Object? level,
    Object? text,
    Object? source,
  }) {
    _value;
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      level: level == null ? _value.level : level as String,
      text: text == null ? _value.text : text as String,
      source: source == null ? _value.source : source as String,
    );
  }
}

final class HttpErrorReceived extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const HttpErrorReceived.fromTrusted({
    required this.webViewId,
    required this.url,
    required this.statusCode,
  });

  final String webViewId;

  final Uri url;

  final int statusCode;

  static const HttpErrorReceivedLenses lenses = HttpErrorReceivedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String urlPointer = '/url';

  static const String statusCodePointer = '/statusCode';

  HttpErrorReceivedCopyWith get copyWith => _HttpErrorReceivedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HttpErrorReceived &&
        this.webViewId == other.webViewId &&
        this.url == other.url &&
        this.statusCode == other.statusCode;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, url, statusCode]);

  @override
  String toString() =>
      'HttpErrorReceived(webViewId: ${webViewId}, url: ${url}, statusCode: ${statusCode})';

  static ZorphyBoundaryResult<HttpErrorReceived> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<HttpErrorReceived>(
        targetType: 'HttpErrorReceived',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'url', 'statusCode', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_url = rawMap['url'];
    final Uri? _url = _boundaryUri(raw_url, urlPointer, violations);
    final Object? raw_statusCode = rawMap['statusCode'];
    final int? _statusCode = _boundaryAs<int>(
      raw_statusCode,
      statusCodePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<HttpErrorReceived>(
        targetType: 'HttpErrorReceived',
        violations: violations,
      );
    }
    return BoundaryOk<HttpErrorReceived>(
      HttpErrorReceived.fromTrusted(
        webViewId: _webViewId!,
        url: _url!,
        statusCode: _statusCode!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding HttpErrorReceived',
      );
    }
    final map = <String, Object?>{'kind': 'http_error_received'};
    map['webViewId'] = this.webViewId;
    map['url'] = this.url.toString();
    map['statusCode'] = this.statusCode;
    return map;
  }

  static ZorphyBoundaryResult<HttpErrorReceived> fromJson(
    Map<String, dynamic> json,
  ) {
    return HttpErrorReceived.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [HttpErrorReceived].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<HttpErrorReceived, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<HttpErrorReceived, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      urlPointer => ZorphyLens<HttpErrorReceived, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as Uri),
      ),
      statusCodePointer => ZorphyLens<HttpErrorReceived, Object?>(
        path: statusCodePointer,
        get: (root) => root.statusCode,
        set: (root, value) => root.copyWith(statusCode: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class HttpErrorReceivedCopyWith {
  HttpErrorReceived call({String? webViewId, Uri? url, int? statusCode});
}

final class _HttpErrorReceivedCopyWith implements HttpErrorReceivedCopyWith {
  const _HttpErrorReceivedCopyWith(this._value);

  final HttpErrorReceived _value;

  @override
  HttpErrorReceived call({Object? webViewId, Object? url, Object? statusCode}) {
    _value;
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      url: url == null ? _value.url : url as Uri,
      statusCode: statusCode == null ? _value.statusCode : statusCode as int,
    );
  }
}

final class NetworkErrorReceived extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const NetworkErrorReceived.fromTrusted({
    required this.webViewId,
    this.url,
    required this.code,
    required this.description,
  });

  final String webViewId;

  final Uri? url;

  final String code;

  final String description;

  static const NetworkErrorReceivedLenses lenses = NetworkErrorReceivedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String urlPointer = '/url';

  static const String codePointer = '/code';

  static const String descriptionPointer = '/description';

  NetworkErrorReceivedCopyWith get copyWith =>
      _NetworkErrorReceivedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NetworkErrorReceived &&
        this.webViewId == other.webViewId &&
        this.url == other.url &&
        this.code == other.code &&
        this.description == other.description;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, url, code, description]);

  @override
  String toString() =>
      'NetworkErrorReceived(webViewId: ${webViewId}, url: ${url}, code: ${code}, description: ${description})';

  static ZorphyBoundaryResult<NetworkErrorReceived> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<NetworkErrorReceived>(
        targetType: 'NetworkErrorReceived',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'url',
          'code',
          'description',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_url = rawMap['url'];
    Uri? _url;
    if (raw_url != null) {
      _url = _boundaryUri(raw_url, urlPointer, violations);
    }
    final Object? raw_code = rawMap['code'];
    final String? _code = _boundaryAs<String>(
      raw_code,
      codePointer,
      violations,
    );
    final Object? raw_description = rawMap['description'];
    final String? _description = _boundaryAs<String>(
      raw_description,
      descriptionPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<NetworkErrorReceived>(
        targetType: 'NetworkErrorReceived',
        violations: violations,
      );
    }
    return BoundaryOk<NetworkErrorReceived>(
      NetworkErrorReceived.fromTrusted(
        webViewId: _webViewId!,
        url: _url,
        code: _code!,
        description: _description!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NetworkErrorReceived',
      );
    }
    final map = <String, Object?>{'kind': 'network_error_received'};
    map['webViewId'] = this.webViewId;
    final _url = this.url;
    if (_url != null) {
      map['url'] = _url.toString();
    }
    map['code'] = this.code;
    map['description'] = this.description;
    return map;
  }

  static ZorphyBoundaryResult<NetworkErrorReceived> fromJson(
    Map<String, dynamic> json,
  ) {
    return NetworkErrorReceived.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NetworkErrorReceived].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NetworkErrorReceived, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<NetworkErrorReceived, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      urlPointer => ZorphyLens<NetworkErrorReceived, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as Uri?),
      ),
      codePointer => ZorphyLens<NetworkErrorReceived, Object?>(
        path: codePointer,
        get: (root) => root.code,
        set: (root, value) => root.copyWith(code: value as String),
      ),
      descriptionPointer => ZorphyLens<NetworkErrorReceived, Object?>(
        path: descriptionPointer,
        get: (root) => root.description,
        set: (root, value) => root.copyWith(description: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class NetworkErrorReceivedCopyWith {
  NetworkErrorReceived call({
    String? webViewId,
    Object? url = _sentinel,
    String? code,
    String? description,
  });
}

final class _NetworkErrorReceivedCopyWith
    implements NetworkErrorReceivedCopyWith {
  const _NetworkErrorReceivedCopyWith(this._value);

  final NetworkErrorReceived _value;

  @override
  NetworkErrorReceived call({
    Object? webViewId,
    Object? url = _sentinel,
    Object? code,
    Object? description,
  }) {
    _value;
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      url: _zorphyCopyWithIdentical(url, _sentinel) ? _value.url : url as Uri?,
      code: code == null ? _value.code : code as String,
      description: description == null
          ? _value.description
          : description as String,
    );
  }
}

final class ProcessTerminated extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ProcessTerminated.fromTrusted({
    required this.webViewId,
    required this.reason,
  });

  final String webViewId;

  final String reason;

  static const ProcessTerminatedLenses lenses = ProcessTerminatedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String reasonPointer = '/reason';

  ProcessTerminatedCopyWith get copyWith => _ProcessTerminatedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProcessTerminated &&
        this.webViewId == other.webViewId &&
        this.reason == other.reason;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, reason]);

  @override
  String toString() =>
      'ProcessTerminated(webViewId: ${webViewId}, reason: ${reason})';

  static ZorphyBoundaryResult<ProcessTerminated> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<ProcessTerminated>(
        targetType: 'ProcessTerminated',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'reason', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_reason = rawMap['reason'];
    final String? _reason = _boundaryAs<String>(
      raw_reason,
      reasonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ProcessTerminated>(
        targetType: 'ProcessTerminated',
        violations: violations,
      );
    }
    return BoundaryOk<ProcessTerminated>(
      ProcessTerminated.fromTrusted(webViewId: _webViewId!, reason: _reason!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ProcessTerminated',
      );
    }
    final map = <String, Object?>{'kind': 'process_terminated'};
    map['webViewId'] = this.webViewId;
    map['reason'] = this.reason;
    return map;
  }

  static ZorphyBoundaryResult<ProcessTerminated> fromJson(
    Map<String, dynamic> json,
  ) {
    return ProcessTerminated.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ProcessTerminated].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ProcessTerminated, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ProcessTerminated, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      reasonPointer => ZorphyLens<ProcessTerminated, Object?>(
        path: reasonPointer,
        get: (root) => root.reason,
        set: (root, value) => root.copyWith(reason: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ProcessTerminatedCopyWith {
  ProcessTerminated call({String? webViewId, String? reason});
}

final class _ProcessTerminatedCopyWith implements ProcessTerminatedCopyWith {
  const _ProcessTerminatedCopyWith(this._value);

  final ProcessTerminated _value;

  @override
  ProcessTerminated call({Object? webViewId, Object? reason}) {
    _value;
    return ProcessTerminated.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      reason: reason == null ? _value.reason : reason as String,
    );
  }
}

final class ProcessUnresponsive extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ProcessUnresponsive.fromTrusted({required this.webViewId});

  final String webViewId;

  static const ProcessUnresponsiveLenses lenses = ProcessUnresponsiveLenses();

  static const String webViewIdPointer = '/webViewId';

  ProcessUnresponsiveCopyWith get copyWith =>
      _ProcessUnresponsiveCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProcessUnresponsive && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  @override
  String toString() => 'ProcessUnresponsive(webViewId: ${webViewId})';

  static ZorphyBoundaryResult<ProcessUnresponsive> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<ProcessUnresponsive>(
        targetType: 'ProcessUnresponsive',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ProcessUnresponsive>(
        targetType: 'ProcessUnresponsive',
        violations: violations,
      );
    }
    return BoundaryOk<ProcessUnresponsive>(
      ProcessUnresponsive.fromTrusted(webViewId: _webViewId!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ProcessUnresponsive',
      );
    }
    final map = <String, Object?>{'kind': 'process_unresponsive'};
    map['webViewId'] = this.webViewId;
    return map;
  }

  static ZorphyBoundaryResult<ProcessUnresponsive> fromJson(
    Map<String, dynamic> json,
  ) {
    return ProcessUnresponsive.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ProcessUnresponsive].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ProcessUnresponsive, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ProcessUnresponsive, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ProcessUnresponsiveCopyWith {
  ProcessUnresponsive call({String? webViewId});
}

final class _ProcessUnresponsiveCopyWith
    implements ProcessUnresponsiveCopyWith {
  const _ProcessUnresponsiveCopyWith(this._value);

  final ProcessUnresponsive _value;

  @override
  ProcessUnresponsive call({Object? webViewId}) {
    _value;
    return ProcessUnresponsive.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

final class PermissionRequested extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PermissionRequested.fromTrusted({
    required this.webViewId,
    required this.requestId,
    required this.resource,
    required this.origin,
  });

  final String webViewId;

  final String requestId;

  final String resource;

  final String origin;

  static const PermissionRequestedLenses lenses = PermissionRequestedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String requestIdPointer = '/requestId';

  static const String resourcePointer = '/resource';

  static const String originPointer = '/origin';

  PermissionRequestedCopyWith get copyWith =>
      _PermissionRequestedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PermissionRequested &&
        this.webViewId == other.webViewId &&
        this.requestId == other.requestId &&
        this.resource == other.resource &&
        this.origin == other.origin;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, requestId, resource, origin]);

  @override
  String toString() =>
      'PermissionRequested(webViewId: ${webViewId}, requestId: ${requestId}, resource: ${resource}, origin: ${origin})';

  static ZorphyBoundaryResult<PermissionRequested> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<PermissionRequested>(
        targetType: 'PermissionRequested',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'requestId',
          'resource',
          'origin',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_requestId = rawMap['requestId'];
    final String? _requestId = _boundaryAs<String>(
      raw_requestId,
      requestIdPointer,
      violations,
    );
    final Object? raw_resource = rawMap['resource'];
    final String? _resource = _boundaryAs<String>(
      raw_resource,
      resourcePointer,
      violations,
    );
    final Object? raw_origin = rawMap['origin'];
    final String? _origin = _boundaryAs<String>(
      raw_origin,
      originPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PermissionRequested>(
        targetType: 'PermissionRequested',
        violations: violations,
      );
    }
    return BoundaryOk<PermissionRequested>(
      PermissionRequested.fromTrusted(
        webViewId: _webViewId!,
        requestId: _requestId!,
        resource: _resource!,
        origin: _origin!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PermissionRequested',
      );
    }
    final map = <String, Object?>{'kind': 'permission_requested'};
    map['webViewId'] = this.webViewId;
    map['requestId'] = this.requestId;
    map['resource'] = this.resource;
    map['origin'] = this.origin;
    return map;
  }

  static ZorphyBoundaryResult<PermissionRequested> fromJson(
    Map<String, dynamic> json,
  ) {
    return PermissionRequested.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PermissionRequested].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PermissionRequested, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<PermissionRequested, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      requestIdPointer => ZorphyLens<PermissionRequested, Object?>(
        path: requestIdPointer,
        get: (root) => root.requestId,
        set: (root, value) => root.copyWith(requestId: value as String),
      ),
      resourcePointer => ZorphyLens<PermissionRequested, Object?>(
        path: resourcePointer,
        get: (root) => root.resource,
        set: (root, value) => root.copyWith(resource: value as String),
      ),
      originPointer => ZorphyLens<PermissionRequested, Object?>(
        path: originPointer,
        get: (root) => root.origin,
        set: (root, value) => root.copyWith(origin: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class PermissionRequestedCopyWith {
  PermissionRequested call({
    String? webViewId,
    String? requestId,
    String? resource,
    String? origin,
  });
}

final class _PermissionRequestedCopyWith
    implements PermissionRequestedCopyWith {
  const _PermissionRequestedCopyWith(this._value);

  final PermissionRequested _value;

  @override
  PermissionRequested call({
    Object? webViewId,
    Object? requestId,
    Object? resource,
    Object? origin,
  }) {
    _value;
    return PermissionRequested.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      requestId: requestId == null ? _value.requestId : requestId as String,
      resource: resource == null ? _value.resource : resource as String,
      origin: origin == null ? _value.origin : origin as String,
    );
  }
}

final class WindowRequested extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const WindowRequested.fromTrusted({
    required this.webViewId,
    required this.requestId,
    required this.targetUrl,
    required this.windowFeaturesJson,
  });

  final String webViewId;

  final String requestId;

  final String targetUrl;

  final String windowFeaturesJson;

  static const WindowRequestedLenses lenses = WindowRequestedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String requestIdPointer = '/requestId';

  static const String targetUrlPointer = '/targetUrl';

  static const String windowFeaturesJsonPointer = '/windowFeaturesJson';

  WindowRequestedCopyWith get copyWith => _WindowRequestedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WindowRequested &&
        this.webViewId == other.webViewId &&
        this.requestId == other.requestId &&
        this.targetUrl == other.targetUrl &&
        this.windowFeaturesJson == other.windowFeaturesJson;
  }

  @override
  int get hashCode =>
      Object.hashAll([webViewId, requestId, targetUrl, windowFeaturesJson]);

  @override
  String toString() =>
      'WindowRequested(webViewId: ${webViewId}, requestId: ${requestId}, targetUrl: ${targetUrl}, windowFeaturesJson: ${windowFeaturesJson})';

  static ZorphyBoundaryResult<WindowRequested> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<WindowRequested>(
        targetType: 'WindowRequested',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'requestId',
          'targetUrl',
          'windowFeaturesJson',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_requestId = rawMap['requestId'];
    final String? _requestId = _boundaryAs<String>(
      raw_requestId,
      requestIdPointer,
      violations,
    );
    final Object? raw_targetUrl = rawMap['targetUrl'];
    final String? _targetUrl = _boundaryAs<String>(
      raw_targetUrl,
      targetUrlPointer,
      violations,
    );
    final Object? raw_windowFeaturesJson = rawMap['windowFeaturesJson'];
    final String? _windowFeaturesJson = _boundaryAs<String>(
      raw_windowFeaturesJson,
      windowFeaturesJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<WindowRequested>(
        targetType: 'WindowRequested',
        violations: violations,
      );
    }
    return BoundaryOk<WindowRequested>(
      WindowRequested.fromTrusted(
        webViewId: _webViewId!,
        requestId: _requestId!,
        targetUrl: _targetUrl!,
        windowFeaturesJson: _windowFeaturesJson!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WindowRequested',
      );
    }
    final map = <String, Object?>{'kind': 'window_requested'};
    map['webViewId'] = this.webViewId;
    map['requestId'] = this.requestId;
    map['targetUrl'] = this.targetUrl;
    map['windowFeaturesJson'] = this.windowFeaturesJson;
    return map;
  }

  static ZorphyBoundaryResult<WindowRequested> fromJson(
    Map<String, dynamic> json,
  ) {
    return WindowRequested.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WindowRequested].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WindowRequested, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<WindowRequested, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      requestIdPointer => ZorphyLens<WindowRequested, Object?>(
        path: requestIdPointer,
        get: (root) => root.requestId,
        set: (root, value) => root.copyWith(requestId: value as String),
      ),
      targetUrlPointer => ZorphyLens<WindowRequested, Object?>(
        path: targetUrlPointer,
        get: (root) => root.targetUrl,
        set: (root, value) => root.copyWith(targetUrl: value as String),
      ),
      windowFeaturesJsonPointer => ZorphyLens<WindowRequested, Object?>(
        path: windowFeaturesJsonPointer,
        get: (root) => root.windowFeaturesJson,
        set: (root, value) =>
            root.copyWith(windowFeaturesJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class WindowRequestedCopyWith {
  WindowRequested call({
    String? webViewId,
    String? requestId,
    String? targetUrl,
    String? windowFeaturesJson,
  });
}

final class _WindowRequestedCopyWith implements WindowRequestedCopyWith {
  const _WindowRequestedCopyWith(this._value);

  final WindowRequested _value;

  @override
  WindowRequested call({
    Object? webViewId,
    Object? requestId,
    Object? targetUrl,
    Object? windowFeaturesJson,
  }) {
    _value;
    return WindowRequested.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      requestId: requestId == null ? _value.requestId : requestId as String,
      targetUrl: targetUrl == null ? _value.targetUrl : targetUrl as String,
      windowFeaturesJson: windowFeaturesJson == null
          ? _value.windowFeaturesJson
          : windowFeaturesJson as String,
    );
  }
}

final class NavigationRequested extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const NavigationRequested.fromTrusted({
    required this.webViewId,
    required this.requestId,
    required this.url,
    required this.isMainFrame,
    required this.navigationType,
    required this.isResponse,
    required this.mimeType,
    required this.canShowMIMEType,
    required this.shouldPerformDownload,
  });

  final String webViewId;

  final String requestId;

  final String url;

  final bool isMainFrame;

  final String navigationType;

  final bool isResponse;

  final String mimeType;

  final bool canShowMIMEType;

  final bool shouldPerformDownload;

  static const NavigationRequestedLenses lenses = NavigationRequestedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String requestIdPointer = '/requestId';

  static const String urlPointer = '/url';

  static const String isMainFramePointer = '/isMainFrame';

  static const String navigationTypePointer = '/navigationType';

  static const String isResponsePointer = '/isResponse';

  static const String mimeTypePointer = '/mimeType';

  static const String canShowMIMETypePointer = '/canShowMIMEType';

  static const String shouldPerformDownloadPointer = '/shouldPerformDownload';

  NavigationRequestedCopyWith get copyWith =>
      _NavigationRequestedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NavigationRequested &&
        this.webViewId == other.webViewId &&
        this.requestId == other.requestId &&
        this.url == other.url &&
        this.isMainFrame == other.isMainFrame &&
        this.navigationType == other.navigationType &&
        this.isResponse == other.isResponse &&
        this.mimeType == other.mimeType &&
        this.canShowMIMEType == other.canShowMIMEType &&
        this.shouldPerformDownload == other.shouldPerformDownload;
  }

  @override
  int get hashCode => Object.hashAll([
    webViewId,
    requestId,
    url,
    isMainFrame,
    navigationType,
    isResponse,
    mimeType,
    canShowMIMEType,
    shouldPerformDownload,
  ]);

  @override
  String toString() =>
      'NavigationRequested(webViewId: ${webViewId}, requestId: ${requestId}, url: ${url}, isMainFrame: ${isMainFrame}, navigationType: ${navigationType}, isResponse: ${isResponse}, mimeType: ${mimeType}, canShowMIMEType: ${canShowMIMEType}, shouldPerformDownload: ${shouldPerformDownload})';

  static ZorphyBoundaryResult<NavigationRequested> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<NavigationRequested>(
        targetType: 'NavigationRequested',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'requestId',
          'url',
          'isMainFrame',
          'navigationType',
          'isResponse',
          'mimeType',
          'canShowMIMEType',
          'shouldPerformDownload',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_requestId = rawMap['requestId'];
    final String? _requestId = _boundaryAs<String>(
      raw_requestId,
      requestIdPointer,
      violations,
    );
    final Object? raw_url = rawMap['url'];
    final String? _url = _boundaryAs<String>(raw_url, urlPointer, violations);
    final Object? raw_isMainFrame = rawMap['isMainFrame'];
    final bool? _isMainFrame = _boundaryAs<bool>(
      raw_isMainFrame,
      isMainFramePointer,
      violations,
    );
    final Object? raw_navigationType = rawMap['navigationType'];
    final String? _navigationType = _boundaryAs<String>(
      raw_navigationType,
      navigationTypePointer,
      violations,
    );
    final Object? raw_isResponse = rawMap['isResponse'];
    final bool? _isResponse = _boundaryAs<bool>(
      raw_isResponse,
      isResponsePointer,
      violations,
    );
    final Object? raw_mimeType = rawMap['mimeType'];
    final String? _mimeType = _boundaryAs<String>(
      raw_mimeType,
      mimeTypePointer,
      violations,
    );
    final Object? raw_canShowMIMEType = rawMap['canShowMIMEType'];
    final bool? _canShowMIMEType = _boundaryAs<bool>(
      raw_canShowMIMEType,
      canShowMIMETypePointer,
      violations,
    );
    final Object? raw_shouldPerformDownload = rawMap['shouldPerformDownload'];
    final bool? _shouldPerformDownload = _boundaryAs<bool>(
      raw_shouldPerformDownload,
      shouldPerformDownloadPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<NavigationRequested>(
        targetType: 'NavigationRequested',
        violations: violations,
      );
    }
    return BoundaryOk<NavigationRequested>(
      NavigationRequested.fromTrusted(
        webViewId: _webViewId!,
        requestId: _requestId!,
        url: _url!,
        isMainFrame: _isMainFrame!,
        navigationType: _navigationType!,
        isResponse: _isResponse!,
        mimeType: _mimeType!,
        canShowMIMEType: _canShowMIMEType!,
        shouldPerformDownload: _shouldPerformDownload!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NavigationRequested',
      );
    }
    final map = <String, Object?>{'kind': 'navigation_requested'};
    map['webViewId'] = this.webViewId;
    map['requestId'] = this.requestId;
    map['url'] = this.url;
    map['isMainFrame'] = this.isMainFrame;
    map['navigationType'] = this.navigationType;
    map['isResponse'] = this.isResponse;
    map['mimeType'] = this.mimeType;
    map['canShowMIMEType'] = this.canShowMIMEType;
    map['shouldPerformDownload'] = this.shouldPerformDownload;
    return map;
  }

  static ZorphyBoundaryResult<NavigationRequested> fromJson(
    Map<String, dynamic> json,
  ) {
    return NavigationRequested.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NavigationRequested].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NavigationRequested, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<NavigationRequested, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      requestIdPointer => ZorphyLens<NavigationRequested, Object?>(
        path: requestIdPointer,
        get: (root) => root.requestId,
        set: (root, value) => root.copyWith(requestId: value as String),
      ),
      urlPointer => ZorphyLens<NavigationRequested, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as String),
      ),
      isMainFramePointer => ZorphyLens<NavigationRequested, Object?>(
        path: isMainFramePointer,
        get: (root) => root.isMainFrame,
        set: (root, value) => root.copyWith(isMainFrame: value as bool),
      ),
      navigationTypePointer => ZorphyLens<NavigationRequested, Object?>(
        path: navigationTypePointer,
        get: (root) => root.navigationType,
        set: (root, value) => root.copyWith(navigationType: value as String),
      ),
      isResponsePointer => ZorphyLens<NavigationRequested, Object?>(
        path: isResponsePointer,
        get: (root) => root.isResponse,
        set: (root, value) => root.copyWith(isResponse: value as bool),
      ),
      mimeTypePointer => ZorphyLens<NavigationRequested, Object?>(
        path: mimeTypePointer,
        get: (root) => root.mimeType,
        set: (root, value) => root.copyWith(mimeType: value as String),
      ),
      canShowMIMETypePointer => ZorphyLens<NavigationRequested, Object?>(
        path: canShowMIMETypePointer,
        get: (root) => root.canShowMIMEType,
        set: (root, value) => root.copyWith(canShowMIMEType: value as bool),
      ),
      shouldPerformDownloadPointer => ZorphyLens<NavigationRequested, Object?>(
        path: shouldPerformDownloadPointer,
        get: (root) => root.shouldPerformDownload,
        set: (root, value) =>
            root.copyWith(shouldPerformDownload: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class NavigationRequestedCopyWith {
  NavigationRequested call({
    String? webViewId,
    String? requestId,
    String? url,
    bool? isMainFrame,
    String? navigationType,
    bool? isResponse,
    String? mimeType,
    bool? canShowMIMEType,
    bool? shouldPerformDownload,
  });
}

final class _NavigationRequestedCopyWith
    implements NavigationRequestedCopyWith {
  const _NavigationRequestedCopyWith(this._value);

  final NavigationRequested _value;

  @override
  NavigationRequested call({
    Object? webViewId,
    Object? requestId,
    Object? url,
    Object? isMainFrame,
    Object? navigationType,
    Object? isResponse,
    Object? mimeType,
    Object? canShowMIMEType,
    Object? shouldPerformDownload,
  }) {
    _value;
    return NavigationRequested.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      requestId: requestId == null ? _value.requestId : requestId as String,
      url: url == null ? _value.url : url as String,
      isMainFrame: isMainFrame == null
          ? _value.isMainFrame
          : isMainFrame as bool,
      navigationType: navigationType == null
          ? _value.navigationType
          : navigationType as String,
      isResponse: isResponse == null ? _value.isResponse : isResponse as bool,
      mimeType: mimeType == null ? _value.mimeType : mimeType as String,
      canShowMIMEType: canShowMIMEType == null
          ? _value.canShowMIMEType
          : canShowMIMEType as bool,
      shouldPerformDownload: shouldPerformDownload == null
          ? _value.shouldPerformDownload
          : shouldPerformDownload as bool,
    );
  }
}

final class FileChooserRequested extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const FileChooserRequested.fromTrusted({
    required this.webViewId,
    required this.requestId,
    required this.acceptTypesJson,
    required this.allowsMultiple,
  });

  final String webViewId;

  final String requestId;

  final String acceptTypesJson;

  final bool allowsMultiple;

  static const FileChooserRequestedLenses lenses = FileChooserRequestedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String requestIdPointer = '/requestId';

  static const String acceptTypesJsonPointer = '/acceptTypesJson';

  static const String allowsMultiplePointer = '/allowsMultiple';

  FileChooserRequestedCopyWith get copyWith =>
      _FileChooserRequestedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FileChooserRequested &&
        this.webViewId == other.webViewId &&
        this.requestId == other.requestId &&
        this.acceptTypesJson == other.acceptTypesJson &&
        this.allowsMultiple == other.allowsMultiple;
  }

  @override
  int get hashCode =>
      Object.hashAll([webViewId, requestId, acceptTypesJson, allowsMultiple]);

  @override
  String toString() =>
      'FileChooserRequested(webViewId: ${webViewId}, requestId: ${requestId}, acceptTypesJson: ${acceptTypesJson}, allowsMultiple: ${allowsMultiple})';

  static ZorphyBoundaryResult<FileChooserRequested> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<FileChooserRequested>(
        targetType: 'FileChooserRequested',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'requestId',
          'acceptTypesJson',
          'allowsMultiple',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_requestId = rawMap['requestId'];
    final String? _requestId = _boundaryAs<String>(
      raw_requestId,
      requestIdPointer,
      violations,
    );
    final Object? raw_acceptTypesJson = rawMap['acceptTypesJson'];
    final String? _acceptTypesJson = _boundaryAs<String>(
      raw_acceptTypesJson,
      acceptTypesJsonPointer,
      violations,
    );
    final Object? raw_allowsMultiple = rawMap['allowsMultiple'];
    final bool? _allowsMultiple = _boundaryAs<bool>(
      raw_allowsMultiple,
      allowsMultiplePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<FileChooserRequested>(
        targetType: 'FileChooserRequested',
        violations: violations,
      );
    }
    return BoundaryOk<FileChooserRequested>(
      FileChooserRequested.fromTrusted(
        webViewId: _webViewId!,
        requestId: _requestId!,
        acceptTypesJson: _acceptTypesJson!,
        allowsMultiple: _allowsMultiple!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding FileChooserRequested',
      );
    }
    final map = <String, Object?>{'kind': 'file_chooser_requested'};
    map['webViewId'] = this.webViewId;
    map['requestId'] = this.requestId;
    map['acceptTypesJson'] = this.acceptTypesJson;
    map['allowsMultiple'] = this.allowsMultiple;
    return map;
  }

  static ZorphyBoundaryResult<FileChooserRequested> fromJson(
    Map<String, dynamic> json,
  ) {
    return FileChooserRequested.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [FileChooserRequested].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<FileChooserRequested, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<FileChooserRequested, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      requestIdPointer => ZorphyLens<FileChooserRequested, Object?>(
        path: requestIdPointer,
        get: (root) => root.requestId,
        set: (root, value) => root.copyWith(requestId: value as String),
      ),
      acceptTypesJsonPointer => ZorphyLens<FileChooserRequested, Object?>(
        path: acceptTypesJsonPointer,
        get: (root) => root.acceptTypesJson,
        set: (root, value) => root.copyWith(acceptTypesJson: value as String),
      ),
      allowsMultiplePointer => ZorphyLens<FileChooserRequested, Object?>(
        path: allowsMultiplePointer,
        get: (root) => root.allowsMultiple,
        set: (root, value) => root.copyWith(allowsMultiple: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class FileChooserRequestedCopyWith {
  FileChooserRequested call({
    String? webViewId,
    String? requestId,
    String? acceptTypesJson,
    bool? allowsMultiple,
  });
}

final class _FileChooserRequestedCopyWith
    implements FileChooserRequestedCopyWith {
  const _FileChooserRequestedCopyWith(this._value);

  final FileChooserRequested _value;

  @override
  FileChooserRequested call({
    Object? webViewId,
    Object? requestId,
    Object? acceptTypesJson,
    Object? allowsMultiple,
  }) {
    _value;
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      requestId: requestId == null ? _value.requestId : requestId as String,
      acceptTypesJson: acceptTypesJson == null
          ? _value.acceptTypesJson
          : acceptTypesJson as String,
      allowsMultiple: allowsMultiple == null
          ? _value.allowsMultiple
          : allowsMultiple as bool,
    );
  }
}

final class FullscreenChanged extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const FullscreenChanged.fromTrusted({
    required this.webViewId,
    required this.isFullscreen,
  });

  final String webViewId;

  final bool isFullscreen;

  static const FullscreenChangedLenses lenses = FullscreenChangedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String isFullscreenPointer = '/isFullscreen';

  FullscreenChangedCopyWith get copyWith => _FullscreenChangedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FullscreenChanged &&
        this.webViewId == other.webViewId &&
        this.isFullscreen == other.isFullscreen;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, isFullscreen]);

  @override
  String toString() =>
      'FullscreenChanged(webViewId: ${webViewId}, isFullscreen: ${isFullscreen})';

  static ZorphyBoundaryResult<FullscreenChanged> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<FullscreenChanged>(
        targetType: 'FullscreenChanged',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'isFullscreen', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_isFullscreen = rawMap['isFullscreen'];
    final bool? _isFullscreen = _boundaryAs<bool>(
      raw_isFullscreen,
      isFullscreenPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<FullscreenChanged>(
        targetType: 'FullscreenChanged',
        violations: violations,
      );
    }
    return BoundaryOk<FullscreenChanged>(
      FullscreenChanged.fromTrusted(
        webViewId: _webViewId!,
        isFullscreen: _isFullscreen!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding FullscreenChanged',
      );
    }
    final map = <String, Object?>{'kind': 'fullscreen_changed'};
    map['webViewId'] = this.webViewId;
    map['isFullscreen'] = this.isFullscreen;
    return map;
  }

  static ZorphyBoundaryResult<FullscreenChanged> fromJson(
    Map<String, dynamic> json,
  ) {
    return FullscreenChanged.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [FullscreenChanged].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<FullscreenChanged, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<FullscreenChanged, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      isFullscreenPointer => ZorphyLens<FullscreenChanged, Object?>(
        path: isFullscreenPointer,
        get: (root) => root.isFullscreen,
        set: (root, value) => root.copyWith(isFullscreen: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class FullscreenChangedCopyWith {
  FullscreenChanged call({String? webViewId, bool? isFullscreen});
}

final class _FullscreenChangedCopyWith implements FullscreenChangedCopyWith {
  const _FullscreenChangedCopyWith(this._value);

  final FullscreenChanged _value;

  @override
  FullscreenChanged call({Object? webViewId, Object? isFullscreen}) {
    _value;
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      isFullscreen: isFullscreen == null
          ? _value.isFullscreen
          : isFullscreen as bool,
    );
  }
}

final class DownloadRequested extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const DownloadRequested.fromTrusted({
    required this.webViewId,
    required this.requestId,
    required this.url,
    required this.mimeType,
    required this.filename,
    required this.disposition,
  });

  final String webViewId;

  final String requestId;

  final String url;

  final String mimeType;

  final String filename;

  final String disposition;

  static const DownloadRequestedLenses lenses = DownloadRequestedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String requestIdPointer = '/requestId';

  static const String urlPointer = '/url';

  static const String mimeTypePointer = '/mimeType';

  static const String filenamePointer = '/filename';

  static const String dispositionPointer = '/disposition';

  DownloadRequestedCopyWith get copyWith => _DownloadRequestedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DownloadRequested &&
        this.webViewId == other.webViewId &&
        this.requestId == other.requestId &&
        this.url == other.url &&
        this.mimeType == other.mimeType &&
        this.filename == other.filename &&
        this.disposition == other.disposition;
  }

  @override
  int get hashCode => Object.hashAll([
    webViewId,
    requestId,
    url,
    mimeType,
    filename,
    disposition,
  ]);

  @override
  String toString() =>
      'DownloadRequested(webViewId: ${webViewId}, requestId: ${requestId}, url: ${url}, mimeType: ${mimeType}, filename: ${filename}, disposition: ${disposition})';

  static ZorphyBoundaryResult<DownloadRequested> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<DownloadRequested>(
        targetType: 'DownloadRequested',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'requestId',
          'url',
          'mimeType',
          'filename',
          'disposition',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_requestId = rawMap['requestId'];
    final String? _requestId = _boundaryAs<String>(
      raw_requestId,
      requestIdPointer,
      violations,
    );
    final Object? raw_url = rawMap['url'];
    final String? _url = _boundaryAs<String>(raw_url, urlPointer, violations);
    final Object? raw_mimeType = rawMap['mimeType'];
    final String? _mimeType = _boundaryAs<String>(
      raw_mimeType,
      mimeTypePointer,
      violations,
    );
    final Object? raw_filename = rawMap['filename'];
    final String? _filename = _boundaryAs<String>(
      raw_filename,
      filenamePointer,
      violations,
    );
    final Object? raw_disposition = rawMap['disposition'];
    final String? _disposition = _boundaryAs<String>(
      raw_disposition,
      dispositionPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<DownloadRequested>(
        targetType: 'DownloadRequested',
        violations: violations,
      );
    }
    return BoundaryOk<DownloadRequested>(
      DownloadRequested.fromTrusted(
        webViewId: _webViewId!,
        requestId: _requestId!,
        url: _url!,
        mimeType: _mimeType!,
        filename: _filename!,
        disposition: _disposition!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding DownloadRequested',
      );
    }
    final map = <String, Object?>{'kind': 'download_requested'};
    map['webViewId'] = this.webViewId;
    map['requestId'] = this.requestId;
    map['url'] = this.url;
    map['mimeType'] = this.mimeType;
    map['filename'] = this.filename;
    map['disposition'] = this.disposition;
    return map;
  }

  static ZorphyBoundaryResult<DownloadRequested> fromJson(
    Map<String, dynamic> json,
  ) {
    return DownloadRequested.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [DownloadRequested].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<DownloadRequested, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<DownloadRequested, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      requestIdPointer => ZorphyLens<DownloadRequested, Object?>(
        path: requestIdPointer,
        get: (root) => root.requestId,
        set: (root, value) => root.copyWith(requestId: value as String),
      ),
      urlPointer => ZorphyLens<DownloadRequested, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as String),
      ),
      mimeTypePointer => ZorphyLens<DownloadRequested, Object?>(
        path: mimeTypePointer,
        get: (root) => root.mimeType,
        set: (root, value) => root.copyWith(mimeType: value as String),
      ),
      filenamePointer => ZorphyLens<DownloadRequested, Object?>(
        path: filenamePointer,
        get: (root) => root.filename,
        set: (root, value) => root.copyWith(filename: value as String),
      ),
      dispositionPointer => ZorphyLens<DownloadRequested, Object?>(
        path: dispositionPointer,
        get: (root) => root.disposition,
        set: (root, value) => root.copyWith(disposition: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class DownloadRequestedCopyWith {
  DownloadRequested call({
    String? webViewId,
    String? requestId,
    String? url,
    String? mimeType,
    String? filename,
    String? disposition,
  });
}

final class _DownloadRequestedCopyWith implements DownloadRequestedCopyWith {
  const _DownloadRequestedCopyWith(this._value);

  final DownloadRequested _value;

  @override
  DownloadRequested call({
    Object? webViewId,
    Object? requestId,
    Object? url,
    Object? mimeType,
    Object? filename,
    Object? disposition,
  }) {
    _value;
    return DownloadRequested.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      requestId: requestId == null ? _value.requestId : requestId as String,
      url: url == null ? _value.url : url as String,
      mimeType: mimeType == null ? _value.mimeType : mimeType as String,
      filename: filename == null ? _value.filename : filename as String,
      disposition: disposition == null
          ? _value.disposition
          : disposition as String,
    );
  }
}

final class DownloadProgressChanged extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const DownloadProgressChanged.fromTrusted({
    required this.webViewId,
    required this.downloadId,
    required this.receivedBytes,
    required this.totalBytes,
    required this.done,
  });

  final String webViewId;

  final String downloadId;

  final int receivedBytes;

  final int totalBytes;

  final bool done;

  static const DownloadProgressChangedLenses lenses =
      DownloadProgressChangedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String downloadIdPointer = '/downloadId';

  static const String receivedBytesPointer = '/receivedBytes';

  static const String totalBytesPointer = '/totalBytes';

  static const String donePointer = '/done';

  DownloadProgressChangedCopyWith get copyWith =>
      _DownloadProgressChangedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DownloadProgressChanged &&
        this.webViewId == other.webViewId &&
        this.downloadId == other.downloadId &&
        this.receivedBytes == other.receivedBytes &&
        this.totalBytes == other.totalBytes &&
        this.done == other.done;
  }

  @override
  int get hashCode =>
      Object.hashAll([webViewId, downloadId, receivedBytes, totalBytes, done]);

  @override
  String toString() =>
      'DownloadProgressChanged(webViewId: ${webViewId}, downloadId: ${downloadId}, receivedBytes: ${receivedBytes}, totalBytes: ${totalBytes}, done: ${done})';

  static ZorphyBoundaryResult<DownloadProgressChanged> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<DownloadProgressChanged>(
        targetType: 'DownloadProgressChanged',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'downloadId',
          'receivedBytes',
          'totalBytes',
          'done',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_downloadId = rawMap['downloadId'];
    final String? _downloadId = _boundaryAs<String>(
      raw_downloadId,
      downloadIdPointer,
      violations,
    );
    final Object? raw_receivedBytes = rawMap['receivedBytes'];
    final int? _receivedBytes = _boundaryAs<int>(
      raw_receivedBytes,
      receivedBytesPointer,
      violations,
    );
    final Object? raw_totalBytes = rawMap['totalBytes'];
    final int? _totalBytes = _boundaryAs<int>(
      raw_totalBytes,
      totalBytesPointer,
      violations,
    );
    final Object? raw_done = rawMap['done'];
    final bool? _done = _boundaryAs<bool>(raw_done, donePointer, violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<DownloadProgressChanged>(
        targetType: 'DownloadProgressChanged',
        violations: violations,
      );
    }
    return BoundaryOk<DownloadProgressChanged>(
      DownloadProgressChanged.fromTrusted(
        webViewId: _webViewId!,
        downloadId: _downloadId!,
        receivedBytes: _receivedBytes!,
        totalBytes: _totalBytes!,
        done: _done!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding DownloadProgressChanged',
      );
    }
    final map = <String, Object?>{'kind': 'download_progress_changed'};
    map['webViewId'] = this.webViewId;
    map['downloadId'] = this.downloadId;
    map['receivedBytes'] = this.receivedBytes;
    map['totalBytes'] = this.totalBytes;
    map['done'] = this.done;
    return map;
  }

  static ZorphyBoundaryResult<DownloadProgressChanged> fromJson(
    Map<String, dynamic> json,
  ) {
    return DownloadProgressChanged.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [DownloadProgressChanged].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<DownloadProgressChanged, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<DownloadProgressChanged, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      downloadIdPointer => ZorphyLens<DownloadProgressChanged, Object?>(
        path: downloadIdPointer,
        get: (root) => root.downloadId,
        set: (root, value) => root.copyWith(downloadId: value as String),
      ),
      receivedBytesPointer => ZorphyLens<DownloadProgressChanged, Object?>(
        path: receivedBytesPointer,
        get: (root) => root.receivedBytes,
        set: (root, value) => root.copyWith(receivedBytes: value as int),
      ),
      totalBytesPointer => ZorphyLens<DownloadProgressChanged, Object?>(
        path: totalBytesPointer,
        get: (root) => root.totalBytes,
        set: (root, value) => root.copyWith(totalBytes: value as int),
      ),
      donePointer => ZorphyLens<DownloadProgressChanged, Object?>(
        path: donePointer,
        get: (root) => root.done,
        set: (root, value) => root.copyWith(done: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class DownloadProgressChangedCopyWith {
  DownloadProgressChanged call({
    String? webViewId,
    String? downloadId,
    int? receivedBytes,
    int? totalBytes,
    bool? done,
  });
}

final class _DownloadProgressChangedCopyWith
    implements DownloadProgressChangedCopyWith {
  const _DownloadProgressChangedCopyWith(this._value);

  final DownloadProgressChanged _value;

  @override
  DownloadProgressChanged call({
    Object? webViewId,
    Object? downloadId,
    Object? receivedBytes,
    Object? totalBytes,
    Object? done,
  }) {
    _value;
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      downloadId: downloadId == null ? _value.downloadId : downloadId as String,
      receivedBytes: receivedBytes == null
          ? _value.receivedBytes
          : receivedBytes as int,
      totalBytes: totalBytes == null ? _value.totalBytes : totalBytes as int,
      done: done == null ? _value.done : done as bool,
    );
  }
}

final class ContextMenuRequested extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ContextMenuRequested.fromTrusted({
    required this.webViewId,
    required this.requestId,
    required this.linkUrl,
    required this.imageUrl,
    required this.selectionText,
    required this.isEditable,
    required this.pageUrl,
  });

  final String webViewId;

  final String requestId;

  final String linkUrl;

  final String imageUrl;

  final String selectionText;

  final bool isEditable;

  final String pageUrl;

  static const ContextMenuRequestedLenses lenses = ContextMenuRequestedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String requestIdPointer = '/requestId';

  static const String linkUrlPointer = '/linkUrl';

  static const String imageUrlPointer = '/imageUrl';

  static const String selectionTextPointer = '/selectionText';

  static const String isEditablePointer = '/isEditable';

  static const String pageUrlPointer = '/pageUrl';

  ContextMenuRequestedCopyWith get copyWith =>
      _ContextMenuRequestedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ContextMenuRequested &&
        this.webViewId == other.webViewId &&
        this.requestId == other.requestId &&
        this.linkUrl == other.linkUrl &&
        this.imageUrl == other.imageUrl &&
        this.selectionText == other.selectionText &&
        this.isEditable == other.isEditable &&
        this.pageUrl == other.pageUrl;
  }

  @override
  int get hashCode => Object.hashAll([
    webViewId,
    requestId,
    linkUrl,
    imageUrl,
    selectionText,
    isEditable,
    pageUrl,
  ]);

  @override
  String toString() =>
      'ContextMenuRequested(webViewId: ${webViewId}, requestId: ${requestId}, linkUrl: ${linkUrl}, imageUrl: ${imageUrl}, selectionText: ${selectionText}, isEditable: ${isEditable}, pageUrl: ${pageUrl})';

  static ZorphyBoundaryResult<ContextMenuRequested> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<ContextMenuRequested>(
        targetType: 'ContextMenuRequested',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'requestId',
          'linkUrl',
          'imageUrl',
          'selectionText',
          'isEditable',
          'pageUrl',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_requestId = rawMap['requestId'];
    final String? _requestId = _boundaryAs<String>(
      raw_requestId,
      requestIdPointer,
      violations,
    );
    final Object? raw_linkUrl = rawMap['linkUrl'];
    final String? _linkUrl = _boundaryAs<String>(
      raw_linkUrl,
      linkUrlPointer,
      violations,
    );
    final Object? raw_imageUrl = rawMap['imageUrl'];
    final String? _imageUrl = _boundaryAs<String>(
      raw_imageUrl,
      imageUrlPointer,
      violations,
    );
    final Object? raw_selectionText = rawMap['selectionText'];
    final String? _selectionText = _boundaryAs<String>(
      raw_selectionText,
      selectionTextPointer,
      violations,
    );
    final Object? raw_isEditable = rawMap['isEditable'];
    final bool? _isEditable = _boundaryAs<bool>(
      raw_isEditable,
      isEditablePointer,
      violations,
    );
    final Object? raw_pageUrl = rawMap['pageUrl'];
    final String? _pageUrl = _boundaryAs<String>(
      raw_pageUrl,
      pageUrlPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ContextMenuRequested>(
        targetType: 'ContextMenuRequested',
        violations: violations,
      );
    }
    return BoundaryOk<ContextMenuRequested>(
      ContextMenuRequested.fromTrusted(
        webViewId: _webViewId!,
        requestId: _requestId!,
        linkUrl: _linkUrl!,
        imageUrl: _imageUrl!,
        selectionText: _selectionText!,
        isEditable: _isEditable!,
        pageUrl: _pageUrl!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ContextMenuRequested',
      );
    }
    final map = <String, Object?>{'kind': 'context_menu_requested'};
    map['webViewId'] = this.webViewId;
    map['requestId'] = this.requestId;
    map['linkUrl'] = this.linkUrl;
    map['imageUrl'] = this.imageUrl;
    map['selectionText'] = this.selectionText;
    map['isEditable'] = this.isEditable;
    map['pageUrl'] = this.pageUrl;
    return map;
  }

  static ZorphyBoundaryResult<ContextMenuRequested> fromJson(
    Map<String, dynamic> json,
  ) {
    return ContextMenuRequested.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ContextMenuRequested].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ContextMenuRequested, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ContextMenuRequested, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      requestIdPointer => ZorphyLens<ContextMenuRequested, Object?>(
        path: requestIdPointer,
        get: (root) => root.requestId,
        set: (root, value) => root.copyWith(requestId: value as String),
      ),
      linkUrlPointer => ZorphyLens<ContextMenuRequested, Object?>(
        path: linkUrlPointer,
        get: (root) => root.linkUrl,
        set: (root, value) => root.copyWith(linkUrl: value as String),
      ),
      imageUrlPointer => ZorphyLens<ContextMenuRequested, Object?>(
        path: imageUrlPointer,
        get: (root) => root.imageUrl,
        set: (root, value) => root.copyWith(imageUrl: value as String),
      ),
      selectionTextPointer => ZorphyLens<ContextMenuRequested, Object?>(
        path: selectionTextPointer,
        get: (root) => root.selectionText,
        set: (root, value) => root.copyWith(selectionText: value as String),
      ),
      isEditablePointer => ZorphyLens<ContextMenuRequested, Object?>(
        path: isEditablePointer,
        get: (root) => root.isEditable,
        set: (root, value) => root.copyWith(isEditable: value as bool),
      ),
      pageUrlPointer => ZorphyLens<ContextMenuRequested, Object?>(
        path: pageUrlPointer,
        get: (root) => root.pageUrl,
        set: (root, value) => root.copyWith(pageUrl: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ContextMenuRequestedCopyWith {
  ContextMenuRequested call({
    String? webViewId,
    String? requestId,
    String? linkUrl,
    String? imageUrl,
    String? selectionText,
    bool? isEditable,
    String? pageUrl,
  });
}

final class _ContextMenuRequestedCopyWith
    implements ContextMenuRequestedCopyWith {
  const _ContextMenuRequestedCopyWith(this._value);

  final ContextMenuRequested _value;

  @override
  ContextMenuRequested call({
    Object? webViewId,
    Object? requestId,
    Object? linkUrl,
    Object? imageUrl,
    Object? selectionText,
    Object? isEditable,
    Object? pageUrl,
  }) {
    _value;
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      requestId: requestId == null ? _value.requestId : requestId as String,
      linkUrl: linkUrl == null ? _value.linkUrl : linkUrl as String,
      imageUrl: imageUrl == null ? _value.imageUrl : imageUrl as String,
      selectionText: selectionText == null
          ? _value.selectionText
          : selectionText as String,
      isEditable: isEditable == null ? _value.isEditable : isEditable as bool,
      pageUrl: pageUrl == null ? _value.pageUrl : pageUrl as String,
    );
  }
}

final class ContextMenuEntrySelected extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ContextMenuEntrySelected.fromTrusted({
    required this.webViewId,
    required this.entryId,
  });

  final String webViewId;

  final String entryId;

  static const ContextMenuEntrySelectedLenses lenses =
      ContextMenuEntrySelectedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String entryIdPointer = '/entryId';

  ContextMenuEntrySelectedCopyWith get copyWith =>
      _ContextMenuEntrySelectedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ContextMenuEntrySelected &&
        this.webViewId == other.webViewId &&
        this.entryId == other.entryId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, entryId]);

  @override
  String toString() =>
      'ContextMenuEntrySelected(webViewId: ${webViewId}, entryId: ${entryId})';

  static ZorphyBoundaryResult<ContextMenuEntrySelected> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<ContextMenuEntrySelected>(
        targetType: 'ContextMenuEntrySelected',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'entryId', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_entryId = rawMap['entryId'];
    final String? _entryId = _boundaryAs<String>(
      raw_entryId,
      entryIdPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ContextMenuEntrySelected>(
        targetType: 'ContextMenuEntrySelected',
        violations: violations,
      );
    }
    return BoundaryOk<ContextMenuEntrySelected>(
      ContextMenuEntrySelected.fromTrusted(
        webViewId: _webViewId!,
        entryId: _entryId!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ContextMenuEntrySelected',
      );
    }
    final map = <String, Object?>{'kind': 'context_menu_entry_selected'};
    map['webViewId'] = this.webViewId;
    map['entryId'] = this.entryId;
    return map;
  }

  static ZorphyBoundaryResult<ContextMenuEntrySelected> fromJson(
    Map<String, dynamic> json,
  ) {
    return ContextMenuEntrySelected.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ContextMenuEntrySelected].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ContextMenuEntrySelected, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ContextMenuEntrySelected, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      entryIdPointer => ZorphyLens<ContextMenuEntrySelected, Object?>(
        path: entryIdPointer,
        get: (root) => root.entryId,
        set: (root, value) => root.copyWith(entryId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ContextMenuEntrySelectedCopyWith {
  ContextMenuEntrySelected call({String? webViewId, String? entryId});
}

final class _ContextMenuEntrySelectedCopyWith
    implements ContextMenuEntrySelectedCopyWith {
  const _ContextMenuEntrySelectedCopyWith(this._value);

  final ContextMenuEntrySelected _value;

  @override
  ContextMenuEntrySelected call({Object? webViewId, Object? entryId}) {
    _value;
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      entryId: entryId == null ? _value.entryId : entryId as String,
    );
  }
}

final class HttpAuthRequested extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const HttpAuthRequested.fromTrusted({
    required this.webViewId,
    required this.challengeId,
    required this.host,
    required this.realm,
    required this.scheme,
    required this.previousFailure,
  });

  final String webViewId;

  final String challengeId;

  final String host;

  final String realm;

  final String scheme;

  final bool previousFailure;

  static const HttpAuthRequestedLenses lenses = HttpAuthRequestedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String challengeIdPointer = '/challengeId';

  static const String hostPointer = '/host';

  static const String realmPointer = '/realm';

  static const String schemePointer = '/scheme';

  static const String previousFailurePointer = '/previousFailure';

  HttpAuthRequestedCopyWith get copyWith => _HttpAuthRequestedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HttpAuthRequested &&
        this.webViewId == other.webViewId &&
        this.challengeId == other.challengeId &&
        this.host == other.host &&
        this.realm == other.realm &&
        this.scheme == other.scheme &&
        this.previousFailure == other.previousFailure;
  }

  @override
  int get hashCode => Object.hashAll([
    webViewId,
    challengeId,
    host,
    realm,
    scheme,
    previousFailure,
  ]);

  @override
  String toString() =>
      'HttpAuthRequested(webViewId: ${webViewId}, challengeId: ${challengeId}, host: ${host}, realm: ${realm}, scheme: ${scheme}, previousFailure: ${previousFailure})';

  static ZorphyBoundaryResult<HttpAuthRequested> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<HttpAuthRequested>(
        targetType: 'HttpAuthRequested',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'challengeId',
          'host',
          'realm',
          'scheme',
          'previousFailure',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_challengeId = rawMap['challengeId'];
    final String? _challengeId = _boundaryAs<String>(
      raw_challengeId,
      challengeIdPointer,
      violations,
    );
    final Object? raw_host = rawMap['host'];
    final String? _host = _boundaryAs<String>(
      raw_host,
      hostPointer,
      violations,
    );
    final Object? raw_realm = rawMap['realm'];
    final String? _realm = _boundaryAs<String>(
      raw_realm,
      realmPointer,
      violations,
    );
    final Object? raw_scheme = rawMap['scheme'];
    final String? _scheme = _boundaryAs<String>(
      raw_scheme,
      schemePointer,
      violations,
    );
    final Object? raw_previousFailure = rawMap['previousFailure'];
    final bool? _previousFailure = _boundaryAs<bool>(
      raw_previousFailure,
      previousFailurePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<HttpAuthRequested>(
        targetType: 'HttpAuthRequested',
        violations: violations,
      );
    }
    return BoundaryOk<HttpAuthRequested>(
      HttpAuthRequested.fromTrusted(
        webViewId: _webViewId!,
        challengeId: _challengeId!,
        host: _host!,
        realm: _realm!,
        scheme: _scheme!,
        previousFailure: _previousFailure!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding HttpAuthRequested',
      );
    }
    final map = <String, Object?>{'kind': 'http_auth_requested'};
    map['webViewId'] = this.webViewId;
    map['challengeId'] = this.challengeId;
    map['host'] = this.host;
    map['realm'] = this.realm;
    map['scheme'] = this.scheme;
    map['previousFailure'] = this.previousFailure;
    return map;
  }

  static ZorphyBoundaryResult<HttpAuthRequested> fromJson(
    Map<String, dynamic> json,
  ) {
    return HttpAuthRequested.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [HttpAuthRequested].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<HttpAuthRequested, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<HttpAuthRequested, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      challengeIdPointer => ZorphyLens<HttpAuthRequested, Object?>(
        path: challengeIdPointer,
        get: (root) => root.challengeId,
        set: (root, value) => root.copyWith(challengeId: value as String),
      ),
      hostPointer => ZorphyLens<HttpAuthRequested, Object?>(
        path: hostPointer,
        get: (root) => root.host,
        set: (root, value) => root.copyWith(host: value as String),
      ),
      realmPointer => ZorphyLens<HttpAuthRequested, Object?>(
        path: realmPointer,
        get: (root) => root.realm,
        set: (root, value) => root.copyWith(realm: value as String),
      ),
      schemePointer => ZorphyLens<HttpAuthRequested, Object?>(
        path: schemePointer,
        get: (root) => root.scheme,
        set: (root, value) => root.copyWith(scheme: value as String),
      ),
      previousFailurePointer => ZorphyLens<HttpAuthRequested, Object?>(
        path: previousFailurePointer,
        get: (root) => root.previousFailure,
        set: (root, value) => root.copyWith(previousFailure: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class HttpAuthRequestedCopyWith {
  HttpAuthRequested call({
    String? webViewId,
    String? challengeId,
    String? host,
    String? realm,
    String? scheme,
    bool? previousFailure,
  });
}

final class _HttpAuthRequestedCopyWith implements HttpAuthRequestedCopyWith {
  const _HttpAuthRequestedCopyWith(this._value);

  final HttpAuthRequested _value;

  @override
  HttpAuthRequested call({
    Object? webViewId,
    Object? challengeId,
    Object? host,
    Object? realm,
    Object? scheme,
    Object? previousFailure,
  }) {
    _value;
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      challengeId: challengeId == null
          ? _value.challengeId
          : challengeId as String,
      host: host == null ? _value.host : host as String,
      realm: realm == null ? _value.realm : realm as String,
      scheme: scheme == null ? _value.scheme : scheme as String,
      previousFailure: previousFailure == null
          ? _value.previousFailure
          : previousFailure as bool,
    );
  }
}

final class ClientCertRequested extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ClientCertRequested.fromTrusted({
    required this.webViewId,
    required this.challengeId,
    required this.protectedSpace,
    required this.certificateAuthoritiesJson,
  });

  final String webViewId;

  final String challengeId;

  final String protectedSpace;

  final String certificateAuthoritiesJson;

  static const ClientCertRequestedLenses lenses = ClientCertRequestedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String challengeIdPointer = '/challengeId';

  static const String protectedSpacePointer = '/protectedSpace';

  static const String certificateAuthoritiesJsonPointer =
      '/certificateAuthoritiesJson';

  ClientCertRequestedCopyWith get copyWith =>
      _ClientCertRequestedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ClientCertRequested &&
        this.webViewId == other.webViewId &&
        this.challengeId == other.challengeId &&
        this.protectedSpace == other.protectedSpace &&
        this.certificateAuthoritiesJson == other.certificateAuthoritiesJson;
  }

  @override
  int get hashCode => Object.hashAll([
    webViewId,
    challengeId,
    protectedSpace,
    certificateAuthoritiesJson,
  ]);

  @override
  String toString() =>
      'ClientCertRequested(webViewId: ${webViewId}, challengeId: ${challengeId}, protectedSpace: ${protectedSpace}, certificateAuthoritiesJson: ${certificateAuthoritiesJson})';

  static ZorphyBoundaryResult<ClientCertRequested> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<ClientCertRequested>(
        targetType: 'ClientCertRequested',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'challengeId',
          'protectedSpace',
          'certificateAuthoritiesJson',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_challengeId = rawMap['challengeId'];
    final String? _challengeId = _boundaryAs<String>(
      raw_challengeId,
      challengeIdPointer,
      violations,
    );
    final Object? raw_protectedSpace = rawMap['protectedSpace'];
    final String? _protectedSpace = _boundaryAs<String>(
      raw_protectedSpace,
      protectedSpacePointer,
      violations,
    );
    final Object? raw_certificateAuthoritiesJson =
        rawMap['certificateAuthoritiesJson'];
    final String? _certificateAuthoritiesJson = _boundaryAs<String>(
      raw_certificateAuthoritiesJson,
      certificateAuthoritiesJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ClientCertRequested>(
        targetType: 'ClientCertRequested',
        violations: violations,
      );
    }
    return BoundaryOk<ClientCertRequested>(
      ClientCertRequested.fromTrusted(
        webViewId: _webViewId!,
        challengeId: _challengeId!,
        protectedSpace: _protectedSpace!,
        certificateAuthoritiesJson: _certificateAuthoritiesJson!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ClientCertRequested',
      );
    }
    final map = <String, Object?>{'kind': 'client_cert_requested'};
    map['webViewId'] = this.webViewId;
    map['challengeId'] = this.challengeId;
    map['protectedSpace'] = this.protectedSpace;
    map['certificateAuthoritiesJson'] = this.certificateAuthoritiesJson;
    return map;
  }

  static ZorphyBoundaryResult<ClientCertRequested> fromJson(
    Map<String, dynamic> json,
  ) {
    return ClientCertRequested.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ClientCertRequested].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ClientCertRequested, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ClientCertRequested, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      challengeIdPointer => ZorphyLens<ClientCertRequested, Object?>(
        path: challengeIdPointer,
        get: (root) => root.challengeId,
        set: (root, value) => root.copyWith(challengeId: value as String),
      ),
      protectedSpacePointer => ZorphyLens<ClientCertRequested, Object?>(
        path: protectedSpacePointer,
        get: (root) => root.protectedSpace,
        set: (root, value) => root.copyWith(protectedSpace: value as String),
      ),
      certificateAuthoritiesJsonPointer =>
        ZorphyLens<ClientCertRequested, Object?>(
          path: certificateAuthoritiesJsonPointer,
          get: (root) => root.certificateAuthoritiesJson,
          set: (root, value) =>
              root.copyWith(certificateAuthoritiesJson: value as String),
        ),
      _ => null,
    };
  }
}

abstract interface class ClientCertRequestedCopyWith {
  ClientCertRequested call({
    String? webViewId,
    String? challengeId,
    String? protectedSpace,
    String? certificateAuthoritiesJson,
  });
}

final class _ClientCertRequestedCopyWith
    implements ClientCertRequestedCopyWith {
  const _ClientCertRequestedCopyWith(this._value);

  final ClientCertRequested _value;

  @override
  ClientCertRequested call({
    Object? webViewId,
    Object? challengeId,
    Object? protectedSpace,
    Object? certificateAuthoritiesJson,
  }) {
    _value;
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      challengeId: challengeId == null
          ? _value.challengeId
          : challengeId as String,
      protectedSpace: protectedSpace == null
          ? _value.protectedSpace
          : protectedSpace as String,
      certificateAuthoritiesJson: certificateAuthoritiesJson == null
          ? _value.certificateAuthoritiesJson
          : certificateAuthoritiesJson as String,
    );
  }
}

final class ServerTrustRequested extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ServerTrustRequested.fromTrusted({
    required this.webViewId,
    required this.challengeId,
    required this.protectedSpace,
    required this.certificateJson,
  });

  final String webViewId;

  final String challengeId;

  final String protectedSpace;

  final String certificateJson;

  static const ServerTrustRequestedLenses lenses = ServerTrustRequestedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String challengeIdPointer = '/challengeId';

  static const String protectedSpacePointer = '/protectedSpace';

  static const String certificateJsonPointer = '/certificateJson';

  ServerTrustRequestedCopyWith get copyWith =>
      _ServerTrustRequestedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ServerTrustRequested &&
        this.webViewId == other.webViewId &&
        this.challengeId == other.challengeId &&
        this.protectedSpace == other.protectedSpace &&
        this.certificateJson == other.certificateJson;
  }

  @override
  int get hashCode =>
      Object.hashAll([webViewId, challengeId, protectedSpace, certificateJson]);

  @override
  String toString() =>
      'ServerTrustRequested(webViewId: ${webViewId}, challengeId: ${challengeId}, protectedSpace: ${protectedSpace}, certificateJson: ${certificateJson})';

  static ZorphyBoundaryResult<ServerTrustRequested> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<ServerTrustRequested>(
        targetType: 'ServerTrustRequested',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'challengeId',
          'protectedSpace',
          'certificateJson',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_challengeId = rawMap['challengeId'];
    final String? _challengeId = _boundaryAs<String>(
      raw_challengeId,
      challengeIdPointer,
      violations,
    );
    final Object? raw_protectedSpace = rawMap['protectedSpace'];
    final String? _protectedSpace = _boundaryAs<String>(
      raw_protectedSpace,
      protectedSpacePointer,
      violations,
    );
    final Object? raw_certificateJson = rawMap['certificateJson'];
    final String? _certificateJson = _boundaryAs<String>(
      raw_certificateJson,
      certificateJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ServerTrustRequested>(
        targetType: 'ServerTrustRequested',
        violations: violations,
      );
    }
    return BoundaryOk<ServerTrustRequested>(
      ServerTrustRequested.fromTrusted(
        webViewId: _webViewId!,
        challengeId: _challengeId!,
        protectedSpace: _protectedSpace!,
        certificateJson: _certificateJson!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ServerTrustRequested',
      );
    }
    final map = <String, Object?>{'kind': 'server_trust_requested'};
    map['webViewId'] = this.webViewId;
    map['challengeId'] = this.challengeId;
    map['protectedSpace'] = this.protectedSpace;
    map['certificateJson'] = this.certificateJson;
    return map;
  }

  static ZorphyBoundaryResult<ServerTrustRequested> fromJson(
    Map<String, dynamic> json,
  ) {
    return ServerTrustRequested.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ServerTrustRequested].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ServerTrustRequested, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ServerTrustRequested, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      challengeIdPointer => ZorphyLens<ServerTrustRequested, Object?>(
        path: challengeIdPointer,
        get: (root) => root.challengeId,
        set: (root, value) => root.copyWith(challengeId: value as String),
      ),
      protectedSpacePointer => ZorphyLens<ServerTrustRequested, Object?>(
        path: protectedSpacePointer,
        get: (root) => root.protectedSpace,
        set: (root, value) => root.copyWith(protectedSpace: value as String),
      ),
      certificateJsonPointer => ZorphyLens<ServerTrustRequested, Object?>(
        path: certificateJsonPointer,
        get: (root) => root.certificateJson,
        set: (root, value) => root.copyWith(certificateJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ServerTrustRequestedCopyWith {
  ServerTrustRequested call({
    String? webViewId,
    String? challengeId,
    String? protectedSpace,
    String? certificateJson,
  });
}

final class _ServerTrustRequestedCopyWith
    implements ServerTrustRequestedCopyWith {
  const _ServerTrustRequestedCopyWith(this._value);

  final ServerTrustRequested _value;

  @override
  ServerTrustRequested call({
    Object? webViewId,
    Object? challengeId,
    Object? protectedSpace,
    Object? certificateJson,
  }) {
    _value;
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      challengeId: challengeId == null
          ? _value.challengeId
          : challengeId as String,
      protectedSpace: protectedSpace == null
          ? _value.protectedSpace
          : protectedSpace as String,
      certificateJson: certificateJson == null
          ? _value.certificateJson
          : certificateJson as String,
    );
  }
}

final class SslErrorOccurred extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const SslErrorOccurred.fromTrusted({
    required this.webViewId,
    required this.challengeId,
    required this.url,
    required this.certificateJson,
  });

  final String webViewId;

  final String challengeId;

  final String url;

  final String certificateJson;

  static const SslErrorOccurredLenses lenses = SslErrorOccurredLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String challengeIdPointer = '/challengeId';

  static const String urlPointer = '/url';

  static const String certificateJsonPointer = '/certificateJson';

  SslErrorOccurredCopyWith get copyWith => _SslErrorOccurredCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SslErrorOccurred &&
        this.webViewId == other.webViewId &&
        this.challengeId == other.challengeId &&
        this.url == other.url &&
        this.certificateJson == other.certificateJson;
  }

  @override
  int get hashCode =>
      Object.hashAll([webViewId, challengeId, url, certificateJson]);

  @override
  String toString() =>
      'SslErrorOccurred(webViewId: ${webViewId}, challengeId: ${challengeId}, url: ${url}, certificateJson: ${certificateJson})';

  static ZorphyBoundaryResult<SslErrorOccurred> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<SslErrorOccurred>(
        targetType: 'SslErrorOccurred',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'challengeId',
          'url',
          'certificateJson',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_challengeId = rawMap['challengeId'];
    final String? _challengeId = _boundaryAs<String>(
      raw_challengeId,
      challengeIdPointer,
      violations,
    );
    final Object? raw_url = rawMap['url'];
    final String? _url = _boundaryAs<String>(raw_url, urlPointer, violations);
    final Object? raw_certificateJson = rawMap['certificateJson'];
    final String? _certificateJson = _boundaryAs<String>(
      raw_certificateJson,
      certificateJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<SslErrorOccurred>(
        targetType: 'SslErrorOccurred',
        violations: violations,
      );
    }
    return BoundaryOk<SslErrorOccurred>(
      SslErrorOccurred.fromTrusted(
        webViewId: _webViewId!,
        challengeId: _challengeId!,
        url: _url!,
        certificateJson: _certificateJson!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding SslErrorOccurred',
      );
    }
    final map = <String, Object?>{'kind': 'ssl_error_occurred'};
    map['webViewId'] = this.webViewId;
    map['challengeId'] = this.challengeId;
    map['url'] = this.url;
    map['certificateJson'] = this.certificateJson;
    return map;
  }

  static ZorphyBoundaryResult<SslErrorOccurred> fromJson(
    Map<String, dynamic> json,
  ) {
    return SslErrorOccurred.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SslErrorOccurred].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SslErrorOccurred, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<SslErrorOccurred, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      challengeIdPointer => ZorphyLens<SslErrorOccurred, Object?>(
        path: challengeIdPointer,
        get: (root) => root.challengeId,
        set: (root, value) => root.copyWith(challengeId: value as String),
      ),
      urlPointer => ZorphyLens<SslErrorOccurred, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as String),
      ),
      certificateJsonPointer => ZorphyLens<SslErrorOccurred, Object?>(
        path: certificateJsonPointer,
        get: (root) => root.certificateJson,
        set: (root, value) => root.copyWith(certificateJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class SslErrorOccurredCopyWith {
  SslErrorOccurred call({
    String? webViewId,
    String? challengeId,
    String? url,
    String? certificateJson,
  });
}

final class _SslErrorOccurredCopyWith implements SslErrorOccurredCopyWith {
  const _SslErrorOccurredCopyWith(this._value);

  final SslErrorOccurred _value;

  @override
  SslErrorOccurred call({
    Object? webViewId,
    Object? challengeId,
    Object? url,
    Object? certificateJson,
  }) {
    _value;
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      challengeId: challengeId == null
          ? _value.challengeId
          : challengeId as String,
      url: url == null ? _value.url : url as String,
      certificateJson: certificateJson == null
          ? _value.certificateJson
          : certificateJson as String,
    );
  }
}

final class SafeBrowsingHitOccurred extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const SafeBrowsingHitOccurred.fromTrusted({
    required this.webViewId,
    required this.challengeId,
    required this.threatenedUrl,
    required this.threatType,
  });

  final String webViewId;

  final String challengeId;

  final String threatenedUrl;

  final String threatType;

  static const SafeBrowsingHitOccurredLenses lenses =
      SafeBrowsingHitOccurredLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String challengeIdPointer = '/challengeId';

  static const String threatenedUrlPointer = '/threatenedUrl';

  static const String threatTypePointer = '/threatType';

  SafeBrowsingHitOccurredCopyWith get copyWith =>
      _SafeBrowsingHitOccurredCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SafeBrowsingHitOccurred &&
        this.webViewId == other.webViewId &&
        this.challengeId == other.challengeId &&
        this.threatenedUrl == other.threatenedUrl &&
        this.threatType == other.threatType;
  }

  @override
  int get hashCode =>
      Object.hashAll([webViewId, challengeId, threatenedUrl, threatType]);

  @override
  String toString() =>
      'SafeBrowsingHitOccurred(webViewId: ${webViewId}, challengeId: ${challengeId}, threatenedUrl: ${threatenedUrl}, threatType: ${threatType})';

  static ZorphyBoundaryResult<SafeBrowsingHitOccurred> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<SafeBrowsingHitOccurred>(
        targetType: 'SafeBrowsingHitOccurred',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'challengeId',
          'threatenedUrl',
          'threatType',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_challengeId = rawMap['challengeId'];
    final String? _challengeId = _boundaryAs<String>(
      raw_challengeId,
      challengeIdPointer,
      violations,
    );
    final Object? raw_threatenedUrl = rawMap['threatenedUrl'];
    final String? _threatenedUrl = _boundaryAs<String>(
      raw_threatenedUrl,
      threatenedUrlPointer,
      violations,
    );
    final Object? raw_threatType = rawMap['threatType'];
    final String? _threatType = _boundaryAs<String>(
      raw_threatType,
      threatTypePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<SafeBrowsingHitOccurred>(
        targetType: 'SafeBrowsingHitOccurred',
        violations: violations,
      );
    }
    return BoundaryOk<SafeBrowsingHitOccurred>(
      SafeBrowsingHitOccurred.fromTrusted(
        webViewId: _webViewId!,
        challengeId: _challengeId!,
        threatenedUrl: _threatenedUrl!,
        threatType: _threatType!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding SafeBrowsingHitOccurred',
      );
    }
    final map = <String, Object?>{'kind': 'safe_browsing_hit_occurred'};
    map['webViewId'] = this.webViewId;
    map['challengeId'] = this.challengeId;
    map['threatenedUrl'] = this.threatenedUrl;
    map['threatType'] = this.threatType;
    return map;
  }

  static ZorphyBoundaryResult<SafeBrowsingHitOccurred> fromJson(
    Map<String, dynamic> json,
  ) {
    return SafeBrowsingHitOccurred.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SafeBrowsingHitOccurred].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SafeBrowsingHitOccurred, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<SafeBrowsingHitOccurred, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      challengeIdPointer => ZorphyLens<SafeBrowsingHitOccurred, Object?>(
        path: challengeIdPointer,
        get: (root) => root.challengeId,
        set: (root, value) => root.copyWith(challengeId: value as String),
      ),
      threatenedUrlPointer => ZorphyLens<SafeBrowsingHitOccurred, Object?>(
        path: threatenedUrlPointer,
        get: (root) => root.threatenedUrl,
        set: (root, value) => root.copyWith(threatenedUrl: value as String),
      ),
      threatTypePointer => ZorphyLens<SafeBrowsingHitOccurred, Object?>(
        path: threatTypePointer,
        get: (root) => root.threatType,
        set: (root, value) => root.copyWith(threatType: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class SafeBrowsingHitOccurredCopyWith {
  SafeBrowsingHitOccurred call({
    String? webViewId,
    String? challengeId,
    String? threatenedUrl,
    String? threatType,
  });
}

final class _SafeBrowsingHitOccurredCopyWith
    implements SafeBrowsingHitOccurredCopyWith {
  const _SafeBrowsingHitOccurredCopyWith(this._value);

  final SafeBrowsingHitOccurred _value;

  @override
  SafeBrowsingHitOccurred call({
    Object? webViewId,
    Object? challengeId,
    Object? threatenedUrl,
    Object? threatType,
  }) {
    _value;
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      challengeId: challengeId == null
          ? _value.challengeId
          : challengeId as String,
      threatenedUrl: threatenedUrl == null
          ? _value.threatenedUrl
          : threatenedUrl as String,
      threatType: threatType == null ? _value.threatType : threatType as String,
    );
  }
}

class WebViewEventMockData {
  WebViewEventMockData._();

  static WebViewEvent single({int seed = 0, int depth = 0}) {
    return switch (seed % 38) {
      0 => CreatedMockData.single(seed: seed, depth: depth),
      1 => LoadStartedMockData.single(seed: seed, depth: depth),
      2 => ProgressChangedMockData.single(seed: seed, depth: depth),
      3 => LoadStoppedMockData.single(seed: seed, depth: depth),
      4 => LoadFailedMockData.single(seed: seed, depth: depth),
      5 => NavigationStateChangedMockData.single(seed: seed, depth: depth),
      6 => BridgeMessageReceivedMockData.single(seed: seed, depth: depth),
      7 => CaptureRecordedMockData.single(seed: seed, depth: depth),
      8 => DisposedMockData.single(seed: seed, depth: depth),
      9 => PageTitleChangedMockData.single(seed: seed, depth: depth),
      10 => PageUrlChangedMockData.single(seed: seed, depth: depth),
      11 => HistoryChangedMockData.single(seed: seed, depth: depth),
      12 => WebMessageReceivedMockData.single(seed: seed, depth: depth),
      13 => PrintJobStateChangedMockData.single(seed: seed, depth: depth),
      14 => MediaCaptureStateChangedMockData.single(seed: seed, depth: depth),
      15 => PasskeyRequestedMockData.single(seed: seed, depth: depth),
      16 => NotificationPermissionRequestedMockData.single(
        seed: seed,
        depth: depth,
      ),
      17 => NotificationClickedMockData.single(seed: seed, depth: depth),
      18 => JavaScriptDialogRequestedMockData.single(seed: seed, depth: depth),
      19 => ConsoleMessageLoggedMockData.single(seed: seed, depth: depth),
      20 => HttpErrorReceivedMockData.single(seed: seed, depth: depth),
      21 => NetworkErrorReceivedMockData.single(seed: seed, depth: depth),
      22 => ProcessTerminatedMockData.single(seed: seed, depth: depth),
      23 => ProcessUnresponsiveMockData.single(seed: seed, depth: depth),
      24 => PermissionRequestedMockData.single(seed: seed, depth: depth),
      25 => WindowRequestedMockData.single(seed: seed, depth: depth),
      26 => NavigationRequestedMockData.single(seed: seed, depth: depth),
      27 => FileChooserRequestedMockData.single(seed: seed, depth: depth),
      28 => FullscreenChangedMockData.single(seed: seed, depth: depth),
      29 => DownloadRequestedMockData.single(seed: seed, depth: depth),
      30 => DownloadProgressChangedMockData.single(seed: seed, depth: depth),
      31 => ContextMenuRequestedMockData.single(seed: seed, depth: depth),
      32 => ContextMenuEntrySelectedMockData.single(seed: seed, depth: depth),
      33 => HttpAuthRequestedMockData.single(seed: seed, depth: depth),
      34 => ClientCertRequestedMockData.single(seed: seed, depth: depth),
      35 => ServerTrustRequestedMockData.single(seed: seed, depth: depth),
      36 => SslErrorOccurredMockData.single(seed: seed, depth: depth),
      37 => SafeBrowsingHitOccurredMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static WebViewEvent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebViewEvent> list({int count = 10}) {
    return List<WebViewEvent>.generate(count, (index) => single(seed: index));
  }
}

class CreatedMockData {
  CreatedMockData._();

  static Created single({int seed = 0, int depth = 0}) {
    return Created.fromTrusted(webViewId: 'webviewid-${seed}');
  }

  static Created? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Created> list({int count = 10}) {
    return List<Created>.generate(count, (index) => single(seed: index));
  }
}

class LoadStartedMockData {
  LoadStartedMockData._();

  static LoadStarted single({int seed = 0, int depth = 0}) {
    return LoadStarted.fromTrusted(
      webViewId: 'webviewid-${seed}',
      url: Uri.parse('https://example.com/${seed}'),
    );
  }

  static LoadStarted? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<LoadStarted> list({int count = 10}) {
    return List<LoadStarted>.generate(count, (index) => single(seed: index));
  }
}

class ProgressChangedMockData {
  ProgressChangedMockData._();

  static ProgressChanged single({int seed = 0, int depth = 0}) {
    return ProgressChanged.fromTrusted(
      webViewId: 'webviewid-${seed}',
      progress: (seed % 97 + 405).toDouble() + 0.5,
    );
  }

  static ProgressChanged? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ProgressChanged> list({int count = 10}) {
    return List<ProgressChanged>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class LoadStoppedMockData {
  LoadStoppedMockData._();

  static LoadStopped single({int seed = 0, int depth = 0}) {
    return LoadStopped.fromTrusted(
      webViewId: 'webviewid-${seed}',
      url: Uri.parse('https://example.com/${seed}'),
      title: 'title-${seed}',
    );
  }

  static LoadStopped? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<LoadStopped> list({int count = 10}) {
    return List<LoadStopped>.generate(count, (index) => single(seed: index));
  }
}

class LoadFailedMockData {
  LoadFailedMockData._();

  static LoadFailed single({int seed = 0, int depth = 0}) {
    return LoadFailed.fromTrusted(
      webViewId: 'webviewid-${seed}',
      code: 'code-${seed}',
      message: 'message-${seed}',
      statusCode: seed % 97 + 535,
      isMainFrame: seed.isEven,
    );
  }

  static LoadFailed? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<LoadFailed> list({int count = 10}) {
    return List<LoadFailed>.generate(count, (index) => single(seed: index));
  }
}

class NavigationStateChangedMockData {
  NavigationStateChangedMockData._();

  static NavigationStateChanged single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'NavigationStateChangedMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return NavigationStateChanged.fromTrusted(
      webViewId: 'webviewid-${seed}',
      state: NavigationStateMockData.single(seed: seed, depth: depth + 1),
    );
  }

  static NavigationStateChanged? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NavigationStateChanged> list({int count = 10}) {
    return List<NavigationStateChanged>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class BridgeMessageReceivedMockData {
  BridgeMessageReceivedMockData._();

  static BridgeMessageReceived single({int seed = 0, int depth = 0}) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: 'webviewid-${seed}',
      messageId: 'messageid-${seed}',
      handler: 'handler-${seed}',
      payloadJson: 'payloadjson-${seed}',
      origin: 'origin-${seed}',
    );
  }

  static BridgeMessageReceived? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<BridgeMessageReceived> list({int count = 10}) {
    return List<BridgeMessageReceived>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class CaptureRecordedMockData {
  CaptureRecordedMockData._();

  static CaptureRecorded single({int seed = 0, int depth = 0}) {
    return CaptureRecorded.fromTrusted(
      webViewId: 'webviewid-${seed}',
      exchangeId: 'exchangeid-${seed}',
    );
  }

  static CaptureRecorded? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CaptureRecorded> list({int count = 10}) {
    return List<CaptureRecorded>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class DisposedMockData {
  DisposedMockData._();

  static Disposed single({int seed = 0, int depth = 0}) {
    return Disposed.fromTrusted(webViewId: 'webviewid-${seed}');
  }

  static Disposed? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Disposed> list({int count = 10}) {
    return List<Disposed>.generate(count, (index) => single(seed: index));
  }
}

class PageTitleChangedMockData {
  PageTitleChangedMockData._();

  static PageTitleChanged single({int seed = 0, int depth = 0}) {
    return PageTitleChanged.fromTrusted(
      webViewId: 'webviewid-${seed}',
      title: 'title-${seed}',
    );
  }

  static PageTitleChanged? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PageTitleChanged> list({int count = 10}) {
    return List<PageTitleChanged>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class PageUrlChangedMockData {
  PageUrlChangedMockData._();

  static PageUrlChanged single({int seed = 0, int depth = 0}) {
    return PageUrlChanged.fromTrusted(
      webViewId: 'webviewid-${seed}',
      url: Uri.parse('https://example.com/${seed}'),
    );
  }

  static PageUrlChanged? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PageUrlChanged> list({int count = 10}) {
    return List<PageUrlChanged>.generate(count, (index) => single(seed: index));
  }
}

class HistoryChangedMockData {
  HistoryChangedMockData._();

  static HistoryChanged single({int seed = 0, int depth = 0}) {
    return HistoryChanged.fromTrusted(
      webViewId: 'webviewid-${seed}',
      canGoBack: (seed + 487) % 2 == 0,
      canGoForward: (seed + 213) % 2 == 0,
    );
  }

  static HistoryChanged? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<HistoryChanged> list({int count = 10}) {
    return List<HistoryChanged>.generate(count, (index) => single(seed: index));
  }
}

class WebMessageReceivedMockData {
  WebMessageReceivedMockData._();

  static WebMessageReceived single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'WebMessageReceivedMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return WebMessageReceived.fromTrusted(
      webViewId: 'webviewid-${seed}',
      message: WebMessageMockData.single(seed: seed, depth: depth + 1),
    );
  }

  static WebMessageReceived? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebMessageReceived> list({int count = 10}) {
    return List<WebMessageReceived>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class PrintJobStateChangedMockData {
  PrintJobStateChangedMockData._();

  static PrintJobStateChanged single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'PrintJobStateChangedMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return PrintJobStateChanged.fromTrusted(
      webViewId: 'webviewid-${seed}',
      jobId: 'jobid-${seed}',
      state: PrintJobStateMockData.single(seed: seed, depth: depth + 1),
    );
  }

  static PrintJobStateChanged? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJobStateChanged> list({int count = 10}) {
    return List<PrintJobStateChanged>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class MediaCaptureStateChangedMockData {
  MediaCaptureStateChangedMockData._();

  static MediaCaptureStateChanged single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'MediaCaptureStateChangedMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: 'webviewid-${seed}',
      state: MediaCaptureStateMockData.single(seed: seed, depth: depth + 1),
    );
  }

  static MediaCaptureStateChanged? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<MediaCaptureStateChanged> list({int count = 10}) {
    return List<MediaCaptureStateChanged>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class PasskeyRequestedMockData {
  PasskeyRequestedMockData._();

  static PasskeyRequested single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'PasskeyRequestedMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return PasskeyRequested.fromTrusted(
      webViewId: 'webviewid-${seed}',
      request: PasskeyRequestMockData.single(seed: seed, depth: depth + 1),
    );
  }

  static PasskeyRequested? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PasskeyRequested> list({int count = 10}) {
    return List<PasskeyRequested>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class NotificationPermissionRequestedMockData {
  NotificationPermissionRequestedMockData._();

  static NotificationPermissionRequested single({int seed = 0, int depth = 0}) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: 'webviewid-${seed}',
      requestId: 'requestid-${seed}',
    );
  }

  static NotificationPermissionRequested? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NotificationPermissionRequested> list({int count = 10}) {
    return List<NotificationPermissionRequested>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class NotificationClickedMockData {
  NotificationClickedMockData._();

  static NotificationClicked single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'NotificationClickedMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return NotificationClicked.fromTrusted(
      webViewId: 'webviewid-${seed}',
      notification: WebNotificationMockData.single(
        seed: seed,
        depth: depth + 1,
      ),
    );
  }

  static NotificationClicked? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NotificationClicked> list({int count = 10}) {
    return List<NotificationClicked>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class JavaScriptDialogRequestedMockData {
  JavaScriptDialogRequestedMockData._();

  static JavaScriptDialogRequested single({int seed = 0, int depth = 0}) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: 'webviewid-${seed}',
      requestId: 'requestid-${seed}',
      dialogKind: 'dialogkind-${seed}',
      message: 'message-${seed}',
      defaultText: 'defaulttext-${seed}',
    );
  }

  static JavaScriptDialogRequested? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JavaScriptDialogRequested> list({int count = 10}) {
    return List<JavaScriptDialogRequested>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ConsoleMessageLoggedMockData {
  ConsoleMessageLoggedMockData._();

  static ConsoleMessageLogged single({int seed = 0, int depth = 0}) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: 'webviewid-${seed}',
      level: 'level-${seed}',
      text: 'text-${seed}',
      source: 'source-${seed}',
    );
  }

  static ConsoleMessageLogged? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ConsoleMessageLogged> list({int count = 10}) {
    return List<ConsoleMessageLogged>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class HttpErrorReceivedMockData {
  HttpErrorReceivedMockData._();

  static HttpErrorReceived single({int seed = 0, int depth = 0}) {
    return HttpErrorReceived.fromTrusted(
      webViewId: 'webviewid-${seed}',
      url: Uri.parse('https://example.com/${seed}'),
      statusCode: seed % 97 + 535,
    );
  }

  static HttpErrorReceived? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<HttpErrorReceived> list({int count = 10}) {
    return List<HttpErrorReceived>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class NetworkErrorReceivedMockData {
  NetworkErrorReceivedMockData._();

  static NetworkErrorReceived single({int seed = 0, int depth = 0}) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: 'webviewid-${seed}',
      url: Uri.parse('https://example.com/${seed}'),
      code: 'code-${seed}',
      description: 'description-${seed}',
    );
  }

  static NetworkErrorReceived? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NetworkErrorReceived> list({int count = 10}) {
    return List<NetworkErrorReceived>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ProcessTerminatedMockData {
  ProcessTerminatedMockData._();

  static ProcessTerminated single({int seed = 0, int depth = 0}) {
    return ProcessTerminated.fromTrusted(
      webViewId: 'webviewid-${seed}',
      reason: 'reason-${seed}',
    );
  }

  static ProcessTerminated? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ProcessTerminated> list({int count = 10}) {
    return List<ProcessTerminated>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ProcessUnresponsiveMockData {
  ProcessUnresponsiveMockData._();

  static ProcessUnresponsive single({int seed = 0, int depth = 0}) {
    return ProcessUnresponsive.fromTrusted(webViewId: 'webviewid-${seed}');
  }

  static ProcessUnresponsive? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ProcessUnresponsive> list({int count = 10}) {
    return List<ProcessUnresponsive>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class PermissionRequestedMockData {
  PermissionRequestedMockData._();

  static PermissionRequested single({int seed = 0, int depth = 0}) {
    return PermissionRequested.fromTrusted(
      webViewId: 'webviewid-${seed}',
      requestId: 'requestid-${seed}',
      resource: 'resource-${seed}',
      origin: 'origin-${seed}',
    );
  }

  static PermissionRequested? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PermissionRequested> list({int count = 10}) {
    return List<PermissionRequested>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class WindowRequestedMockData {
  WindowRequestedMockData._();

  static WindowRequested single({int seed = 0, int depth = 0}) {
    return WindowRequested.fromTrusted(
      webViewId: 'webviewid-${seed}',
      requestId: 'requestid-${seed}',
      targetUrl: 'targeturl-${seed}',
      windowFeaturesJson: 'windowfeaturesjson-${seed}',
    );
  }

  static WindowRequested? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WindowRequested> list({int count = 10}) {
    return List<WindowRequested>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class NavigationRequestedMockData {
  NavigationRequestedMockData._();

  static NavigationRequested single({int seed = 0, int depth = 0}) {
    return NavigationRequested.fromTrusted(
      webViewId: 'webviewid-${seed}',
      requestId: 'requestid-${seed}',
      url: 'url-${seed}',
      isMainFrame: seed.isEven,
      navigationType: 'navigationtype-${seed}',
      isResponse: (seed + 947) % 2 == 0,
      mimeType: 'mimetype-${seed}',
      canShowMIMEType: (seed + 187) % 2 == 0,
      shouldPerformDownload: seed.isEven,
    );
  }

  static NavigationRequested? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NavigationRequested> list({int count = 10}) {
    return List<NavigationRequested>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class FileChooserRequestedMockData {
  FileChooserRequestedMockData._();

  static FileChooserRequested single({int seed = 0, int depth = 0}) {
    return FileChooserRequested.fromTrusted(
      webViewId: 'webviewid-${seed}',
      requestId: 'requestid-${seed}',
      acceptTypesJson: 'accepttypesjson-${seed}',
      allowsMultiple: seed.isEven,
    );
  }

  static FileChooserRequested? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<FileChooserRequested> list({int count = 10}) {
    return List<FileChooserRequested>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class FullscreenChangedMockData {
  FullscreenChangedMockData._();

  static FullscreenChanged single({int seed = 0, int depth = 0}) {
    return FullscreenChanged.fromTrusted(
      webViewId: 'webviewid-${seed}',
      isFullscreen: (seed + 893) % 2 == 0,
    );
  }

  static FullscreenChanged? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<FullscreenChanged> list({int count = 10}) {
    return List<FullscreenChanged>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class DownloadRequestedMockData {
  DownloadRequestedMockData._();

  static DownloadRequested single({int seed = 0, int depth = 0}) {
    return DownloadRequested.fromTrusted(
      webViewId: 'webviewid-${seed}',
      requestId: 'requestid-${seed}',
      url: 'url-${seed}',
      mimeType: 'mimetype-${seed}',
      filename: 'filename-${seed}',
      disposition: 'disposition-${seed}',
    );
  }

  static DownloadRequested? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<DownloadRequested> list({int count = 10}) {
    return List<DownloadRequested>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class DownloadProgressChangedMockData {
  DownloadProgressChangedMockData._();

  static DownloadProgressChanged single({int seed = 0, int depth = 0}) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: 'webviewid-${seed}',
      downloadId: 'downloadid-${seed}',
      receivedBytes: seed % 97 + 858,
      totalBytes: seed % 97 + 847,
      done: seed.isEven,
    );
  }

  static DownloadProgressChanged? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<DownloadProgressChanged> list({int count = 10}) {
    return List<DownloadProgressChanged>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ContextMenuRequestedMockData {
  ContextMenuRequestedMockData._();

  static ContextMenuRequested single({int seed = 0, int depth = 0}) {
    return ContextMenuRequested.fromTrusted(
      webViewId: 'webviewid-${seed}',
      requestId: 'requestid-${seed}',
      linkUrl: 'linkurl-${seed}',
      imageUrl: 'imageurl-${seed}',
      selectionText: 'selectiontext-${seed}',
      isEditable: seed.isEven,
      pageUrl: 'pageurl-${seed}',
    );
  }

  static ContextMenuRequested? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ContextMenuRequested> list({int count = 10}) {
    return List<ContextMenuRequested>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ContextMenuEntrySelectedMockData {
  ContextMenuEntrySelectedMockData._();

  static ContextMenuEntrySelected single({int seed = 0, int depth = 0}) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: 'webviewid-${seed}',
      entryId: 'entryid-${seed}',
    );
  }

  static ContextMenuEntrySelected? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ContextMenuEntrySelected> list({int count = 10}) {
    return List<ContextMenuEntrySelected>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class HttpAuthRequestedMockData {
  HttpAuthRequestedMockData._();

  static HttpAuthRequested single({int seed = 0, int depth = 0}) {
    return HttpAuthRequested.fromTrusted(
      webViewId: 'webviewid-${seed}',
      challengeId: 'challengeid-${seed}',
      host: 'host-${seed}',
      realm: 'realm-${seed}',
      scheme: 'scheme-${seed}',
      previousFailure: (seed + 715) % 2 == 0,
    );
  }

  static HttpAuthRequested? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<HttpAuthRequested> list({int count = 10}) {
    return List<HttpAuthRequested>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ClientCertRequestedMockData {
  ClientCertRequestedMockData._();

  static ClientCertRequested single({int seed = 0, int depth = 0}) {
    return ClientCertRequested.fromTrusted(
      webViewId: 'webviewid-${seed}',
      challengeId: 'challengeid-${seed}',
      protectedSpace: 'protectedspace-${seed}',
      certificateAuthoritiesJson: 'certificateauthoritiesjson-${seed}',
    );
  }

  static ClientCertRequested? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ClientCertRequested> list({int count = 10}) {
    return List<ClientCertRequested>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ServerTrustRequestedMockData {
  ServerTrustRequestedMockData._();

  static ServerTrustRequested single({int seed = 0, int depth = 0}) {
    return ServerTrustRequested.fromTrusted(
      webViewId: 'webviewid-${seed}',
      challengeId: 'challengeid-${seed}',
      protectedSpace: 'protectedspace-${seed}',
      certificateJson: 'certificatejson-${seed}',
    );
  }

  static ServerTrustRequested? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ServerTrustRequested> list({int count = 10}) {
    return List<ServerTrustRequested>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class SslErrorOccurredMockData {
  SslErrorOccurredMockData._();

  static SslErrorOccurred single({int seed = 0, int depth = 0}) {
    return SslErrorOccurred.fromTrusted(
      webViewId: 'webviewid-${seed}',
      challengeId: 'challengeid-${seed}',
      url: 'url-${seed}',
      certificateJson: 'certificatejson-${seed}',
    );
  }

  static SslErrorOccurred? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SslErrorOccurred> list({int count = 10}) {
    return List<SslErrorOccurred>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class SafeBrowsingHitOccurredMockData {
  SafeBrowsingHitOccurredMockData._();

  static SafeBrowsingHitOccurred single({int seed = 0, int depth = 0}) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: 'webviewid-${seed}',
      challengeId: 'challengeid-${seed}',
      threatenedUrl: 'threatenedurl-${seed}',
      threatType: 'threattype-${seed}',
    );
  }

  static SafeBrowsingHitOccurred? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SafeBrowsingHitOccurred> list({int count = 10}) {
    return List<SafeBrowsingHitOccurred>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

List<FieldViolation> _boundaryPrefix(
  List<FieldViolation> violations,
  String path,
) {
  return violations
      .map(
        (violation) => FieldViolation(
          path: path + violation.path,
          expected: violation.expected,
          actual: violation.actual,
          code: violation.code,
        ),
      )
      .toList();
}

T? _boundaryAs<T>(Object? value, String path, List<FieldViolation> violations) {
  if (value is T) {
    return value;
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: '$T',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) {
    return value;
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Map<String, Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

double? _boundaryDouble(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is double) {
    return value;
  }
  if (value is num) {
    return value.toDouble();
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'double',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

Uri? _boundaryUri(Object? value, String path, List<FieldViolation> violations) {
  if (value is Uri) {
    return value;
  }
  if (value is String) {
    final parsed = Uri.tryParse(value);
    if (parsed != null) {
      return parsed;
    }
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Uri (String)',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [Created] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `Created.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CreatedLenses {
  const CreatedLenses();

  ZorphyLens<Created, String> get webViewId =>
      const ZorphyLens<Created, String>(
        path: Created.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(Created root) => root.webViewId;

  static Created _setWebViewId(Created root, String value) =>
      root.copyWith(webViewId: value);
}

/// Typed lenses over [LoadStarted] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `LoadStarted.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class LoadStartedLenses {
  const LoadStartedLenses();

  ZorphyLens<LoadStarted, String> get webViewId =>
      const ZorphyLens<LoadStarted, String>(
        path: LoadStarted.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(LoadStarted root) => root.webViewId;

  static LoadStarted _setWebViewId(LoadStarted root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<LoadStarted, Uri> get url => const ZorphyLens<LoadStarted, Uri>(
    path: LoadStarted.urlPointer,
    get: _getUrl,
    set: _setUrl,
  );

  static Uri _getUrl(LoadStarted root) => root.url;

  static LoadStarted _setUrl(LoadStarted root, Uri value) =>
      root.copyWith(url: value);
}

/// Typed lenses over [ProgressChanged] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ProgressChanged.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ProgressChangedLenses {
  const ProgressChangedLenses();

  ZorphyLens<ProgressChanged, String> get webViewId =>
      const ZorphyLens<ProgressChanged, String>(
        path: ProgressChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ProgressChanged root) => root.webViewId;

  static ProgressChanged _setWebViewId(ProgressChanged root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<ProgressChanged, double> get progress =>
      const ZorphyLens<ProgressChanged, double>(
        path: ProgressChanged.progressPointer,
        get: _getProgress,
        set: _setProgress,
      );

  static double _getProgress(ProgressChanged root) => root.progress;

  static ProgressChanged _setProgress(ProgressChanged root, double value) =>
      root.copyWith(progress: value);
}

/// Typed lenses over [LoadStopped] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `LoadStopped.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class LoadStoppedLenses {
  const LoadStoppedLenses();

  ZorphyLens<LoadStopped, String> get webViewId =>
      const ZorphyLens<LoadStopped, String>(
        path: LoadStopped.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(LoadStopped root) => root.webViewId;

  static LoadStopped _setWebViewId(LoadStopped root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<LoadStopped, Uri?> get url => const ZorphyLens<LoadStopped, Uri?>(
    path: LoadStopped.urlPointer,
    get: _getUrl,
    set: _setUrl,
  );

  static Uri? _getUrl(LoadStopped root) => root.url;

  static LoadStopped _setUrl(LoadStopped root, Uri? value) =>
      root.copyWith(url: value);

  ZorphyLens<LoadStopped, String?> get title =>
      const ZorphyLens<LoadStopped, String?>(
        path: LoadStopped.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static String? _getTitle(LoadStopped root) => root.title;

  static LoadStopped _setTitle(LoadStopped root, String? value) =>
      root.copyWith(title: value);
}

/// Typed lenses over [LoadFailed] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `LoadFailed.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class LoadFailedLenses {
  const LoadFailedLenses();

  ZorphyLens<LoadFailed, String> get webViewId =>
      const ZorphyLens<LoadFailed, String>(
        path: LoadFailed.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(LoadFailed root) => root.webViewId;

  static LoadFailed _setWebViewId(LoadFailed root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<LoadFailed, String> get code =>
      const ZorphyLens<LoadFailed, String>(
        path: LoadFailed.codePointer,
        get: _getCode,
        set: _setCode,
      );

  static String _getCode(LoadFailed root) => root.code;

  static LoadFailed _setCode(LoadFailed root, String value) =>
      root.copyWith(code: value);

  ZorphyLens<LoadFailed, String> get message =>
      const ZorphyLens<LoadFailed, String>(
        path: LoadFailed.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(LoadFailed root) => root.message;

  static LoadFailed _setMessage(LoadFailed root, String value) =>
      root.copyWith(message: value);

  ZorphyLens<LoadFailed, int?> get statusCode =>
      const ZorphyLens<LoadFailed, int?>(
        path: LoadFailed.statusCodePointer,
        get: _getStatusCode,
        set: _setStatusCode,
      );

  static int? _getStatusCode(LoadFailed root) => root.statusCode;

  static LoadFailed _setStatusCode(LoadFailed root, int? value) =>
      root.copyWith(statusCode: value);

  ZorphyLens<LoadFailed, bool?> get isMainFrame =>
      const ZorphyLens<LoadFailed, bool?>(
        path: LoadFailed.isMainFramePointer,
        get: _getIsMainFrame,
        set: _setIsMainFrame,
      );

  static bool? _getIsMainFrame(LoadFailed root) => root.isMainFrame;

  static LoadFailed _setIsMainFrame(LoadFailed root, bool? value) =>
      root.copyWith(isMainFrame: value);
}

/// Typed lenses over [NavigationStateChanged] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `NavigationStateChanged.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class NavigationStateChangedLenses {
  const NavigationStateChangedLenses();

  ZorphyLens<NavigationStateChanged, String> get webViewId =>
      const ZorphyLens<NavigationStateChanged, String>(
        path: NavigationStateChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(NavigationStateChanged root) => root.webViewId;

  static NavigationStateChanged _setWebViewId(
    NavigationStateChanged root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<NavigationStateChanged, NavigationState> get state =>
      const ZorphyLens<NavigationStateChanged, NavigationState>(
        path: NavigationStateChanged.statePointer,
        get: _getState,
        set: _setState,
      );

  static NavigationState _getState(NavigationStateChanged root) => root.state;

  static NavigationStateChanged _setState(
    NavigationStateChanged root,
    NavigationState value,
  ) => root.copyWith(state: value);
}

/// Typed lenses over [BridgeMessageReceived] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `BridgeMessageReceived.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class BridgeMessageReceivedLenses {
  const BridgeMessageReceivedLenses();

  ZorphyLens<BridgeMessageReceived, String> get webViewId =>
      const ZorphyLens<BridgeMessageReceived, String>(
        path: BridgeMessageReceived.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(BridgeMessageReceived root) => root.webViewId;

  static BridgeMessageReceived _setWebViewId(
    BridgeMessageReceived root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<BridgeMessageReceived, String> get messageId =>
      const ZorphyLens<BridgeMessageReceived, String>(
        path: BridgeMessageReceived.messageIdPointer,
        get: _getMessageId,
        set: _setMessageId,
      );

  static String _getMessageId(BridgeMessageReceived root) => root.messageId;

  static BridgeMessageReceived _setMessageId(
    BridgeMessageReceived root,
    String value,
  ) => root.copyWith(messageId: value);

  ZorphyLens<BridgeMessageReceived, String> get handler =>
      const ZorphyLens<BridgeMessageReceived, String>(
        path: BridgeMessageReceived.handlerPointer,
        get: _getHandler,
        set: _setHandler,
      );

  static String _getHandler(BridgeMessageReceived root) => root.handler;

  static BridgeMessageReceived _setHandler(
    BridgeMessageReceived root,
    String value,
  ) => root.copyWith(handler: value);

  ZorphyLens<BridgeMessageReceived, String> get payloadJson =>
      const ZorphyLens<BridgeMessageReceived, String>(
        path: BridgeMessageReceived.payloadJsonPointer,
        get: _getPayloadJson,
        set: _setPayloadJson,
      );

  static String _getPayloadJson(BridgeMessageReceived root) => root.payloadJson;

  static BridgeMessageReceived _setPayloadJson(
    BridgeMessageReceived root,
    String value,
  ) => root.copyWith(payloadJson: value);

  ZorphyLens<BridgeMessageReceived, String> get origin =>
      const ZorphyLens<BridgeMessageReceived, String>(
        path: BridgeMessageReceived.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static String _getOrigin(BridgeMessageReceived root) => root.origin;

  static BridgeMessageReceived _setOrigin(
    BridgeMessageReceived root,
    String value,
  ) => root.copyWith(origin: value);
}

/// Typed lenses over [CaptureRecorded] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CaptureRecorded.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CaptureRecordedLenses {
  const CaptureRecordedLenses();

  ZorphyLens<CaptureRecorded, String> get webViewId =>
      const ZorphyLens<CaptureRecorded, String>(
        path: CaptureRecorded.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(CaptureRecorded root) => root.webViewId;

  static CaptureRecorded _setWebViewId(CaptureRecorded root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<CaptureRecorded, String> get exchangeId =>
      const ZorphyLens<CaptureRecorded, String>(
        path: CaptureRecorded.exchangeIdPointer,
        get: _getExchangeId,
        set: _setExchangeId,
      );

  static String _getExchangeId(CaptureRecorded root) => root.exchangeId;

  static CaptureRecorded _setExchangeId(CaptureRecorded root, String value) =>
      root.copyWith(exchangeId: value);
}

/// Typed lenses over [Disposed] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `Disposed.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class DisposedLenses {
  const DisposedLenses();

  ZorphyLens<Disposed, String> get webViewId =>
      const ZorphyLens<Disposed, String>(
        path: Disposed.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(Disposed root) => root.webViewId;

  static Disposed _setWebViewId(Disposed root, String value) =>
      root.copyWith(webViewId: value);
}

/// Typed lenses over [PageTitleChanged] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PageTitleChanged.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PageTitleChangedLenses {
  const PageTitleChangedLenses();

  ZorphyLens<PageTitleChanged, String> get webViewId =>
      const ZorphyLens<PageTitleChanged, String>(
        path: PageTitleChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(PageTitleChanged root) => root.webViewId;

  static PageTitleChanged _setWebViewId(PageTitleChanged root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<PageTitleChanged, String> get title =>
      const ZorphyLens<PageTitleChanged, String>(
        path: PageTitleChanged.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static String _getTitle(PageTitleChanged root) => root.title;

  static PageTitleChanged _setTitle(PageTitleChanged root, String value) =>
      root.copyWith(title: value);
}

/// Typed lenses over [PageUrlChanged] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PageUrlChanged.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PageUrlChangedLenses {
  const PageUrlChangedLenses();

  ZorphyLens<PageUrlChanged, String> get webViewId =>
      const ZorphyLens<PageUrlChanged, String>(
        path: PageUrlChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(PageUrlChanged root) => root.webViewId;

  static PageUrlChanged _setWebViewId(PageUrlChanged root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<PageUrlChanged, Uri> get url =>
      const ZorphyLens<PageUrlChanged, Uri>(
        path: PageUrlChanged.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static Uri _getUrl(PageUrlChanged root) => root.url;

  static PageUrlChanged _setUrl(PageUrlChanged root, Uri value) =>
      root.copyWith(url: value);
}

/// Typed lenses over [HistoryChanged] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `HistoryChanged.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class HistoryChangedLenses {
  const HistoryChangedLenses();

  ZorphyLens<HistoryChanged, String> get webViewId =>
      const ZorphyLens<HistoryChanged, String>(
        path: HistoryChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(HistoryChanged root) => root.webViewId;

  static HistoryChanged _setWebViewId(HistoryChanged root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<HistoryChanged, bool> get canGoBack =>
      const ZorphyLens<HistoryChanged, bool>(
        path: HistoryChanged.canGoBackPointer,
        get: _getCanGoBack,
        set: _setCanGoBack,
      );

  static bool _getCanGoBack(HistoryChanged root) => root.canGoBack;

  static HistoryChanged _setCanGoBack(HistoryChanged root, bool value) =>
      root.copyWith(canGoBack: value);

  ZorphyLens<HistoryChanged, bool> get canGoForward =>
      const ZorphyLens<HistoryChanged, bool>(
        path: HistoryChanged.canGoForwardPointer,
        get: _getCanGoForward,
        set: _setCanGoForward,
      );

  static bool _getCanGoForward(HistoryChanged root) => root.canGoForward;

  static HistoryChanged _setCanGoForward(HistoryChanged root, bool value) =>
      root.copyWith(canGoForward: value);
}

/// Typed lenses over [WebMessageReceived] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebMessageReceived.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebMessageReceivedLenses {
  const WebMessageReceivedLenses();

  ZorphyLens<WebMessageReceived, String> get webViewId =>
      const ZorphyLens<WebMessageReceived, String>(
        path: WebMessageReceived.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(WebMessageReceived root) => root.webViewId;

  static WebMessageReceived _setWebViewId(
    WebMessageReceived root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<WebMessageReceived, WebMessage> get message =>
      const ZorphyLens<WebMessageReceived, WebMessage>(
        path: WebMessageReceived.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static WebMessage _getMessage(WebMessageReceived root) => root.message;

  static WebMessageReceived _setMessage(
    WebMessageReceived root,
    WebMessage value,
  ) => root.copyWith(message: value);
}

/// Typed lenses over [PrintJobStateChanged] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrintJobStateChanged.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrintJobStateChangedLenses {
  const PrintJobStateChangedLenses();

  ZorphyLens<PrintJobStateChanged, String> get webViewId =>
      const ZorphyLens<PrintJobStateChanged, String>(
        path: PrintJobStateChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(PrintJobStateChanged root) => root.webViewId;

  static PrintJobStateChanged _setWebViewId(
    PrintJobStateChanged root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<PrintJobStateChanged, String> get jobId =>
      const ZorphyLens<PrintJobStateChanged, String>(
        path: PrintJobStateChanged.jobIdPointer,
        get: _getJobId,
        set: _setJobId,
      );

  static String _getJobId(PrintJobStateChanged root) => root.jobId;

  static PrintJobStateChanged _setJobId(
    PrintJobStateChanged root,
    String value,
  ) => root.copyWith(jobId: value);

  ZorphyLens<PrintJobStateChanged, PrintJobState> get state =>
      const ZorphyLens<PrintJobStateChanged, PrintJobState>(
        path: PrintJobStateChanged.statePointer,
        get: _getState,
        set: _setState,
      );

  static PrintJobState _getState(PrintJobStateChanged root) => root.state;

  static PrintJobStateChanged _setState(
    PrintJobStateChanged root,
    PrintJobState value,
  ) => root.copyWith(state: value);
}

/// Typed lenses over [MediaCaptureStateChanged] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `MediaCaptureStateChanged.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class MediaCaptureStateChangedLenses {
  const MediaCaptureStateChangedLenses();

  ZorphyLens<MediaCaptureStateChanged, String> get webViewId =>
      const ZorphyLens<MediaCaptureStateChanged, String>(
        path: MediaCaptureStateChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(MediaCaptureStateChanged root) => root.webViewId;

  static MediaCaptureStateChanged _setWebViewId(
    MediaCaptureStateChanged root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<MediaCaptureStateChanged, MediaCaptureState> get state =>
      const ZorphyLens<MediaCaptureStateChanged, MediaCaptureState>(
        path: MediaCaptureStateChanged.statePointer,
        get: _getState,
        set: _setState,
      );

  static MediaCaptureState _getState(MediaCaptureStateChanged root) =>
      root.state;

  static MediaCaptureStateChanged _setState(
    MediaCaptureStateChanged root,
    MediaCaptureState value,
  ) => root.copyWith(state: value);
}

/// Typed lenses over [PasskeyRequested] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PasskeyRequested.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PasskeyRequestedLenses {
  const PasskeyRequestedLenses();

  ZorphyLens<PasskeyRequested, String> get webViewId =>
      const ZorphyLens<PasskeyRequested, String>(
        path: PasskeyRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(PasskeyRequested root) => root.webViewId;

  static PasskeyRequested _setWebViewId(PasskeyRequested root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<PasskeyRequested, PasskeyRequest> get request =>
      const ZorphyLens<PasskeyRequested, PasskeyRequest>(
        path: PasskeyRequested.requestPointer,
        get: _getRequest,
        set: _setRequest,
      );

  static PasskeyRequest _getRequest(PasskeyRequested root) => root.request;

  static PasskeyRequested _setRequest(
    PasskeyRequested root,
    PasskeyRequest value,
  ) => root.copyWith(request: value);
}

/// Typed lenses over [NotificationPermissionRequested] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `NotificationPermissionRequested.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class NotificationPermissionRequestedLenses {
  const NotificationPermissionRequestedLenses();

  ZorphyLens<NotificationPermissionRequested, String> get webViewId =>
      const ZorphyLens<NotificationPermissionRequested, String>(
        path: NotificationPermissionRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(NotificationPermissionRequested root) =>
      root.webViewId;

  static NotificationPermissionRequested _setWebViewId(
    NotificationPermissionRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<NotificationPermissionRequested, String> get requestId =>
      const ZorphyLens<NotificationPermissionRequested, String>(
        path: NotificationPermissionRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static String _getRequestId(NotificationPermissionRequested root) =>
      root.requestId;

  static NotificationPermissionRequested _setRequestId(
    NotificationPermissionRequested root,
    String value,
  ) => root.copyWith(requestId: value);
}

/// Typed lenses over [NotificationClicked] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `NotificationClicked.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class NotificationClickedLenses {
  const NotificationClickedLenses();

  ZorphyLens<NotificationClicked, String> get webViewId =>
      const ZorphyLens<NotificationClicked, String>(
        path: NotificationClicked.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(NotificationClicked root) => root.webViewId;

  static NotificationClicked _setWebViewId(
    NotificationClicked root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<NotificationClicked, WebNotification> get notification =>
      const ZorphyLens<NotificationClicked, WebNotification>(
        path: NotificationClicked.notificationPointer,
        get: _getNotification,
        set: _setNotification,
      );

  static WebNotification _getNotification(NotificationClicked root) =>
      root.notification;

  static NotificationClicked _setNotification(
    NotificationClicked root,
    WebNotification value,
  ) => root.copyWith(notification: value);
}

/// Typed lenses over [JavaScriptDialogRequested] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JavaScriptDialogRequested.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JavaScriptDialogRequestedLenses {
  const JavaScriptDialogRequestedLenses();

  ZorphyLens<JavaScriptDialogRequested, String> get webViewId =>
      const ZorphyLens<JavaScriptDialogRequested, String>(
        path: JavaScriptDialogRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(JavaScriptDialogRequested root) => root.webViewId;

  static JavaScriptDialogRequested _setWebViewId(
    JavaScriptDialogRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<JavaScriptDialogRequested, String> get requestId =>
      const ZorphyLens<JavaScriptDialogRequested, String>(
        path: JavaScriptDialogRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static String _getRequestId(JavaScriptDialogRequested root) => root.requestId;

  static JavaScriptDialogRequested _setRequestId(
    JavaScriptDialogRequested root,
    String value,
  ) => root.copyWith(requestId: value);

  ZorphyLens<JavaScriptDialogRequested, String> get dialogKind =>
      const ZorphyLens<JavaScriptDialogRequested, String>(
        path: JavaScriptDialogRequested.dialogKindPointer,
        get: _getDialogKind,
        set: _setDialogKind,
      );

  static String _getDialogKind(JavaScriptDialogRequested root) =>
      root.dialogKind;

  static JavaScriptDialogRequested _setDialogKind(
    JavaScriptDialogRequested root,
    String value,
  ) => root.copyWith(dialogKind: value);

  ZorphyLens<JavaScriptDialogRequested, String> get message =>
      const ZorphyLens<JavaScriptDialogRequested, String>(
        path: JavaScriptDialogRequested.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(JavaScriptDialogRequested root) => root.message;

  static JavaScriptDialogRequested _setMessage(
    JavaScriptDialogRequested root,
    String value,
  ) => root.copyWith(message: value);

  ZorphyLens<JavaScriptDialogRequested, String> get defaultText =>
      const ZorphyLens<JavaScriptDialogRequested, String>(
        path: JavaScriptDialogRequested.defaultTextPointer,
        get: _getDefaultText,
        set: _setDefaultText,
      );

  static String _getDefaultText(JavaScriptDialogRequested root) =>
      root.defaultText;

  static JavaScriptDialogRequested _setDefaultText(
    JavaScriptDialogRequested root,
    String value,
  ) => root.copyWith(defaultText: value);
}

/// Typed lenses over [ConsoleMessageLogged] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ConsoleMessageLogged.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ConsoleMessageLoggedLenses {
  const ConsoleMessageLoggedLenses();

  ZorphyLens<ConsoleMessageLogged, String> get webViewId =>
      const ZorphyLens<ConsoleMessageLogged, String>(
        path: ConsoleMessageLogged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ConsoleMessageLogged root) => root.webViewId;

  static ConsoleMessageLogged _setWebViewId(
    ConsoleMessageLogged root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<ConsoleMessageLogged, String> get level =>
      const ZorphyLens<ConsoleMessageLogged, String>(
        path: ConsoleMessageLogged.levelPointer,
        get: _getLevel,
        set: _setLevel,
      );

  static String _getLevel(ConsoleMessageLogged root) => root.level;

  static ConsoleMessageLogged _setLevel(
    ConsoleMessageLogged root,
    String value,
  ) => root.copyWith(level: value);

  ZorphyLens<ConsoleMessageLogged, String> get text =>
      const ZorphyLens<ConsoleMessageLogged, String>(
        path: ConsoleMessageLogged.textPointer,
        get: _getText,
        set: _setText,
      );

  static String _getText(ConsoleMessageLogged root) => root.text;

  static ConsoleMessageLogged _setText(
    ConsoleMessageLogged root,
    String value,
  ) => root.copyWith(text: value);

  ZorphyLens<ConsoleMessageLogged, String> get source =>
      const ZorphyLens<ConsoleMessageLogged, String>(
        path: ConsoleMessageLogged.sourcePointer,
        get: _getSource,
        set: _setSource,
      );

  static String _getSource(ConsoleMessageLogged root) => root.source;

  static ConsoleMessageLogged _setSource(
    ConsoleMessageLogged root,
    String value,
  ) => root.copyWith(source: value);
}

/// Typed lenses over [HttpErrorReceived] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `HttpErrorReceived.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class HttpErrorReceivedLenses {
  const HttpErrorReceivedLenses();

  ZorphyLens<HttpErrorReceived, String> get webViewId =>
      const ZorphyLens<HttpErrorReceived, String>(
        path: HttpErrorReceived.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(HttpErrorReceived root) => root.webViewId;

  static HttpErrorReceived _setWebViewId(
    HttpErrorReceived root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<HttpErrorReceived, Uri> get url =>
      const ZorphyLens<HttpErrorReceived, Uri>(
        path: HttpErrorReceived.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static Uri _getUrl(HttpErrorReceived root) => root.url;

  static HttpErrorReceived _setUrl(HttpErrorReceived root, Uri value) =>
      root.copyWith(url: value);

  ZorphyLens<HttpErrorReceived, int> get statusCode =>
      const ZorphyLens<HttpErrorReceived, int>(
        path: HttpErrorReceived.statusCodePointer,
        get: _getStatusCode,
        set: _setStatusCode,
      );

  static int _getStatusCode(HttpErrorReceived root) => root.statusCode;

  static HttpErrorReceived _setStatusCode(HttpErrorReceived root, int value) =>
      root.copyWith(statusCode: value);
}

/// Typed lenses over [NetworkErrorReceived] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `NetworkErrorReceived.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class NetworkErrorReceivedLenses {
  const NetworkErrorReceivedLenses();

  ZorphyLens<NetworkErrorReceived, String> get webViewId =>
      const ZorphyLens<NetworkErrorReceived, String>(
        path: NetworkErrorReceived.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(NetworkErrorReceived root) => root.webViewId;

  static NetworkErrorReceived _setWebViewId(
    NetworkErrorReceived root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<NetworkErrorReceived, Uri?> get url =>
      const ZorphyLens<NetworkErrorReceived, Uri?>(
        path: NetworkErrorReceived.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static Uri? _getUrl(NetworkErrorReceived root) => root.url;

  static NetworkErrorReceived _setUrl(NetworkErrorReceived root, Uri? value) =>
      root.copyWith(url: value);

  ZorphyLens<NetworkErrorReceived, String> get code =>
      const ZorphyLens<NetworkErrorReceived, String>(
        path: NetworkErrorReceived.codePointer,
        get: _getCode,
        set: _setCode,
      );

  static String _getCode(NetworkErrorReceived root) => root.code;

  static NetworkErrorReceived _setCode(
    NetworkErrorReceived root,
    String value,
  ) => root.copyWith(code: value);

  ZorphyLens<NetworkErrorReceived, String> get description =>
      const ZorphyLens<NetworkErrorReceived, String>(
        path: NetworkErrorReceived.descriptionPointer,
        get: _getDescription,
        set: _setDescription,
      );

  static String _getDescription(NetworkErrorReceived root) => root.description;

  static NetworkErrorReceived _setDescription(
    NetworkErrorReceived root,
    String value,
  ) => root.copyWith(description: value);
}

/// Typed lenses over [ProcessTerminated] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ProcessTerminated.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ProcessTerminatedLenses {
  const ProcessTerminatedLenses();

  ZorphyLens<ProcessTerminated, String> get webViewId =>
      const ZorphyLens<ProcessTerminated, String>(
        path: ProcessTerminated.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ProcessTerminated root) => root.webViewId;

  static ProcessTerminated _setWebViewId(
    ProcessTerminated root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<ProcessTerminated, String> get reason =>
      const ZorphyLens<ProcessTerminated, String>(
        path: ProcessTerminated.reasonPointer,
        get: _getReason,
        set: _setReason,
      );

  static String _getReason(ProcessTerminated root) => root.reason;

  static ProcessTerminated _setReason(ProcessTerminated root, String value) =>
      root.copyWith(reason: value);
}

/// Typed lenses over [ProcessUnresponsive] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ProcessUnresponsive.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ProcessUnresponsiveLenses {
  const ProcessUnresponsiveLenses();

  ZorphyLens<ProcessUnresponsive, String> get webViewId =>
      const ZorphyLens<ProcessUnresponsive, String>(
        path: ProcessUnresponsive.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ProcessUnresponsive root) => root.webViewId;

  static ProcessUnresponsive _setWebViewId(
    ProcessUnresponsive root,
    String value,
  ) => root.copyWith(webViewId: value);
}

/// Typed lenses over [PermissionRequested] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PermissionRequested.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PermissionRequestedLenses {
  const PermissionRequestedLenses();

  ZorphyLens<PermissionRequested, String> get webViewId =>
      const ZorphyLens<PermissionRequested, String>(
        path: PermissionRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(PermissionRequested root) => root.webViewId;

  static PermissionRequested _setWebViewId(
    PermissionRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<PermissionRequested, String> get requestId =>
      const ZorphyLens<PermissionRequested, String>(
        path: PermissionRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static String _getRequestId(PermissionRequested root) => root.requestId;

  static PermissionRequested _setRequestId(
    PermissionRequested root,
    String value,
  ) => root.copyWith(requestId: value);

  ZorphyLens<PermissionRequested, String> get resource =>
      const ZorphyLens<PermissionRequested, String>(
        path: PermissionRequested.resourcePointer,
        get: _getResource,
        set: _setResource,
      );

  static String _getResource(PermissionRequested root) => root.resource;

  static PermissionRequested _setResource(
    PermissionRequested root,
    String value,
  ) => root.copyWith(resource: value);

  ZorphyLens<PermissionRequested, String> get origin =>
      const ZorphyLens<PermissionRequested, String>(
        path: PermissionRequested.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static String _getOrigin(PermissionRequested root) => root.origin;

  static PermissionRequested _setOrigin(
    PermissionRequested root,
    String value,
  ) => root.copyWith(origin: value);
}

/// Typed lenses over [WindowRequested] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WindowRequested.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WindowRequestedLenses {
  const WindowRequestedLenses();

  ZorphyLens<WindowRequested, String> get webViewId =>
      const ZorphyLens<WindowRequested, String>(
        path: WindowRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(WindowRequested root) => root.webViewId;

  static WindowRequested _setWebViewId(WindowRequested root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<WindowRequested, String> get requestId =>
      const ZorphyLens<WindowRequested, String>(
        path: WindowRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static String _getRequestId(WindowRequested root) => root.requestId;

  static WindowRequested _setRequestId(WindowRequested root, String value) =>
      root.copyWith(requestId: value);

  ZorphyLens<WindowRequested, String> get targetUrl =>
      const ZorphyLens<WindowRequested, String>(
        path: WindowRequested.targetUrlPointer,
        get: _getTargetUrl,
        set: _setTargetUrl,
      );

  static String _getTargetUrl(WindowRequested root) => root.targetUrl;

  static WindowRequested _setTargetUrl(WindowRequested root, String value) =>
      root.copyWith(targetUrl: value);

  ZorphyLens<WindowRequested, String> get windowFeaturesJson =>
      const ZorphyLens<WindowRequested, String>(
        path: WindowRequested.windowFeaturesJsonPointer,
        get: _getWindowFeaturesJson,
        set: _setWindowFeaturesJson,
      );

  static String _getWindowFeaturesJson(WindowRequested root) =>
      root.windowFeaturesJson;

  static WindowRequested _setWindowFeaturesJson(
    WindowRequested root,
    String value,
  ) => root.copyWith(windowFeaturesJson: value);
}

/// Typed lenses over [NavigationRequested] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `NavigationRequested.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class NavigationRequestedLenses {
  const NavigationRequestedLenses();

  ZorphyLens<NavigationRequested, String> get webViewId =>
      const ZorphyLens<NavigationRequested, String>(
        path: NavigationRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(NavigationRequested root) => root.webViewId;

  static NavigationRequested _setWebViewId(
    NavigationRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<NavigationRequested, String> get requestId =>
      const ZorphyLens<NavigationRequested, String>(
        path: NavigationRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static String _getRequestId(NavigationRequested root) => root.requestId;

  static NavigationRequested _setRequestId(
    NavigationRequested root,
    String value,
  ) => root.copyWith(requestId: value);

  ZorphyLens<NavigationRequested, String> get url =>
      const ZorphyLens<NavigationRequested, String>(
        path: NavigationRequested.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static String _getUrl(NavigationRequested root) => root.url;

  static NavigationRequested _setUrl(NavigationRequested root, String value) =>
      root.copyWith(url: value);

  ZorphyLens<NavigationRequested, bool> get isMainFrame =>
      const ZorphyLens<NavigationRequested, bool>(
        path: NavigationRequested.isMainFramePointer,
        get: _getIsMainFrame,
        set: _setIsMainFrame,
      );

  static bool _getIsMainFrame(NavigationRequested root) => root.isMainFrame;

  static NavigationRequested _setIsMainFrame(
    NavigationRequested root,
    bool value,
  ) => root.copyWith(isMainFrame: value);

  ZorphyLens<NavigationRequested, String> get navigationType =>
      const ZorphyLens<NavigationRequested, String>(
        path: NavigationRequested.navigationTypePointer,
        get: _getNavigationType,
        set: _setNavigationType,
      );

  static String _getNavigationType(NavigationRequested root) =>
      root.navigationType;

  static NavigationRequested _setNavigationType(
    NavigationRequested root,
    String value,
  ) => root.copyWith(navigationType: value);

  ZorphyLens<NavigationRequested, bool> get isResponse =>
      const ZorphyLens<NavigationRequested, bool>(
        path: NavigationRequested.isResponsePointer,
        get: _getIsResponse,
        set: _setIsResponse,
      );

  static bool _getIsResponse(NavigationRequested root) => root.isResponse;

  static NavigationRequested _setIsResponse(
    NavigationRequested root,
    bool value,
  ) => root.copyWith(isResponse: value);

  ZorphyLens<NavigationRequested, String> get mimeType =>
      const ZorphyLens<NavigationRequested, String>(
        path: NavigationRequested.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static String _getMimeType(NavigationRequested root) => root.mimeType;

  static NavigationRequested _setMimeType(
    NavigationRequested root,
    String value,
  ) => root.copyWith(mimeType: value);

  ZorphyLens<NavigationRequested, bool> get canShowMIMEType =>
      const ZorphyLens<NavigationRequested, bool>(
        path: NavigationRequested.canShowMIMETypePointer,
        get: _getCanShowMIMEType,
        set: _setCanShowMIMEType,
      );

  static bool _getCanShowMIMEType(NavigationRequested root) =>
      root.canShowMIMEType;

  static NavigationRequested _setCanShowMIMEType(
    NavigationRequested root,
    bool value,
  ) => root.copyWith(canShowMIMEType: value);

  ZorphyLens<NavigationRequested, bool> get shouldPerformDownload =>
      const ZorphyLens<NavigationRequested, bool>(
        path: NavigationRequested.shouldPerformDownloadPointer,
        get: _getShouldPerformDownload,
        set: _setShouldPerformDownload,
      );

  static bool _getShouldPerformDownload(NavigationRequested root) =>
      root.shouldPerformDownload;

  static NavigationRequested _setShouldPerformDownload(
    NavigationRequested root,
    bool value,
  ) => root.copyWith(shouldPerformDownload: value);
}

/// Typed lenses over [FileChooserRequested] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `FileChooserRequested.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class FileChooserRequestedLenses {
  const FileChooserRequestedLenses();

  ZorphyLens<FileChooserRequested, String> get webViewId =>
      const ZorphyLens<FileChooserRequested, String>(
        path: FileChooserRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(FileChooserRequested root) => root.webViewId;

  static FileChooserRequested _setWebViewId(
    FileChooserRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<FileChooserRequested, String> get requestId =>
      const ZorphyLens<FileChooserRequested, String>(
        path: FileChooserRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static String _getRequestId(FileChooserRequested root) => root.requestId;

  static FileChooserRequested _setRequestId(
    FileChooserRequested root,
    String value,
  ) => root.copyWith(requestId: value);

  ZorphyLens<FileChooserRequested, String> get acceptTypesJson =>
      const ZorphyLens<FileChooserRequested, String>(
        path: FileChooserRequested.acceptTypesJsonPointer,
        get: _getAcceptTypesJson,
        set: _setAcceptTypesJson,
      );

  static String _getAcceptTypesJson(FileChooserRequested root) =>
      root.acceptTypesJson;

  static FileChooserRequested _setAcceptTypesJson(
    FileChooserRequested root,
    String value,
  ) => root.copyWith(acceptTypesJson: value);

  ZorphyLens<FileChooserRequested, bool> get allowsMultiple =>
      const ZorphyLens<FileChooserRequested, bool>(
        path: FileChooserRequested.allowsMultiplePointer,
        get: _getAllowsMultiple,
        set: _setAllowsMultiple,
      );

  static bool _getAllowsMultiple(FileChooserRequested root) =>
      root.allowsMultiple;

  static FileChooserRequested _setAllowsMultiple(
    FileChooserRequested root,
    bool value,
  ) => root.copyWith(allowsMultiple: value);
}

/// Typed lenses over [FullscreenChanged] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `FullscreenChanged.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class FullscreenChangedLenses {
  const FullscreenChangedLenses();

  ZorphyLens<FullscreenChanged, String> get webViewId =>
      const ZorphyLens<FullscreenChanged, String>(
        path: FullscreenChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(FullscreenChanged root) => root.webViewId;

  static FullscreenChanged _setWebViewId(
    FullscreenChanged root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<FullscreenChanged, bool> get isFullscreen =>
      const ZorphyLens<FullscreenChanged, bool>(
        path: FullscreenChanged.isFullscreenPointer,
        get: _getIsFullscreen,
        set: _setIsFullscreen,
      );

  static bool _getIsFullscreen(FullscreenChanged root) => root.isFullscreen;

  static FullscreenChanged _setIsFullscreen(
    FullscreenChanged root,
    bool value,
  ) => root.copyWith(isFullscreen: value);
}

/// Typed lenses over [DownloadRequested] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `DownloadRequested.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class DownloadRequestedLenses {
  const DownloadRequestedLenses();

  ZorphyLens<DownloadRequested, String> get webViewId =>
      const ZorphyLens<DownloadRequested, String>(
        path: DownloadRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(DownloadRequested root) => root.webViewId;

  static DownloadRequested _setWebViewId(
    DownloadRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<DownloadRequested, String> get requestId =>
      const ZorphyLens<DownloadRequested, String>(
        path: DownloadRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static String _getRequestId(DownloadRequested root) => root.requestId;

  static DownloadRequested _setRequestId(
    DownloadRequested root,
    String value,
  ) => root.copyWith(requestId: value);

  ZorphyLens<DownloadRequested, String> get url =>
      const ZorphyLens<DownloadRequested, String>(
        path: DownloadRequested.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static String _getUrl(DownloadRequested root) => root.url;

  static DownloadRequested _setUrl(DownloadRequested root, String value) =>
      root.copyWith(url: value);

  ZorphyLens<DownloadRequested, String> get mimeType =>
      const ZorphyLens<DownloadRequested, String>(
        path: DownloadRequested.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static String _getMimeType(DownloadRequested root) => root.mimeType;

  static DownloadRequested _setMimeType(DownloadRequested root, String value) =>
      root.copyWith(mimeType: value);

  ZorphyLens<DownloadRequested, String> get filename =>
      const ZorphyLens<DownloadRequested, String>(
        path: DownloadRequested.filenamePointer,
        get: _getFilename,
        set: _setFilename,
      );

  static String _getFilename(DownloadRequested root) => root.filename;

  static DownloadRequested _setFilename(DownloadRequested root, String value) =>
      root.copyWith(filename: value);

  ZorphyLens<DownloadRequested, String> get disposition =>
      const ZorphyLens<DownloadRequested, String>(
        path: DownloadRequested.dispositionPointer,
        get: _getDisposition,
        set: _setDisposition,
      );

  static String _getDisposition(DownloadRequested root) => root.disposition;

  static DownloadRequested _setDisposition(
    DownloadRequested root,
    String value,
  ) => root.copyWith(disposition: value);
}

/// Typed lenses over [DownloadProgressChanged] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `DownloadProgressChanged.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class DownloadProgressChangedLenses {
  const DownloadProgressChangedLenses();

  ZorphyLens<DownloadProgressChanged, String> get webViewId =>
      const ZorphyLens<DownloadProgressChanged, String>(
        path: DownloadProgressChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(DownloadProgressChanged root) => root.webViewId;

  static DownloadProgressChanged _setWebViewId(
    DownloadProgressChanged root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<DownloadProgressChanged, String> get downloadId =>
      const ZorphyLens<DownloadProgressChanged, String>(
        path: DownloadProgressChanged.downloadIdPointer,
        get: _getDownloadId,
        set: _setDownloadId,
      );

  static String _getDownloadId(DownloadProgressChanged root) => root.downloadId;

  static DownloadProgressChanged _setDownloadId(
    DownloadProgressChanged root,
    String value,
  ) => root.copyWith(downloadId: value);

  ZorphyLens<DownloadProgressChanged, int> get receivedBytes =>
      const ZorphyLens<DownloadProgressChanged, int>(
        path: DownloadProgressChanged.receivedBytesPointer,
        get: _getReceivedBytes,
        set: _setReceivedBytes,
      );

  static int _getReceivedBytes(DownloadProgressChanged root) =>
      root.receivedBytes;

  static DownloadProgressChanged _setReceivedBytes(
    DownloadProgressChanged root,
    int value,
  ) => root.copyWith(receivedBytes: value);

  ZorphyLens<DownloadProgressChanged, int> get totalBytes =>
      const ZorphyLens<DownloadProgressChanged, int>(
        path: DownloadProgressChanged.totalBytesPointer,
        get: _getTotalBytes,
        set: _setTotalBytes,
      );

  static int _getTotalBytes(DownloadProgressChanged root) => root.totalBytes;

  static DownloadProgressChanged _setTotalBytes(
    DownloadProgressChanged root,
    int value,
  ) => root.copyWith(totalBytes: value);

  ZorphyLens<DownloadProgressChanged, bool> get done =>
      const ZorphyLens<DownloadProgressChanged, bool>(
        path: DownloadProgressChanged.donePointer,
        get: _getDone,
        set: _setDone,
      );

  static bool _getDone(DownloadProgressChanged root) => root.done;

  static DownloadProgressChanged _setDone(
    DownloadProgressChanged root,
    bool value,
  ) => root.copyWith(done: value);
}

/// Typed lenses over [ContextMenuRequested] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ContextMenuRequested.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ContextMenuRequestedLenses {
  const ContextMenuRequestedLenses();

  ZorphyLens<ContextMenuRequested, String> get webViewId =>
      const ZorphyLens<ContextMenuRequested, String>(
        path: ContextMenuRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ContextMenuRequested root) => root.webViewId;

  static ContextMenuRequested _setWebViewId(
    ContextMenuRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<ContextMenuRequested, String> get requestId =>
      const ZorphyLens<ContextMenuRequested, String>(
        path: ContextMenuRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static String _getRequestId(ContextMenuRequested root) => root.requestId;

  static ContextMenuRequested _setRequestId(
    ContextMenuRequested root,
    String value,
  ) => root.copyWith(requestId: value);

  ZorphyLens<ContextMenuRequested, String> get linkUrl =>
      const ZorphyLens<ContextMenuRequested, String>(
        path: ContextMenuRequested.linkUrlPointer,
        get: _getLinkUrl,
        set: _setLinkUrl,
      );

  static String _getLinkUrl(ContextMenuRequested root) => root.linkUrl;

  static ContextMenuRequested _setLinkUrl(
    ContextMenuRequested root,
    String value,
  ) => root.copyWith(linkUrl: value);

  ZorphyLens<ContextMenuRequested, String> get imageUrl =>
      const ZorphyLens<ContextMenuRequested, String>(
        path: ContextMenuRequested.imageUrlPointer,
        get: _getImageUrl,
        set: _setImageUrl,
      );

  static String _getImageUrl(ContextMenuRequested root) => root.imageUrl;

  static ContextMenuRequested _setImageUrl(
    ContextMenuRequested root,
    String value,
  ) => root.copyWith(imageUrl: value);

  ZorphyLens<ContextMenuRequested, String> get selectionText =>
      const ZorphyLens<ContextMenuRequested, String>(
        path: ContextMenuRequested.selectionTextPointer,
        get: _getSelectionText,
        set: _setSelectionText,
      );

  static String _getSelectionText(ContextMenuRequested root) =>
      root.selectionText;

  static ContextMenuRequested _setSelectionText(
    ContextMenuRequested root,
    String value,
  ) => root.copyWith(selectionText: value);

  ZorphyLens<ContextMenuRequested, bool> get isEditable =>
      const ZorphyLens<ContextMenuRequested, bool>(
        path: ContextMenuRequested.isEditablePointer,
        get: _getIsEditable,
        set: _setIsEditable,
      );

  static bool _getIsEditable(ContextMenuRequested root) => root.isEditable;

  static ContextMenuRequested _setIsEditable(
    ContextMenuRequested root,
    bool value,
  ) => root.copyWith(isEditable: value);

  ZorphyLens<ContextMenuRequested, String> get pageUrl =>
      const ZorphyLens<ContextMenuRequested, String>(
        path: ContextMenuRequested.pageUrlPointer,
        get: _getPageUrl,
        set: _setPageUrl,
      );

  static String _getPageUrl(ContextMenuRequested root) => root.pageUrl;

  static ContextMenuRequested _setPageUrl(
    ContextMenuRequested root,
    String value,
  ) => root.copyWith(pageUrl: value);
}

/// Typed lenses over [ContextMenuEntrySelected] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ContextMenuEntrySelected.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ContextMenuEntrySelectedLenses {
  const ContextMenuEntrySelectedLenses();

  ZorphyLens<ContextMenuEntrySelected, String> get webViewId =>
      const ZorphyLens<ContextMenuEntrySelected, String>(
        path: ContextMenuEntrySelected.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ContextMenuEntrySelected root) => root.webViewId;

  static ContextMenuEntrySelected _setWebViewId(
    ContextMenuEntrySelected root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<ContextMenuEntrySelected, String> get entryId =>
      const ZorphyLens<ContextMenuEntrySelected, String>(
        path: ContextMenuEntrySelected.entryIdPointer,
        get: _getEntryId,
        set: _setEntryId,
      );

  static String _getEntryId(ContextMenuEntrySelected root) => root.entryId;

  static ContextMenuEntrySelected _setEntryId(
    ContextMenuEntrySelected root,
    String value,
  ) => root.copyWith(entryId: value);
}

/// Typed lenses over [HttpAuthRequested] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `HttpAuthRequested.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class HttpAuthRequestedLenses {
  const HttpAuthRequestedLenses();

  ZorphyLens<HttpAuthRequested, String> get webViewId =>
      const ZorphyLens<HttpAuthRequested, String>(
        path: HttpAuthRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(HttpAuthRequested root) => root.webViewId;

  static HttpAuthRequested _setWebViewId(
    HttpAuthRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<HttpAuthRequested, String> get challengeId =>
      const ZorphyLens<HttpAuthRequested, String>(
        path: HttpAuthRequested.challengeIdPointer,
        get: _getChallengeId,
        set: _setChallengeId,
      );

  static String _getChallengeId(HttpAuthRequested root) => root.challengeId;

  static HttpAuthRequested _setChallengeId(
    HttpAuthRequested root,
    String value,
  ) => root.copyWith(challengeId: value);

  ZorphyLens<HttpAuthRequested, String> get host =>
      const ZorphyLens<HttpAuthRequested, String>(
        path: HttpAuthRequested.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static String _getHost(HttpAuthRequested root) => root.host;

  static HttpAuthRequested _setHost(HttpAuthRequested root, String value) =>
      root.copyWith(host: value);

  ZorphyLens<HttpAuthRequested, String> get realm =>
      const ZorphyLens<HttpAuthRequested, String>(
        path: HttpAuthRequested.realmPointer,
        get: _getRealm,
        set: _setRealm,
      );

  static String _getRealm(HttpAuthRequested root) => root.realm;

  static HttpAuthRequested _setRealm(HttpAuthRequested root, String value) =>
      root.copyWith(realm: value);

  ZorphyLens<HttpAuthRequested, String> get scheme =>
      const ZorphyLens<HttpAuthRequested, String>(
        path: HttpAuthRequested.schemePointer,
        get: _getScheme,
        set: _setScheme,
      );

  static String _getScheme(HttpAuthRequested root) => root.scheme;

  static HttpAuthRequested _setScheme(HttpAuthRequested root, String value) =>
      root.copyWith(scheme: value);

  ZorphyLens<HttpAuthRequested, bool> get previousFailure =>
      const ZorphyLens<HttpAuthRequested, bool>(
        path: HttpAuthRequested.previousFailurePointer,
        get: _getPreviousFailure,
        set: _setPreviousFailure,
      );

  static bool _getPreviousFailure(HttpAuthRequested root) =>
      root.previousFailure;

  static HttpAuthRequested _setPreviousFailure(
    HttpAuthRequested root,
    bool value,
  ) => root.copyWith(previousFailure: value);
}

/// Typed lenses over [ClientCertRequested] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ClientCertRequested.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ClientCertRequestedLenses {
  const ClientCertRequestedLenses();

  ZorphyLens<ClientCertRequested, String> get webViewId =>
      const ZorphyLens<ClientCertRequested, String>(
        path: ClientCertRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ClientCertRequested root) => root.webViewId;

  static ClientCertRequested _setWebViewId(
    ClientCertRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<ClientCertRequested, String> get challengeId =>
      const ZorphyLens<ClientCertRequested, String>(
        path: ClientCertRequested.challengeIdPointer,
        get: _getChallengeId,
        set: _setChallengeId,
      );

  static String _getChallengeId(ClientCertRequested root) => root.challengeId;

  static ClientCertRequested _setChallengeId(
    ClientCertRequested root,
    String value,
  ) => root.copyWith(challengeId: value);

  ZorphyLens<ClientCertRequested, String> get protectedSpace =>
      const ZorphyLens<ClientCertRequested, String>(
        path: ClientCertRequested.protectedSpacePointer,
        get: _getProtectedSpace,
        set: _setProtectedSpace,
      );

  static String _getProtectedSpace(ClientCertRequested root) =>
      root.protectedSpace;

  static ClientCertRequested _setProtectedSpace(
    ClientCertRequested root,
    String value,
  ) => root.copyWith(protectedSpace: value);

  ZorphyLens<ClientCertRequested, String> get certificateAuthoritiesJson =>
      const ZorphyLens<ClientCertRequested, String>(
        path: ClientCertRequested.certificateAuthoritiesJsonPointer,
        get: _getCertificateAuthoritiesJson,
        set: _setCertificateAuthoritiesJson,
      );

  static String _getCertificateAuthoritiesJson(ClientCertRequested root) =>
      root.certificateAuthoritiesJson;

  static ClientCertRequested _setCertificateAuthoritiesJson(
    ClientCertRequested root,
    String value,
  ) => root.copyWith(certificateAuthoritiesJson: value);
}

/// Typed lenses over [ServerTrustRequested] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ServerTrustRequested.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ServerTrustRequestedLenses {
  const ServerTrustRequestedLenses();

  ZorphyLens<ServerTrustRequested, String> get webViewId =>
      const ZorphyLens<ServerTrustRequested, String>(
        path: ServerTrustRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ServerTrustRequested root) => root.webViewId;

  static ServerTrustRequested _setWebViewId(
    ServerTrustRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<ServerTrustRequested, String> get challengeId =>
      const ZorphyLens<ServerTrustRequested, String>(
        path: ServerTrustRequested.challengeIdPointer,
        get: _getChallengeId,
        set: _setChallengeId,
      );

  static String _getChallengeId(ServerTrustRequested root) => root.challengeId;

  static ServerTrustRequested _setChallengeId(
    ServerTrustRequested root,
    String value,
  ) => root.copyWith(challengeId: value);

  ZorphyLens<ServerTrustRequested, String> get protectedSpace =>
      const ZorphyLens<ServerTrustRequested, String>(
        path: ServerTrustRequested.protectedSpacePointer,
        get: _getProtectedSpace,
        set: _setProtectedSpace,
      );

  static String _getProtectedSpace(ServerTrustRequested root) =>
      root.protectedSpace;

  static ServerTrustRequested _setProtectedSpace(
    ServerTrustRequested root,
    String value,
  ) => root.copyWith(protectedSpace: value);

  ZorphyLens<ServerTrustRequested, String> get certificateJson =>
      const ZorphyLens<ServerTrustRequested, String>(
        path: ServerTrustRequested.certificateJsonPointer,
        get: _getCertificateJson,
        set: _setCertificateJson,
      );

  static String _getCertificateJson(ServerTrustRequested root) =>
      root.certificateJson;

  static ServerTrustRequested _setCertificateJson(
    ServerTrustRequested root,
    String value,
  ) => root.copyWith(certificateJson: value);
}

/// Typed lenses over [SslErrorOccurred] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `SslErrorOccurred.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class SslErrorOccurredLenses {
  const SslErrorOccurredLenses();

  ZorphyLens<SslErrorOccurred, String> get webViewId =>
      const ZorphyLens<SslErrorOccurred, String>(
        path: SslErrorOccurred.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(SslErrorOccurred root) => root.webViewId;

  static SslErrorOccurred _setWebViewId(SslErrorOccurred root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<SslErrorOccurred, String> get challengeId =>
      const ZorphyLens<SslErrorOccurred, String>(
        path: SslErrorOccurred.challengeIdPointer,
        get: _getChallengeId,
        set: _setChallengeId,
      );

  static String _getChallengeId(SslErrorOccurred root) => root.challengeId;

  static SslErrorOccurred _setChallengeId(
    SslErrorOccurred root,
    String value,
  ) => root.copyWith(challengeId: value);

  ZorphyLens<SslErrorOccurred, String> get url =>
      const ZorphyLens<SslErrorOccurred, String>(
        path: SslErrorOccurred.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static String _getUrl(SslErrorOccurred root) => root.url;

  static SslErrorOccurred _setUrl(SslErrorOccurred root, String value) =>
      root.copyWith(url: value);

  ZorphyLens<SslErrorOccurred, String> get certificateJson =>
      const ZorphyLens<SslErrorOccurred, String>(
        path: SslErrorOccurred.certificateJsonPointer,
        get: _getCertificateJson,
        set: _setCertificateJson,
      );

  static String _getCertificateJson(SslErrorOccurred root) =>
      root.certificateJson;

  static SslErrorOccurred _setCertificateJson(
    SslErrorOccurred root,
    String value,
  ) => root.copyWith(certificateJson: value);
}

/// Typed lenses over [SafeBrowsingHitOccurred] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `SafeBrowsingHitOccurred.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class SafeBrowsingHitOccurredLenses {
  const SafeBrowsingHitOccurredLenses();

  ZorphyLens<SafeBrowsingHitOccurred, String> get webViewId =>
      const ZorphyLens<SafeBrowsingHitOccurred, String>(
        path: SafeBrowsingHitOccurred.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(SafeBrowsingHitOccurred root) => root.webViewId;

  static SafeBrowsingHitOccurred _setWebViewId(
    SafeBrowsingHitOccurred root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<SafeBrowsingHitOccurred, String> get challengeId =>
      const ZorphyLens<SafeBrowsingHitOccurred, String>(
        path: SafeBrowsingHitOccurred.challengeIdPointer,
        get: _getChallengeId,
        set: _setChallengeId,
      );

  static String _getChallengeId(SafeBrowsingHitOccurred root) =>
      root.challengeId;

  static SafeBrowsingHitOccurred _setChallengeId(
    SafeBrowsingHitOccurred root,
    String value,
  ) => root.copyWith(challengeId: value);

  ZorphyLens<SafeBrowsingHitOccurred, String> get threatenedUrl =>
      const ZorphyLens<SafeBrowsingHitOccurred, String>(
        path: SafeBrowsingHitOccurred.threatenedUrlPointer,
        get: _getThreatenedUrl,
        set: _setThreatenedUrl,
      );

  static String _getThreatenedUrl(SafeBrowsingHitOccurred root) =>
      root.threatenedUrl;

  static SafeBrowsingHitOccurred _setThreatenedUrl(
    SafeBrowsingHitOccurred root,
    String value,
  ) => root.copyWith(threatenedUrl: value);

  ZorphyLens<SafeBrowsingHitOccurred, String> get threatType =>
      const ZorphyLens<SafeBrowsingHitOccurred, String>(
        path: SafeBrowsingHitOccurred.threatTypePointer,
        get: _getThreatType,
        set: _setThreatType,
      );

  static String _getThreatType(SafeBrowsingHitOccurred root) => root.threatType;

  static SafeBrowsingHitOccurred _setThreatType(
    SafeBrowsingHitOccurred root,
    String value,
  ) => root.copyWith(threatType: value);
}

/// Typed field descriptors over [Created] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `CreatedFields.all`.
abstract final class CreatedFields {
  static const ZorphyField<Created, String> webViewId =
      ZorphyField<Created, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: Created.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static final List<ZorphyField<Created, Object?>> all = List.unmodifiable([
    webViewId.asObject,
  ]);

  static String _getWebViewId(Created root) => root.webViewId;

  static Created _setWebViewId(Created root, String value) =>
      root.copyWith(webViewId: value);
}

/// Typed field descriptors over [LoadStarted] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `LoadStartedFields.all`.
abstract final class LoadStartedFields {
  static const ZorphyField<LoadStarted, String> webViewId =
      ZorphyField<LoadStarted, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: LoadStarted.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<LoadStarted, Uri> url =
      ZorphyField<LoadStarted, Uri>(
        name: 'url',
        jsonKey: 'url',
        pointer: LoadStarted.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static final List<ZorphyField<LoadStarted, Object?>> all = List.unmodifiable([
    webViewId.asObject,
    url.asObject,
  ]);

  static String _getWebViewId(LoadStarted root) => root.webViewId;

  static LoadStarted _setWebViewId(LoadStarted root, String value) =>
      root.copyWith(webViewId: value);

  static Uri _getUrl(LoadStarted root) => root.url;

  static LoadStarted _setUrl(LoadStarted root, Uri value) =>
      root.copyWith(url: value);
}

/// Typed field descriptors over [ProgressChanged] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ProgressChangedFields.all`.
abstract final class ProgressChangedFields {
  static const ZorphyField<ProgressChanged, String> webViewId =
      ZorphyField<ProgressChanged, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: ProgressChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<ProgressChanged, double> progress =
      ZorphyField<ProgressChanged, double>(
        name: 'progress',
        jsonKey: 'progress',
        pointer: ProgressChanged.progressPointer,
        get: _getProgress,
        set: _setProgress,
      );

  static final List<ZorphyField<ProgressChanged, Object?>> all =
      List.unmodifiable([webViewId.asObject, progress.asObject]);

  static String _getWebViewId(ProgressChanged root) => root.webViewId;

  static ProgressChanged _setWebViewId(ProgressChanged root, String value) =>
      root.copyWith(webViewId: value);

  static double _getProgress(ProgressChanged root) => root.progress;

  static ProgressChanged _setProgress(ProgressChanged root, double value) =>
      root.copyWith(progress: value);
}

/// Typed field descriptors over [LoadStopped] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `LoadStoppedFields.all`.
abstract final class LoadStoppedFields {
  static const ZorphyField<LoadStopped, String> webViewId =
      ZorphyField<LoadStopped, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: LoadStopped.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<LoadStopped, Uri?> url =
      ZorphyField<LoadStopped, Uri?>(
        name: 'url',
        jsonKey: 'url',
        pointer: LoadStopped.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static const ZorphyField<LoadStopped, String?> title =
      ZorphyField<LoadStopped, String?>(
        name: 'title',
        jsonKey: 'title',
        pointer: LoadStopped.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static final List<ZorphyField<LoadStopped, Object?>> all = List.unmodifiable([
    webViewId.asObject,
    url.asObject,
    title.asObject,
  ]);

  static String _getWebViewId(LoadStopped root) => root.webViewId;

  static LoadStopped _setWebViewId(LoadStopped root, String value) =>
      root.copyWith(webViewId: value);

  static Uri? _getUrl(LoadStopped root) => root.url;

  static LoadStopped _setUrl(LoadStopped root, Uri? value) =>
      root.copyWith(url: value);

  static String? _getTitle(LoadStopped root) => root.title;

  static LoadStopped _setTitle(LoadStopped root, String? value) =>
      root.copyWith(title: value);
}

/// Typed field descriptors over [LoadFailed] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `LoadFailedFields.all`.
abstract final class LoadFailedFields {
  static const ZorphyField<LoadFailed, String> webViewId =
      ZorphyField<LoadFailed, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: LoadFailed.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<LoadFailed, String> code =
      ZorphyField<LoadFailed, String>(
        name: 'code',
        jsonKey: 'code',
        pointer: LoadFailed.codePointer,
        get: _getCode,
        set: _setCode,
      );

  static const ZorphyField<LoadFailed, String> message =
      ZorphyField<LoadFailed, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: LoadFailed.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<LoadFailed, int?> statusCode =
      ZorphyField<LoadFailed, int?>(
        name: 'statusCode',
        jsonKey: 'statusCode',
        pointer: LoadFailed.statusCodePointer,
        get: _getStatusCode,
        set: _setStatusCode,
      );

  static const ZorphyField<LoadFailed, bool?> isMainFrame =
      ZorphyField<LoadFailed, bool?>(
        name: 'isMainFrame',
        jsonKey: 'isMainFrame',
        pointer: LoadFailed.isMainFramePointer,
        get: _getIsMainFrame,
        set: _setIsMainFrame,
      );

  static final List<ZorphyField<LoadFailed, Object?>> all = List.unmodifiable([
    webViewId.asObject,
    code.asObject,
    message.asObject,
    statusCode.asObject,
    isMainFrame.asObject,
  ]);

  static String _getWebViewId(LoadFailed root) => root.webViewId;

  static LoadFailed _setWebViewId(LoadFailed root, String value) =>
      root.copyWith(webViewId: value);

  static String _getCode(LoadFailed root) => root.code;

  static LoadFailed _setCode(LoadFailed root, String value) =>
      root.copyWith(code: value);

  static String _getMessage(LoadFailed root) => root.message;

  static LoadFailed _setMessage(LoadFailed root, String value) =>
      root.copyWith(message: value);

  static int? _getStatusCode(LoadFailed root) => root.statusCode;

  static LoadFailed _setStatusCode(LoadFailed root, int? value) =>
      root.copyWith(statusCode: value);

  static bool? _getIsMainFrame(LoadFailed root) => root.isMainFrame;

  static LoadFailed _setIsMainFrame(LoadFailed root, bool? value) =>
      root.copyWith(isMainFrame: value);
}

/// Typed field descriptors over [NavigationStateChanged] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `NavigationStateChangedFields.all`.
abstract final class NavigationStateChangedFields {
  static const ZorphyField<NavigationStateChanged, String> webViewId =
      ZorphyField<NavigationStateChanged, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: NavigationStateChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<NavigationStateChanged, NavigationState> state =
      ZorphyField<NavigationStateChanged, NavigationState>(
        name: 'state',
        jsonKey: 'state',
        pointer: NavigationStateChanged.statePointer,
        get: _getState,
        set: _setState,
      );

  static final List<ZorphyField<NavigationStateChanged, Object?>> all =
      List.unmodifiable([webViewId.asObject, state.asObject]);

  static String _getWebViewId(NavigationStateChanged root) => root.webViewId;

  static NavigationStateChanged _setWebViewId(
    NavigationStateChanged root,
    String value,
  ) => root.copyWith(webViewId: value);

  static NavigationState _getState(NavigationStateChanged root) => root.state;

  static NavigationStateChanged _setState(
    NavigationStateChanged root,
    NavigationState value,
  ) => root.copyWith(state: value);
}

/// Typed field descriptors over [BridgeMessageReceived] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `BridgeMessageReceivedFields.all`.
abstract final class BridgeMessageReceivedFields {
  static const ZorphyField<BridgeMessageReceived, String> webViewId =
      ZorphyField<BridgeMessageReceived, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: BridgeMessageReceived.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<BridgeMessageReceived, String> messageId =
      ZorphyField<BridgeMessageReceived, String>(
        name: 'messageId',
        jsonKey: 'messageId',
        pointer: BridgeMessageReceived.messageIdPointer,
        get: _getMessageId,
        set: _setMessageId,
      );

  static const ZorphyField<BridgeMessageReceived, String> handler =
      ZorphyField<BridgeMessageReceived, String>(
        name: 'handler',
        jsonKey: 'handler',
        pointer: BridgeMessageReceived.handlerPointer,
        get: _getHandler,
        set: _setHandler,
      );

  static const ZorphyField<BridgeMessageReceived, String> payloadJson =
      ZorphyField<BridgeMessageReceived, String>(
        name: 'payloadJson',
        jsonKey: 'payloadJson',
        pointer: BridgeMessageReceived.payloadJsonPointer,
        get: _getPayloadJson,
        set: _setPayloadJson,
      );

  static const ZorphyField<BridgeMessageReceived, String> origin =
      ZorphyField<BridgeMessageReceived, String>(
        name: 'origin',
        jsonKey: 'origin',
        pointer: BridgeMessageReceived.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static final List<ZorphyField<BridgeMessageReceived, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        messageId.asObject,
        handler.asObject,
        payloadJson.asObject,
        origin.asObject,
      ]);

  static String _getWebViewId(BridgeMessageReceived root) => root.webViewId;

  static BridgeMessageReceived _setWebViewId(
    BridgeMessageReceived root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getMessageId(BridgeMessageReceived root) => root.messageId;

  static BridgeMessageReceived _setMessageId(
    BridgeMessageReceived root,
    String value,
  ) => root.copyWith(messageId: value);

  static String _getHandler(BridgeMessageReceived root) => root.handler;

  static BridgeMessageReceived _setHandler(
    BridgeMessageReceived root,
    String value,
  ) => root.copyWith(handler: value);

  static String _getPayloadJson(BridgeMessageReceived root) => root.payloadJson;

  static BridgeMessageReceived _setPayloadJson(
    BridgeMessageReceived root,
    String value,
  ) => root.copyWith(payloadJson: value);

  static String _getOrigin(BridgeMessageReceived root) => root.origin;

  static BridgeMessageReceived _setOrigin(
    BridgeMessageReceived root,
    String value,
  ) => root.copyWith(origin: value);
}

/// Typed field descriptors over [CaptureRecorded] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `CaptureRecordedFields.all`.
abstract final class CaptureRecordedFields {
  static const ZorphyField<CaptureRecorded, String> webViewId =
      ZorphyField<CaptureRecorded, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: CaptureRecorded.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<CaptureRecorded, String> exchangeId =
      ZorphyField<CaptureRecorded, String>(
        name: 'exchangeId',
        jsonKey: 'exchangeId',
        pointer: CaptureRecorded.exchangeIdPointer,
        get: _getExchangeId,
        set: _setExchangeId,
      );

  static final List<ZorphyField<CaptureRecorded, Object?>> all =
      List.unmodifiable([webViewId.asObject, exchangeId.asObject]);

  static String _getWebViewId(CaptureRecorded root) => root.webViewId;

  static CaptureRecorded _setWebViewId(CaptureRecorded root, String value) =>
      root.copyWith(webViewId: value);

  static String _getExchangeId(CaptureRecorded root) => root.exchangeId;

  static CaptureRecorded _setExchangeId(CaptureRecorded root, String value) =>
      root.copyWith(exchangeId: value);
}

/// Typed field descriptors over [Disposed] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `DisposedFields.all`.
abstract final class DisposedFields {
  static const ZorphyField<Disposed, String> webViewId =
      ZorphyField<Disposed, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: Disposed.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static final List<ZorphyField<Disposed, Object?>> all = List.unmodifiable([
    webViewId.asObject,
  ]);

  static String _getWebViewId(Disposed root) => root.webViewId;

  static Disposed _setWebViewId(Disposed root, String value) =>
      root.copyWith(webViewId: value);
}

/// Typed field descriptors over [PageTitleChanged] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PageTitleChangedFields.all`.
abstract final class PageTitleChangedFields {
  static const ZorphyField<PageTitleChanged, String> webViewId =
      ZorphyField<PageTitleChanged, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: PageTitleChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<PageTitleChanged, String> title =
      ZorphyField<PageTitleChanged, String>(
        name: 'title',
        jsonKey: 'title',
        pointer: PageTitleChanged.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static final List<ZorphyField<PageTitleChanged, Object?>> all =
      List.unmodifiable([webViewId.asObject, title.asObject]);

  static String _getWebViewId(PageTitleChanged root) => root.webViewId;

  static PageTitleChanged _setWebViewId(PageTitleChanged root, String value) =>
      root.copyWith(webViewId: value);

  static String _getTitle(PageTitleChanged root) => root.title;

  static PageTitleChanged _setTitle(PageTitleChanged root, String value) =>
      root.copyWith(title: value);
}

/// Typed field descriptors over [PageUrlChanged] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PageUrlChangedFields.all`.
abstract final class PageUrlChangedFields {
  static const ZorphyField<PageUrlChanged, String> webViewId =
      ZorphyField<PageUrlChanged, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: PageUrlChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<PageUrlChanged, Uri> url =
      ZorphyField<PageUrlChanged, Uri>(
        name: 'url',
        jsonKey: 'url',
        pointer: PageUrlChanged.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static final List<ZorphyField<PageUrlChanged, Object?>> all =
      List.unmodifiable([webViewId.asObject, url.asObject]);

  static String _getWebViewId(PageUrlChanged root) => root.webViewId;

  static PageUrlChanged _setWebViewId(PageUrlChanged root, String value) =>
      root.copyWith(webViewId: value);

  static Uri _getUrl(PageUrlChanged root) => root.url;

  static PageUrlChanged _setUrl(PageUrlChanged root, Uri value) =>
      root.copyWith(url: value);
}

/// Typed field descriptors over [HistoryChanged] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `HistoryChangedFields.all`.
abstract final class HistoryChangedFields {
  static const ZorphyField<HistoryChanged, String> webViewId =
      ZorphyField<HistoryChanged, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: HistoryChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<HistoryChanged, bool> canGoBack =
      ZorphyField<HistoryChanged, bool>(
        name: 'canGoBack',
        jsonKey: 'canGoBack',
        pointer: HistoryChanged.canGoBackPointer,
        get: _getCanGoBack,
        set: _setCanGoBack,
      );

  static const ZorphyField<HistoryChanged, bool> canGoForward =
      ZorphyField<HistoryChanged, bool>(
        name: 'canGoForward',
        jsonKey: 'canGoForward',
        pointer: HistoryChanged.canGoForwardPointer,
        get: _getCanGoForward,
        set: _setCanGoForward,
      );

  static final List<ZorphyField<HistoryChanged, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        canGoBack.asObject,
        canGoForward.asObject,
      ]);

  static String _getWebViewId(HistoryChanged root) => root.webViewId;

  static HistoryChanged _setWebViewId(HistoryChanged root, String value) =>
      root.copyWith(webViewId: value);

  static bool _getCanGoBack(HistoryChanged root) => root.canGoBack;

  static HistoryChanged _setCanGoBack(HistoryChanged root, bool value) =>
      root.copyWith(canGoBack: value);

  static bool _getCanGoForward(HistoryChanged root) => root.canGoForward;

  static HistoryChanged _setCanGoForward(HistoryChanged root, bool value) =>
      root.copyWith(canGoForward: value);
}

/// Typed field descriptors over [WebMessageReceived] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebMessageReceivedFields.all`.
abstract final class WebMessageReceivedFields {
  static const ZorphyField<WebMessageReceived, String> webViewId =
      ZorphyField<WebMessageReceived, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: WebMessageReceived.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<WebMessageReceived, WebMessage> message =
      ZorphyField<WebMessageReceived, WebMessage>(
        name: 'message',
        jsonKey: 'message',
        pointer: WebMessageReceived.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static final List<ZorphyField<WebMessageReceived, Object?>> all =
      List.unmodifiable([webViewId.asObject, message.asObject]);

  static String _getWebViewId(WebMessageReceived root) => root.webViewId;

  static WebMessageReceived _setWebViewId(
    WebMessageReceived root,
    String value,
  ) => root.copyWith(webViewId: value);

  static WebMessage _getMessage(WebMessageReceived root) => root.message;

  static WebMessageReceived _setMessage(
    WebMessageReceived root,
    WebMessage value,
  ) => root.copyWith(message: value);
}

/// Typed field descriptors over [PrintJobStateChanged] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PrintJobStateChangedFields.all`.
abstract final class PrintJobStateChangedFields {
  static const ZorphyField<PrintJobStateChanged, String> webViewId =
      ZorphyField<PrintJobStateChanged, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: PrintJobStateChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<PrintJobStateChanged, String> jobId =
      ZorphyField<PrintJobStateChanged, String>(
        name: 'jobId',
        jsonKey: 'jobId',
        pointer: PrintJobStateChanged.jobIdPointer,
        get: _getJobId,
        set: _setJobId,
      );

  static const ZorphyField<PrintJobStateChanged, PrintJobState> state =
      ZorphyField<PrintJobStateChanged, PrintJobState>(
        name: 'state',
        jsonKey: 'state',
        pointer: PrintJobStateChanged.statePointer,
        get: _getState,
        set: _setState,
      );

  static final List<ZorphyField<PrintJobStateChanged, Object?>> all =
      List.unmodifiable([webViewId.asObject, jobId.asObject, state.asObject]);

  static String _getWebViewId(PrintJobStateChanged root) => root.webViewId;

  static PrintJobStateChanged _setWebViewId(
    PrintJobStateChanged root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getJobId(PrintJobStateChanged root) => root.jobId;

  static PrintJobStateChanged _setJobId(
    PrintJobStateChanged root,
    String value,
  ) => root.copyWith(jobId: value);

  static PrintJobState _getState(PrintJobStateChanged root) => root.state;

  static PrintJobStateChanged _setState(
    PrintJobStateChanged root,
    PrintJobState value,
  ) => root.copyWith(state: value);
}

/// Typed field descriptors over [MediaCaptureStateChanged] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `MediaCaptureStateChangedFields.all`.
abstract final class MediaCaptureStateChangedFields {
  static const ZorphyField<MediaCaptureStateChanged, String> webViewId =
      ZorphyField<MediaCaptureStateChanged, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: MediaCaptureStateChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<MediaCaptureStateChanged, MediaCaptureState> state =
      ZorphyField<MediaCaptureStateChanged, MediaCaptureState>(
        name: 'state',
        jsonKey: 'state',
        pointer: MediaCaptureStateChanged.statePointer,
        get: _getState,
        set: _setState,
      );

  static final List<ZorphyField<MediaCaptureStateChanged, Object?>> all =
      List.unmodifiable([webViewId.asObject, state.asObject]);

  static String _getWebViewId(MediaCaptureStateChanged root) => root.webViewId;

  static MediaCaptureStateChanged _setWebViewId(
    MediaCaptureStateChanged root,
    String value,
  ) => root.copyWith(webViewId: value);

  static MediaCaptureState _getState(MediaCaptureStateChanged root) =>
      root.state;

  static MediaCaptureStateChanged _setState(
    MediaCaptureStateChanged root,
    MediaCaptureState value,
  ) => root.copyWith(state: value);
}

/// Typed field descriptors over [PasskeyRequested] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PasskeyRequestedFields.all`.
abstract final class PasskeyRequestedFields {
  static const ZorphyField<PasskeyRequested, String> webViewId =
      ZorphyField<PasskeyRequested, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: PasskeyRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<PasskeyRequested, PasskeyRequest> request =
      ZorphyField<PasskeyRequested, PasskeyRequest>(
        name: 'request',
        jsonKey: 'request',
        pointer: PasskeyRequested.requestPointer,
        get: _getRequest,
        set: _setRequest,
      );

  static final List<ZorphyField<PasskeyRequested, Object?>> all =
      List.unmodifiable([webViewId.asObject, request.asObject]);

  static String _getWebViewId(PasskeyRequested root) => root.webViewId;

  static PasskeyRequested _setWebViewId(PasskeyRequested root, String value) =>
      root.copyWith(webViewId: value);

  static PasskeyRequest _getRequest(PasskeyRequested root) => root.request;

  static PasskeyRequested _setRequest(
    PasskeyRequested root,
    PasskeyRequest value,
  ) => root.copyWith(request: value);
}

/// Typed field descriptors over [NotificationPermissionRequested] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `NotificationPermissionRequestedFields.all`.
abstract final class NotificationPermissionRequestedFields {
  static const ZorphyField<NotificationPermissionRequested, String> webViewId =
      ZorphyField<NotificationPermissionRequested, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: NotificationPermissionRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<NotificationPermissionRequested, String> requestId =
      ZorphyField<NotificationPermissionRequested, String>(
        name: 'requestId',
        jsonKey: 'requestId',
        pointer: NotificationPermissionRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static final List<ZorphyField<NotificationPermissionRequested, Object?>> all =
      List.unmodifiable([webViewId.asObject, requestId.asObject]);

  static String _getWebViewId(NotificationPermissionRequested root) =>
      root.webViewId;

  static NotificationPermissionRequested _setWebViewId(
    NotificationPermissionRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getRequestId(NotificationPermissionRequested root) =>
      root.requestId;

  static NotificationPermissionRequested _setRequestId(
    NotificationPermissionRequested root,
    String value,
  ) => root.copyWith(requestId: value);
}

/// Typed field descriptors over [NotificationClicked] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `NotificationClickedFields.all`.
abstract final class NotificationClickedFields {
  static const ZorphyField<NotificationClicked, String> webViewId =
      ZorphyField<NotificationClicked, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: NotificationClicked.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<NotificationClicked, WebNotification> notification =
      ZorphyField<NotificationClicked, WebNotification>(
        name: 'notification',
        jsonKey: 'notification',
        pointer: NotificationClicked.notificationPointer,
        get: _getNotification,
        set: _setNotification,
      );

  static final List<ZorphyField<NotificationClicked, Object?>> all =
      List.unmodifiable([webViewId.asObject, notification.asObject]);

  static String _getWebViewId(NotificationClicked root) => root.webViewId;

  static NotificationClicked _setWebViewId(
    NotificationClicked root,
    String value,
  ) => root.copyWith(webViewId: value);

  static WebNotification _getNotification(NotificationClicked root) =>
      root.notification;

  static NotificationClicked _setNotification(
    NotificationClicked root,
    WebNotification value,
  ) => root.copyWith(notification: value);
}

/// Typed field descriptors over [JavaScriptDialogRequested] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JavaScriptDialogRequestedFields.all`.
abstract final class JavaScriptDialogRequestedFields {
  static const ZorphyField<JavaScriptDialogRequested, String> webViewId =
      ZorphyField<JavaScriptDialogRequested, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: JavaScriptDialogRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<JavaScriptDialogRequested, String> requestId =
      ZorphyField<JavaScriptDialogRequested, String>(
        name: 'requestId',
        jsonKey: 'requestId',
        pointer: JavaScriptDialogRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static const ZorphyField<JavaScriptDialogRequested, String> dialogKind =
      ZorphyField<JavaScriptDialogRequested, String>(
        name: 'dialogKind',
        jsonKey: 'dialogKind',
        pointer: JavaScriptDialogRequested.dialogKindPointer,
        get: _getDialogKind,
        set: _setDialogKind,
      );

  static const ZorphyField<JavaScriptDialogRequested, String> message =
      ZorphyField<JavaScriptDialogRequested, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: JavaScriptDialogRequested.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<JavaScriptDialogRequested, String> defaultText =
      ZorphyField<JavaScriptDialogRequested, String>(
        name: 'defaultText',
        jsonKey: 'defaultText',
        pointer: JavaScriptDialogRequested.defaultTextPointer,
        get: _getDefaultText,
        set: _setDefaultText,
      );

  static final List<ZorphyField<JavaScriptDialogRequested, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        requestId.asObject,
        dialogKind.asObject,
        message.asObject,
        defaultText.asObject,
      ]);

  static String _getWebViewId(JavaScriptDialogRequested root) => root.webViewId;

  static JavaScriptDialogRequested _setWebViewId(
    JavaScriptDialogRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getRequestId(JavaScriptDialogRequested root) => root.requestId;

  static JavaScriptDialogRequested _setRequestId(
    JavaScriptDialogRequested root,
    String value,
  ) => root.copyWith(requestId: value);

  static String _getDialogKind(JavaScriptDialogRequested root) =>
      root.dialogKind;

  static JavaScriptDialogRequested _setDialogKind(
    JavaScriptDialogRequested root,
    String value,
  ) => root.copyWith(dialogKind: value);

  static String _getMessage(JavaScriptDialogRequested root) => root.message;

  static JavaScriptDialogRequested _setMessage(
    JavaScriptDialogRequested root,
    String value,
  ) => root.copyWith(message: value);

  static String _getDefaultText(JavaScriptDialogRequested root) =>
      root.defaultText;

  static JavaScriptDialogRequested _setDefaultText(
    JavaScriptDialogRequested root,
    String value,
  ) => root.copyWith(defaultText: value);
}

/// Typed field descriptors over [ConsoleMessageLogged] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ConsoleMessageLoggedFields.all`.
abstract final class ConsoleMessageLoggedFields {
  static const ZorphyField<ConsoleMessageLogged, String> webViewId =
      ZorphyField<ConsoleMessageLogged, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: ConsoleMessageLogged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<ConsoleMessageLogged, String> level =
      ZorphyField<ConsoleMessageLogged, String>(
        name: 'level',
        jsonKey: 'level',
        pointer: ConsoleMessageLogged.levelPointer,
        get: _getLevel,
        set: _setLevel,
      );

  static const ZorphyField<ConsoleMessageLogged, String> text =
      ZorphyField<ConsoleMessageLogged, String>(
        name: 'text',
        jsonKey: 'text',
        pointer: ConsoleMessageLogged.textPointer,
        get: _getText,
        set: _setText,
      );

  static const ZorphyField<ConsoleMessageLogged, String> source =
      ZorphyField<ConsoleMessageLogged, String>(
        name: 'source',
        jsonKey: 'source',
        pointer: ConsoleMessageLogged.sourcePointer,
        get: _getSource,
        set: _setSource,
      );

  static final List<ZorphyField<ConsoleMessageLogged, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        level.asObject,
        text.asObject,
        source.asObject,
      ]);

  static String _getWebViewId(ConsoleMessageLogged root) => root.webViewId;

  static ConsoleMessageLogged _setWebViewId(
    ConsoleMessageLogged root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getLevel(ConsoleMessageLogged root) => root.level;

  static ConsoleMessageLogged _setLevel(
    ConsoleMessageLogged root,
    String value,
  ) => root.copyWith(level: value);

  static String _getText(ConsoleMessageLogged root) => root.text;

  static ConsoleMessageLogged _setText(
    ConsoleMessageLogged root,
    String value,
  ) => root.copyWith(text: value);

  static String _getSource(ConsoleMessageLogged root) => root.source;

  static ConsoleMessageLogged _setSource(
    ConsoleMessageLogged root,
    String value,
  ) => root.copyWith(source: value);
}

/// Typed field descriptors over [HttpErrorReceived] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `HttpErrorReceivedFields.all`.
abstract final class HttpErrorReceivedFields {
  static const ZorphyField<HttpErrorReceived, String> webViewId =
      ZorphyField<HttpErrorReceived, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: HttpErrorReceived.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<HttpErrorReceived, Uri> url =
      ZorphyField<HttpErrorReceived, Uri>(
        name: 'url',
        jsonKey: 'url',
        pointer: HttpErrorReceived.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static const ZorphyField<HttpErrorReceived, int> statusCode =
      ZorphyField<HttpErrorReceived, int>(
        name: 'statusCode',
        jsonKey: 'statusCode',
        pointer: HttpErrorReceived.statusCodePointer,
        get: _getStatusCode,
        set: _setStatusCode,
      );

  static final List<ZorphyField<HttpErrorReceived, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        url.asObject,
        statusCode.asObject,
      ]);

  static String _getWebViewId(HttpErrorReceived root) => root.webViewId;

  static HttpErrorReceived _setWebViewId(
    HttpErrorReceived root,
    String value,
  ) => root.copyWith(webViewId: value);

  static Uri _getUrl(HttpErrorReceived root) => root.url;

  static HttpErrorReceived _setUrl(HttpErrorReceived root, Uri value) =>
      root.copyWith(url: value);

  static int _getStatusCode(HttpErrorReceived root) => root.statusCode;

  static HttpErrorReceived _setStatusCode(HttpErrorReceived root, int value) =>
      root.copyWith(statusCode: value);
}

/// Typed field descriptors over [NetworkErrorReceived] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `NetworkErrorReceivedFields.all`.
abstract final class NetworkErrorReceivedFields {
  static const ZorphyField<NetworkErrorReceived, String> webViewId =
      ZorphyField<NetworkErrorReceived, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: NetworkErrorReceived.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<NetworkErrorReceived, Uri?> url =
      ZorphyField<NetworkErrorReceived, Uri?>(
        name: 'url',
        jsonKey: 'url',
        pointer: NetworkErrorReceived.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static const ZorphyField<NetworkErrorReceived, String> code =
      ZorphyField<NetworkErrorReceived, String>(
        name: 'code',
        jsonKey: 'code',
        pointer: NetworkErrorReceived.codePointer,
        get: _getCode,
        set: _setCode,
      );

  static const ZorphyField<NetworkErrorReceived, String> description =
      ZorphyField<NetworkErrorReceived, String>(
        name: 'description',
        jsonKey: 'description',
        pointer: NetworkErrorReceived.descriptionPointer,
        get: _getDescription,
        set: _setDescription,
      );

  static final List<ZorphyField<NetworkErrorReceived, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        url.asObject,
        code.asObject,
        description.asObject,
      ]);

  static String _getWebViewId(NetworkErrorReceived root) => root.webViewId;

  static NetworkErrorReceived _setWebViewId(
    NetworkErrorReceived root,
    String value,
  ) => root.copyWith(webViewId: value);

  static Uri? _getUrl(NetworkErrorReceived root) => root.url;

  static NetworkErrorReceived _setUrl(NetworkErrorReceived root, Uri? value) =>
      root.copyWith(url: value);

  static String _getCode(NetworkErrorReceived root) => root.code;

  static NetworkErrorReceived _setCode(
    NetworkErrorReceived root,
    String value,
  ) => root.copyWith(code: value);

  static String _getDescription(NetworkErrorReceived root) => root.description;

  static NetworkErrorReceived _setDescription(
    NetworkErrorReceived root,
    String value,
  ) => root.copyWith(description: value);
}

/// Typed field descriptors over [ProcessTerminated] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ProcessTerminatedFields.all`.
abstract final class ProcessTerminatedFields {
  static const ZorphyField<ProcessTerminated, String> webViewId =
      ZorphyField<ProcessTerminated, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: ProcessTerminated.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<ProcessTerminated, String> reason =
      ZorphyField<ProcessTerminated, String>(
        name: 'reason',
        jsonKey: 'reason',
        pointer: ProcessTerminated.reasonPointer,
        get: _getReason,
        set: _setReason,
      );

  static final List<ZorphyField<ProcessTerminated, Object?>> all =
      List.unmodifiable([webViewId.asObject, reason.asObject]);

  static String _getWebViewId(ProcessTerminated root) => root.webViewId;

  static ProcessTerminated _setWebViewId(
    ProcessTerminated root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getReason(ProcessTerminated root) => root.reason;

  static ProcessTerminated _setReason(ProcessTerminated root, String value) =>
      root.copyWith(reason: value);
}

/// Typed field descriptors over [ProcessUnresponsive] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ProcessUnresponsiveFields.all`.
abstract final class ProcessUnresponsiveFields {
  static const ZorphyField<ProcessUnresponsive, String> webViewId =
      ZorphyField<ProcessUnresponsive, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: ProcessUnresponsive.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static final List<ZorphyField<ProcessUnresponsive, Object?>> all =
      List.unmodifiable([webViewId.asObject]);

  static String _getWebViewId(ProcessUnresponsive root) => root.webViewId;

  static ProcessUnresponsive _setWebViewId(
    ProcessUnresponsive root,
    String value,
  ) => root.copyWith(webViewId: value);
}

/// Typed field descriptors over [PermissionRequested] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PermissionRequestedFields.all`.
abstract final class PermissionRequestedFields {
  static const ZorphyField<PermissionRequested, String> webViewId =
      ZorphyField<PermissionRequested, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: PermissionRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<PermissionRequested, String> requestId =
      ZorphyField<PermissionRequested, String>(
        name: 'requestId',
        jsonKey: 'requestId',
        pointer: PermissionRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static const ZorphyField<PermissionRequested, String> resource =
      ZorphyField<PermissionRequested, String>(
        name: 'resource',
        jsonKey: 'resource',
        pointer: PermissionRequested.resourcePointer,
        get: _getResource,
        set: _setResource,
      );

  static const ZorphyField<PermissionRequested, String> origin =
      ZorphyField<PermissionRequested, String>(
        name: 'origin',
        jsonKey: 'origin',
        pointer: PermissionRequested.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static final List<ZorphyField<PermissionRequested, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        requestId.asObject,
        resource.asObject,
        origin.asObject,
      ]);

  static String _getWebViewId(PermissionRequested root) => root.webViewId;

  static PermissionRequested _setWebViewId(
    PermissionRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getRequestId(PermissionRequested root) => root.requestId;

  static PermissionRequested _setRequestId(
    PermissionRequested root,
    String value,
  ) => root.copyWith(requestId: value);

  static String _getResource(PermissionRequested root) => root.resource;

  static PermissionRequested _setResource(
    PermissionRequested root,
    String value,
  ) => root.copyWith(resource: value);

  static String _getOrigin(PermissionRequested root) => root.origin;

  static PermissionRequested _setOrigin(
    PermissionRequested root,
    String value,
  ) => root.copyWith(origin: value);
}

/// Typed field descriptors over [WindowRequested] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WindowRequestedFields.all`.
abstract final class WindowRequestedFields {
  static const ZorphyField<WindowRequested, String> webViewId =
      ZorphyField<WindowRequested, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: WindowRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<WindowRequested, String> requestId =
      ZorphyField<WindowRequested, String>(
        name: 'requestId',
        jsonKey: 'requestId',
        pointer: WindowRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static const ZorphyField<WindowRequested, String> targetUrl =
      ZorphyField<WindowRequested, String>(
        name: 'targetUrl',
        jsonKey: 'targetUrl',
        pointer: WindowRequested.targetUrlPointer,
        get: _getTargetUrl,
        set: _setTargetUrl,
      );

  static const ZorphyField<WindowRequested, String> windowFeaturesJson =
      ZorphyField<WindowRequested, String>(
        name: 'windowFeaturesJson',
        jsonKey: 'windowFeaturesJson',
        pointer: WindowRequested.windowFeaturesJsonPointer,
        get: _getWindowFeaturesJson,
        set: _setWindowFeaturesJson,
      );

  static final List<ZorphyField<WindowRequested, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        requestId.asObject,
        targetUrl.asObject,
        windowFeaturesJson.asObject,
      ]);

  static String _getWebViewId(WindowRequested root) => root.webViewId;

  static WindowRequested _setWebViewId(WindowRequested root, String value) =>
      root.copyWith(webViewId: value);

  static String _getRequestId(WindowRequested root) => root.requestId;

  static WindowRequested _setRequestId(WindowRequested root, String value) =>
      root.copyWith(requestId: value);

  static String _getTargetUrl(WindowRequested root) => root.targetUrl;

  static WindowRequested _setTargetUrl(WindowRequested root, String value) =>
      root.copyWith(targetUrl: value);

  static String _getWindowFeaturesJson(WindowRequested root) =>
      root.windowFeaturesJson;

  static WindowRequested _setWindowFeaturesJson(
    WindowRequested root,
    String value,
  ) => root.copyWith(windowFeaturesJson: value);
}

/// Typed field descriptors over [NavigationRequested] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `NavigationRequestedFields.all`.
abstract final class NavigationRequestedFields {
  static const ZorphyField<NavigationRequested, String> webViewId =
      ZorphyField<NavigationRequested, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: NavigationRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<NavigationRequested, String> requestId =
      ZorphyField<NavigationRequested, String>(
        name: 'requestId',
        jsonKey: 'requestId',
        pointer: NavigationRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static const ZorphyField<NavigationRequested, String> url =
      ZorphyField<NavigationRequested, String>(
        name: 'url',
        jsonKey: 'url',
        pointer: NavigationRequested.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static const ZorphyField<NavigationRequested, bool> isMainFrame =
      ZorphyField<NavigationRequested, bool>(
        name: 'isMainFrame',
        jsonKey: 'isMainFrame',
        pointer: NavigationRequested.isMainFramePointer,
        get: _getIsMainFrame,
        set: _setIsMainFrame,
      );

  static const ZorphyField<NavigationRequested, String> navigationType =
      ZorphyField<NavigationRequested, String>(
        name: 'navigationType',
        jsonKey: 'navigationType',
        pointer: NavigationRequested.navigationTypePointer,
        get: _getNavigationType,
        set: _setNavigationType,
      );

  static const ZorphyField<NavigationRequested, bool> isResponse =
      ZorphyField<NavigationRequested, bool>(
        name: 'isResponse',
        jsonKey: 'isResponse',
        pointer: NavigationRequested.isResponsePointer,
        get: _getIsResponse,
        set: _setIsResponse,
      );

  static const ZorphyField<NavigationRequested, String> mimeType =
      ZorphyField<NavigationRequested, String>(
        name: 'mimeType',
        jsonKey: 'mimeType',
        pointer: NavigationRequested.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static const ZorphyField<NavigationRequested, bool> canShowMIMEType =
      ZorphyField<NavigationRequested, bool>(
        name: 'canShowMIMEType',
        jsonKey: 'canShowMIMEType',
        pointer: NavigationRequested.canShowMIMETypePointer,
        get: _getCanShowMIMEType,
        set: _setCanShowMIMEType,
      );

  static const ZorphyField<NavigationRequested, bool> shouldPerformDownload =
      ZorphyField<NavigationRequested, bool>(
        name: 'shouldPerformDownload',
        jsonKey: 'shouldPerformDownload',
        pointer: NavigationRequested.shouldPerformDownloadPointer,
        get: _getShouldPerformDownload,
        set: _setShouldPerformDownload,
      );

  static final List<ZorphyField<NavigationRequested, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        requestId.asObject,
        url.asObject,
        isMainFrame.asObject,
        navigationType.asObject,
        isResponse.asObject,
        mimeType.asObject,
        canShowMIMEType.asObject,
        shouldPerformDownload.asObject,
      ]);

  static String _getWebViewId(NavigationRequested root) => root.webViewId;

  static NavigationRequested _setWebViewId(
    NavigationRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getRequestId(NavigationRequested root) => root.requestId;

  static NavigationRequested _setRequestId(
    NavigationRequested root,
    String value,
  ) => root.copyWith(requestId: value);

  static String _getUrl(NavigationRequested root) => root.url;

  static NavigationRequested _setUrl(NavigationRequested root, String value) =>
      root.copyWith(url: value);

  static bool _getIsMainFrame(NavigationRequested root) => root.isMainFrame;

  static NavigationRequested _setIsMainFrame(
    NavigationRequested root,
    bool value,
  ) => root.copyWith(isMainFrame: value);

  static String _getNavigationType(NavigationRequested root) =>
      root.navigationType;

  static NavigationRequested _setNavigationType(
    NavigationRequested root,
    String value,
  ) => root.copyWith(navigationType: value);

  static bool _getIsResponse(NavigationRequested root) => root.isResponse;

  static NavigationRequested _setIsResponse(
    NavigationRequested root,
    bool value,
  ) => root.copyWith(isResponse: value);

  static String _getMimeType(NavigationRequested root) => root.mimeType;

  static NavigationRequested _setMimeType(
    NavigationRequested root,
    String value,
  ) => root.copyWith(mimeType: value);

  static bool _getCanShowMIMEType(NavigationRequested root) =>
      root.canShowMIMEType;

  static NavigationRequested _setCanShowMIMEType(
    NavigationRequested root,
    bool value,
  ) => root.copyWith(canShowMIMEType: value);

  static bool _getShouldPerformDownload(NavigationRequested root) =>
      root.shouldPerformDownload;

  static NavigationRequested _setShouldPerformDownload(
    NavigationRequested root,
    bool value,
  ) => root.copyWith(shouldPerformDownload: value);
}

/// Typed field descriptors over [FileChooserRequested] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `FileChooserRequestedFields.all`.
abstract final class FileChooserRequestedFields {
  static const ZorphyField<FileChooserRequested, String> webViewId =
      ZorphyField<FileChooserRequested, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: FileChooserRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<FileChooserRequested, String> requestId =
      ZorphyField<FileChooserRequested, String>(
        name: 'requestId',
        jsonKey: 'requestId',
        pointer: FileChooserRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static const ZorphyField<FileChooserRequested, String> acceptTypesJson =
      ZorphyField<FileChooserRequested, String>(
        name: 'acceptTypesJson',
        jsonKey: 'acceptTypesJson',
        pointer: FileChooserRequested.acceptTypesJsonPointer,
        get: _getAcceptTypesJson,
        set: _setAcceptTypesJson,
      );

  static const ZorphyField<FileChooserRequested, bool> allowsMultiple =
      ZorphyField<FileChooserRequested, bool>(
        name: 'allowsMultiple',
        jsonKey: 'allowsMultiple',
        pointer: FileChooserRequested.allowsMultiplePointer,
        get: _getAllowsMultiple,
        set: _setAllowsMultiple,
      );

  static final List<ZorphyField<FileChooserRequested, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        requestId.asObject,
        acceptTypesJson.asObject,
        allowsMultiple.asObject,
      ]);

  static String _getWebViewId(FileChooserRequested root) => root.webViewId;

  static FileChooserRequested _setWebViewId(
    FileChooserRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getRequestId(FileChooserRequested root) => root.requestId;

  static FileChooserRequested _setRequestId(
    FileChooserRequested root,
    String value,
  ) => root.copyWith(requestId: value);

  static String _getAcceptTypesJson(FileChooserRequested root) =>
      root.acceptTypesJson;

  static FileChooserRequested _setAcceptTypesJson(
    FileChooserRequested root,
    String value,
  ) => root.copyWith(acceptTypesJson: value);

  static bool _getAllowsMultiple(FileChooserRequested root) =>
      root.allowsMultiple;

  static FileChooserRequested _setAllowsMultiple(
    FileChooserRequested root,
    bool value,
  ) => root.copyWith(allowsMultiple: value);
}

/// Typed field descriptors over [FullscreenChanged] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `FullscreenChangedFields.all`.
abstract final class FullscreenChangedFields {
  static const ZorphyField<FullscreenChanged, String> webViewId =
      ZorphyField<FullscreenChanged, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: FullscreenChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<FullscreenChanged, bool> isFullscreen =
      ZorphyField<FullscreenChanged, bool>(
        name: 'isFullscreen',
        jsonKey: 'isFullscreen',
        pointer: FullscreenChanged.isFullscreenPointer,
        get: _getIsFullscreen,
        set: _setIsFullscreen,
      );

  static final List<ZorphyField<FullscreenChanged, Object?>> all =
      List.unmodifiable([webViewId.asObject, isFullscreen.asObject]);

  static String _getWebViewId(FullscreenChanged root) => root.webViewId;

  static FullscreenChanged _setWebViewId(
    FullscreenChanged root,
    String value,
  ) => root.copyWith(webViewId: value);

  static bool _getIsFullscreen(FullscreenChanged root) => root.isFullscreen;

  static FullscreenChanged _setIsFullscreen(
    FullscreenChanged root,
    bool value,
  ) => root.copyWith(isFullscreen: value);
}

/// Typed field descriptors over [DownloadRequested] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `DownloadRequestedFields.all`.
abstract final class DownloadRequestedFields {
  static const ZorphyField<DownloadRequested, String> webViewId =
      ZorphyField<DownloadRequested, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: DownloadRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<DownloadRequested, String> requestId =
      ZorphyField<DownloadRequested, String>(
        name: 'requestId',
        jsonKey: 'requestId',
        pointer: DownloadRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static const ZorphyField<DownloadRequested, String> url =
      ZorphyField<DownloadRequested, String>(
        name: 'url',
        jsonKey: 'url',
        pointer: DownloadRequested.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static const ZorphyField<DownloadRequested, String> mimeType =
      ZorphyField<DownloadRequested, String>(
        name: 'mimeType',
        jsonKey: 'mimeType',
        pointer: DownloadRequested.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static const ZorphyField<DownloadRequested, String> filename =
      ZorphyField<DownloadRequested, String>(
        name: 'filename',
        jsonKey: 'filename',
        pointer: DownloadRequested.filenamePointer,
        get: _getFilename,
        set: _setFilename,
      );

  static const ZorphyField<DownloadRequested, String> disposition =
      ZorphyField<DownloadRequested, String>(
        name: 'disposition',
        jsonKey: 'disposition',
        pointer: DownloadRequested.dispositionPointer,
        get: _getDisposition,
        set: _setDisposition,
      );

  static final List<ZorphyField<DownloadRequested, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        requestId.asObject,
        url.asObject,
        mimeType.asObject,
        filename.asObject,
        disposition.asObject,
      ]);

  static String _getWebViewId(DownloadRequested root) => root.webViewId;

  static DownloadRequested _setWebViewId(
    DownloadRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getRequestId(DownloadRequested root) => root.requestId;

  static DownloadRequested _setRequestId(
    DownloadRequested root,
    String value,
  ) => root.copyWith(requestId: value);

  static String _getUrl(DownloadRequested root) => root.url;

  static DownloadRequested _setUrl(DownloadRequested root, String value) =>
      root.copyWith(url: value);

  static String _getMimeType(DownloadRequested root) => root.mimeType;

  static DownloadRequested _setMimeType(DownloadRequested root, String value) =>
      root.copyWith(mimeType: value);

  static String _getFilename(DownloadRequested root) => root.filename;

  static DownloadRequested _setFilename(DownloadRequested root, String value) =>
      root.copyWith(filename: value);

  static String _getDisposition(DownloadRequested root) => root.disposition;

  static DownloadRequested _setDisposition(
    DownloadRequested root,
    String value,
  ) => root.copyWith(disposition: value);
}

/// Typed field descriptors over [DownloadProgressChanged] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `DownloadProgressChangedFields.all`.
abstract final class DownloadProgressChangedFields {
  static const ZorphyField<DownloadProgressChanged, String> webViewId =
      ZorphyField<DownloadProgressChanged, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: DownloadProgressChanged.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<DownloadProgressChanged, String> downloadId =
      ZorphyField<DownloadProgressChanged, String>(
        name: 'downloadId',
        jsonKey: 'downloadId',
        pointer: DownloadProgressChanged.downloadIdPointer,
        get: _getDownloadId,
        set: _setDownloadId,
      );

  static const ZorphyField<DownloadProgressChanged, int> receivedBytes =
      ZorphyField<DownloadProgressChanged, int>(
        name: 'receivedBytes',
        jsonKey: 'receivedBytes',
        pointer: DownloadProgressChanged.receivedBytesPointer,
        get: _getReceivedBytes,
        set: _setReceivedBytes,
      );

  static const ZorphyField<DownloadProgressChanged, int> totalBytes =
      ZorphyField<DownloadProgressChanged, int>(
        name: 'totalBytes',
        jsonKey: 'totalBytes',
        pointer: DownloadProgressChanged.totalBytesPointer,
        get: _getTotalBytes,
        set: _setTotalBytes,
      );

  static const ZorphyField<DownloadProgressChanged, bool> done =
      ZorphyField<DownloadProgressChanged, bool>(
        name: 'done',
        jsonKey: 'done',
        pointer: DownloadProgressChanged.donePointer,
        get: _getDone,
        set: _setDone,
      );

  static final List<ZorphyField<DownloadProgressChanged, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        downloadId.asObject,
        receivedBytes.asObject,
        totalBytes.asObject,
        done.asObject,
      ]);

  static String _getWebViewId(DownloadProgressChanged root) => root.webViewId;

  static DownloadProgressChanged _setWebViewId(
    DownloadProgressChanged root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getDownloadId(DownloadProgressChanged root) => root.downloadId;

  static DownloadProgressChanged _setDownloadId(
    DownloadProgressChanged root,
    String value,
  ) => root.copyWith(downloadId: value);

  static int _getReceivedBytes(DownloadProgressChanged root) =>
      root.receivedBytes;

  static DownloadProgressChanged _setReceivedBytes(
    DownloadProgressChanged root,
    int value,
  ) => root.copyWith(receivedBytes: value);

  static int _getTotalBytes(DownloadProgressChanged root) => root.totalBytes;

  static DownloadProgressChanged _setTotalBytes(
    DownloadProgressChanged root,
    int value,
  ) => root.copyWith(totalBytes: value);

  static bool _getDone(DownloadProgressChanged root) => root.done;

  static DownloadProgressChanged _setDone(
    DownloadProgressChanged root,
    bool value,
  ) => root.copyWith(done: value);
}

/// Typed field descriptors over [ContextMenuRequested] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ContextMenuRequestedFields.all`.
abstract final class ContextMenuRequestedFields {
  static const ZorphyField<ContextMenuRequested, String> webViewId =
      ZorphyField<ContextMenuRequested, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: ContextMenuRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<ContextMenuRequested, String> requestId =
      ZorphyField<ContextMenuRequested, String>(
        name: 'requestId',
        jsonKey: 'requestId',
        pointer: ContextMenuRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static const ZorphyField<ContextMenuRequested, String> linkUrl =
      ZorphyField<ContextMenuRequested, String>(
        name: 'linkUrl',
        jsonKey: 'linkUrl',
        pointer: ContextMenuRequested.linkUrlPointer,
        get: _getLinkUrl,
        set: _setLinkUrl,
      );

  static const ZorphyField<ContextMenuRequested, String> imageUrl =
      ZorphyField<ContextMenuRequested, String>(
        name: 'imageUrl',
        jsonKey: 'imageUrl',
        pointer: ContextMenuRequested.imageUrlPointer,
        get: _getImageUrl,
        set: _setImageUrl,
      );

  static const ZorphyField<ContextMenuRequested, String> selectionText =
      ZorphyField<ContextMenuRequested, String>(
        name: 'selectionText',
        jsonKey: 'selectionText',
        pointer: ContextMenuRequested.selectionTextPointer,
        get: _getSelectionText,
        set: _setSelectionText,
      );

  static const ZorphyField<ContextMenuRequested, bool> isEditable =
      ZorphyField<ContextMenuRequested, bool>(
        name: 'isEditable',
        jsonKey: 'isEditable',
        pointer: ContextMenuRequested.isEditablePointer,
        get: _getIsEditable,
        set: _setIsEditable,
      );

  static const ZorphyField<ContextMenuRequested, String> pageUrl =
      ZorphyField<ContextMenuRequested, String>(
        name: 'pageUrl',
        jsonKey: 'pageUrl',
        pointer: ContextMenuRequested.pageUrlPointer,
        get: _getPageUrl,
        set: _setPageUrl,
      );

  static final List<ZorphyField<ContextMenuRequested, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        requestId.asObject,
        linkUrl.asObject,
        imageUrl.asObject,
        selectionText.asObject,
        isEditable.asObject,
        pageUrl.asObject,
      ]);

  static String _getWebViewId(ContextMenuRequested root) => root.webViewId;

  static ContextMenuRequested _setWebViewId(
    ContextMenuRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getRequestId(ContextMenuRequested root) => root.requestId;

  static ContextMenuRequested _setRequestId(
    ContextMenuRequested root,
    String value,
  ) => root.copyWith(requestId: value);

  static String _getLinkUrl(ContextMenuRequested root) => root.linkUrl;

  static ContextMenuRequested _setLinkUrl(
    ContextMenuRequested root,
    String value,
  ) => root.copyWith(linkUrl: value);

  static String _getImageUrl(ContextMenuRequested root) => root.imageUrl;

  static ContextMenuRequested _setImageUrl(
    ContextMenuRequested root,
    String value,
  ) => root.copyWith(imageUrl: value);

  static String _getSelectionText(ContextMenuRequested root) =>
      root.selectionText;

  static ContextMenuRequested _setSelectionText(
    ContextMenuRequested root,
    String value,
  ) => root.copyWith(selectionText: value);

  static bool _getIsEditable(ContextMenuRequested root) => root.isEditable;

  static ContextMenuRequested _setIsEditable(
    ContextMenuRequested root,
    bool value,
  ) => root.copyWith(isEditable: value);

  static String _getPageUrl(ContextMenuRequested root) => root.pageUrl;

  static ContextMenuRequested _setPageUrl(
    ContextMenuRequested root,
    String value,
  ) => root.copyWith(pageUrl: value);
}

/// Typed field descriptors over [ContextMenuEntrySelected] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ContextMenuEntrySelectedFields.all`.
abstract final class ContextMenuEntrySelectedFields {
  static const ZorphyField<ContextMenuEntrySelected, String> webViewId =
      ZorphyField<ContextMenuEntrySelected, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: ContextMenuEntrySelected.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<ContextMenuEntrySelected, String> entryId =
      ZorphyField<ContextMenuEntrySelected, String>(
        name: 'entryId',
        jsonKey: 'entryId',
        pointer: ContextMenuEntrySelected.entryIdPointer,
        get: _getEntryId,
        set: _setEntryId,
      );

  static final List<ZorphyField<ContextMenuEntrySelected, Object?>> all =
      List.unmodifiable([webViewId.asObject, entryId.asObject]);

  static String _getWebViewId(ContextMenuEntrySelected root) => root.webViewId;

  static ContextMenuEntrySelected _setWebViewId(
    ContextMenuEntrySelected root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getEntryId(ContextMenuEntrySelected root) => root.entryId;

  static ContextMenuEntrySelected _setEntryId(
    ContextMenuEntrySelected root,
    String value,
  ) => root.copyWith(entryId: value);
}

/// Typed field descriptors over [HttpAuthRequested] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `HttpAuthRequestedFields.all`.
abstract final class HttpAuthRequestedFields {
  static const ZorphyField<HttpAuthRequested, String> webViewId =
      ZorphyField<HttpAuthRequested, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: HttpAuthRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<HttpAuthRequested, String> challengeId =
      ZorphyField<HttpAuthRequested, String>(
        name: 'challengeId',
        jsonKey: 'challengeId',
        pointer: HttpAuthRequested.challengeIdPointer,
        get: _getChallengeId,
        set: _setChallengeId,
      );

  static const ZorphyField<HttpAuthRequested, String> host =
      ZorphyField<HttpAuthRequested, String>(
        name: 'host',
        jsonKey: 'host',
        pointer: HttpAuthRequested.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static const ZorphyField<HttpAuthRequested, String> realm =
      ZorphyField<HttpAuthRequested, String>(
        name: 'realm',
        jsonKey: 'realm',
        pointer: HttpAuthRequested.realmPointer,
        get: _getRealm,
        set: _setRealm,
      );

  static const ZorphyField<HttpAuthRequested, String> scheme =
      ZorphyField<HttpAuthRequested, String>(
        name: 'scheme',
        jsonKey: 'scheme',
        pointer: HttpAuthRequested.schemePointer,
        get: _getScheme,
        set: _setScheme,
      );

  static const ZorphyField<HttpAuthRequested, bool> previousFailure =
      ZorphyField<HttpAuthRequested, bool>(
        name: 'previousFailure',
        jsonKey: 'previousFailure',
        pointer: HttpAuthRequested.previousFailurePointer,
        get: _getPreviousFailure,
        set: _setPreviousFailure,
      );

  static final List<ZorphyField<HttpAuthRequested, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        challengeId.asObject,
        host.asObject,
        realm.asObject,
        scheme.asObject,
        previousFailure.asObject,
      ]);

  static String _getWebViewId(HttpAuthRequested root) => root.webViewId;

  static HttpAuthRequested _setWebViewId(
    HttpAuthRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getChallengeId(HttpAuthRequested root) => root.challengeId;

  static HttpAuthRequested _setChallengeId(
    HttpAuthRequested root,
    String value,
  ) => root.copyWith(challengeId: value);

  static String _getHost(HttpAuthRequested root) => root.host;

  static HttpAuthRequested _setHost(HttpAuthRequested root, String value) =>
      root.copyWith(host: value);

  static String _getRealm(HttpAuthRequested root) => root.realm;

  static HttpAuthRequested _setRealm(HttpAuthRequested root, String value) =>
      root.copyWith(realm: value);

  static String _getScheme(HttpAuthRequested root) => root.scheme;

  static HttpAuthRequested _setScheme(HttpAuthRequested root, String value) =>
      root.copyWith(scheme: value);

  static bool _getPreviousFailure(HttpAuthRequested root) =>
      root.previousFailure;

  static HttpAuthRequested _setPreviousFailure(
    HttpAuthRequested root,
    bool value,
  ) => root.copyWith(previousFailure: value);
}

/// Typed field descriptors over [ClientCertRequested] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ClientCertRequestedFields.all`.
abstract final class ClientCertRequestedFields {
  static const ZorphyField<ClientCertRequested, String> webViewId =
      ZorphyField<ClientCertRequested, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: ClientCertRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<ClientCertRequested, String> challengeId =
      ZorphyField<ClientCertRequested, String>(
        name: 'challengeId',
        jsonKey: 'challengeId',
        pointer: ClientCertRequested.challengeIdPointer,
        get: _getChallengeId,
        set: _setChallengeId,
      );

  static const ZorphyField<ClientCertRequested, String> protectedSpace =
      ZorphyField<ClientCertRequested, String>(
        name: 'protectedSpace',
        jsonKey: 'protectedSpace',
        pointer: ClientCertRequested.protectedSpacePointer,
        get: _getProtectedSpace,
        set: _setProtectedSpace,
      );

  static const ZorphyField<ClientCertRequested, String>
  certificateAuthoritiesJson = ZorphyField<ClientCertRequested, String>(
    name: 'certificateAuthoritiesJson',
    jsonKey: 'certificateAuthoritiesJson',
    pointer: ClientCertRequested.certificateAuthoritiesJsonPointer,
    get: _getCertificateAuthoritiesJson,
    set: _setCertificateAuthoritiesJson,
  );

  static final List<ZorphyField<ClientCertRequested, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        challengeId.asObject,
        protectedSpace.asObject,
        certificateAuthoritiesJson.asObject,
      ]);

  static String _getWebViewId(ClientCertRequested root) => root.webViewId;

  static ClientCertRequested _setWebViewId(
    ClientCertRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getChallengeId(ClientCertRequested root) => root.challengeId;

  static ClientCertRequested _setChallengeId(
    ClientCertRequested root,
    String value,
  ) => root.copyWith(challengeId: value);

  static String _getProtectedSpace(ClientCertRequested root) =>
      root.protectedSpace;

  static ClientCertRequested _setProtectedSpace(
    ClientCertRequested root,
    String value,
  ) => root.copyWith(protectedSpace: value);

  static String _getCertificateAuthoritiesJson(ClientCertRequested root) =>
      root.certificateAuthoritiesJson;

  static ClientCertRequested _setCertificateAuthoritiesJson(
    ClientCertRequested root,
    String value,
  ) => root.copyWith(certificateAuthoritiesJson: value);
}

/// Typed field descriptors over [ServerTrustRequested] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ServerTrustRequestedFields.all`.
abstract final class ServerTrustRequestedFields {
  static const ZorphyField<ServerTrustRequested, String> webViewId =
      ZorphyField<ServerTrustRequested, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: ServerTrustRequested.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<ServerTrustRequested, String> challengeId =
      ZorphyField<ServerTrustRequested, String>(
        name: 'challengeId',
        jsonKey: 'challengeId',
        pointer: ServerTrustRequested.challengeIdPointer,
        get: _getChallengeId,
        set: _setChallengeId,
      );

  static const ZorphyField<ServerTrustRequested, String> protectedSpace =
      ZorphyField<ServerTrustRequested, String>(
        name: 'protectedSpace',
        jsonKey: 'protectedSpace',
        pointer: ServerTrustRequested.protectedSpacePointer,
        get: _getProtectedSpace,
        set: _setProtectedSpace,
      );

  static const ZorphyField<ServerTrustRequested, String> certificateJson =
      ZorphyField<ServerTrustRequested, String>(
        name: 'certificateJson',
        jsonKey: 'certificateJson',
        pointer: ServerTrustRequested.certificateJsonPointer,
        get: _getCertificateJson,
        set: _setCertificateJson,
      );

  static final List<ZorphyField<ServerTrustRequested, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        challengeId.asObject,
        protectedSpace.asObject,
        certificateJson.asObject,
      ]);

  static String _getWebViewId(ServerTrustRequested root) => root.webViewId;

  static ServerTrustRequested _setWebViewId(
    ServerTrustRequested root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getChallengeId(ServerTrustRequested root) => root.challengeId;

  static ServerTrustRequested _setChallengeId(
    ServerTrustRequested root,
    String value,
  ) => root.copyWith(challengeId: value);

  static String _getProtectedSpace(ServerTrustRequested root) =>
      root.protectedSpace;

  static ServerTrustRequested _setProtectedSpace(
    ServerTrustRequested root,
    String value,
  ) => root.copyWith(protectedSpace: value);

  static String _getCertificateJson(ServerTrustRequested root) =>
      root.certificateJson;

  static ServerTrustRequested _setCertificateJson(
    ServerTrustRequested root,
    String value,
  ) => root.copyWith(certificateJson: value);
}

/// Typed field descriptors over [SslErrorOccurred] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `SslErrorOccurredFields.all`.
abstract final class SslErrorOccurredFields {
  static const ZorphyField<SslErrorOccurred, String> webViewId =
      ZorphyField<SslErrorOccurred, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: SslErrorOccurred.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<SslErrorOccurred, String> challengeId =
      ZorphyField<SslErrorOccurred, String>(
        name: 'challengeId',
        jsonKey: 'challengeId',
        pointer: SslErrorOccurred.challengeIdPointer,
        get: _getChallengeId,
        set: _setChallengeId,
      );

  static const ZorphyField<SslErrorOccurred, String> url =
      ZorphyField<SslErrorOccurred, String>(
        name: 'url',
        jsonKey: 'url',
        pointer: SslErrorOccurred.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static const ZorphyField<SslErrorOccurred, String> certificateJson =
      ZorphyField<SslErrorOccurred, String>(
        name: 'certificateJson',
        jsonKey: 'certificateJson',
        pointer: SslErrorOccurred.certificateJsonPointer,
        get: _getCertificateJson,
        set: _setCertificateJson,
      );

  static final List<ZorphyField<SslErrorOccurred, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        challengeId.asObject,
        url.asObject,
        certificateJson.asObject,
      ]);

  static String _getWebViewId(SslErrorOccurred root) => root.webViewId;

  static SslErrorOccurred _setWebViewId(SslErrorOccurred root, String value) =>
      root.copyWith(webViewId: value);

  static String _getChallengeId(SslErrorOccurred root) => root.challengeId;

  static SslErrorOccurred _setChallengeId(
    SslErrorOccurred root,
    String value,
  ) => root.copyWith(challengeId: value);

  static String _getUrl(SslErrorOccurred root) => root.url;

  static SslErrorOccurred _setUrl(SslErrorOccurred root, String value) =>
      root.copyWith(url: value);

  static String _getCertificateJson(SslErrorOccurred root) =>
      root.certificateJson;

  static SslErrorOccurred _setCertificateJson(
    SslErrorOccurred root,
    String value,
  ) => root.copyWith(certificateJson: value);
}

/// Typed field descriptors over [SafeBrowsingHitOccurred] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `SafeBrowsingHitOccurredFields.all`.
abstract final class SafeBrowsingHitOccurredFields {
  static const ZorphyField<SafeBrowsingHitOccurred, String> webViewId =
      ZorphyField<SafeBrowsingHitOccurred, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: SafeBrowsingHitOccurred.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<SafeBrowsingHitOccurred, String> challengeId =
      ZorphyField<SafeBrowsingHitOccurred, String>(
        name: 'challengeId',
        jsonKey: 'challengeId',
        pointer: SafeBrowsingHitOccurred.challengeIdPointer,
        get: _getChallengeId,
        set: _setChallengeId,
      );

  static const ZorphyField<SafeBrowsingHitOccurred, String> threatenedUrl =
      ZorphyField<SafeBrowsingHitOccurred, String>(
        name: 'threatenedUrl',
        jsonKey: 'threatenedUrl',
        pointer: SafeBrowsingHitOccurred.threatenedUrlPointer,
        get: _getThreatenedUrl,
        set: _setThreatenedUrl,
      );

  static const ZorphyField<SafeBrowsingHitOccurred, String> threatType =
      ZorphyField<SafeBrowsingHitOccurred, String>(
        name: 'threatType',
        jsonKey: 'threatType',
        pointer: SafeBrowsingHitOccurred.threatTypePointer,
        get: _getThreatType,
        set: _setThreatType,
      );

  static final List<ZorphyField<SafeBrowsingHitOccurred, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        challengeId.asObject,
        threatenedUrl.asObject,
        threatType.asObject,
      ]);

  static String _getWebViewId(SafeBrowsingHitOccurred root) => root.webViewId;

  static SafeBrowsingHitOccurred _setWebViewId(
    SafeBrowsingHitOccurred root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getChallengeId(SafeBrowsingHitOccurred root) =>
      root.challengeId;

  static SafeBrowsingHitOccurred _setChallengeId(
    SafeBrowsingHitOccurred root,
    String value,
  ) => root.copyWith(challengeId: value);

  static String _getThreatenedUrl(SafeBrowsingHitOccurred root) =>
      root.threatenedUrl;

  static SafeBrowsingHitOccurred _setThreatenedUrl(
    SafeBrowsingHitOccurred root,
    String value,
  ) => root.copyWith(threatenedUrl: value);

  static String _getThreatType(SafeBrowsingHitOccurred root) => root.threatType;

  static SafeBrowsingHitOccurred _setThreatType(
    SafeBrowsingHitOccurred root,
    String value,
  ) => root.copyWith(threatType: value);
}

extension WebViewEventWhenE on WebViewEvent {
  T when<T>({
    required T Function(Created) created,
    required T Function(LoadStarted) loadStarted,
    required T Function(ProgressChanged) progressChanged,
    required T Function(LoadStopped) loadStopped,
    required T Function(LoadFailed) loadFailed,
    required T Function(NavigationStateChanged) navigationStateChanged,
    required T Function(BridgeMessageReceived) bridgeMessageReceived,
    required T Function(CaptureRecorded) captureRecorded,
    required T Function(Disposed) disposed,
    required T Function(PageTitleChanged) pageTitleChanged,
    required T Function(PageUrlChanged) pageUrlChanged,
    required T Function(HistoryChanged) historyChanged,
    required T Function(WebMessageReceived) webMessageReceived,
    required T Function(PrintJobStateChanged) printJobStateChanged,
    required T Function(MediaCaptureStateChanged) mediaCaptureStateChanged,
    required T Function(PasskeyRequested) passkeyRequested,
    required T Function(NotificationPermissionRequested)
    notificationPermissionRequested,
    required T Function(NotificationClicked) notificationClicked,
    required T Function(JavaScriptDialogRequested) javaScriptDialogRequested,
    required T Function(ConsoleMessageLogged) consoleMessageLogged,
    required T Function(HttpErrorReceived) httpErrorReceived,
    required T Function(NetworkErrorReceived) networkErrorReceived,
    required T Function(ProcessTerminated) processTerminated,
    required T Function(ProcessUnresponsive) processUnresponsive,
    required T Function(PermissionRequested) permissionRequested,
    required T Function(WindowRequested) windowRequested,
    required T Function(NavigationRequested) navigationRequested,
    required T Function(FileChooserRequested) fileChooserRequested,
    required T Function(FullscreenChanged) fullscreenChanged,
    required T Function(DownloadRequested) downloadRequested,
    required T Function(DownloadProgressChanged) downloadProgressChanged,
    required T Function(ContextMenuRequested) contextMenuRequested,
    required T Function(ContextMenuEntrySelected) contextMenuEntrySelected,
    required T Function(HttpAuthRequested) httpAuthRequested,
    required T Function(ClientCertRequested) clientCertRequested,
    required T Function(ServerTrustRequested) serverTrustRequested,
    required T Function(SslErrorOccurred) sslErrorOccurred,
    required T Function(SafeBrowsingHitOccurred) safeBrowsingHitOccurred,
  }) {
    return switch (this) {
      Created value => created(value),
      LoadStarted value => loadStarted(value),
      ProgressChanged value => progressChanged(value),
      LoadStopped value => loadStopped(value),
      LoadFailed value => loadFailed(value),
      NavigationStateChanged value => navigationStateChanged(value),
      BridgeMessageReceived value => bridgeMessageReceived(value),
      CaptureRecorded value => captureRecorded(value),
      Disposed value => disposed(value),
      PageTitleChanged value => pageTitleChanged(value),
      PageUrlChanged value => pageUrlChanged(value),
      HistoryChanged value => historyChanged(value),
      WebMessageReceived value => webMessageReceived(value),
      PrintJobStateChanged value => printJobStateChanged(value),
      MediaCaptureStateChanged value => mediaCaptureStateChanged(value),
      PasskeyRequested value => passkeyRequested(value),
      NotificationPermissionRequested value => notificationPermissionRequested(
        value,
      ),
      NotificationClicked value => notificationClicked(value),
      JavaScriptDialogRequested value => javaScriptDialogRequested(value),
      ConsoleMessageLogged value => consoleMessageLogged(value),
      HttpErrorReceived value => httpErrorReceived(value),
      NetworkErrorReceived value => networkErrorReceived(value),
      ProcessTerminated value => processTerminated(value),
      ProcessUnresponsive value => processUnresponsive(value),
      PermissionRequested value => permissionRequested(value),
      WindowRequested value => windowRequested(value),
      NavigationRequested value => navigationRequested(value),
      FileChooserRequested value => fileChooserRequested(value),
      FullscreenChanged value => fullscreenChanged(value),
      DownloadRequested value => downloadRequested(value),
      DownloadProgressChanged value => downloadProgressChanged(value),
      ContextMenuRequested value => contextMenuRequested(value),
      ContextMenuEntrySelected value => contextMenuEntrySelected(value),
      HttpAuthRequested value => httpAuthRequested(value),
      ClientCertRequested value => clientCertRequested(value),
      ServerTrustRequested value => serverTrustRequested(value),
      SslErrorOccurred value => sslErrorOccurred(value),
      SafeBrowsingHitOccurred value => safeBrowsingHitOccurred(value),
    };
  }

  T maybeWhen<T>({
    T Function(Created)? created,
    T Function(LoadStarted)? loadStarted,
    T Function(ProgressChanged)? progressChanged,
    T Function(LoadStopped)? loadStopped,
    T Function(LoadFailed)? loadFailed,
    T Function(NavigationStateChanged)? navigationStateChanged,
    T Function(BridgeMessageReceived)? bridgeMessageReceived,
    T Function(CaptureRecorded)? captureRecorded,
    T Function(Disposed)? disposed,
    T Function(PageTitleChanged)? pageTitleChanged,
    T Function(PageUrlChanged)? pageUrlChanged,
    T Function(HistoryChanged)? historyChanged,
    T Function(WebMessageReceived)? webMessageReceived,
    T Function(PrintJobStateChanged)? printJobStateChanged,
    T Function(MediaCaptureStateChanged)? mediaCaptureStateChanged,
    T Function(PasskeyRequested)? passkeyRequested,
    T Function(NotificationPermissionRequested)?
    notificationPermissionRequested,
    T Function(NotificationClicked)? notificationClicked,
    T Function(JavaScriptDialogRequested)? javaScriptDialogRequested,
    T Function(ConsoleMessageLogged)? consoleMessageLogged,
    T Function(HttpErrorReceived)? httpErrorReceived,
    T Function(NetworkErrorReceived)? networkErrorReceived,
    T Function(ProcessTerminated)? processTerminated,
    T Function(ProcessUnresponsive)? processUnresponsive,
    T Function(PermissionRequested)? permissionRequested,
    T Function(WindowRequested)? windowRequested,
    T Function(NavigationRequested)? navigationRequested,
    T Function(FileChooserRequested)? fileChooserRequested,
    T Function(FullscreenChanged)? fullscreenChanged,
    T Function(DownloadRequested)? downloadRequested,
    T Function(DownloadProgressChanged)? downloadProgressChanged,
    T Function(ContextMenuRequested)? contextMenuRequested,
    T Function(ContextMenuEntrySelected)? contextMenuEntrySelected,
    T Function(HttpAuthRequested)? httpAuthRequested,
    T Function(ClientCertRequested)? clientCertRequested,
    T Function(ServerTrustRequested)? serverTrustRequested,
    T Function(SslErrorOccurred)? sslErrorOccurred,
    T Function(SafeBrowsingHitOccurred)? safeBrowsingHitOccurred,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is Created) {
      final callback = created;
      return callback == null ? orElse() : callback(self);
    }
    if (self is LoadStarted) {
      final callback = loadStarted;
      return callback == null ? orElse() : callback(self);
    }
    if (self is ProgressChanged) {
      final callback = progressChanged;
      return callback == null ? orElse() : callback(self);
    }
    if (self is LoadStopped) {
      final callback = loadStopped;
      return callback == null ? orElse() : callback(self);
    }
    if (self is LoadFailed) {
      final callback = loadFailed;
      return callback == null ? orElse() : callback(self);
    }
    if (self is NavigationStateChanged) {
      final callback = navigationStateChanged;
      return callback == null ? orElse() : callback(self);
    }
    if (self is BridgeMessageReceived) {
      final callback = bridgeMessageReceived;
      return callback == null ? orElse() : callback(self);
    }
    if (self is CaptureRecorded) {
      final callback = captureRecorded;
      return callback == null ? orElse() : callback(self);
    }
    if (self is Disposed) {
      final callback = disposed;
      return callback == null ? orElse() : callback(self);
    }
    if (self is PageTitleChanged) {
      final callback = pageTitleChanged;
      return callback == null ? orElse() : callback(self);
    }
    if (self is PageUrlChanged) {
      final callback = pageUrlChanged;
      return callback == null ? orElse() : callback(self);
    }
    if (self is HistoryChanged) {
      final callback = historyChanged;
      return callback == null ? orElse() : callback(self);
    }
    if (self is WebMessageReceived) {
      final callback = webMessageReceived;
      return callback == null ? orElse() : callback(self);
    }
    if (self is PrintJobStateChanged) {
      final callback = printJobStateChanged;
      return callback == null ? orElse() : callback(self);
    }
    if (self is MediaCaptureStateChanged) {
      final callback = mediaCaptureStateChanged;
      return callback == null ? orElse() : callback(self);
    }
    if (self is PasskeyRequested) {
      final callback = passkeyRequested;
      return callback == null ? orElse() : callback(self);
    }
    if (self is NotificationPermissionRequested) {
      final callback = notificationPermissionRequested;
      return callback == null ? orElse() : callback(self);
    }
    if (self is NotificationClicked) {
      final callback = notificationClicked;
      return callback == null ? orElse() : callback(self);
    }
    if (self is JavaScriptDialogRequested) {
      final callback = javaScriptDialogRequested;
      return callback == null ? orElse() : callback(self);
    }
    if (self is ConsoleMessageLogged) {
      final callback = consoleMessageLogged;
      return callback == null ? orElse() : callback(self);
    }
    if (self is HttpErrorReceived) {
      final callback = httpErrorReceived;
      return callback == null ? orElse() : callback(self);
    }
    if (self is NetworkErrorReceived) {
      final callback = networkErrorReceived;
      return callback == null ? orElse() : callback(self);
    }
    if (self is ProcessTerminated) {
      final callback = processTerminated;
      return callback == null ? orElse() : callback(self);
    }
    if (self is ProcessUnresponsive) {
      final callback = processUnresponsive;
      return callback == null ? orElse() : callback(self);
    }
    if (self is PermissionRequested) {
      final callback = permissionRequested;
      return callback == null ? orElse() : callback(self);
    }
    if (self is WindowRequested) {
      final callback = windowRequested;
      return callback == null ? orElse() : callback(self);
    }
    if (self is NavigationRequested) {
      final callback = navigationRequested;
      return callback == null ? orElse() : callback(self);
    }
    if (self is FileChooserRequested) {
      final callback = fileChooserRequested;
      return callback == null ? orElse() : callback(self);
    }
    if (self is FullscreenChanged) {
      final callback = fullscreenChanged;
      return callback == null ? orElse() : callback(self);
    }
    if (self is DownloadRequested) {
      final callback = downloadRequested;
      return callback == null ? orElse() : callback(self);
    }
    if (self is DownloadProgressChanged) {
      final callback = downloadProgressChanged;
      return callback == null ? orElse() : callback(self);
    }
    if (self is ContextMenuRequested) {
      final callback = contextMenuRequested;
      return callback == null ? orElse() : callback(self);
    }
    if (self is ContextMenuEntrySelected) {
      final callback = contextMenuEntrySelected;
      return callback == null ? orElse() : callback(self);
    }
    if (self is HttpAuthRequested) {
      final callback = httpAuthRequested;
      return callback == null ? orElse() : callback(self);
    }
    if (self is ClientCertRequested) {
      final callback = clientCertRequested;
      return callback == null ? orElse() : callback(self);
    }
    if (self is ServerTrustRequested) {
      final callback = serverTrustRequested;
      return callback == null ? orElse() : callback(self);
    }
    if (self is SslErrorOccurred) {
      final callback = sslErrorOccurred;
      return callback == null ? orElse() : callback(self);
    }
    if (self is SafeBrowsingHitOccurred) {
      final callback = safeBrowsingHitOccurred;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension CreatedMorphing on Created {
  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension LoadStartedMorphing on LoadStarted {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url ?? this.url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged() {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({required int statusCode}) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url ?? this.url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension ProgressChangedMorphing on ProgressChanged {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension LoadStoppedMorphing on LoadStopped {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url ?? this.url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension LoadFailedMorphing on LoadFailed {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension NavigationStateChangedMorphing on NavigationStateChanged {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension BridgeMessageReceivedMorphing on BridgeMessageReceived {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension CaptureRecordedMorphing on CaptureRecorded {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension DisposedMorphing on Disposed {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension PageTitleChangedMorphing on PageTitleChanged {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title ?? this.title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension PageUrlChangedMorphing on PageUrlChanged {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted() {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url ?? this.url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({required int statusCode}) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url ?? this.url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension HistoryChangedMorphing on HistoryChanged {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension WebMessageReceivedMorphing on WebMessageReceived {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension PrintJobStateChangedMorphing on PrintJobStateChanged {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension MediaCaptureStateChangedMorphing on MediaCaptureStateChanged {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension PasskeyRequestedMorphing on PasskeyRequested {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension NotificationPermissionRequestedMorphing
    on NotificationPermissionRequested {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension NotificationClickedMorphing on NotificationClicked {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension JavaScriptDialogRequestedMorphing on JavaScriptDialogRequested {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested() {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension ConsoleMessageLoggedMorphing on ConsoleMessageLogged {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension HttpErrorReceivedMorphing on HttpErrorReceived {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted() {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url ?? this.url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode ?? this.statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged() {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url ?? this.url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension NetworkErrorReceivedMorphing on NetworkErrorReceived {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url ?? this.url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension ProcessTerminatedMorphing on ProcessTerminated {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension ProcessUnresponsiveMorphing on ProcessUnresponsive {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension PermissionRequestedMorphing on PermissionRequested {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested() {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  WindowRequested changeToWindowRequested({
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension WindowRequestedMorphing on WindowRequested {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested() {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension NavigationRequestedMorphing on NavigationRequested {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame ?? this.isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested() {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension FileChooserRequestedMorphing on FileChooserRequested {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested() {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension FullscreenChangedMorphing on FullscreenChanged {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension DownloadRequestedMorphing on DownloadRequested {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested() {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension DownloadProgressChangedMorphing on DownloadProgressChanged {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension ContextMenuRequestedMorphing on ContextMenuRequested {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested() {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension ContextMenuEntrySelectedMorphing on ContextMenuEntrySelected {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String challengeId,
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String challengeId,
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String challengeId,
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String challengeId,
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension HttpAuthRequestedMorphing on HttpAuthRequested {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension ClientCertRequestedMorphing on ClientCertRequested {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension ServerTrustRequestedMorphing on ServerTrustRequested {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({required String url}) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension SslErrorOccurredMorphing on SslErrorOccurred {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String protectedSpace,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SafeBrowsingHitOccurred changeToSafeBrowsingHitOccurred({
    required String threatenedUrl,
    required String threatType,
  }) {
    return SafeBrowsingHitOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      threatenedUrl: threatenedUrl,
      threatType: threatType,
    );
  }
}

extension SafeBrowsingHitOccurredMorphing on SafeBrowsingHitOccurred {
  Created changeToCreated() {
    return Created.fromTrusted(webViewId: webViewId);
  }

  LoadStarted changeToLoadStarted({required Uri url}) {
    return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
  }

  ProgressChanged changeToProgressChanged({required double progress}) {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
    bool? isMainFrame,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
      isMainFrame: isMainFrame,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    required NavigationState state,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  BridgeMessageReceived changeToBridgeMessageReceived({
    required String messageId,
    required String handler,
    required String payloadJson,
    required String origin,
  }) {
    return BridgeMessageReceived.fromTrusted(
      webViewId: webViewId,
      messageId: messageId,
      handler: handler,
      payloadJson: payloadJson,
      origin: origin,
    );
  }

  CaptureRecorded changeToCaptureRecorded({required String exchangeId}) {
    return CaptureRecorded.fromTrusted(
      webViewId: webViewId,
      exchangeId: exchangeId,
    );
  }

  Disposed changeToDisposed() {
    return Disposed.fromTrusted(webViewId: webViewId);
  }

  PageTitleChanged changeToPageTitleChanged({required String title}) {
    return PageTitleChanged.fromTrusted(webViewId: webViewId, title: title);
  }

  PageUrlChanged changeToPageUrlChanged({required Uri url}) {
    return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
  }

  HistoryChanged changeToHistoryChanged({
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({required WebMessage message}) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      message: message,
    );
  }

  PrintJobStateChanged changeToPrintJobStateChanged({
    required String jobId,
    required PrintJobState state,
  }) {
    return PrintJobStateChanged.fromTrusted(
      webViewId: webViewId,
      jobId: jobId,
      state: state,
    );
  }

  MediaCaptureStateChanged changeToMediaCaptureStateChanged({
    required MediaCaptureState state,
  }) {
    return MediaCaptureStateChanged.fromTrusted(
      webViewId: webViewId,
      state: state,
    );
  }

  PasskeyRequested changeToPasskeyRequested({required PasskeyRequest request}) {
    return PasskeyRequested.fromTrusted(webViewId: webViewId, request: request);
  }

  NotificationPermissionRequested changeToNotificationPermissionRequested({
    required String requestId,
  }) {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required WebNotification notification,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notification: notification,
    );
  }

  JavaScriptDialogRequested changeToJavaScriptDialogRequested({
    required String requestId,
    required String dialogKind,
    required String message,
    required String defaultText,
  }) {
    return JavaScriptDialogRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      dialogKind: dialogKind,
      message: message,
      defaultText: defaultText,
    );
  }

  ConsoleMessageLogged changeToConsoleMessageLogged({
    required String level,
    required String text,
    required String source,
  }) {
    return ConsoleMessageLogged.fromTrusted(
      webViewId: webViewId,
      level: level,
      text: text,
      source: source,
    );
  }

  HttpErrorReceived changeToHttpErrorReceived({
    required Uri url,
    required int statusCode,
  }) {
    return HttpErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
    );
  }

  NetworkErrorReceived changeToNetworkErrorReceived({
    Uri? url,
    required String code,
    required String description,
  }) {
    return NetworkErrorReceived.fromTrusted(
      webViewId: webViewId,
      url: url,
      code: code,
      description: description,
    );
  }

  ProcessTerminated changeToProcessTerminated({required String reason}) {
    return ProcessTerminated.fromTrusted(webViewId: webViewId, reason: reason);
  }

  ProcessUnresponsive changeToProcessUnresponsive() {
    return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
  }

  PermissionRequested changeToPermissionRequested({
    required String requestId,
    required String resource,
    required String origin,
  }) {
    return PermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      resource: resource,
      origin: origin,
    );
  }

  WindowRequested changeToWindowRequested({
    required String requestId,
    required String targetUrl,
    required String windowFeaturesJson,
  }) {
    return WindowRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      targetUrl: targetUrl,
      windowFeaturesJson: windowFeaturesJson,
    );
  }

  NavigationRequested changeToNavigationRequested({
    required String requestId,
    required String url,
    required bool isMainFrame,
    required String navigationType,
    required bool isResponse,
    required String mimeType,
    required bool canShowMIMEType,
    required bool shouldPerformDownload,
  }) {
    return NavigationRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      isMainFrame: isMainFrame,
      navigationType: navigationType,
      isResponse: isResponse,
      mimeType: mimeType,
      canShowMIMEType: canShowMIMEType,
      shouldPerformDownload: shouldPerformDownload,
    );
  }

  FileChooserRequested changeToFileChooserRequested({
    required String requestId,
    required String acceptTypesJson,
    required bool allowsMultiple,
  }) {
    return FileChooserRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      acceptTypesJson: acceptTypesJson,
      allowsMultiple: allowsMultiple,
    );
  }

  FullscreenChanged changeToFullscreenChanged({required bool isFullscreen}) {
    return FullscreenChanged.fromTrusted(
      webViewId: webViewId,
      isFullscreen: isFullscreen,
    );
  }

  DownloadRequested changeToDownloadRequested({
    required String requestId,
    required String url,
    required String mimeType,
    required String filename,
    required String disposition,
  }) {
    return DownloadRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      url: url,
      mimeType: mimeType,
      filename: filename,
      disposition: disposition,
    );
  }

  DownloadProgressChanged changeToDownloadProgressChanged({
    required String downloadId,
    required int receivedBytes,
    required int totalBytes,
    required bool done,
  }) {
    return DownloadProgressChanged.fromTrusted(
      webViewId: webViewId,
      downloadId: downloadId,
      receivedBytes: receivedBytes,
      totalBytes: totalBytes,
      done: done,
    );
  }

  ContextMenuRequested changeToContextMenuRequested({
    required String requestId,
    required String linkUrl,
    required String imageUrl,
    required String selectionText,
    required bool isEditable,
    required String pageUrl,
  }) {
    return ContextMenuRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      linkUrl: linkUrl,
      imageUrl: imageUrl,
      selectionText: selectionText,
      isEditable: isEditable,
      pageUrl: pageUrl,
    );
  }

  ContextMenuEntrySelected changeToContextMenuEntrySelected({
    required String entryId,
  }) {
    return ContextMenuEntrySelected.fromTrusted(
      webViewId: webViewId,
      entryId: entryId,
    );
  }

  HttpAuthRequested changeToHttpAuthRequested({
    required String host,
    required String realm,
    required String scheme,
    required bool previousFailure,
  }) {
    return HttpAuthRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      host: host,
      realm: realm,
      scheme: scheme,
      previousFailure: previousFailure,
    );
  }

  ClientCertRequested changeToClientCertRequested({
    required String protectedSpace,
    required String certificateAuthoritiesJson,
  }) {
    return ClientCertRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateAuthoritiesJson: certificateAuthoritiesJson,
    );
  }

  ServerTrustRequested changeToServerTrustRequested({
    required String protectedSpace,
    required String certificateJson,
  }) {
    return ServerTrustRequested.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      protectedSpace: protectedSpace,
      certificateJson: certificateJson,
    );
  }

  SslErrorOccurred changeToSslErrorOccurred({
    required String url,
    required String certificateJson,
  }) {
    return SslErrorOccurred.fromTrusted(
      webViewId: webViewId,
      challengeId: challengeId,
      url: url,
      certificateJson: certificateJson,
    );
  }
}

final class WebViewEventWireCodecs {
  WebViewEventWireCodecs._();

  static final ZorphyWireCodecTable<WebViewEvent> table =
      ZorphyWireCodecTable<WebViewEvent>(<ZorphyWireCodecEntry<WebViewEvent>>[
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'created',
          matches: (Object? value) => value is Created,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              Created.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'load_started',
          matches: (Object? value) => value is LoadStarted,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              LoadStarted.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'progress_changed',
          matches: (Object? value) => value is ProgressChanged,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              ProgressChanged.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'load_stopped',
          matches: (Object? value) => value is LoadStopped,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              LoadStopped.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'load_failed',
          matches: (Object? value) => value is LoadFailed,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              LoadFailed.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'navigation_state_changed',
          matches: (Object? value) => value is NavigationStateChanged,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              NavigationStateChanged.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'bridge_message_received',
          matches: (Object? value) => value is BridgeMessageReceived,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              BridgeMessageReceived.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'capture_recorded',
          matches: (Object? value) => value is CaptureRecorded,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              CaptureRecorded.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'disposed',
          matches: (Object? value) => value is Disposed,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              Disposed.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'page_title_changed',
          matches: (Object? value) => value is PageTitleChanged,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              PageTitleChanged.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'page_url_changed',
          matches: (Object? value) => value is PageUrlChanged,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              PageUrlChanged.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'history_changed',
          matches: (Object? value) => value is HistoryChanged,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              HistoryChanged.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'web_message_received',
          matches: (Object? value) => value is WebMessageReceived,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              WebMessageReceived.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'print_job_state_changed',
          matches: (Object? value) => value is PrintJobStateChanged,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              PrintJobStateChanged.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'media_capture_state_changed',
          matches: (Object? value) => value is MediaCaptureStateChanged,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              MediaCaptureStateChanged.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'passkey_requested',
          matches: (Object? value) => value is PasskeyRequested,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              PasskeyRequested.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'notification_permission_requested',
          matches: (Object? value) => value is NotificationPermissionRequested,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              NotificationPermissionRequested.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'notification_clicked',
          matches: (Object? value) => value is NotificationClicked,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              NotificationClicked.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'java_script_dialog_requested',
          matches: (Object? value) => value is JavaScriptDialogRequested,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              JavaScriptDialogRequested.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'console_message_logged',
          matches: (Object? value) => value is ConsoleMessageLogged,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              ConsoleMessageLogged.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'http_error_received',
          matches: (Object? value) => value is HttpErrorReceived,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              HttpErrorReceived.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'network_error_received',
          matches: (Object? value) => value is NetworkErrorReceived,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              NetworkErrorReceived.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'process_terminated',
          matches: (Object? value) => value is ProcessTerminated,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              ProcessTerminated.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'process_unresponsive',
          matches: (Object? value) => value is ProcessUnresponsive,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              ProcessUnresponsive.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'permission_requested',
          matches: (Object? value) => value is PermissionRequested,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              PermissionRequested.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'window_requested',
          matches: (Object? value) => value is WindowRequested,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              WindowRequested.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'navigation_requested',
          matches: (Object? value) => value is NavigationRequested,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              NavigationRequested.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'file_chooser_requested',
          matches: (Object? value) => value is FileChooserRequested,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              FileChooserRequested.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'fullscreen_changed',
          matches: (Object? value) => value is FullscreenChanged,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              FullscreenChanged.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'download_requested',
          matches: (Object? value) => value is DownloadRequested,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              DownloadRequested.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'download_progress_changed',
          matches: (Object? value) => value is DownloadProgressChanged,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              DownloadProgressChanged.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'context_menu_requested',
          matches: (Object? value) => value is ContextMenuRequested,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              ContextMenuRequested.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'context_menu_entry_selected',
          matches: (Object? value) => value is ContextMenuEntrySelected,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              ContextMenuEntrySelected.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'http_auth_requested',
          matches: (Object? value) => value is HttpAuthRequested,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              HttpAuthRequested.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'client_cert_requested',
          matches: (Object? value) => value is ClientCertRequested,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              ClientCertRequested.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'server_trust_requested',
          matches: (Object? value) => value is ServerTrustRequested,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              ServerTrustRequested.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'ssl_error_occurred',
          matches: (Object? value) => value is SslErrorOccurred,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              SslErrorOccurred.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<WebViewEvent>(
          typeName: 'safe_browsing_hit_occurred',
          matches: (Object? value) => value is SafeBrowsingHitOccurred,
          encode: (WebViewEvent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              SafeBrowsingHitOccurred.fromWire(wire).valueOrNull,
        ),
      ]);
}

// dart format width=80
part of 'web_view_event.dart';

// ignore_for_file: UNNECESSARY_CAST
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

  static const String canGoBackPointer = '/canGoBack';

  static const String canGoForwardPointer = '/canGoForward';

  static const String messageIdPointer = '/messageId';

  static const String handlerPointer = '/handler';

  static const String payloadJsonPointer = '/payloadJson';

  static const String originPointer = '/origin';

  static const String exchangeIdPointer = '/exchangeId';

  static const String channelIdPointer = '/channelId';

  static const String dataJsonPointer = '/dataJson';

  static const String sourceOriginPointer = '/sourceOrigin';

  static const String sourceFrameIdPointer = '/sourceFrameId';

  static const String jobIdPointer = '/jobId';

  static const String statePointer = '/state';

  static const String requestIdPointer = '/requestId';

  static const String requestKindPointer = '/requestKind';

  static const String relyingPartyPointer = '/relyingParty';

  static const String challengePointer = '/challenge';

  static const String userJsonPointer = '/userJson';

  static const String optionsJsonPointer = '/optionsJson';

  static const String notificationIdPointer = '/notificationId';

  static const String bodyPointer = '/body';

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
          expected: 'String (one of: created, load_started, progress_changed, load_stopped, load_failed, navigation_state_changed, bridge_message_received, capture_recorded, disposed, page_title_changed, page_url_changed, history_changed, web_message_received, print_job_state_changed, media_capture_state_changed, passkey_requested, notification_permission_requested, notification_clicked, http_auth_requested, client_cert_requested, server_trust_requested, ssl_error_occurred, safe_browsing_hit_occurred)',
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
          NavigationStateChanged _node => _node.url,
          PageUrlChanged _node => _node.url,
          SslErrorOccurred _node => _node.url,
          _ => null,
        },
        set: (root, value) => switch (root) {
          LoadStarted _node => _node.copyWith(url: value as Uri),
          LoadStopped _node => _node.copyWith(url: value as Uri?),
          NavigationStateChanged _node => _node.copyWith(url: value as Uri?),
          PageUrlChanged _node => _node.copyWith(url: value as Uri),
          SslErrorOccurred _node => _node.copyWith(url: value as String),
          _ => root,
        },
      ),
      progressPointer => ZorphyLens<WebViewEvent, Object?>(
        path: progressPointer,
        get: (root) => switch (root) {
          ProgressChanged _node => _node.progress,
          NavigationStateChanged _node => _node.progress,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ProgressChanged _node => _node.copyWith(progress: value as double),
          NavigationStateChanged _node => _node.copyWith(
            progress: value as double,
          ),
          _ => root,
        },
      ),
      titlePointer => ZorphyLens<WebViewEvent, Object?>(
        path: titlePointer,
        get: (root) => switch (root) {
          LoadStopped _node => _node.title,
          NavigationStateChanged _node => _node.title,
          PageTitleChanged _node => _node.title,
          NotificationClicked _node => _node.title,
          _ => null,
        },
        set: (root, value) => switch (root) {
          LoadStopped _node => _node.copyWith(title: value as String?),
          NavigationStateChanged _node => _node.copyWith(
            title: value as String?,
          ),
          PageTitleChanged _node => _node.copyWith(title: value as String),
          NotificationClicked _node => _node.copyWith(title: value as String),
          _ => root,
        },
      ),
      codePointer => ZorphyLens<WebViewEvent, Object?>(
        path: codePointer,
        get: (root) => switch (root) {
          LoadFailed _node => _node.code,
          _ => null,
        },
        set: (root, value) => switch (root) {
          LoadFailed _node => _node.copyWith(code: value as String),
          _ => root,
        },
      ),
      messagePointer => ZorphyLens<WebViewEvent, Object?>(
        path: messagePointer,
        get: (root) => switch (root) {
          LoadFailed _node => _node.message,
          _ => null,
        },
        set: (root, value) => switch (root) {
          LoadFailed _node => _node.copyWith(message: value as String),
          _ => root,
        },
      ),
      statusCodePointer => ZorphyLens<WebViewEvent, Object?>(
        path: statusCodePointer,
        get: (root) => switch (root) {
          LoadFailed _node => _node.statusCode,
          _ => null,
        },
        set: (root, value) => switch (root) {
          LoadFailed _node => _node.copyWith(statusCode: value as int?),
          _ => root,
        },
      ),
      canGoBackPointer => ZorphyLens<WebViewEvent, Object?>(
        path: canGoBackPointer,
        get: (root) => switch (root) {
          NavigationStateChanged _node => _node.canGoBack,
          HistoryChanged _node => _node.canGoBack,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NavigationStateChanged _node => _node.copyWith(
            canGoBack: value as bool,
          ),
          HistoryChanged _node => _node.copyWith(canGoBack: value as bool),
          _ => root,
        },
      ),
      canGoForwardPointer => ZorphyLens<WebViewEvent, Object?>(
        path: canGoForwardPointer,
        get: (root) => switch (root) {
          NavigationStateChanged _node => _node.canGoForward,
          HistoryChanged _node => _node.canGoForward,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NavigationStateChanged _node => _node.copyWith(
            canGoForward: value as bool,
          ),
          HistoryChanged _node => _node.copyWith(canGoForward: value as bool),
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
          _ => null,
        },
        set: (root, value) => switch (root) {
          BridgeMessageReceived _node => _node.copyWith(
            origin: value as String,
          ),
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
      channelIdPointer => ZorphyLens<WebViewEvent, Object?>(
        path: channelIdPointer,
        get: (root) => switch (root) {
          WebMessageReceived _node => _node.channelId,
          _ => null,
        },
        set: (root, value) => switch (root) {
          WebMessageReceived _node => _node.copyWith(
            channelId: value as String,
          ),
          _ => root,
        },
      ),
      dataJsonPointer => ZorphyLens<WebViewEvent, Object?>(
        path: dataJsonPointer,
        get: (root) => switch (root) {
          WebMessageReceived _node => _node.dataJson,
          NotificationClicked _node => _node.dataJson,
          _ => null,
        },
        set: (root, value) => switch (root) {
          WebMessageReceived _node => _node.copyWith(dataJson: value as String),
          NotificationClicked _node => _node.copyWith(
            dataJson: value as String,
          ),
          _ => root,
        },
      ),
      sourceOriginPointer => ZorphyLens<WebViewEvent, Object?>(
        path: sourceOriginPointer,
        get: (root) => switch (root) {
          WebMessageReceived _node => _node.sourceOrigin,
          _ => null,
        },
        set: (root, value) => switch (root) {
          WebMessageReceived _node => _node.copyWith(
            sourceOrigin: value as String,
          ),
          _ => root,
        },
      ),
      sourceFrameIdPointer => ZorphyLens<WebViewEvent, Object?>(
        path: sourceFrameIdPointer,
        get: (root) => switch (root) {
          WebMessageReceived _node => _node.sourceFrameId,
          _ => null,
        },
        set: (root, value) => switch (root) {
          WebMessageReceived _node => _node.copyWith(
            sourceFrameId: value as String,
          ),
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
      statePointer => ZorphyLens<WebViewEvent, Object?>(
        path: statePointer,
        get: (root) => switch (root) {
          PrintJobStateChanged _node => _node.state,
          MediaCaptureStateChanged _node => _node.state,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PrintJobStateChanged _node => _node.copyWith(
            state: value as PrintJobState,
          ),
          MediaCaptureStateChanged _node => _node.copyWith(
            state: value as MediaCaptureState,
          ),
          _ => root,
        },
      ),
      requestIdPointer => ZorphyLens<WebViewEvent, Object?>(
        path: requestIdPointer,
        get: (root) => switch (root) {
          PasskeyRequested _node => _node.requestId,
          NotificationPermissionRequested _node => _node.requestId,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PasskeyRequested _node => _node.copyWith(requestId: value as String),
          NotificationPermissionRequested _node => _node.copyWith(
            requestId: value as String,
          ),
          _ => root,
        },
      ),
      requestKindPointer => ZorphyLens<WebViewEvent, Object?>(
        path: requestKindPointer,
        get: (root) => switch (root) {
          PasskeyRequested _node => _node.requestKind,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PasskeyRequested _node => _node.copyWith(
            requestKind: value as String,
          ),
          _ => root,
        },
      ),
      relyingPartyPointer => ZorphyLens<WebViewEvent, Object?>(
        path: relyingPartyPointer,
        get: (root) => switch (root) {
          PasskeyRequested _node => _node.relyingParty,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PasskeyRequested _node => _node.copyWith(
            relyingParty: value as String,
          ),
          _ => root,
        },
      ),
      challengePointer => ZorphyLens<WebViewEvent, Object?>(
        path: challengePointer,
        get: (root) => switch (root) {
          PasskeyRequested _node => _node.challenge,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PasskeyRequested _node => _node.copyWith(challenge: value as String),
          _ => root,
        },
      ),
      userJsonPointer => ZorphyLens<WebViewEvent, Object?>(
        path: userJsonPointer,
        get: (root) => switch (root) {
          PasskeyRequested _node => _node.userJson,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PasskeyRequested _node => _node.copyWith(userJson: value as String?),
          _ => root,
        },
      ),
      optionsJsonPointer => ZorphyLens<WebViewEvent, Object?>(
        path: optionsJsonPointer,
        get: (root) => switch (root) {
          PasskeyRequested _node => _node.optionsJson,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PasskeyRequested _node => _node.copyWith(
            optionsJson: value as String,
          ),
          _ => root,
        },
      ),
      notificationIdPointer => ZorphyLens<WebViewEvent, Object?>(
        path: notificationIdPointer,
        get: (root) => switch (root) {
          NotificationClicked _node => _node.notificationId,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NotificationClicked _node => _node.copyWith(
            notificationId: value as String,
          ),
          _ => root,
        },
      ),
      bodyPointer => ZorphyLens<WebViewEvent, Object?>(
        path: bodyPointer,
        get: (root) => switch (root) {
          NotificationClicked _node => _node.body,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NotificationClicked _node => _node.copyWith(body: value as String),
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
    final Uri? _url = _boundaryAs<Uri>(raw_url, urlPointer, violations);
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
    map['url'] = this.url;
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
      _url = _boundaryAs<Uri>(raw_url, urlPointer, violations);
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
      map['url'] = _url;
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
  LoadStopped call({String? webViewId, Uri? url, String? title});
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
  });

  final String webViewId;

  final String code;

  final String message;

  final int? statusCode;

  static const LoadFailedLenses lenses = LoadFailedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String codePointer = '/code';

  static const String messagePointer = '/message';

  static const String statusCodePointer = '/statusCode';

  LoadFailedCopyWith get copyWith => _LoadFailedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LoadFailed &&
        this.webViewId == other.webViewId &&
        this.code == other.code &&
        this.message == other.message &&
        this.statusCode == other.statusCode;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, code, message, statusCode]);

  @override
  String toString() =>
      'LoadFailed(webViewId: ${webViewId}, code: ${code}, message: ${message}, statusCode: ${statusCode})';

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
      _ => null,
    };
  }
}

abstract interface class LoadFailedCopyWith {
  LoadFailed call({
    String? webViewId,
    String? code,
    String? message,
    int? statusCode,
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
  }) {
    _value;
    return LoadFailed.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      code: code == null ? _value.code : code as String,
      message: message == null ? _value.message : message as String,
      statusCode: _zorphyCopyWithIdentical(statusCode, _sentinel)
          ? _value.statusCode
          : statusCode as int?,
    );
  }
}

final class NavigationStateChanged extends WebViewEvent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const NavigationStateChanged.fromTrusted({
    required this.webViewId,
    this.url,
    this.title,
    required this.progress,
    required this.canGoBack,
    required this.canGoForward,
  });

  final String webViewId;

  final Uri? url;

  final String? title;

  final double progress;

  final bool canGoBack;

  final bool canGoForward;

  static const NavigationStateChangedLenses lenses =
      NavigationStateChangedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String urlPointer = '/url';

  static const String titlePointer = '/title';

  static const String progressPointer = '/progress';

  static const String canGoBackPointer = '/canGoBack';

  static const String canGoForwardPointer = '/canGoForward';

  NavigationStateChangedCopyWith get copyWith =>
      _NavigationStateChangedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NavigationStateChanged &&
        this.webViewId == other.webViewId &&
        this.url == other.url &&
        this.title == other.title &&
        this.progress == other.progress &&
        this.canGoBack == other.canGoBack &&
        this.canGoForward == other.canGoForward;
  }

  @override
  int get hashCode => Object.hashAll([
    webViewId,
    url,
    title,
    progress,
    canGoBack,
    canGoForward,
  ]);

  @override
  String toString() =>
      'NavigationStateChanged(webViewId: ${webViewId}, url: ${url}, title: ${title}, progress: ${progress}, canGoBack: ${canGoBack}, canGoForward: ${canGoForward})';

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
        if (!<String>{
          'webViewId',
          'url',
          'title',
          'progress',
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
    final Object? raw_url = rawMap['url'];
    Uri? _url;
    if (raw_url != null) {
      _url = _boundaryAs<Uri>(raw_url, urlPointer, violations);
    }
    final Object? raw_title = rawMap['title'];
    String? _title;
    if (raw_title != null) {
      _title = _boundaryAs<String>(raw_title, titlePointer, violations);
    }
    final Object? raw_progress = rawMap['progress'];
    final double? _progress = _boundaryDouble(
      raw_progress,
      progressPointer,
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
      return BoundaryErr<NavigationStateChanged>(
        targetType: 'NavigationStateChanged',
        violations: violations,
      );
    }
    return BoundaryOk<NavigationStateChanged>(
      NavigationStateChanged.fromTrusted(
        webViewId: _webViewId!,
        url: _url,
        title: _title,
        progress: _progress!,
        canGoBack: _canGoBack!,
        canGoForward: _canGoForward!,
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
    final _url = this.url;
    if (_url != null) {
      map['url'] = _url;
    }
    final _title = this.title;
    if (_title != null) {
      map['title'] = _title;
    }
    map['progress'] = this.progress;
    map['canGoBack'] = this.canGoBack;
    map['canGoForward'] = this.canGoForward;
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
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<NavigationStateChanged, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      urlPointer => ZorphyLens<NavigationStateChanged, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as Uri?),
      ),
      titlePointer => ZorphyLens<NavigationStateChanged, Object?>(
        path: titlePointer,
        get: (root) => root.title,
        set: (root, value) => root.copyWith(title: value as String?),
      ),
      progressPointer => ZorphyLens<NavigationStateChanged, Object?>(
        path: progressPointer,
        get: (root) => root.progress,
        set: (root, value) => root.copyWith(progress: value as double),
      ),
      canGoBackPointer => ZorphyLens<NavigationStateChanged, Object?>(
        path: canGoBackPointer,
        get: (root) => root.canGoBack,
        set: (root, value) => root.copyWith(canGoBack: value as bool),
      ),
      canGoForwardPointer => ZorphyLens<NavigationStateChanged, Object?>(
        path: canGoForwardPointer,
        get: (root) => root.canGoForward,
        set: (root, value) => root.copyWith(canGoForward: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class NavigationStateChangedCopyWith {
  NavigationStateChanged call({
    String? webViewId,
    Uri? url,
    String? title,
    double? progress,
    bool? canGoBack,
    bool? canGoForward,
  });
}

final class _NavigationStateChangedCopyWith
    implements NavigationStateChangedCopyWith {
  const _NavigationStateChangedCopyWith(this._value);

  final NavigationStateChanged _value;

  @override
  NavigationStateChanged call({
    Object? webViewId,
    Object? url = _sentinel,
    Object? title = _sentinel,
    Object? progress,
    Object? canGoBack,
    Object? canGoForward,
  }) {
    _value;
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      url: _zorphyCopyWithIdentical(url, _sentinel) ? _value.url : url as Uri?,
      title: _zorphyCopyWithIdentical(title, _sentinel)
          ? _value.title
          : title as String?,
      progress: progress == null ? _value.progress : progress as double,
      canGoBack: canGoBack == null ? _value.canGoBack : canGoBack as bool,
      canGoForward: canGoForward == null
          ? _value.canGoForward
          : canGoForward as bool,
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
    final Uri? _url = _boundaryAs<Uri>(raw_url, urlPointer, violations);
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
    map['url'] = this.url;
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
    required this.channelId,
    required this.dataJson,
    required this.sourceOrigin,
    required this.sourceFrameId,
  });

  final String webViewId;

  final String channelId;

  final String dataJson;

  final String sourceOrigin;

  final String sourceFrameId;

  static const WebMessageReceivedLenses lenses = WebMessageReceivedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String channelIdPointer = '/channelId';

  static const String dataJsonPointer = '/dataJson';

  static const String sourceOriginPointer = '/sourceOrigin';

  static const String sourceFrameIdPointer = '/sourceFrameId';

  WebMessageReceivedCopyWith get copyWith => _WebMessageReceivedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebMessageReceived &&
        this.webViewId == other.webViewId &&
        this.channelId == other.channelId &&
        this.dataJson == other.dataJson &&
        this.sourceOrigin == other.sourceOrigin &&
        this.sourceFrameId == other.sourceFrameId;
  }

  @override
  int get hashCode => Object.hashAll([
    webViewId,
    channelId,
    dataJson,
    sourceOrigin,
    sourceFrameId,
  ]);

  @override
  String toString() =>
      'WebMessageReceived(webViewId: ${webViewId}, channelId: ${channelId}, dataJson: ${dataJson}, sourceOrigin: ${sourceOrigin}, sourceFrameId: ${sourceFrameId})';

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
        if (!<String>{
          'webViewId',
          'channelId',
          'dataJson',
          'sourceOrigin',
          'sourceFrameId',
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
    final Object? raw_channelId = rawMap['channelId'];
    final String? _channelId = _boundaryAs<String>(
      raw_channelId,
      channelIdPointer,
      violations,
    );
    final Object? raw_dataJson = rawMap['dataJson'];
    final String? _dataJson = _boundaryAs<String>(
      raw_dataJson,
      dataJsonPointer,
      violations,
    );
    final Object? raw_sourceOrigin = rawMap['sourceOrigin'];
    final String? _sourceOrigin = _boundaryAs<String>(
      raw_sourceOrigin,
      sourceOriginPointer,
      violations,
    );
    final Object? raw_sourceFrameId = rawMap['sourceFrameId'];
    final String? _sourceFrameId = _boundaryAs<String>(
      raw_sourceFrameId,
      sourceFrameIdPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<WebMessageReceived>(
        targetType: 'WebMessageReceived',
        violations: violations,
      );
    }
    return BoundaryOk<WebMessageReceived>(
      WebMessageReceived.fromTrusted(
        webViewId: _webViewId!,
        channelId: _channelId!,
        dataJson: _dataJson!,
        sourceOrigin: _sourceOrigin!,
        sourceFrameId: _sourceFrameId!,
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
    map['channelId'] = this.channelId;
    map['dataJson'] = this.dataJson;
    map['sourceOrigin'] = this.sourceOrigin;
    map['sourceFrameId'] = this.sourceFrameId;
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
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<WebMessageReceived, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      channelIdPointer => ZorphyLens<WebMessageReceived, Object?>(
        path: channelIdPointer,
        get: (root) => root.channelId,
        set: (root, value) => root.copyWith(channelId: value as String),
      ),
      dataJsonPointer => ZorphyLens<WebMessageReceived, Object?>(
        path: dataJsonPointer,
        get: (root) => root.dataJson,
        set: (root, value) => root.copyWith(dataJson: value as String),
      ),
      sourceOriginPointer => ZorphyLens<WebMessageReceived, Object?>(
        path: sourceOriginPointer,
        get: (root) => root.sourceOrigin,
        set: (root, value) => root.copyWith(sourceOrigin: value as String),
      ),
      sourceFrameIdPointer => ZorphyLens<WebMessageReceived, Object?>(
        path: sourceFrameIdPointer,
        get: (root) => root.sourceFrameId,
        set: (root, value) => root.copyWith(sourceFrameId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class WebMessageReceivedCopyWith {
  WebMessageReceived call({
    String? webViewId,
    String? channelId,
    String? dataJson,
    String? sourceOrigin,
    String? sourceFrameId,
  });
}

final class _WebMessageReceivedCopyWith implements WebMessageReceivedCopyWith {
  const _WebMessageReceivedCopyWith(this._value);

  final WebMessageReceived _value;

  @override
  WebMessageReceived call({
    Object? webViewId,
    Object? channelId,
    Object? dataJson,
    Object? sourceOrigin,
    Object? sourceFrameId,
  }) {
    _value;
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      channelId: channelId == null ? _value.channelId : channelId as String,
      dataJson: dataJson == null ? _value.dataJson : dataJson as String,
      sourceOrigin: sourceOrigin == null
          ? _value.sourceOrigin
          : sourceOrigin as String,
      sourceFrameId: sourceFrameId == null
          ? _value.sourceFrameId
          : sourceFrameId as String,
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
          set: (root, value) => root.copyWith(state: value as PrintJobState),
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
          set: (root, value) =>
              root.copyWith(state: value as MediaCaptureState),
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
    required this.requestId,
    required this.requestKind,
    required this.relyingParty,
    required this.challenge,
    this.userJson,
    required this.optionsJson,
  });

  final String webViewId;

  final String requestId;

  final String requestKind;

  final String relyingParty;

  final String challenge;

  final String? userJson;

  final String optionsJson;

  static const PasskeyRequestedLenses lenses = PasskeyRequestedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String requestIdPointer = '/requestId';

  static const String requestKindPointer = '/requestKind';

  static const String relyingPartyPointer = '/relyingParty';

  static const String challengePointer = '/challenge';

  static const String userJsonPointer = '/userJson';

  static const String optionsJsonPointer = '/optionsJson';

  PasskeyRequestedCopyWith get copyWith => _PasskeyRequestedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PasskeyRequested &&
        this.webViewId == other.webViewId &&
        this.requestId == other.requestId &&
        this.requestKind == other.requestKind &&
        this.relyingParty == other.relyingParty &&
        this.challenge == other.challenge &&
        this.userJson == other.userJson &&
        this.optionsJson == other.optionsJson;
  }

  @override
  int get hashCode => Object.hashAll([
    webViewId,
    requestId,
    requestKind,
    relyingParty,
    challenge,
    userJson,
    optionsJson,
  ]);

  @override
  String toString() =>
      'PasskeyRequested(webViewId: ${webViewId}, requestId: ${requestId}, requestKind: ${requestKind}, relyingParty: ${relyingParty}, challenge: ${challenge}, userJson: ${userJson}, optionsJson: ${optionsJson})';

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
        if (!<String>{
          'webViewId',
          'requestId',
          'requestKind',
          'relyingParty',
          'challenge',
          'userJson',
          'optionsJson',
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
    final Object? raw_requestKind = rawMap['requestKind'];
    final String? _requestKind = _boundaryAs<String>(
      raw_requestKind,
      requestKindPointer,
      violations,
    );
    final Object? raw_relyingParty = rawMap['relyingParty'];
    final String? _relyingParty = _boundaryAs<String>(
      raw_relyingParty,
      relyingPartyPointer,
      violations,
    );
    final Object? raw_challenge = rawMap['challenge'];
    final String? _challenge = _boundaryAs<String>(
      raw_challenge,
      challengePointer,
      violations,
    );
    final Object? raw_userJson = rawMap['userJson'];
    String? _userJson;
    if (raw_userJson != null) {
      _userJson = _boundaryAs<String>(
        raw_userJson,
        userJsonPointer,
        violations,
      );
    }
    final Object? raw_optionsJson = rawMap['optionsJson'];
    final String? _optionsJson = _boundaryAs<String>(
      raw_optionsJson,
      optionsJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PasskeyRequested>(
        targetType: 'PasskeyRequested',
        violations: violations,
      );
    }
    return BoundaryOk<PasskeyRequested>(
      PasskeyRequested.fromTrusted(
        webViewId: _webViewId!,
        requestId: _requestId!,
        requestKind: _requestKind!,
        relyingParty: _relyingParty!,
        challenge: _challenge!,
        userJson: _userJson,
        optionsJson: _optionsJson!,
      ),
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
    map['requestId'] = this.requestId;
    map['requestKind'] = this.requestKind;
    map['relyingParty'] = this.relyingParty;
    map['challenge'] = this.challenge;
    final _userJson = this.userJson;
    if (_userJson != null) {
      map['userJson'] = _userJson;
    }
    map['optionsJson'] = this.optionsJson;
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
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<PasskeyRequested, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      requestIdPointer => ZorphyLens<PasskeyRequested, Object?>(
        path: requestIdPointer,
        get: (root) => root.requestId,
        set: (root, value) => root.copyWith(requestId: value as String),
      ),
      requestKindPointer => ZorphyLens<PasskeyRequested, Object?>(
        path: requestKindPointer,
        get: (root) => root.requestKind,
        set: (root, value) => root.copyWith(requestKind: value as String),
      ),
      relyingPartyPointer => ZorphyLens<PasskeyRequested, Object?>(
        path: relyingPartyPointer,
        get: (root) => root.relyingParty,
        set: (root, value) => root.copyWith(relyingParty: value as String),
      ),
      challengePointer => ZorphyLens<PasskeyRequested, Object?>(
        path: challengePointer,
        get: (root) => root.challenge,
        set: (root, value) => root.copyWith(challenge: value as String),
      ),
      userJsonPointer => ZorphyLens<PasskeyRequested, Object?>(
        path: userJsonPointer,
        get: (root) => root.userJson,
        set: (root, value) => root.copyWith(userJson: value as String?),
      ),
      optionsJsonPointer => ZorphyLens<PasskeyRequested, Object?>(
        path: optionsJsonPointer,
        get: (root) => root.optionsJson,
        set: (root, value) => root.copyWith(optionsJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class PasskeyRequestedCopyWith {
  PasskeyRequested call({
    String? webViewId,
    String? requestId,
    String? requestKind,
    String? relyingParty,
    String? challenge,
    String? userJson,
    String? optionsJson,
  });
}

final class _PasskeyRequestedCopyWith implements PasskeyRequestedCopyWith {
  const _PasskeyRequestedCopyWith(this._value);

  final PasskeyRequested _value;

  @override
  PasskeyRequested call({
    Object? webViewId,
    Object? requestId,
    Object? requestKind,
    Object? relyingParty,
    Object? challenge,
    Object? userJson = _sentinel,
    Object? optionsJson,
  }) {
    _value;
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      requestId: requestId == null ? _value.requestId : requestId as String,
      requestKind: requestKind == null
          ? _value.requestKind
          : requestKind as String,
      relyingParty: relyingParty == null
          ? _value.relyingParty
          : relyingParty as String,
      challenge: challenge == null ? _value.challenge : challenge as String,
      userJson: _zorphyCopyWithIdentical(userJson, _sentinel)
          ? _value.userJson
          : userJson as String?,
      optionsJson: optionsJson == null
          ? _value.optionsJson
          : optionsJson as String,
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
    required this.notificationId,
    required this.title,
    required this.body,
    required this.dataJson,
  });

  final String webViewId;

  final String notificationId;

  final String title;

  final String body;

  final String dataJson;

  static const NotificationClickedLenses lenses = NotificationClickedLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String notificationIdPointer = '/notificationId';

  static const String titlePointer = '/title';

  static const String bodyPointer = '/body';

  static const String dataJsonPointer = '/dataJson';

  NotificationClickedCopyWith get copyWith =>
      _NotificationClickedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NotificationClicked &&
        this.webViewId == other.webViewId &&
        this.notificationId == other.notificationId &&
        this.title == other.title &&
        this.body == other.body &&
        this.dataJson == other.dataJson;
  }

  @override
  int get hashCode =>
      Object.hashAll([webViewId, notificationId, title, body, dataJson]);

  @override
  String toString() =>
      'NotificationClicked(webViewId: ${webViewId}, notificationId: ${notificationId}, title: ${title}, body: ${body}, dataJson: ${dataJson})';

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
        if (!<String>{
          'webViewId',
          'notificationId',
          'title',
          'body',
          'dataJson',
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
    final Object? raw_notificationId = rawMap['notificationId'];
    final String? _notificationId = _boundaryAs<String>(
      raw_notificationId,
      notificationIdPointer,
      violations,
    );
    final Object? raw_title = rawMap['title'];
    final String? _title = _boundaryAs<String>(
      raw_title,
      titlePointer,
      violations,
    );
    final Object? raw_body = rawMap['body'];
    final String? _body = _boundaryAs<String>(
      raw_body,
      bodyPointer,
      violations,
    );
    final Object? raw_dataJson = rawMap['dataJson'];
    final String? _dataJson = _boundaryAs<String>(
      raw_dataJson,
      dataJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<NotificationClicked>(
        targetType: 'NotificationClicked',
        violations: violations,
      );
    }
    return BoundaryOk<NotificationClicked>(
      NotificationClicked.fromTrusted(
        webViewId: _webViewId!,
        notificationId: _notificationId!,
        title: _title!,
        body: _body!,
        dataJson: _dataJson!,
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
    map['notificationId'] = this.notificationId;
    map['title'] = this.title;
    map['body'] = this.body;
    map['dataJson'] = this.dataJson;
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
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<NotificationClicked, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      notificationIdPointer => ZorphyLens<NotificationClicked, Object?>(
        path: notificationIdPointer,
        get: (root) => root.notificationId,
        set: (root, value) => root.copyWith(notificationId: value as String),
      ),
      titlePointer => ZorphyLens<NotificationClicked, Object?>(
        path: titlePointer,
        get: (root) => root.title,
        set: (root, value) => root.copyWith(title: value as String),
      ),
      bodyPointer => ZorphyLens<NotificationClicked, Object?>(
        path: bodyPointer,
        get: (root) => root.body,
        set: (root, value) => root.copyWith(body: value as String),
      ),
      dataJsonPointer => ZorphyLens<NotificationClicked, Object?>(
        path: dataJsonPointer,
        get: (root) => root.dataJson,
        set: (root, value) => root.copyWith(dataJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class NotificationClickedCopyWith {
  NotificationClicked call({
    String? webViewId,
    String? notificationId,
    String? title,
    String? body,
    String? dataJson,
  });
}

final class _NotificationClickedCopyWith
    implements NotificationClickedCopyWith {
  const _NotificationClickedCopyWith(this._value);

  final NotificationClicked _value;

  @override
  NotificationClicked call({
    Object? webViewId,
    Object? notificationId,
    Object? title,
    Object? body,
    Object? dataJson,
  }) {
    _value;
    return NotificationClicked.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      notificationId: notificationId == null
          ? _value.notificationId
          : notificationId as String,
      title: title == null ? _value.title : title as String,
      body: body == null ? _value.body : body as String,
      dataJson: dataJson == null ? _value.dataJson : dataJson as String,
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
    return switch (seed % 23) {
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
      18 => HttpAuthRequestedMockData.single(seed: seed, depth: depth),
      19 => ClientCertRequestedMockData.single(seed: seed, depth: depth),
      20 => ServerTrustRequestedMockData.single(seed: seed, depth: depth),
      21 => SslErrorOccurredMockData.single(seed: seed, depth: depth),
      22 => SafeBrowsingHitOccurredMockData.single(seed: seed, depth: depth),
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
    throw UnsupportedError(
      'LoadStartedMockData has no seedable value: url is Uri, which this emitter cannot seed',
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
    return NavigationStateChanged.fromTrusted(
      webViewId: 'webviewid-${seed}',
      title: 'title-${seed}',
      progress: (seed % 97 + 405).toDouble() + 0.5,
      canGoBack: (seed + 487) % 2 == 0,
      canGoForward: (seed + 213) % 2 == 0,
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
    throw UnsupportedError(
      'PageUrlChangedMockData has no seedable value: url is Uri, which this emitter cannot seed',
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
    return WebMessageReceived.fromTrusted(
      webViewId: 'webviewid-${seed}',
      channelId: 'channelid-${seed}',
      dataJson: 'datajson-${seed}',
      sourceOrigin: 'sourceorigin-${seed}',
      sourceFrameId: 'sourceframeid-${seed}',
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
    throw UnsupportedError(
      'PrintJobStateChangedMockData has no seedable value: state is PrintJobState, which this emitter cannot seed',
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
    throw UnsupportedError(
      'MediaCaptureStateChangedMockData has no seedable value: state is MediaCaptureState, which this emitter cannot seed',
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
    return PasskeyRequested.fromTrusted(
      webViewId: 'webviewid-${seed}',
      requestId: 'requestid-${seed}',
      requestKind: 'requestkind-${seed}',
      relyingParty: 'relyingparty-${seed}',
      challenge: 'challenge-${seed}',
      userJson: 'userjson-${seed}',
      optionsJson: 'optionsjson-${seed}',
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
    return NotificationClicked.fromTrusted(
      webViewId: 'webviewid-${seed}',
      notificationId: 'notificationid-${seed}',
      title: 'title-${seed}',
      body: 'body-${seed}',
      dataJson: 'datajson-${seed}',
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
  if (value == null) return 'null';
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
  if (value is T) return value;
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
  if (value is Map<String, Object?>) return value;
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
  if (value is double) return value;
  if (value is num) return value.toDouble();
  violations.add(
    FieldViolation(
      path: path,
      expected: 'double',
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

  ZorphyLens<NavigationStateChanged, Uri?> get url =>
      const ZorphyLens<NavigationStateChanged, Uri?>(
        path: NavigationStateChanged.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static Uri? _getUrl(NavigationStateChanged root) => root.url;

  static NavigationStateChanged _setUrl(
    NavigationStateChanged root,
    Uri? value,
  ) => root.copyWith(url: value);

  ZorphyLens<NavigationStateChanged, String?> get title =>
      const ZorphyLens<NavigationStateChanged, String?>(
        path: NavigationStateChanged.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static String? _getTitle(NavigationStateChanged root) => root.title;

  static NavigationStateChanged _setTitle(
    NavigationStateChanged root,
    String? value,
  ) => root.copyWith(title: value);

  ZorphyLens<NavigationStateChanged, double> get progress =>
      const ZorphyLens<NavigationStateChanged, double>(
        path: NavigationStateChanged.progressPointer,
        get: _getProgress,
        set: _setProgress,
      );

  static double _getProgress(NavigationStateChanged root) => root.progress;

  static NavigationStateChanged _setProgress(
    NavigationStateChanged root,
    double value,
  ) => root.copyWith(progress: value);

  ZorphyLens<NavigationStateChanged, bool> get canGoBack =>
      const ZorphyLens<NavigationStateChanged, bool>(
        path: NavigationStateChanged.canGoBackPointer,
        get: _getCanGoBack,
        set: _setCanGoBack,
      );

  static bool _getCanGoBack(NavigationStateChanged root) => root.canGoBack;

  static NavigationStateChanged _setCanGoBack(
    NavigationStateChanged root,
    bool value,
  ) => root.copyWith(canGoBack: value);

  ZorphyLens<NavigationStateChanged, bool> get canGoForward =>
      const ZorphyLens<NavigationStateChanged, bool>(
        path: NavigationStateChanged.canGoForwardPointer,
        get: _getCanGoForward,
        set: _setCanGoForward,
      );

  static bool _getCanGoForward(NavigationStateChanged root) =>
      root.canGoForward;

  static NavigationStateChanged _setCanGoForward(
    NavigationStateChanged root,
    bool value,
  ) => root.copyWith(canGoForward: value);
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

  ZorphyLens<WebMessageReceived, String> get channelId =>
      const ZorphyLens<WebMessageReceived, String>(
        path: WebMessageReceived.channelIdPointer,
        get: _getChannelId,
        set: _setChannelId,
      );

  static String _getChannelId(WebMessageReceived root) => root.channelId;

  static WebMessageReceived _setChannelId(
    WebMessageReceived root,
    String value,
  ) => root.copyWith(channelId: value);

  ZorphyLens<WebMessageReceived, String> get dataJson =>
      const ZorphyLens<WebMessageReceived, String>(
        path: WebMessageReceived.dataJsonPointer,
        get: _getDataJson,
        set: _setDataJson,
      );

  static String _getDataJson(WebMessageReceived root) => root.dataJson;

  static WebMessageReceived _setDataJson(
    WebMessageReceived root,
    String value,
  ) => root.copyWith(dataJson: value);

  ZorphyLens<WebMessageReceived, String> get sourceOrigin =>
      const ZorphyLens<WebMessageReceived, String>(
        path: WebMessageReceived.sourceOriginPointer,
        get: _getSourceOrigin,
        set: _setSourceOrigin,
      );

  static String _getSourceOrigin(WebMessageReceived root) => root.sourceOrigin;

  static WebMessageReceived _setSourceOrigin(
    WebMessageReceived root,
    String value,
  ) => root.copyWith(sourceOrigin: value);

  ZorphyLens<WebMessageReceived, String> get sourceFrameId =>
      const ZorphyLens<WebMessageReceived, String>(
        path: WebMessageReceived.sourceFrameIdPointer,
        get: _getSourceFrameId,
        set: _setSourceFrameId,
      );

  static String _getSourceFrameId(WebMessageReceived root) =>
      root.sourceFrameId;

  static WebMessageReceived _setSourceFrameId(
    WebMessageReceived root,
    String value,
  ) => root.copyWith(sourceFrameId: value);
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

  ZorphyLens<PasskeyRequested, String> get requestId =>
      const ZorphyLens<PasskeyRequested, String>(
        path: PasskeyRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static String _getRequestId(PasskeyRequested root) => root.requestId;

  static PasskeyRequested _setRequestId(PasskeyRequested root, String value) =>
      root.copyWith(requestId: value);

  ZorphyLens<PasskeyRequested, String> get requestKind =>
      const ZorphyLens<PasskeyRequested, String>(
        path: PasskeyRequested.requestKindPointer,
        get: _getRequestKind,
        set: _setRequestKind,
      );

  static String _getRequestKind(PasskeyRequested root) => root.requestKind;

  static PasskeyRequested _setRequestKind(
    PasskeyRequested root,
    String value,
  ) => root.copyWith(requestKind: value);

  ZorphyLens<PasskeyRequested, String> get relyingParty =>
      const ZorphyLens<PasskeyRequested, String>(
        path: PasskeyRequested.relyingPartyPointer,
        get: _getRelyingParty,
        set: _setRelyingParty,
      );

  static String _getRelyingParty(PasskeyRequested root) => root.relyingParty;

  static PasskeyRequested _setRelyingParty(
    PasskeyRequested root,
    String value,
  ) => root.copyWith(relyingParty: value);

  ZorphyLens<PasskeyRequested, String> get challenge =>
      const ZorphyLens<PasskeyRequested, String>(
        path: PasskeyRequested.challengePointer,
        get: _getChallenge,
        set: _setChallenge,
      );

  static String _getChallenge(PasskeyRequested root) => root.challenge;

  static PasskeyRequested _setChallenge(PasskeyRequested root, String value) =>
      root.copyWith(challenge: value);

  ZorphyLens<PasskeyRequested, String?> get userJson =>
      const ZorphyLens<PasskeyRequested, String?>(
        path: PasskeyRequested.userJsonPointer,
        get: _getUserJson,
        set: _setUserJson,
      );

  static String? _getUserJson(PasskeyRequested root) => root.userJson;

  static PasskeyRequested _setUserJson(PasskeyRequested root, String? value) =>
      root.copyWith(userJson: value);

  ZorphyLens<PasskeyRequested, String> get optionsJson =>
      const ZorphyLens<PasskeyRequested, String>(
        path: PasskeyRequested.optionsJsonPointer,
        get: _getOptionsJson,
        set: _setOptionsJson,
      );

  static String _getOptionsJson(PasskeyRequested root) => root.optionsJson;

  static PasskeyRequested _setOptionsJson(
    PasskeyRequested root,
    String value,
  ) => root.copyWith(optionsJson: value);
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

  ZorphyLens<NotificationClicked, String> get notificationId =>
      const ZorphyLens<NotificationClicked, String>(
        path: NotificationClicked.notificationIdPointer,
        get: _getNotificationId,
        set: _setNotificationId,
      );

  static String _getNotificationId(NotificationClicked root) =>
      root.notificationId;

  static NotificationClicked _setNotificationId(
    NotificationClicked root,
    String value,
  ) => root.copyWith(notificationId: value);

  ZorphyLens<NotificationClicked, String> get title =>
      const ZorphyLens<NotificationClicked, String>(
        path: NotificationClicked.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static String _getTitle(NotificationClicked root) => root.title;

  static NotificationClicked _setTitle(
    NotificationClicked root,
    String value,
  ) => root.copyWith(title: value);

  ZorphyLens<NotificationClicked, String> get body =>
      const ZorphyLens<NotificationClicked, String>(
        path: NotificationClicked.bodyPointer,
        get: _getBody,
        set: _setBody,
      );

  static String _getBody(NotificationClicked root) => root.body;

  static NotificationClicked _setBody(NotificationClicked root, String value) =>
      root.copyWith(body: value);

  ZorphyLens<NotificationClicked, String> get dataJson =>
      const ZorphyLens<NotificationClicked, String>(
        path: NotificationClicked.dataJsonPointer,
        get: _getDataJson,
        set: _setDataJson,
      );

  static String _getDataJson(NotificationClicked root) => root.dataJson;

  static NotificationClicked _setDataJson(
    NotificationClicked root,
    String value,
  ) => root.copyWith(dataJson: value);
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

  static final List<ZorphyField<LoadFailed, Object?>> all = List.unmodifiable([
    webViewId.asObject,
    code.asObject,
    message.asObject,
    statusCode.asObject,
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

  static const ZorphyField<NavigationStateChanged, Uri?> url =
      ZorphyField<NavigationStateChanged, Uri?>(
        name: 'url',
        jsonKey: 'url',
        pointer: NavigationStateChanged.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static const ZorphyField<NavigationStateChanged, String?> title =
      ZorphyField<NavigationStateChanged, String?>(
        name: 'title',
        jsonKey: 'title',
        pointer: NavigationStateChanged.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static const ZorphyField<NavigationStateChanged, double> progress =
      ZorphyField<NavigationStateChanged, double>(
        name: 'progress',
        jsonKey: 'progress',
        pointer: NavigationStateChanged.progressPointer,
        get: _getProgress,
        set: _setProgress,
      );

  static const ZorphyField<NavigationStateChanged, bool> canGoBack =
      ZorphyField<NavigationStateChanged, bool>(
        name: 'canGoBack',
        jsonKey: 'canGoBack',
        pointer: NavigationStateChanged.canGoBackPointer,
        get: _getCanGoBack,
        set: _setCanGoBack,
      );

  static const ZorphyField<NavigationStateChanged, bool> canGoForward =
      ZorphyField<NavigationStateChanged, bool>(
        name: 'canGoForward',
        jsonKey: 'canGoForward',
        pointer: NavigationStateChanged.canGoForwardPointer,
        get: _getCanGoForward,
        set: _setCanGoForward,
      );

  static final List<ZorphyField<NavigationStateChanged, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        url.asObject,
        title.asObject,
        progress.asObject,
        canGoBack.asObject,
        canGoForward.asObject,
      ]);

  static String _getWebViewId(NavigationStateChanged root) => root.webViewId;

  static NavigationStateChanged _setWebViewId(
    NavigationStateChanged root,
    String value,
  ) => root.copyWith(webViewId: value);

  static Uri? _getUrl(NavigationStateChanged root) => root.url;

  static NavigationStateChanged _setUrl(
    NavigationStateChanged root,
    Uri? value,
  ) => root.copyWith(url: value);

  static String? _getTitle(NavigationStateChanged root) => root.title;

  static NavigationStateChanged _setTitle(
    NavigationStateChanged root,
    String? value,
  ) => root.copyWith(title: value);

  static double _getProgress(NavigationStateChanged root) => root.progress;

  static NavigationStateChanged _setProgress(
    NavigationStateChanged root,
    double value,
  ) => root.copyWith(progress: value);

  static bool _getCanGoBack(NavigationStateChanged root) => root.canGoBack;

  static NavigationStateChanged _setCanGoBack(
    NavigationStateChanged root,
    bool value,
  ) => root.copyWith(canGoBack: value);

  static bool _getCanGoForward(NavigationStateChanged root) =>
      root.canGoForward;

  static NavigationStateChanged _setCanGoForward(
    NavigationStateChanged root,
    bool value,
  ) => root.copyWith(canGoForward: value);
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

  static const ZorphyField<WebMessageReceived, String> channelId =
      ZorphyField<WebMessageReceived, String>(
        name: 'channelId',
        jsonKey: 'channelId',
        pointer: WebMessageReceived.channelIdPointer,
        get: _getChannelId,
        set: _setChannelId,
      );

  static const ZorphyField<WebMessageReceived, String> dataJson =
      ZorphyField<WebMessageReceived, String>(
        name: 'dataJson',
        jsonKey: 'dataJson',
        pointer: WebMessageReceived.dataJsonPointer,
        get: _getDataJson,
        set: _setDataJson,
      );

  static const ZorphyField<WebMessageReceived, String> sourceOrigin =
      ZorphyField<WebMessageReceived, String>(
        name: 'sourceOrigin',
        jsonKey: 'sourceOrigin',
        pointer: WebMessageReceived.sourceOriginPointer,
        get: _getSourceOrigin,
        set: _setSourceOrigin,
      );

  static const ZorphyField<WebMessageReceived, String> sourceFrameId =
      ZorphyField<WebMessageReceived, String>(
        name: 'sourceFrameId',
        jsonKey: 'sourceFrameId',
        pointer: WebMessageReceived.sourceFrameIdPointer,
        get: _getSourceFrameId,
        set: _setSourceFrameId,
      );

  static final List<ZorphyField<WebMessageReceived, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        channelId.asObject,
        dataJson.asObject,
        sourceOrigin.asObject,
        sourceFrameId.asObject,
      ]);

  static String _getWebViewId(WebMessageReceived root) => root.webViewId;

  static WebMessageReceived _setWebViewId(
    WebMessageReceived root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getChannelId(WebMessageReceived root) => root.channelId;

  static WebMessageReceived _setChannelId(
    WebMessageReceived root,
    String value,
  ) => root.copyWith(channelId: value);

  static String _getDataJson(WebMessageReceived root) => root.dataJson;

  static WebMessageReceived _setDataJson(
    WebMessageReceived root,
    String value,
  ) => root.copyWith(dataJson: value);

  static String _getSourceOrigin(WebMessageReceived root) => root.sourceOrigin;

  static WebMessageReceived _setSourceOrigin(
    WebMessageReceived root,
    String value,
  ) => root.copyWith(sourceOrigin: value);

  static String _getSourceFrameId(WebMessageReceived root) =>
      root.sourceFrameId;

  static WebMessageReceived _setSourceFrameId(
    WebMessageReceived root,
    String value,
  ) => root.copyWith(sourceFrameId: value);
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

  static const ZorphyField<PasskeyRequested, String> requestId =
      ZorphyField<PasskeyRequested, String>(
        name: 'requestId',
        jsonKey: 'requestId',
        pointer: PasskeyRequested.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static const ZorphyField<PasskeyRequested, String> requestKind =
      ZorphyField<PasskeyRequested, String>(
        name: 'requestKind',
        jsonKey: 'requestKind',
        pointer: PasskeyRequested.requestKindPointer,
        get: _getRequestKind,
        set: _setRequestKind,
      );

  static const ZorphyField<PasskeyRequested, String> relyingParty =
      ZorphyField<PasskeyRequested, String>(
        name: 'relyingParty',
        jsonKey: 'relyingParty',
        pointer: PasskeyRequested.relyingPartyPointer,
        get: _getRelyingParty,
        set: _setRelyingParty,
      );

  static const ZorphyField<PasskeyRequested, String> challenge =
      ZorphyField<PasskeyRequested, String>(
        name: 'challenge',
        jsonKey: 'challenge',
        pointer: PasskeyRequested.challengePointer,
        get: _getChallenge,
        set: _setChallenge,
      );

  static const ZorphyField<PasskeyRequested, String?> userJson =
      ZorphyField<PasskeyRequested, String?>(
        name: 'userJson',
        jsonKey: 'userJson',
        pointer: PasskeyRequested.userJsonPointer,
        get: _getUserJson,
        set: _setUserJson,
      );

  static const ZorphyField<PasskeyRequested, String> optionsJson =
      ZorphyField<PasskeyRequested, String>(
        name: 'optionsJson',
        jsonKey: 'optionsJson',
        pointer: PasskeyRequested.optionsJsonPointer,
        get: _getOptionsJson,
        set: _setOptionsJson,
      );

  static final List<ZorphyField<PasskeyRequested, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        requestId.asObject,
        requestKind.asObject,
        relyingParty.asObject,
        challenge.asObject,
        userJson.asObject,
        optionsJson.asObject,
      ]);

  static String _getWebViewId(PasskeyRequested root) => root.webViewId;

  static PasskeyRequested _setWebViewId(PasskeyRequested root, String value) =>
      root.copyWith(webViewId: value);

  static String _getRequestId(PasskeyRequested root) => root.requestId;

  static PasskeyRequested _setRequestId(PasskeyRequested root, String value) =>
      root.copyWith(requestId: value);

  static String _getRequestKind(PasskeyRequested root) => root.requestKind;

  static PasskeyRequested _setRequestKind(
    PasskeyRequested root,
    String value,
  ) => root.copyWith(requestKind: value);

  static String _getRelyingParty(PasskeyRequested root) => root.relyingParty;

  static PasskeyRequested _setRelyingParty(
    PasskeyRequested root,
    String value,
  ) => root.copyWith(relyingParty: value);

  static String _getChallenge(PasskeyRequested root) => root.challenge;

  static PasskeyRequested _setChallenge(PasskeyRequested root, String value) =>
      root.copyWith(challenge: value);

  static String? _getUserJson(PasskeyRequested root) => root.userJson;

  static PasskeyRequested _setUserJson(PasskeyRequested root, String? value) =>
      root.copyWith(userJson: value);

  static String _getOptionsJson(PasskeyRequested root) => root.optionsJson;

  static PasskeyRequested _setOptionsJson(
    PasskeyRequested root,
    String value,
  ) => root.copyWith(optionsJson: value);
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

  static const ZorphyField<NotificationClicked, String> notificationId =
      ZorphyField<NotificationClicked, String>(
        name: 'notificationId',
        jsonKey: 'notificationId',
        pointer: NotificationClicked.notificationIdPointer,
        get: _getNotificationId,
        set: _setNotificationId,
      );

  static const ZorphyField<NotificationClicked, String> title =
      ZorphyField<NotificationClicked, String>(
        name: 'title',
        jsonKey: 'title',
        pointer: NotificationClicked.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static const ZorphyField<NotificationClicked, String> body =
      ZorphyField<NotificationClicked, String>(
        name: 'body',
        jsonKey: 'body',
        pointer: NotificationClicked.bodyPointer,
        get: _getBody,
        set: _setBody,
      );

  static const ZorphyField<NotificationClicked, String> dataJson =
      ZorphyField<NotificationClicked, String>(
        name: 'dataJson',
        jsonKey: 'dataJson',
        pointer: NotificationClicked.dataJsonPointer,
        get: _getDataJson,
        set: _setDataJson,
      );

  static final List<ZorphyField<NotificationClicked, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        notificationId.asObject,
        title.asObject,
        body.asObject,
        dataJson.asObject,
      ]);

  static String _getWebViewId(NotificationClicked root) => root.webViewId;

  static NotificationClicked _setWebViewId(
    NotificationClicked root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getNotificationId(NotificationClicked root) =>
      root.notificationId;

  static NotificationClicked _setNotificationId(
    NotificationClicked root,
    String value,
  ) => root.copyWith(notificationId: value);

  static String _getTitle(NotificationClicked root) => root.title;

  static NotificationClicked _setTitle(
    NotificationClicked root,
    String value,
  ) => root.copyWith(title: value);

  static String _getBody(NotificationClicked root) => root.body;

  static NotificationClicked _setBody(NotificationClicked root, String value) =>
      root.copyWith(body: value);

  static String _getDataJson(NotificationClicked root) => root.dataJson;

  static NotificationClicked _setDataJson(
    NotificationClicked root,
    String value,
  ) => root.copyWith(dataJson: value);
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url ?? this.url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url ?? this.url,
      title: title ?? this.title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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

  ProgressChanged changeToProgressChanged() {
    return ProgressChanged.fromTrusted(
      webViewId: webViewId,
      progress: progress,
    );
  }

  LoadStopped changeToLoadStopped({Uri? url, String? title}) {
    return LoadStopped.fromTrusted(
      webViewId: webViewId,
      url: url ?? this.url,
      title: title ?? this.title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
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

  HistoryChanged changeToHistoryChanged() {
    return HistoryChanged.fromTrusted(
      webViewId: webViewId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title ?? this.title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url ?? this.url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  NotificationPermissionRequested changeToNotificationPermissionRequested() {
    return NotificationPermissionRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
    );
  }

  NotificationClicked changeToNotificationClicked({
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
      title: title ?? this.title,
    );
  }

  LoadFailed changeToLoadFailed({
    required String code,
    required String message,
    int? statusCode,
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title ?? this.title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  PageTitleChanged changeToPageTitleChanged() {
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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
  }) {
    return LoadFailed.fromTrusted(
      webViewId: webViewId,
      code: code,
      message: message,
      statusCode: statusCode,
    );
  }

  NavigationStateChanged changeToNavigationStateChanged({
    Uri? url,
    String? title,
    required double progress,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    return NavigationStateChanged.fromTrusted(
      webViewId: webViewId,
      url: url,
      title: title,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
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

  WebMessageReceived changeToWebMessageReceived({
    required String channelId,
    required String dataJson,
    required String sourceOrigin,
    required String sourceFrameId,
  }) {
    return WebMessageReceived.fromTrusted(
      webViewId: webViewId,
      channelId: channelId,
      dataJson: dataJson,
      sourceOrigin: sourceOrigin,
      sourceFrameId: sourceFrameId,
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

  PasskeyRequested changeToPasskeyRequested({
    required String requestId,
    required String requestKind,
    required String relyingParty,
    required String challenge,
    String? userJson,
    required String optionsJson,
  }) {
    return PasskeyRequested.fromTrusted(
      webViewId: webViewId,
      requestId: requestId,
      requestKind: requestKind,
      relyingParty: relyingParty,
      challenge: challenge,
      userJson: userJson,
      optionsJson: optionsJson,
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
    required String notificationId,
    required String title,
    required String body,
    required String dataJson,
  }) {
    return NotificationClicked.fromTrusted(
      webViewId: webViewId,
      notificationId: notificationId,
      title: title,
      body: body,
      dataJson: dataJson,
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

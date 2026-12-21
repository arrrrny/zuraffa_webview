part of 'method_channel_webview_content_host.dart';

mixin _ChannelNativeEventDecoder on _MethodChannelHostCore {
  Future<void> _handleNativeCall(MethodCall call) async {
    if (call.method != 'event') return;
    final arguments = call.arguments;
    if (arguments is! Map) return;
    final map = arguments.cast<Object?, Object?>();
    if (map['type'] == 'traceEvent') {
      final trace = _decodeTraceEvent(map['payload']);
      if (trace != null) _traceEvents.add(trace);
      return;
    }
    final webViewId = map['webViewId'];
    if (webViewId is! String) return;
    final event = _decodeEvent(webViewId, map);
    if (event == null) return;
    (_events[webViewId] ??= StreamController<WebViewEvent>.broadcast()).add(
      event,
    );
  }

  TraceEvent? _decodeTraceEvent(Object? raw) {
    if (raw is! Map) return null;
    final payload = raw.cast<Object?, Object?>();
    final name = payload['name'];
    if (name is! String) return null;
    final category = payload['category'];
    final timestamp = payload['timestampMicros'];
    final payloadJson = payload['payloadJson'];
    return TraceEvent.fromTrusted(
      name: name,
      category: category is String ? category : '',
      timestampMicros: timestamp is int ? timestamp : 0,
      payloadJson: payloadJson is String ? payloadJson : null,
    );
  }

  static String _truncate(String text, int max) =>
      text.length <= max ? text : text.substring(0, max);

  WebViewEvent? _decodeEvent(String webViewId, Map<Object?, Object?> map) {
    final rawPayload = map['payload'];
    final payload = rawPayload is Map
        ? rawPayload.cast<Object?, Object?>()
        : const <Object?, Object?>{};
    Uri? uriOf(Object? raw) => raw is String ? Uri.tryParse(raw) : null;
    String? stringOf(Object? raw) => raw is String ? raw : null;
    int? intOf(Object? raw) => raw is int ? raw : null;
    bool? boolOf(Object? raw) => raw is bool ? raw : null;

    switch (map['type']) {
      case 'created':
        return Created.fromTrusted(webViewId: webViewId);
      case 'loadStarted':
        final url = uriOf(payload['url']);
        if (url == null) return null;
        return LoadStarted.fromTrusted(webViewId: webViewId, url: url);
      case 'progressChanged':
        final progress = payload['progress'];
        if (progress is! num) return null;
        return ProgressChanged.fromTrusted(
          webViewId: webViewId,
          progress: progress.toDouble(),
        );
      case 'loadStopped':
        return LoadStopped.fromTrusted(
          webViewId: webViewId,
          url: uriOf(payload['url']),
          title: stringOf(payload['title']),
        );
      case 'loadFailed':
        return LoadFailed.fromTrusted(
          webViewId: webViewId,
          code: '${payload['code'] ?? 'webview.loadFailed'}',
          message: '${payload['message'] ?? 'Load failed'}',
          statusCode: intOf(payload['statusCode']),
          isMainFrame: boolOf(payload['isMainFrame']),
        );
      case 'bridgeMessage':
        final messageId = payload['messageId'];
        final handler = payload['handler'];
        if (messageId is! String || handler is! String) return null;
        return BridgeMessageReceived.fromTrusted(
          webViewId: webViewId,
          messageId: messageId,
          handler: handler,
          payloadJson: stringOf(payload['payloadJson']) ?? '{}',
          origin: stringOf(payload['origin']) ?? '',
        );
      case 'disposed':
        return Disposed.fromTrusted(webViewId: webViewId);
      case 'pageTitleChanged':
        return PageTitleChanged.fromTrusted(
          webViewId: webViewId,
          title: stringOf(payload['title']) ?? '',
        );
      case 'pageUrlChanged':
        final url = uriOf(payload['url']);
        if (url == null) return null;
        return PageUrlChanged.fromTrusted(webViewId: webViewId, url: url);
      case 'historyChanged':
        return HistoryChanged.fromTrusted(
          webViewId: webViewId,
          canGoBack: payload['canGoBack'] == true,
          canGoForward: payload['canGoForward'] == true,
        );
      case 'webMessage':
        final channelId = payload['channelId'];
        if (channelId is! String) return null;
        return WebMessageReceived.fromTrusted(
          webViewId: webViewId,
          message: WebMessage.fromTrusted(
            channelId: channelId,
            dataJson: stringOf(payload['dataJson']) ?? 'null',
            sourceOrigin: stringOf(payload['sourceOrigin']) ?? '',
            sourceFrameId: stringOf(payload['sourceFrameId']) ?? 'main',
          ),
        );
      case 'printJobStateChanged':
        final jobId = payload['jobId'];
        if (jobId is! String) return null;
        final state = _printStateFrom(payload['state']);
        if (state == null) return null;
        return PrintJobStateChanged.fromTrusted(
          webViewId: webViewId,
          jobId: jobId,
          state: state,
        );
      case 'mediaCaptureStateChanged':
        final state = _mediaStateFrom(payload);
        if (state == null) return null;
        return MediaCaptureStateChanged.fromTrusted(
          webViewId: webViewId,
          state: state,
        );
      case 'passkeyRequested':
        final requestId = payload['requestId'];
        final kind = payload['kind'];
        final relyingParty = payload['relyingParty'];
        final challenge = payload['challenge'];
        if (requestId is! String ||
            kind is! String ||
            relyingParty is! String ||
            challenge is! String) {
          return null;
        }
        return PasskeyRequested.fromTrusted(
          webViewId: webViewId,
          request: PasskeyRequest.fromTrusted(
            requestId: requestId,
            kind: kind,
            relyingParty: relyingParty,
            challenge: challenge,
            userJson: stringOf(payload['userJson']),
            optionsJson: stringOf(payload['optionsJson']) ?? '{}',
          ),
        );
      case 'notificationPermissionRequested':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return NotificationPermissionRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
        );
      case 'notificationClicked':
        final notificationId = payload['notificationId'];
        if (notificationId is! String) return null;
        return NotificationClicked.fromTrusted(
          webViewId: webViewId,
          notification: WebNotification.fromTrusted(
            id: notificationId,
            title: stringOf(payload['title']) ?? '',
            body: stringOf(payload['body']) ?? '',
            dataJson: stringOf(payload['dataJson']) ?? '{}',
          ),
        );
      case 'javaScriptDialog':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return JavaScriptDialogRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
          dialogKind: stringOf(payload['dialogKind']) ?? 'alert',
          message: stringOf(payload['message']) ?? '',
          defaultText: stringOf(payload['defaultText']) ?? '',
        );
      case 'consoleMessage':
        return ConsoleMessageLogged.fromTrusted(
          webViewId: webViewId,
          level: stringOf(payload['level']) ?? 'log',
          text: _truncate(
            stringOf(payload['text']) ?? '',
            MethodChannelWebViewContentHost.maxConsoleMessageChars,
          ),
          source: stringOf(payload['source']) ?? '',
        );
      case 'httpError':
        final url = uriOf(payload['url']);
        final statusCode = intOf(payload['statusCode']);
        if (url == null || statusCode == null) return null;
        return HttpErrorReceived.fromTrusted(
          webViewId: webViewId,
          url: url,
          statusCode: statusCode,
        );
      case 'networkError':
        return NetworkErrorReceived.fromTrusted(
          webViewId: webViewId,
          url: uriOf(payload['url']),
          code: stringOf(payload['code']) ?? 'webview.loadFailed',
          description: stringOf(payload['description']) ?? '',
        );
      case 'processTerminated':
        return ProcessTerminated.fromTrusted(
          webViewId: webViewId,
          reason: stringOf(payload['reason']) ?? 'crash',
        );
      case 'processUnresponsive':
        return ProcessUnresponsive.fromTrusted(webViewId: webViewId);
      case 'permissionRequested':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return PermissionRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
          resource: stringOf(payload['resource']) ?? '',
          origin: stringOf(payload['origin']) ?? '',
        );
      case 'windowRequested':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return WindowRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
          targetUrl: stringOf(payload['targetUrl']) ?? '',
          windowFeaturesJson: stringOf(payload['windowFeaturesJson']) ?? '{}',
        );
      case 'navigationRequested':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return NavigationRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
          url: stringOf(payload['url']) ?? '',
          isMainFrame: payload['isMainFrame'] == true,
          navigationType: stringOf(payload['navigationType']) ?? '',
          isResponse: payload['isResponse'] == true,
          mimeType: stringOf(payload['mimeType']) ?? '',
          canShowMIMEType: payload['canShowMIMEType'] == true,
          shouldPerformDownload: payload['shouldPerformDownload'] == true,
        );
      case 'fileChooserRequested':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return FileChooserRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
          acceptTypesJson: stringOf(payload['acceptTypesJson']) ?? '[]',
          allowsMultiple: payload['allowsMultiple'] == true,
        );
      case 'fullscreenChanged':
        return FullscreenChanged.fromTrusted(
          webViewId: webViewId,
          isFullscreen: payload['isFullscreen'] == true,
        );
      case 'downloadRequested':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return DownloadRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
          url: stringOf(payload['url']) ?? '',
          mimeType: stringOf(payload['mimeType']) ?? '',
          filename: stringOf(payload['filename']) ?? '',
          disposition: stringOf(payload['disposition']) ?? 'attachment',
        );
      case 'downloadProgress':
        final downloadId = payload['downloadId'];
        if (downloadId is! String) return null;
        return DownloadProgressChanged.fromTrusted(
          webViewId: webViewId,
          downloadId: downloadId,
          receivedBytes: intOf(payload['receivedBytes']) ?? 0,
          totalBytes: intOf(payload['totalBytes']) ?? 0,
          done: payload['done'] == true,
        );
      case 'contextMenuRequested':
        final requestId = payload['requestId'];
        if (requestId is! String) return null;
        return ContextMenuRequested.fromTrusted(
          webViewId: webViewId,
          requestId: requestId,
          linkUrl: stringOf(payload['linkUrl']) ?? '',
          imageUrl: stringOf(payload['imageUrl']) ?? '',
          selectionText: stringOf(payload['selectionText']) ?? '',
          isEditable: payload['isEditable'] == true,
          pageUrl: stringOf(payload['pageUrl']) ?? '',
        );
      case 'contextMenuEntrySelected':
        final entryId = payload['entryId'];
        if (entryId is! String) return null;
        return ContextMenuEntrySelected.fromTrusted(
          webViewId: webViewId,
          entryId: entryId,
        );
      case 'httpAuthRequested':
        final challengeId = payload['challengeId'];
        if (challengeId is! String) return null;
        return HttpAuthRequested.fromTrusted(
          webViewId: webViewId,
          challengeId: challengeId,
          host: stringOf(payload['host']) ?? '',
          realm: stringOf(payload['realm']) ?? '',
          scheme: stringOf(payload['scheme']) ?? '',
          previousFailure: payload['previousFailure'] == true,
        );
      case 'clientCertRequested':
        final challengeId = payload['challengeId'];
        if (challengeId is! String) return null;
        return ClientCertRequested.fromTrusted(
          webViewId: webViewId,
          challengeId: challengeId,
          protectedSpace: stringOf(payload['protectedSpace']) ?? '',
          certificateAuthoritiesJson:
              stringOf(payload['certificateAuthoritiesJson']) ?? '[]',
        );
      case 'serverTrustRequested':
        final challengeId = payload['challengeId'];
        if (challengeId is! String) return null;
        return ServerTrustRequested.fromTrusted(
          webViewId: webViewId,
          challengeId: challengeId,
          protectedSpace: stringOf(payload['protectedSpace']) ?? '',
          certificateJson: stringOf(payload['certificateJson']) ?? '{}',
        );
      case 'sslErrorOccurred':
        final challengeId = payload['challengeId'];
        if (challengeId is! String) return null;
        return SslErrorOccurred.fromTrusted(
          webViewId: webViewId,
          challengeId: challengeId,
          url: stringOf(payload['url']) ?? '',
          certificateJson: stringOf(payload['certificateJson']) ?? '{}',
        );
      case 'safeBrowsingHitOccurred':
        final challengeId = payload['challengeId'];
        if (challengeId is! String) return null;
        return SafeBrowsingHitOccurred.fromTrusted(
          webViewId: webViewId,
          challengeId: challengeId,
          threatenedUrl: stringOf(payload['threatenedUrl']) ?? '',
          threatType: stringOf(payload['threatType']) ?? '',
        );
      default:
        return null;
    }
  }

  /// Decodes one native print-job state report.
  PrintJobState? _printStateFrom(Object? raw) {
    final map = raw is Map
        ? raw.cast<Object?, Object?>()
        : const <Object?, Object?>{};
    switch (map['state'] ?? raw) {
      case 'queued':
        return PrintJobQueued();
      case 'printing':
        return PrintJobPrinting();
      case 'completed':
        return PrintJobCompleted();
      case 'failed':
        final code = map['code'];
        final message = map['message'];
        return PrintJobFailed.fromTrusted(
          code: code is String ? code : 'webview.unknown',
          message: message is String ? message : 'The print job failed',
        );
    }
    return null;
  }

  /// Decodes one native media-capture state report.
  MediaCaptureState? _mediaStateFrom(Map<Object?, Object?> payload) {
    final camera = payload['camera'] == true;
    final microphone = payload['microphone'] == true;
    switch (payload['state']) {
      case 'started':
        return MediaCaptureStarted.fromTrusted(
          camera: camera,
          microphone: microphone,
        );
      case 'stopped':
        return MediaCaptureStopped.fromTrusted(
          camera: camera,
          microphone: microphone,
        );
      case 'failed':
        final code = payload['code'];
        final message = payload['message'];
        return MediaCaptureFailed.fromTrusted(
          code: code is String ? code : 'webview.unknown',
          message: message is String ? message : 'The capture failed',
        );
    }
    return null;
  }
}

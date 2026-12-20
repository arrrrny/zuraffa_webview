part of 'method_channel_webview_content_host.dart';

mixin _ChannelDelegatesAndMedia on _MethodChannelHostCore {
  @override
  Future<Result<void, AppFailure>> respondToPasskey(
    String webViewId,
    String requestId,
    Map<String, Object?> result,
  ) => _void('respondToPasskey', {
    'webViewId': webViewId,
    'requestId': requestId,
    'result': result,
  });

  @override
  Future<Result<void, AppFailure>> respondToNotificationPermission(
    String webViewId,
    String requestId,
    String permission,
  ) => _void('respondToNotificationPermission', {
    'webViewId': webViewId,
    'requestId': requestId,
    'permission': permission,
  });

  @override
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  ) => _void('respondToJavaScriptDialog', {
    'webViewId': webViewId,
    'requestId': requestId,
    'accepted': response.accepted,
    'text': response.text,
  });

  @override
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  ) => _void('respondToPermission', {
    'webViewId': webViewId,
    'requestId': requestId,
    'granted': granted,
  });

  @override
  Future<Result<String?, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  ) async {
    final result = await _invoke('respondToWindow', {
      'webViewId': webViewId,
      'requestId': requestId,
      'allow': allow,
    });
    if (result.isErr) return Result.err(result.errorOrNull!);
    final value = result.valueOrNull;
    return Result.ok(value is String && value.isNotEmpty ? value : null);
  }

  @override
  Future<Result<void, AppFailure>> respondToNavigation(
    String webViewId,
    String requestId,
    bool allow, {
    bool download = false,
  }) => _void('respondToNavigation', {
    'webViewId': webViewId,
    'requestId': requestId,
    'allow': allow,
    'download': download,
  });

  @override
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  ) => _void('respondToFileChooser', {
    'webViewId': webViewId,
    'requestId': requestId,
    'paths': paths,
  });

  @override
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow,
    String? destinationPath,
  ) => _void('respondToDownload', {
    'webViewId': webViewId,
    'requestId': requestId,
    'allow': allow,
    'destinationPath': destinationPath,
  });

  @override
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  ) => _void('respondToContextMenu', {
    'webViewId': webViewId,
    'requestId': requestId,
  });

  @override
  Future<Result<void, AppFailure>> addContentBlockerRules(
    String webViewId,
    List<ContentBlockerRule> rules,
  ) => _void('addContentBlockerRules', {
    'webViewId': webViewId,
    'rules': [
      for (final rule in rules)
        {
          'identifier': rule.identifier,
          'triggerJson': rule.triggerJson,
          'actionJson': rule.actionJson,
        },
    ],
  });

  @override
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    String webViewId,
    List<String> identifiers,
  ) => _void('removeContentBlockerRules', {
    'webViewId': webViewId,
    'identifiers': identifiers,
  });

  @override
  Future<Result<void, AppFailure>> respondToAuthChallenge(
    String webViewId,
    String challengeId,
    Map<String, Object?> response,
  ) => _void('respondToAuthChallenge', {
    'webViewId': webViewId,
    'challengeId': challengeId,
    'response': response,
  });

  @override
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  ) => _void('showNotification', {
    'webViewId': webViewId,
    'notification': {
      'id': notification.id,
      'title': notification.title,
      'body': notification.body,
      'dataJson': notification.dataJson,
    },
  });

  @override
  Future<Result<void, AppFailure>> setPullToRefresh(
    String webViewId,
    bool enabled,
  ) => _void('setPullToRefresh', {'webViewId': webViewId, 'enabled': enabled});

  @override
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles(
    String webViewId,
  ) async {
    final result = await _invoke('takeDroppedFiles', {'webViewId': webViewId});
    if (result.isErr) return Result.err(result.errorOrNull!);
    final raw = result.valueOrNull;
    final files = <DroppedFile>[];
    if (raw is List) {
      for (final entry in raw) {
        if (entry is! Map) continue;
        final map = entry.cast<Object?, Object?>();
        final path = map['path'];
        if (path is! String || path.isEmpty) continue;
        final mime = map['mimeType'];
        files.add(
          DroppedFile.fromTrusted(
            path: path,
            mimeType: mime is String ? mime : '',
          ),
        );
      }
    }
    return Result.ok(files);
  }

  @override
  Future<Result<void, AppFailure>> setContextMenuEntries(
    String webViewId,
    List<ContextMenuEntry> entries,
  ) => _void('setContextMenuEntries', {
    'webViewId': webViewId,
    'entries': [
      for (final entry in entries) {'id': entry.id, 'label': entry.label},
    ],
  });

  @override
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId,
    EmbeddedViewSize size,
  ) => _void('reportViewSize', {
    'webViewId': webViewId,
    'width': size.width,
    'height': size.height,
    'devicePixelRatio': size.devicePixelRatio,
  });

  @override
  Future<Result<void, AppFailure>> insertText(String webViewId, String text) =>
      _void('insertText', {'webViewId': webViewId, 'text': text});

  @override
  Future<Result<Object?, AppFailure>> printPage(
    String webViewId,
    String jobName,
    String? frameName,
    String settingsJson,
  ) => _invoke('printPage', {
    'webViewId': webViewId,
    'jobName': jobName,
    'frameName': frameName,
    'settingsJson': settingsJson,
  });

  @override
  Future<Result<Object?, AppFailure>> createPdf(
    String webViewId,
    String optionsJson,
  ) => _invoke('createPdf', {
    'webViewId': webViewId,
    'optionsJson': optionsJson,
  });

  @override
  Future<Result<Object?, AppFailure>> captureScreenshot(
    String webViewId, {
    int? x,
    int? y,
    int? width,
    int? height,
  }) => _invoke('captureScreenshot', {
    'webViewId': webViewId,
    'x': x,
    'y': y,
    'width': width,
    'height': height,
  });

  @override
  Future<Result<Object?, AppFailure>> saveWebArchive(String webViewId) =>
      _invoke('saveWebArchive', {'webViewId': webViewId});

  @override
  Future<Result<void, AppFailure>> openWebArchive(
    String webViewId,
    String base64Data,
    String mimeType,
  ) => _void('openWebArchive', {
    'webViewId': webViewId,
    'data': base64Data,
    'mimeType': mimeType,
  });

  @override
  Future<Result<Object?, AppFailure>> findInPage(
    String webViewId,
    String query,
  ) => _invoke('findInPage', {'webViewId': webViewId, 'query': query});

  @override
  Future<Result<Object?, AppFailure>> findNext(String webViewId) =>
      _invoke('findNext', {'webViewId': webViewId});

  @override
  Future<Result<Object?, AppFailure>> findPrevious(String webViewId) =>
      _invoke('findPrevious', {'webViewId': webViewId});

  @override
  Future<Result<Object?, AppFailure>> clearFind(String webViewId) =>
      _invoke('clearFind', {'webViewId': webViewId});

  @override
  Future<Result<Object?, AppFailure>> stopMediaCapture(String webViewId) =>
      _invoke('stopMediaCapture', {'webViewId': webViewId});
}

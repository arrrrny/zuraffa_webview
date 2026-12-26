part of '../../host_webview_adapter.dart';

extension _HostWebViewDelegatesUI on _HostWebViewAdapterBase {
  // ---- UI respond impls: dialogs, permissions, windows, navigation, file choosers, downloads, context menus, content blockers ----

  Future<Result<void, AppFailure>> _respondToJavaScriptDialogImpl(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  ) => _respondToEvent(
    webViewId,
    requestId,
    'respondToJavaScriptDialog',
    _pendingDialog,
    () => _host.respondToJavaScriptDialog(webViewId, requestId, response),
  );

  Future<Result<void, AppFailure>> _respondToPermissionImpl(
    String webViewId,
    String requestId,
    bool granted,
  ) => _respondToEvent(
    webViewId,
    requestId,
    'respondToPermission',
    _pendingPermission,
    () => _host.respondToPermission(webViewId, requestId, granted),
  );

  Future<Result<WebViewHandle?, AppFailure>> _respondToWindowImpl(
    String webViewId,
    String requestId,
    bool allow,
  ) async {
    final answered = await _respondToEvent<String?>(
      webViewId,
      requestId,
      'respondToWindow',
      _pendingWindow,
      () => _host.respondToWindow(webViewId, requestId, allow),
    );
    if (answered.isErr) return Result.err(answered.errorOrNull!);
    final childId = answered.valueOrNull;
    if (childId == null || childId.isEmpty) return Result.ok(null);
    // The host created a child view for the allowed window: it is live from
    // now on, and its created event replays to the controller the app builds
    // from the returned handle.
    _live.add(childId);
    // The popup shares the opener's native configuration, so it carries the
    // opener's settings record and page bridge under its own id.
    final openerSettings = _settingsById[webViewId] ?? '{}';
    _settingsById[childId] = openerSettings;
    _attachBridge(childId, openerSettings);
    _eventStream(childId).inject(Created.fromTrusted(webViewId: childId));
    return Result.ok(
      WebViewHandle.fromTrusted(
        id: childId,
        settingsReport: _settingsReportById[webViewId],
      ),
    );
  }

  Future<Result<void, AppFailure>> _respondToNavigationImpl(
    String webViewId,
    String requestId,
    bool allow, {
    bool download = false,
  }) => _respondToEvent(
    webViewId,
    requestId,
    'respondToNavigation',
    _pendingNavigation,
    () => _host.respondToNavigation(
      webViewId,
      requestId,
      allow,
      download: download,
    ),
  );

  Future<Result<void, AppFailure>> _respondToFileChooserImpl(
    String webViewId,
    String requestId,
    List<String> paths,
  ) => _respondToEvent(
    webViewId,
    requestId,
    'respondToFileChooser',
    _pendingFileChooser,
    () => _host.respondToFileChooser(webViewId, requestId, paths),
  );

  Future<Result<void, AppFailure>> _respondToDownloadImpl(
    String webViewId,
    String requestId,
    bool allow, {
    String? destinationPath,
  }) {
    return _respondToEvent(
      webViewId,
      requestId,
      'respondToDownload',
      _pendingDownload,
      () {
        if (destinationPath != null && destinationPath.isEmpty) {
          return Future.value(
            Result.err(
              _invalidRequest('A download destination cannot be empty'),
            ),
          );
        }
        return _host.respondToDownload(
          webViewId,
          requestId,
          allow,
          allow ? destinationPath : null,
        );
      },
    );
  }

  Future<Result<void, AppFailure>> _respondToContextMenuImpl(
    String webViewId,
    String requestId,
  ) => _respondToEvent(
    webViewId,
    requestId,
    'respondToContextMenu',
    _pendingContextMenu,
    () => _host.respondToContextMenu(webViewId, requestId),
  );

  Future<Result<void, AppFailure>> _addContentBlockerRulesImpl(
    String webViewId,
    List<ContentBlockerRule> rules,
  ) => _run('addContentBlockerRules', webViewId, () async {
    for (final rule in rules) {
      if (rule.identifier.isEmpty) {
        return Result.err(
          _invalidRequest('A content blocker rule needs an identifier'),
        );
      }
    }
    final result = await _host.addContentBlockerRules(webViewId, rules);
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  });

  Future<Result<void, AppFailure>> _removeContentBlockerRulesImpl(
    String webViewId,
    List<String> identifiers,
  ) => _run('removeContentBlockerRules', webViewId, () async {
    if (identifiers.any((identifier) => identifier.isEmpty)) {
      return Result.err(
        _invalidRequest('A content blocker identifier cannot be empty'),
      );
    }
    final result = await _host.removeContentBlockerRules(
      webViewId,
      identifiers,
    );
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  });

  // ---- notification and host commands ----

  Future<Result<void, AppFailure>> _showNotificationImpl(
    String webViewId,
    WebNotification notification,
  ) {
    if (!_supports('showNotification')) {
      return Future.value(Result.err(_unsupportedFailure('showNotification')));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Future.value(Result.err(problem));
    if (notification.title.isEmpty) {
      return Future.value(
        Result.err(_invalidRequest('A notification needs a title')),
      );
    }
    final permission = _notificationPermissions[webViewId] ?? 'default';
    if (permission != 'granted') {
      return Future.value(
        Result.err(
          AppFailure.policyDenied(
            message: 'Notification permission is $permission',
            code: 'webview.notificationDenied',
          ),
        ),
      );
    }
    return _host.showNotification(webViewId, notification).then((shown) {
      // Shown again means clickable again: release the click dedupe id.
      if (shown.isOk) _deliveredClicks[webViewId]?.remove(notification.id);
      return shown;
    });
  }

  Future<Result<void, AppFailure>> _setPullToRefreshImpl(
    String webViewId,
    bool enabled,
  ) => _run('setPullToRefresh', webViewId, () async {
    final result = await _host.setPullToRefresh(webViewId, enabled);
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  });

  Future<Result<List<DroppedFile>, AppFailure>> _takeDroppedFilesImpl(
    String webViewId,
  ) => _run('takeDroppedFiles', webViewId, () async {
    final result = await _host.takeDroppedFiles(webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    final files = <DroppedFile>[];
    for (final file in result.valueOrNull!) {
      if (file.path.isEmpty) continue;
      files.add(file);
    }
    return Result.ok(List<DroppedFile>.unmodifiable(files));
  });

  Future<Result<void, AppFailure>> _setContextMenuEntriesImpl(
    String webViewId,
    List<({String id, String label})> entries,
  ) => _run('setContextMenuEntries', webViewId, () async {
    final ids = <String>{};
    for (final entry in entries) {
      if (entry.id.isEmpty || entry.label.isEmpty) {
        return Result.err(
          _invalidRequest('a context-menu entry needs an id and a label'),
        );
      }
      if (!ids.add(entry.id)) {
        return Result.err(
          AppFailure.conflict(
            message: 'Duplicate context-menu entry ${entry.id}',
            code: 'webview.conflict',
          ),
        );
      }
    }
    final result = await _host.setContextMenuEntries(webViewId, [
      for (final entry in entries)
        ContextMenuEntry.fromTrusted(id: entry.id, label: entry.label),
    ]);
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  });

  Future<Result<void, AppFailure>> _reportViewSizeImpl(
    String webViewId, {
    required int width,
    required int height,
    required double devicePixelRatio,
  }) => _run('reportViewSize', webViewId, () async {
    if (width < 0 || height < 0) {
      return Result.err(_invalidRequest('a view size cannot be negative'));
    }
    if (!devicePixelRatio.isFinite || devicePixelRatio <= 0) {
      return Result.err(
        _invalidRequest('devicePixelRatio must be a positive number'),
      );
    }
    final result = await _host.reportViewSize(
      webViewId,
      EmbeddedViewSize.fromTrusted(
        width: width,
        height: height,
        devicePixelRatio: devicePixelRatio,
      ),
    );
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  });

  Future<Result<void, AppFailure>> _insertTextImpl(
    String webViewId,
    String text,
  ) {
    if (text.isEmpty) return Future.value(Result.ok(null));
    return _run('insertText', webViewId, () async {
      final result = await _host.insertText(webViewId, text);
      return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
    });
  }
}

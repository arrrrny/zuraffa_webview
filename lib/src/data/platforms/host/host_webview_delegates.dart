part of '../host_webview_adapter.dart';

const String _pendingDialog = 'dialog';
const String _pendingPermission = 'permission';
const String _pendingWindow = 'window';
const String _pendingNavigation = 'navigation';
const String _pendingFileChooser = 'fileChooser';
const String _pendingDownload = 'download';
const String _pendingContextMenu = 'contextMenu';

/// The secure answer to an unanswered challenge: cancel or block (FR-008).
const Map<_AuthChallengeKind, Map<String, Object?>> _secureDefaults =
    <_AuthChallengeKind, Map<String, Object?>>{
      _AuthChallengeKind.httpAuth: <String, Object?>{
        'kind': 'httpAuth',
        'status': 'cancelled',
      },
      _AuthChallengeKind.clientCert: <String, Object?>{
        'kind': 'clientCert',
        'status': 'cancelled',
      },
      _AuthChallengeKind.serverTrust: <String, Object?>{
        'kind': 'serverTrust',
        'status': 'rejected',
      },
      _AuthChallengeKind.sslError: <String, Object?>{
        'kind': 'sslError',
        'status': 'cancelled',
      },
      _AuthChallengeKind.safeBrowsing: <String, Object?>{
        'kind': 'safeBrowsing',
        'status': 'blocked',
      },
    };

extension _HostWebViewDelegates on HostWebViewAdapter {
  // ---- UI delegates, dialogs, challenges and pending events ----

  /// Remembers [requestId] as answerable and arms its default-answer timer.
  ///
  /// A request the app never answers is answered with the documented default
  /// when [_responseTimeout] elapses, so the page never hangs (FR-002,
  /// SC-002).
  void _rememberEvent(
    String webViewId,
    String requestId,
    String kind, {
    bool allowDefault = true,
    bool downloadDefault = false,
    Duration? timeout,
  }) {
    final pending = _pendingEvents[webViewId] ??= <String, _PendingEvent>{};
    // A duplicate request id replaces the entry: disarm the timer it would
    // otherwise leave armed for the full timeout.
    pending[requestId]?.timer?.cancel();
    final entry = _PendingEvent(
      kind,
      allowDefault: allowDefault,
      downloadDefault: downloadDefault,
    );
    entry.timer = _timerFactory(timeout ?? _responseTimeout, () {
      if (pending[requestId] != entry) return;
      unawaited(_answerDefault(webViewId, requestId, entry));
    });
    pending[requestId] = entry;
  }

  /// Answers [requestId] with the documented default of its pending entry.
  Future<void> _answerDefault(
    String webViewId,
    String requestId,
    _PendingEvent entry,
  ) async {
    final pending = _pendingEvents[webViewId];
    if (pending?[requestId] != entry) return;
    entry.timer?.cancel();
    pending!.remove(requestId);
    await _respondDefault(webViewId, requestId, entry);
  }

  /// Answers every pending request of a disposing view with its default
  /// (FR-014) before the host is released.
  Future<void> _answerPendingEvents(String webViewId) async {
    final pending = _pendingEvents[webViewId];
    if (pending == null) return;
    for (final requestId in pending.keys.toList()) {
      final entry = pending[requestId];
      if (entry == null) continue;
      entry.timer?.cancel();
      pending.remove(requestId);
      await _respondDefault(webViewId, requestId, entry);
    }
    _pendingEvents.remove(webViewId);
  }

  /// Sends the documented default answer for one pending request.
  Future<void> _respondDefault(
    String webViewId,
    String requestId,
    _PendingEvent entry,
  ) async {
    switch (entry.kind) {
      case _pendingDialog:
        await _host.respondToJavaScriptDialog(
          webViewId,
          requestId,
          JavaScriptDialogResponse.fromTrusted(accepted: false, text: null),
        );
      case _pendingPermission:
        await _host.respondToPermission(webViewId, requestId, false);
      case _pendingWindow:
        await _host.respondToWindow(webViewId, requestId, false);
      case _pendingNavigation:
        // The engine's own decision: a showable response loads, anything
        // else downloads, and a download action stays a download.
        await _host.respondToNavigation(
          webViewId,
          requestId,
          entry.allowDefault,
          download: entry.downloadDefault,
        );
      case _pendingFileChooser:
        await _host.respondToFileChooser(
          webViewId,
          requestId,
          const <String>[],
        );
      case _pendingDownload:
        await _host.respondToDownload(webViewId, requestId, false, null);
      case _pendingContextMenu:
        await _host.respondToContextMenu(webViewId, requestId);
    }
  }

  /// Records [challengeId] as answerable for [webViewId] under [kind].
  ///
  /// Returns whether it is new: an id already waiting is a duplicate and is
  /// dropped (FR-010).
  bool _trackChallenge(
    String webViewId,
    String challengeId,
    _AuthChallengeKind kind,
  ) => _credentialChallenges.track(
    webViewId,
    CredentialChallengeRegistry.authFamily,
    challengeId,
    kind.name,
  );

  /// Whether a passkey request is well formed: a known ceremony, a relying
  /// party and challenge, and JSON options.
  bool _isValidPasskeyRequest({
    required String requestKind,
    required String relyingParty,
    required String challenge,
    required String optionsJson,
  }) {
    if (requestKind != 'create' && requestKind != 'get') return false;
    if (relyingParty.isEmpty || challenge.isEmpty) return false;
    return _jsonObjectOf(optionsJson) != null;
  }

  Future<Result<void, AppFailure>> _respondToPasskeyImpl(
    String webViewId,
    String requestId,
    PasskeyResult result,
  ) async {
    if (!capabilities.supportedOperations.contains('respondToPasskey')) {
      return Result.err(_unsupportedFailure('respondToPasskey'));
    }
    if (!_live.contains(webViewId)) return Result.err(_disposedFailure());
    if (requestId.isEmpty ||
        !_credentialChallenges.contains(
          webViewId,
          CredentialChallengeRegistry.passkeyFamily,
          requestId,
        )) {
      return Result.err(_invalidRequest('Unknown passkey request'));
    }
    final Map<String, Object?> encoded;
    switch (result) {
      case PasskeyCredential(:final credentialJson):
        if (_jsonObjectOf(credentialJson) == null) {
          return Result.err(
            _invalidRequest('The passkey credential is not a JSON object'),
          );
        }
        encoded = <String, Object?>{
          'status': 'credential',
          'credentialJson': credentialJson,
        };
      case PasskeyCancelled():
        encoded = <String, Object?>{'status': 'cancelled'};
      case PasskeyFailed(:final code, :final message):
        if (code.isEmpty) {
          return Result.err(_invalidRequest('The passkey failure has no code'));
        }
        encoded = <String, Object?>{
          'status': 'failed',
          'code': code,
          'message': message,
        };
    }
    final sent = await _host.respondToPasskey(webViewId, requestId, encoded);
    if (sent.isOk) {
      _credentialChallenges.remove(
        webViewId,
        CredentialChallengeRegistry.passkeyFamily,
        requestId,
      );
    }
    return sent;
  }

  Future<Result<void, AppFailure>> _respondToNotificationPermissionImpl(
    String webViewId,
    String requestId,
    NotificationPermission permission,
  ) async {
    if (!capabilities.supportedOperations.contains(
      'respondToNotificationPermission',
    )) {
      return Result.err(_unsupportedFailure('respondToNotificationPermission'));
    }
    if (!_live.contains(webViewId)) return Result.err(_disposedFailure());
    final pending = _pendingPermissionRequests[webViewId];
    if (requestId.isEmpty || pending == null || !pending.contains(requestId)) {
      return Result.err(_invalidRequest('Unknown notification request'));
    }
    final status = switch (permission) {
      NotificationGranted() => 'granted',
      NotificationDenied() => 'denied',
      NotificationDefault() => 'default',
    };
    final sent = await _host.respondToNotificationPermission(
      webViewId,
      requestId,
      status,
    );
    if (sent.isErr) return sent;
    pending.remove(requestId);
    // The decision persists for the session (SC-003), recorded only once the
    // host confirmed it.
    _notificationPermissions[webViewId] = status;
    return sent;
  }

  /// Answers one pending request of [webViewId] exactly once (FR-013).
  Future<Result<T, AppFailure>> _respondToEvent<T>(
    String webViewId,
    String requestId,
    String capability,
    String kind,
    Future<Result<T, AppFailure>> Function() send,
  ) async {
    if (!_supports(capability)) {
      return Result.err(_unsupportedFailure(capability));
    }
    if (!_live.contains(webViewId)) return Result.err(_disposedFailure());
    final pending = _pendingEvents[webViewId];
    final entry = pending?[requestId];
    if (requestId.isEmpty || entry == null || entry.kind != kind) {
      return Result.err(_invalidRequest('Unknown $kind request'));
    }
    final sent = await send();
    if (sent.isOk) {
      entry.timer?.cancel();
      pending!.remove(requestId);
    }
    return sent;
  }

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

  Future<Result<void, AppFailure>> _respondToAuthChallengeImpl(
    String webViewId,
    String challengeId,
    AuthChallengeResponse response,
  ) => _run('respondToAuthChallenge', webViewId, () async {
    if (challengeId.isEmpty) {
      return Result.err(_invalidRequest('A challenge id is required'));
    }
    final kindName = _credentialChallenges.kindOf(
      webViewId,
      CredentialChallengeRegistry.authFamily,
      challengeId,
    );
    if (kindName == null) return Result.err(_staleChallengeFailure());
    final kind = _AuthChallengeKind.values.asNameMap()[kindName];
    if (kind == null) return Result.err(_staleChallengeFailure());
    final encoded = _encodeAuthResponse(kind, response);
    if (encoded == null) {
      return Result.err(
        _invalidRequest('The response does not answer challenge $challengeId'),
      );
    }
    final sent = await _host.respondToAuthChallenge(
      webViewId,
      challengeId,
      encoded,
    );
    if (sent.isOk) {
      _credentialChallenges.remove(
        webViewId,
        CredentialChallengeRegistry.authFamily,
        challengeId,
      );
    }
    return sent;
  });

  /// The wire form of [response] for a [kind] challenge.
  ///
  /// Null when [response] does not belong to that challenge kind or omits a
  /// field the host needs (FR-002, FR-004..FR-007). Credentials are carried
  /// only here, on the command path, never in an event or a failure (FR-011).
  Map<String, Object?>? _encodeAuthResponse(
    _AuthChallengeKind kind,
    AuthChallengeResponse response,
  ) {
    switch (kind) {
      case _AuthChallengeKind.httpAuth:
        switch (response) {
          case HttpAuthProvided(:final username, :final password):
            if (username.isEmpty) return null;
            return <String, Object?>{
              'kind': 'httpAuth',
              'status': 'provided',
              'username': username,
              'password': password,
            };
          case HttpAuthCancelled():
            return <String, Object?>{'kind': 'httpAuth', 'status': 'cancelled'};
          default:
            return null;
        }
      case _AuthChallengeKind.clientCert:
        switch (response) {
          case ClientCertProvided(:final certificateChainJson, :final keyJson):
            if (!_isJson(certificateChainJson)) return null;
            if (keyJson != null && keyJson.isEmpty) return null;
            return <String, Object?>{
              'kind': 'clientCert',
              'status': 'provided',
              'certificateChainJson': certificateChainJson,
              'keyJson': ?keyJson,
            };
          case ClientCertCancelled():
            return <String, Object?>{
              'kind': 'clientCert',
              'status': 'cancelled',
            };
          default:
            return null;
        }
      case _AuthChallengeKind.serverTrust:
        switch (response) {
          case ServerTrustAccepted():
            return <String, Object?>{
              'kind': 'serverTrust',
              'status': 'accepted',
            };
          case ServerTrustRejected():
            return <String, Object?>{
              'kind': 'serverTrust',
              'status': 'rejected',
            };
          default:
            return null;
        }
      case _AuthChallengeKind.sslError:
        switch (response) {
          case SslErrorProceeded():
            return <String, Object?>{'kind': 'sslError', 'status': 'proceeded'};
          case SslErrorCancelled():
            return <String, Object?>{'kind': 'sslError', 'status': 'cancelled'};
          default:
            return null;
        }
      case _AuthChallengeKind.safeBrowsing:
        switch (response) {
          case SafeBrowsingAllowed():
            return <String, Object?>{
              'kind': 'safeBrowsing',
              'status': 'allowed',
            };
          case SafeBrowsingBlocked():
            return <String, Object?>{
              'kind': 'safeBrowsing',
              'status': 'blocked',
            };
          default:
            return null;
        }
    }
  }

  AppFailure _staleChallengeFailure() => AppFailure.conflict(
    message: 'The challenge is stale or already answered',
    code: 'webview.staleChallenge',
  );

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

/// The authentication challenge kinds the adapter tracks.
///
/// The response a challenge accepts is decided by its kind, so the kind is
/// carried from delivery to answer.
enum _AuthChallengeKind {
  httpAuth,
  clientCert,
  serverTrust,
  sslError,
  safeBrowsing,
}

/// One request event waiting for the app's answer.
///
/// The adapter keeps these so it can answer exactly once (FR-013), apply the
/// documented default when the app stays silent (FR-002), and answer every
/// outstanding request before a dispose (FR-014).
final class _PendingEvent {
  _PendingEvent(
    this.kind, {
    this.allowDefault = true,
    this.downloadDefault = false,
  });

  /// The documented kind: `dialog`, `permission`, `window`, `navigation`,
  /// `fileChooser`, `download` or `contextMenu`.
  final String kind;

  /// The navigation default: keep the navigation unless the engine could not
  /// show the response, and download when it could not.
  final bool allowDefault;
  final bool downloadDefault;

  /// The default-answer timer, armed when the event is accepted.
  Timer? timer;
}

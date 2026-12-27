part of '../host_webview_adapter.dart';

extension _HostWebViewBridge on _HostWebViewAdapterBase {
  // ---- JavaScript, injection, bridge, messaging and capture ----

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

  /// Parses [raw] as a JSON object, or null when it is anything else.
  Map<String, Object?>? _jsonObjectOf(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) return decoded.cast<String, Object?>();
    } on FormatException {
      return null;
    }
    return null;
  }

  Future<Result<JavaScriptResult, AppFailure>> _evaluateJavaScriptImpl(
    EvaluateJavaScriptIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    return _run('evaluateJavaScript', intent.webViewId, () async {
      final result = await _host.evaluateJavaScript(
        intent.webViewId,
        intent.script,
      );
      if (result.isErr) {
        final failure = result.errorOrNull!;
        if (failure.code == 'webview.javascriptException') {
          return Result.ok(
            JavaScriptException.fromTrusted(
              message: failure.message,
              stack: null,
            ),
          );
        }
        return Result.err(failure);
      }
      final value = result.valueOrNull;
      final size = _jsonSize(value);
      if (size != null && size > HostWebViewAdapter.maxJavaScriptResultBytes) {
        return Result.err(
          AppFailure.boundaryViolation(
            message:
                'The script result exceeds ${HostWebViewAdapter.maxJavaScriptResultBytes} bytes',
            violations: const [],
            code: 'webview.resultTooLarge',
          ),
        );
      }
      return Result.ok(mapJavaScriptResult(value));
    });
  }

  /// The UTF-8 size of [value]'s JSON form, or null when it is not encodable.
  int? _jsonSize(Object? value) {
    try {
      return utf8.encode(jsonEncode(value)).length;
    } on Object {
      return null;
    }
  }

  /// Serves the page bridge for [id] when the resolved settings enable it.
  void _attachBridge(String id, String settingsJson) {
    final settings = (jsonDecode(settingsJson) as Map).cast<String, Object?>();
    if (settings['bridgeEnabled'] != true) return;
    final origins = (settings['bridgeAllowedOrigins'] as List? ?? const [])
        .whereType<String>()
        .toList(growable: false);
    final protocol = BridgeProtocol(allowedOrigins: origins);
    _bridgeProtocols[id] = protocol;
    _bridges[id] = BridgeRuntime(host: _host, webViewId: id, protocol: protocol)
      ..attach();
  }

  Future<Result<void, AppFailure>> _setInterceptionRulesImpl(
    String webViewId,
    List<InterceptionRule> rules,
  ) async {
    if (!_supports('setInterceptionRules')) {
      return Result.err(_unsupportedFailure('setInterceptionRules'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    final ids = <String>{};
    for (final rule in rules) {
      if (!ids.add(rule.id)) {
        return Result.err(
          AppFailure.conflict(
            message: 'Duplicate interception rule ${rule.id}',
            code: 'webview.conflict',
          ),
        );
      }
      final action = rule.action;
      if (action is Redirect && Uri.tryParse(action.uri) == null) {
        return Result.err(
          _invalidRequest('a redirect rule has an invalid URI'),
        );
      }
    }
    _interceptors[webViewId] = InterceptionEvaluator(
      rules: rules,
      enabled: rules.isNotEmpty,
    );
    return Result.ok(null);
  }

  Future<Result<void, AppFailure>> _addUserScriptImpl(
    String webViewId,
    UserScript script,
  ) async {
    if (!_supports('addUserScript')) {
      return Result.err(_unsupportedFailure('addUserScript'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    if (script.source.trim().isEmpty) {
      return Result.err(_invalidRequest('a user script needs a source'));
    }
    final registry = _userScripts[webViewId] ??= <String, UserScript>{};
    if (registry.containsKey(script.id)) {
      return Result.err(
        AppFailure.conflict(
          message: 'A script with id ${script.id} is already injected',
          code: 'webview.conflict',
        ),
      );
    }
    registry[script.id] = script;
    return _host.addUserScript(webViewId, script);
  }

  Future<Result<void, AppFailure>> _removeUserScriptImpl(
    String webViewId,
    String scriptId,
  ) async {
    if (!_supports('removeUserScript')) {
      return Result.err(_unsupportedFailure('removeUserScript'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    _userScripts[webViewId]?.remove(scriptId);
    return _host.removeUserScript(webViewId, scriptId);
  }

  Future<Result<List<UserScript>, AppFailure>> _userScriptsImpl(
    String webViewId,
  ) async {
    if (!_supports('userScripts')) {
      return Result.err(_unsupportedFailure('userScripts'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    return Result.ok(
      List<UserScript>.unmodifiable(
        (_userScripts[webViewId] ?? const <String, UserScript>{}).values,
      ),
    );
  }

  Future<Result<void, AppFailure>> _registerBridgeHandlerImpl(
    String webViewId,
    String handler,
    Future<String> Function(String payloadJson) callback,
  ) async {
    if (!_supports('registerBridgeHandler')) {
      return Result.err(_unsupportedFailure('registerBridgeHandler'));
    }
    final protocol = _bridgeProtocols[webViewId];
    if (protocol == null) {
      return Result.err(_unsupportedFailure('registerBridgeHandler'));
    }
    return protocol.registerHandler(
      handler,
      (message) => callback(message.payloadJson),
    );
  }

  Future<Result<void, AppFailure>> _unregisterBridgeHandlerImpl(
    String webViewId,
    String handler,
  ) async {
    if (!_supports('unregisterBridgeHandler')) {
      return Result.err(_unsupportedFailure('unregisterBridgeHandler'));
    }
    final protocol = _bridgeProtocols[webViewId];
    if (protocol == null) {
      return Result.err(_unsupportedFailure('unregisterBridgeHandler'));
    }
    return protocol.unregisterHandler(handler);
  }

  Future<Result<void, AppFailure>> _sendBridgeMessageImpl(
    String webViewId,
    String handler,
    String payloadJson,
  ) async {
    if (!_supports('sendBridgeMessage')) {
      return Result.err(_unsupportedFailure('sendBridgeMessage'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    return _host.sendBridgeMessage(webViewId, handler, payloadJson);
  }

  Future<Result<void, AppFailure>> _injectStyleImpl(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  }) {
    if (!_supports('injectStyle')) {
      return Future.value(Result.err(_unsupportedFailure('injectStyle')));
    }
    return _installInjection(webViewId, content, injectionTime, style: true);
  }

  Future<Result<void, AppFailure>> _injectJavaScriptImpl(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  }) {
    if (!_supports('injectJavaScript')) {
      return Future.value(Result.err(_unsupportedFailure('injectJavaScript')));
    }
    return _installInjection(webViewId, content, injectionTime, style: false);
  }

  /// Resolves [content] and installs it as one user script.
  Future<Result<void, AppFailure>> _installInjection(
    String webViewId,
    InjectionContent content,
    ScriptInjectionTime injectionTime, {
    required bool style,
  }) async {
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    final resolved = await _injection.resolve(content);
    if (resolved.isErr) return Result.err(resolved.errorOrNull!);
    return addUserScript(
      webViewId,
      UserScript.fromTrusted(
        id: '${style ? 'style' : 'script'}-${_nextInjectionId++}',
        source: style
            ? composeStyleInjection(resolved.valueOrNull!)
            : resolved.valueOrNull!,
        injectionTime: injectionTime,
        allowList: const <String>[],
        blockList: const <String>[],
        forMainFrameOnly: true,
      ),
    );
  }

  Future<Result<void, AppFailure>> _addUserScriptGroupImpl(
    String webViewId,
    UserScriptGroup group,
  ) async {
    if (!_supports('addUserScriptGroup')) {
      return Future.value(
        Result.err(_unsupportedFailure('addUserScriptGroup')),
      );
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    final groups = _scriptGroups[webViewId] ??= <String, List<String>>{};
    if (groups.containsKey(group.id)) {
      return Result.err(
        AppFailure.conflict(
          message: 'A script group with id ${group.id} is already injected',
          code: 'webview.conflict',
        ),
      );
    }
    final installed = <String>[];
    Future<Result<void, AppFailure>> install(
      InjectionContent content,
      int index, {
      required bool style,
    }) async {
      final resolved = await _injection.resolve(content);
      if (resolved.isErr) return Result.err(resolved.errorOrNull!);
      final id = '${group.id}:${style ? 'css' : 'js'}:$index';
      final added = await addUserScript(
        webViewId,
        UserScript.fromTrusted(
          id: id,
          source: style
              ? composeStyleInjection(resolved.valueOrNull!)
              : resolved.valueOrNull!,
          injectionTime: group.injectionTime,
          allowList: const <String>[],
          blockList: const <String>[],
          forMainFrameOnly: group.forMainFrameOnly,
        ),
      );
      if (added.isOk) installed.add(id);
      return added;
    }

    for (var index = 0; index < group.scripts.length; index++) {
      final result = await install(group.scripts[index], index, style: false);
      if (result.isErr) {
        final remaining = await _rollbackGroup(webViewId, installed);
        if (remaining.isNotEmpty) groups[group.id] = remaining;
        return result;
      }
    }
    for (var index = 0; index < group.styles.length; index++) {
      final result = await install(group.styles[index], index, style: true);
      if (result.isErr) {
        final remaining = await _rollbackGroup(webViewId, installed);
        if (remaining.isNotEmpty) groups[group.id] = remaining;
        return result;
      }
    }
    groups[group.id] = installed;
    return Result.ok(null);
  }

  /// Removes [installed] and returns the ids that could not be removed, so
  /// the caller can keep them reachable through their group id.
  Future<List<String>> _rollbackGroup(
    String webViewId,
    List<String> installed,
  ) async {
    final remaining = <String>[];
    for (final id in installed) {
      final removed = await removeUserScript(webViewId, id);
      if (removed.isErr) remaining.add(id);
    }
    return remaining;
  }

  Future<Result<void, AppFailure>> _removeUserScriptGroupImpl(
    String webViewId,
    String groupId,
  ) async {
    if (!_supports('removeUserScriptGroup')) {
      return Future.value(
        Result.err(_unsupportedFailure('removeUserScriptGroup')),
      );
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    final groups = _scriptGroups[webViewId];
    final ids = groups?[groupId];
    if (ids == null) {
      return Result.err(
        AppFailure.notFound(
          message: 'No script group named $groupId',
          code: 'webview.notFound',
        ),
      );
    }
    final remaining = <String>[];
    AppFailure? failure;
    for (final id in ids) {
      final removed = await removeUserScript(webViewId, id);
      if (removed.isErr) {
        remaining.add(id);
        failure ??= removed.errorOrNull;
      }
    }
    if (remaining.isEmpty) {
      groups?.remove(groupId);
    } else {
      // Keep the members that are still injected natively reachable.
      groups?[groupId] = remaining;
    }
    return failure == null ? Result.ok(null) : Result.err(failure);
  }

  Future<Result<WebMessageChannel, AppFailure>> _createWebMessageChannelImpl(
    String webViewId,
  ) async {
    if (!_supports('createWebMessageChannel')) {
      return Result.err(_unsupportedFailure('createWebMessageChannel'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    final created = await _host.createMessageChannel(webViewId);
    if (created.isErr) return Result.err(created.errorOrNull!);
    final id = created.valueOrNull!;
    (_messageChannels[webViewId] ??= <String>{}).add(id);
    return Result.ok(
      WebMessageChannel.fromTrusted(id: id, webViewId: webViewId),
    );
  }

  Future<Result<void, AppFailure>> _postWebMessageImpl(
    String webViewId,
    String channelId,
    String dataJson,
  ) async {
    if (!_supports('postWebMessage')) {
      return Future.value(Result.err(_unsupportedFailure('postWebMessage')));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    if (!(_messageChannels[webViewId]?.contains(channelId) ?? false)) {
      return Result.err(_channelClosed());
    }
    if (!_isJson(dataJson)) {
      return Result.err(_invalidRequest('dataJson is not valid JSON'));
    }
    return _host.postWebMessage(webViewId, channelId, dataJson);
  }

  Future<Result<void, AppFailure>> _closeWebMessageChannelImpl(
    String webViewId,
    String channelId,
  ) async {
    if (!_supports('closeWebMessageChannel')) {
      return Future.value(
        Result.err(_unsupportedFailure('closeWebMessageChannel')),
      );
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    if (!(_messageChannels[webViewId]?.remove(channelId) ?? false)) {
      return Result.err(_channelClosed());
    }
    final closed = await _host.closeMessageChannel(webViewId, channelId);
    if (closed.isErr && _live.contains(webViewId)) {
      // The port contract removes before closing, but a failed native close
      // leaves the channel delivering page messages: restore it so posting is
      // not refused on a channel that is still open.
      _messageChannels[webViewId]?.add(channelId);
    }
    return closed;
  }

  AppFailure _channelClosed() => AppFailure.conflict(
    message: 'The message channel is closed',
    code: 'webview.channelClosed',
  );

  bool _isJson(String raw) {
    try {
      jsonDecode(raw);
      return true;
    } on FormatException {
      return false;
    }
  }
}

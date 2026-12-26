part of '../host_webview_adapter.dart';

/// Bridge, injection and messaging operations on the host adapter: evaluating
/// JavaScript, installing injections and interception rules, registering and
/// sending bridge-handler messages, and creating/posting/closing web-message
/// channels.
extension _HostWebViewBridge on HostWebViewAdapter {
  // ---- JavaScript, injection, bridge, messaging and capture ----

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

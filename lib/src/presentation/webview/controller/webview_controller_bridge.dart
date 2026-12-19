part of '../webview_controller.dart';

/// Bridge facet: JavaScript evaluation, user scripts, message channels,
/// capture logs and content blockers.
base mixin _WebViewControllerBridge {
  WebViewHandle get handle;
  WebViewPlatformPort get _port;
  ZfaContext get _context;
  Result<T, AppFailure>? _refuseIfDisposed<T>();
  StreamController<WebMessage> get _webMessages;
  Set<String> get _openChannels;

  /// Messages posted by the page on an open channel (FR-013).
  ///
  /// The stream closes when the controller is disposed (FR-014).
  Stream<WebMessage> get webMessages => _webMessages.stream;

  /// Evaluates [script] in the page and returns the typed result.
  ///
  /// The script's completion value is awaited; when it is a function it is
  /// invoked with [arguments]. A thrown error comes back as the typed
  /// exception leaf carrying the JS message and stack (FR-002), never as a
  /// crash.
  Future<Result<JavaScriptResult, AppFailure>> evaluateJavaScript({
    required String script,
    List<Object?> arguments = const <Object?>[],
  }) {
    final refusal = _refuseIfDisposed<JavaScriptResult>();
    if (refusal != null) return Future.value(refusal);
    final String argumentsJson;
    try {
      argumentsJson = jsonEncode(arguments);
    } on JsonUnsupportedObjectError {
      return Future.value(
        Result.err(
          AppFailure.unexpected(
            message: 'arguments are not JSON-serializable',
            code: 'webview.invalidRequest',
          ),
        ),
      );
    }
    if (utf8.encode(argumentsJson).length > maxEvaluationArgumentBytes) {
      return Future.value(
        Result.err(
          AppFailure.boundaryViolation(
            message: 'The arguments exceed $maxEvaluationArgumentBytes bytes',
            violations: const [],
            code: 'webview.argumentsTooLarge',
          ),
        ),
      );
    }
    return EvaluateJavaScriptUseCase(_port).call(
      EvaluateJavaScriptIntent(
        webViewId: handle.id,
        script: composeJavaScriptEvaluation(
          script,
          argumentsJson: argumentsJson,
        ),
      ),
      _context,
    );
  }

  /// Registers [onCall] as the page bridge handler named [handler].
  Future<Result<void, AppFailure>> registerBridgeHandler({
    required String handler,
    required Future<String> Function(String payloadJson) onCall,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.registerBridgeHandler(handle.id, handler, onCall);
  }

  /// Removes a previously registered bridge handler.
  Future<Result<void, AppFailure>> unregisterBridgeHandler({
    required String handler,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.unregisterBridgeHandler(handle.id, handler);
  }

  /// Injects [script] into this view.
  Future<Result<void, AppFailure>> addUserScript(UserScript script) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.addUserScript(handle.id, script);
  }

  /// Removes the injected script [scriptId].
  Future<Result<void, AppFailure>> removeUserScript(String scriptId) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.removeUserScript(handle.id, scriptId);
  }

  /// The scripts currently injected into this view.
  Future<Result<List<UserScript>, AppFailure>> userScripts() {
    final refusal = _refuseIfDisposed<List<UserScript>>();
    if (refusal != null) return Future.value(refusal);
    return _port.userScripts(handle.id);
  }

  /// Posts one bridge message to the page listener.
  Future<Result<void, AppFailure>> sendBridgeMessage({
    required String handler,
    required String payloadJson,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.sendBridgeMessage(handle.id, handler, payloadJson);
  }

  /// Registers [onMessage] as the JavaScript handler named [name].
  ///
  /// The page payload is decoded from JSON before [onMessage] sees it, and its
  /// return value is encoded as the JSON reply the page promise resolves
  /// with (FR-005). A duplicate name is refused with
  /// `webview.bridgeHandlerExists` (FR-006).
  Future<Result<void, AppFailure>> registerJavaScriptHandler({
    required String name,
    required Future<Object?> Function(Object? payload) onMessage,
  }) => registerBridgeHandler(
    handler: name,
    onCall: (payloadJson) async {
      final decoded = payloadJson.isEmpty ? null : jsonDecode(payloadJson);
      final reply = await onMessage(decoded);
      return jsonEncode(reply);
    },
  );

  /// Removes the JavaScript handler named [name] (FR-004).
  Future<Result<void, AppFailure>> unregisterJavaScriptHandler({
    required String name,
  }) => unregisterBridgeHandler(handler: name);

  /// Injects [content] as CSS at [injectionTime] (FR-008).
  Future<Result<void, AppFailure>> injectStyleSheet({
    required InjectionContent content,
    ScriptInjectionTime injectionTime = const DocumentEnd(),
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.injectStyle(handle.id, content, injectionTime: injectionTime);
  }

  /// Injects [content] as JavaScript at [injectionTime] (FR-009).
  Future<Result<void, AppFailure>> injectJavaScript({
    required InjectionContent content,
    ScriptInjectionTime injectionTime = const DocumentEnd(),
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.injectJavaScript(
      handle.id,
      content,
      injectionTime: injectionTime,
    );
  }

  /// Adds every script and style of [group] as one removable unit (FR-011).
  Future<Result<void, AppFailure>> addUserScriptGroup(UserScriptGroup group) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.addUserScriptGroup(handle.id, group);
  }

  /// Removes the whole group [groupId] and everything it injected.
  Future<Result<void, AppFailure>> removeUserScriptGroup(String groupId) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.removeUserScriptGroup(handle.id, groupId);
  }

  /// Opens a message channel to the page (FR-012).
  Future<Result<WebMessageChannel, AppFailure>>
  createWebMessageChannel() async {
    final refusal = _refuseIfDisposed<WebMessageChannel>();
    if (refusal != null) return refusal;
    final created = await _port.createWebMessageChannel(handle.id);
    if (created.isOk) _openChannels.add(created.valueOrNull!.id);
    return created;
  }

  /// Posts [data] to [channelId]; the page must have a channel listener.
  Future<Result<void, AppFailure>> postWebMessage({
    required String channelId,
    required Object? data,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    final String dataJson;
    try {
      dataJson = jsonEncode(data);
    } on JsonUnsupportedObjectError {
      return Future.value(
        Result.err(
          AppFailure.unexpected(
            message: 'data is not JSON-serializable',
            code: 'webview.invalidRequest',
          ),
        ),
      );
    }
    return _port.postWebMessage(handle.id, channelId, dataJson);
  }

  /// Closes [channelId]; nothing is delivered on either side afterwards.
  Future<Result<void, AppFailure>> closeWebMessageChannel({
    required String channelId,
  }) async {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return refusal;
    final closed = await _port.closeWebMessageChannel(handle.id, channelId);
    if (closed.isOk) _openChannels.remove(channelId);
    return closed;
  }

  /// Installs [rules] as content blockers of this view (FR-012).
  Future<Result<void, AppFailure>> addContentBlockerRules(
    List<ContentBlockerRule> rules,
  ) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.addContentBlockerRules(handle.id, rules);
  }

  /// Removes the content blocker rules named by [identifiers] (FR-012).
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    List<String> identifiers,
  ) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.removeContentBlockerRules(handle.id, identifiers);
  }

  /// Starts capturing this view's traffic.
  Future<Result<CaptureLog, AppFailure>> startCapture({
    int? capacity,
    int? bodyByteLimit,
  }) {
    final refusal = _refuseIfDisposed<CaptureLog>();
    if (refusal != null) return Future.value(refusal);
    return StartCaptureUseCase(_port).call(
      StartCaptureIntent(
        webViewId: handle.id,
        capacity: capacity,
        bodyByteLimit: bodyByteLimit,
      ),
      _context,
    );
  }

  /// Stops capturing and returns what was captured.
  Future<Result<CaptureLog, AppFailure>> stopCapture() {
    final refusal = _refuseIfDisposed<CaptureLog>();
    if (refusal != null) return Future.value(refusal);
    return StopCaptureUseCase(_port)
        .call(StopCaptureIntent(webViewId: handle.id), _context);
  }

  /// Reads the captured exchanges, newest first.
  Future<Result<CaptureLog, AppFailure>> readCapturedExchanges({int? limit}) {
    final refusal = _refuseIfDisposed<CaptureLog>();
    if (refusal != null) return Future.value(refusal);
    return ReadCapturedExchangesUseCase(_port).call(
      ReadCapturedExchangesIntent(webViewId: handle.id, limit: limit),
      _context,
    );
  }
}

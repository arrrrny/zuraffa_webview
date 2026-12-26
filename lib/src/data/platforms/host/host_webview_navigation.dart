part of '../host_webview_adapter.dart';

extension _HostWebViewNavigation on _HostWebViewAdapterBase {
  // ---- Navigation and view lifecycle ----

  Future<Result<WebViewHandle, AppFailure>> _createViewImpl(
    CreateWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('createView')) {
      return Result.err(_unsupportedFailure('createView'));
    }
    const policy = WebViewSettingsPolicy();
    final plan = policy.plan(
      intent.settingsJson,
      platform: _host.capabilities.platform,
    );
    if (plan.isErr) return Result.err(plan.errorOrNull!);
    final settings = plan.valueOrNull!;
    final refused = _darwinRefused(settings);
    if (refused.isNotEmpty) {
      return Result.err(_unsupportedFailure('settings ${refused.join(', ')}'));
    }
    final created = await _host.createView(
      initialUrl: intent.initialUrl ?? 'about:blank',
      settingsJson: jsonEncode(settings.appliedSettings),
      profileId: intent.profileId,
    );
    if (created.isErr) return Result.err(created.errorOrNull!);
    final id = created.valueOrNull!;
    if (id.isEmpty) {
      return Result.err(_invalidRequest('createView returned no handle'));
    }
    _live.add(id);
    // The native host emits `created` while this call is still running, so no
    // caller can have subscribed yet: the adapter owns the event.
    _eventStream(id).inject(Created.fromTrusted(webViewId: id));
    // Track only what the host actually received, like the runtime path
    // below: the full effective profile would record ignored/unsupported
    // values, so a repeat of one would compare equal and never be reported.
    _settingsById[id] = jsonEncode(settings.appliedSettings);
    _settingsReportById[id] = settings.toReport();
    _attachBridge(id, settings.effectiveJson);
    return Result.ok(
      WebViewHandle.fromTrusted(id: id, settingsReport: settings.toReport()),
    );
  }

  /// The Darwin-refused settings carrying a non-default value (#172).
  ///
  /// The Darwin Swift hosts accept these catalog keys but never read them, so
  /// creating the view or applying them to it would be a silent no-op. Both
  /// paths share this predicate. The value is read from the effective profile:
  /// an omitted key equals its documented default and is not refused.
  List<String> _darwinRefused(SettingsPlan settings) {
    const darwinPlatforms = <String>{'macos', 'ios'};
    if (!darwinPlatforms.contains(_host.capabilities.platform)) {
      return const <String>[];
    }
    return <String>[
      for (final name in WebViewSettingsCatalog.darwinRefusedSettings)
        if (jsonEncode(settings.effective[name]) !=
            jsonEncode(WebViewSettingsCatalog.byName[name]!.defaultValue))
          name,
    ]..sort();
  }

  Future<Result<WebViewHandle, AppFailure>> _createHeadlessViewImpl(
    CreateHeadlessWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('createHeadlessView')) {
      return Result.err(_unsupportedFailure('createHeadlessView'));
    }
    final cap = intent.maxLiveInstances;
    if (cap != null && _headless.liveCount == 0 && _headless.queuedCount == 0) {
      if (cap < 1) {
        return Result.err(
          AppFailure.unexpected(
            message: 'maxLiveInstances must be at least 1',
            code: 'webview.invalidRequest',
          ),
        );
      }
      _headless.maxLiveInstances = cap;
    }
    final created = await createView(
      CreateWebViewIntent(
        profileId: intent.profileId,
        initialUrl: intent.initialUrl,
        settingsJson: intent.settingsJson,
      ),
      requestId: requestId,
      context: context,
    );
    if (created.isErr) return created;
    final id = created.valueOrNull!.id;
    _headless.acquire(
      id,
      context: context,
      onAbandoned: (abandoned) => unawaited(_disposeView(abandoned)),
    );
    return created;
  }

  Future<Result<WebViewHandle, AppFailure>> _disposeViewImpl(
    DisposeWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) {
    if (!_supports('disposeView')) {
      return Future.value(Result.err(_unsupportedFailure('disposeView')));
    }
    return _disposeView(intent.webViewId);
  }

  Future<Result<WebViewHandle, AppFailure>> _disposeView(String id) async {
    if (!_live.remove(id)) {
      // Idempotent: a second dispose is a no-op success (FR-007).
      return Result.ok(WebViewHandle.fromTrusted(id: id));
    }
    _settlePending(id);
    await _answerPendingEvents(id);
    await _answerPendingAuthChallenges(id);
    _headless.release(id);
    _userScripts.remove(id);
    _settingsById.remove(id);
    _settingsReportById.remove(id);
    _interceptors.remove(id);
    _bridgeProtocols.remove(id);
    _scriptGroups.remove(id);
    _messageChannels.remove(id);
    _notificationPermissions.remove(id);
    _credentialChallenges.clearFamily(
      id,
      CredentialChallengeRegistry.passkeyFamily,
    );
    _pendingPermissionRequests.remove(id);
    _deliveredClicks.remove(id);
    await _bridges.remove(id)?.dispose();
    final result = await _host.disposeView(id);
    await _events.remove(id)?.dispose();
    await _captureFeeds.remove(id)?.stop();
    _captureSessions.remove(id)?.stop();
    _captureScripts.remove(id);
    return result.isErr
        ? Result.err(result.errorOrNull!)
        : Result.ok(WebViewHandle.fromTrusted(id: id));
  }

  Future<Result<NavigationState, AppFailure>> _loadRequestImpl(
    LoadRequestIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) {
    if (intent.loadType == 'html' || intent.loadType == 'htmlString') {
      final html = intent.html;
      if (html == null || html.isEmpty || intent.uri != null) {
        return Future.value(
          Result.err(
            _invalidRequest('an html request requires html and no URI'),
          ),
        );
      }
      final baseUri = Uri.tryParse(intent.baseUri ?? '');
      if (intent.baseUri != null && baseUri == null) {
        return Future.value(
          Result.err(_invalidRequest('baseUri is not a URI')),
        );
      }
      return _guard(
        'loadRequest',
        intent.webViewId,
        () => _host
            .loadHtml(intent.webViewId, html, baseUri: baseUri)
            .then((result) => _thenRead(intent.webViewId, result)),
      );
    }
    if (intent.html != null) {
      return Future.value(
        Result.err(_invalidRequest('only an html request carries html')),
      );
    }
    final parsedUri = Uri.tryParse(intent.uri ?? '');
    if (parsedUri == null) {
      return Future.value(Result.err(_invalidRequest('uri is not a URI')));
    }
    var uri = parsedUri;
    final evaluator = _interceptors[intent.webViewId];
    if (evaluator != null && evaluator.enabled) {
      switch (evaluator.evaluate(uri)) {
        case Block():
          return Future.value(
            Result.err(
              AppFailure.policyDenied(
                message: 'Blocked by an interception rule',
                code: 'webview.blocked',
              ),
            ),
          );
        case Redirect(uri: final redirectUri):
          // Validated when the rules were installed.
          uri = Uri.parse(redirectUri);
        case Allow():
          break;
      }
    }
    if (intent.loadType == 'remote' &&
        (!uri.hasAuthority ||
            !(uri.isScheme('http') || uri.isScheme('https')))) {
      return Future.value(
        Result.err(
          _invalidRequest('a remote request requires an absolute http(s) URI'),
        ),
      );
    }
    final allowed = const NavigationSchemePolicy().check(uri);
    if (allowed.isErr) return Future.value(Result.err(allowed.errorOrNull!));
    final method = intent.method.toLowerCase();
    if (method == 'post' && (intent.body == null || intent.body!.isEmpty)) {
      return Future.value(
        Result.err(_invalidRequest('a POST requires a body')),
      );
    }
    if (method != 'post' && intent.body != null && intent.body!.isNotEmpty) {
      return Future.value(
        Result.err(_invalidRequest('only a POST carries a body')),
      );
    }
    final headers = _parseHeaders(intent.headersJson);
    if (headers == null) {
      return Future.value(
        Result.err(
          _invalidRequest('headersJson must be a JSON object of string values'),
        ),
      );
    }
    return _guard(
      'loadRequest',
      intent.webViewId,
      () => _host
          .navigate(
            intent.webViewId,
            uri,
            method: method.toUpperCase(),
            headers: headers,
            body: method == 'post' ? intent.body : null,
          )
          .then((result) => _thenRead(intent.webViewId, result)),
    );
  }

  Future<Result<NavigationState, AppFailure>> _reloadImpl(
    ReloadIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'reload',
    intent.webViewId,
    () => _host
        .reload(intent.webViewId)
        .then((result) => _thenRead(intent.webViewId, result)),
  );

  Future<Result<NavigationState, AppFailure>> _stopLoadingImpl(
    StopLoadingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'stopLoading',
    intent.webViewId,
    () => _host
        .stop(intent.webViewId)
        .then((result) => _thenRead(intent.webViewId, result)),
  );

  Future<Result<NavigationState, AppFailure>> _goBackImpl(
    GoBackIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'goBack',
    intent.webViewId,
    () => _host
        .goBack(intent.webViewId)
        .then((result) => _thenRead(intent.webViewId, result)),
  );

  Future<Result<NavigationState, AppFailure>> _goForwardImpl(
    GoForwardIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'goForward',
    intent.webViewId,
    () => _host
        .goForward(intent.webViewId)
        .then((result) => _thenRead(intent.webViewId, result)),
  );

  Future<Result<NavigationState, AppFailure>> _readNavigationStateImpl(
    ReadNavigationStateIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard('readNavigationState', intent.webViewId, () async {
    final state = await _host.readNavigationState(intent.webViewId);
    if (state.isErr) return Result.err(state.errorOrNull!);
    final value = state.valueOrNull!;
    if (value.progress < 0 || value.progress > 1) {
      return Result.err(_invalidRequest('progress must be within 0..1'));
    }
    return Result.ok(value);
  });

  Future<Result<NavigationState, AppFailure>> _goToHistoryEntryImpl(
    GoToHistoryEntryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'goToHistoryEntry',
    intent.webViewId,
    () => _host
        .goToHistoryEntry(intent.webViewId, intent.index)
        .then((result) => _thenRead(intent.webViewId, result)),
  );

  Future<Result<WebHistory, AppFailure>> _readWebHistoryImpl(
    ReadWebHistoryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('readWebHistory', intent.webViewId, () async {
    final result = await _host.readWebHistory(intent.webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_historyFrom(result.valueOrNull));
  });

  Future<Result<NavigationState, AppFailure>> _reloadFromOriginImpl(
    ReloadFromOriginIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'reloadFromOrigin',
    intent.webViewId,
    () => _host
        .reloadFromOrigin(intent.webViewId)
        .then((result) => _thenRead(intent.webViewId, result)),
  );

  Future<Result<PageInfo, AppFailure>> _readPageInfoImpl(
    ReadPageInfoIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('readPageInfo', intent.webViewId, () async {
    final result = await _host.readPageInfo(intent.webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_pageInfoFrom(result.valueOrNull));
  });

  /// Decodes a raw host history map, degrading to an empty history.
  WebHistory _historyFrom(Object? raw) {
    if (raw is! Map) {
      return WebHistory.fromTrusted(currentIndex: -1, entries: const []);
    }
    final map = raw.cast<Object?, Object?>();
    final entries = <WebHistoryEntry>[];
    final rawEntries = map['entries'];
    if (rawEntries is List) {
      for (var position = 0; position < rawEntries.length; position++) {
        final item = rawEntries[position];
        if (item is! Map) continue;
        final entry = item.cast<Object?, Object?>();
        final index = entry['index'];
        final url = entry['url'];
        entries.add(
          WebHistoryEntry.fromTrusted(
            index: index is num ? index.toInt() : position,
            url: url is String ? Uri.tryParse(url) : null,
            title: entry['title'] as String?,
            isCurrent: entry['isCurrent'] == true,
          ),
        );
      }
    }
    final current = map['currentIndex'];
    return WebHistory.fromTrusted(
      currentIndex: current is num
          ? current.toInt()
          : (entries.isEmpty ? -1 : 0),
      entries: entries,
    );
  }

  /// Decodes a raw host page snapshot, degrading to documented defaults.
  PageInfo _pageInfoFrom(Object? raw) {
    Uri? uri(Object? value) => value is String ? Uri.tryParse(value) : null;
    if (raw is! Map) {
      return PageInfo.fromTrusted(
        url: null,
        originalUrl: null,
        title: null,
        progress: 0,
        isLoading: false,
        hasOnlySecureContent: false,
      );
    }
    final map = raw.cast<Object?, Object?>();
    final progress = map['progress'];
    return PageInfo.fromTrusted(
      url: uri(map['url']),
      originalUrl: uri(map['originalUrl']),
      title: map['title'] as String?,
      progress: progress is num ? progress.toDouble().clamp(0, 1) : 0,
      isLoading: map['isLoading'] == true,
      hasOnlySecureContent: map['hasOnlySecureContent'] == true,
    );
  }

  AppFailure _invalidRequest(String message) =>
      AppFailure.unexpected(message: message, code: 'webview.invalidRequest');

  /// Decodes [raw] as a JSON object of string header values.
  ///
  /// Answers null when it is anything else; an empty string means no headers.
  Map<String, String>? _parseHeaders(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return const <String, String>{};
    final Object? decoded;
    try {
      decoded = jsonDecode(trimmed);
    } on FormatException {
      return null;
    }
    if (decoded is! Map) return null;
    final headers = <String, String>{};
    for (final entry in decoded.entries) {
      final name = entry.key;
      final value = entry.value;
      if (name is! String || value is! String) return null;
      headers[name] = value;
    }
    return headers;
  }

  Future<Result<WebViewHandle, AppFailure>> _openBrowserImpl(
    OpenBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) {
    if (!_supports('openBrowser')) {
      return Future.value(Result.err(_unsupportedFailure('openBrowser')));
    }
    final uri = Uri.tryParse(intent.url);
    if (uri == null) {
      return Future.value(Result.err(_invalidRequest('url is not a URI')));
    }
    final allowed = const NavigationSchemePolicy().check(uri);
    if (allowed.isErr) return Future.value(Result.err(allowed.errorOrNull!));
    return createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: intent.url,
        settingsJson: '{}',
      ),
      requestId: requestId,
      context: context,
    );
  }

  Future<Result<WebViewHandle, AppFailure>> _closeBrowserImpl(
    CloseBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) {
    if (!_supports('closeBrowser')) {
      return Future.value(Result.err(_unsupportedFailure('closeBrowser')));
    }
    return _disposeView(intent.webViewId);
  }

  /// Answers every unanswered challenge of [webViewId] with its secure
  /// default before the view goes away (FR-008, SC-004).
  Future<void> _answerPendingAuthChallenges(String webViewId) async {
    for (final challenge in _credentialChallenges.drainAuth(webViewId)) {
      final kind = _AuthChallengeKind.values.asNameMap()[challenge.kind];
      final answer = kind == null ? null : _secureDefaults[kind];
      if (answer == null) continue;
      await _host.respondToAuthChallenge(
        webViewId,
        challenge.challengeId,
        answer,
      );
    }
  }

  /// Settles every in-flight operation of [webViewId] as disposed (FR-007).
  void _settlePending(String webViewId) {
    final pending = _pending.remove(webViewId);
    if (pending == null) return;
    for (final operation in pending) {
      operation.settle(_disposedFailure());
    }
  }

  Future<Result<NavigationState, AppFailure>> _guard(
    String capability,
    String webViewId,
    Future<Result<NavigationState, AppFailure>> Function() operation,
  ) => _run(capability, webViewId, operation);

  /// Reads the engine's navigation state after a host command.
  ///
  /// The command reply carries no state, and FR-005 forbids an optimistic
  /// local guess, so the state is read back from the engine.
  Future<Result<NavigationState, AppFailure>> _thenRead(
    String webViewId,
    Result<void, AppFailure> result,
  ) async {
    if (result.isErr) {
      return Result.err(result.errorOrNull!);
    }
    return _host.readNavigationState(webViewId);
  }

  AppFailure _disposedFailure() => AppFailure.conflict(
    message: 'The WebView has been disposed',
    code: 'webview.disposed',
  );

  AppFailure _queuedFailure() => AppFailure.conflict(
    message: 'The headless WebView is queued until a live slot frees',
    code: 'webview.queued',
  );

  /// Why [webViewId] cannot run an operation now, or null when it can.
  ///
  /// The one gate every view-scoped port method goes through: a disposed id is
  /// `webview.disposed`, and a headless id waiting for a live slot is
  /// `webview.queued`.
  AppFailure? _unavailableFailure(String webViewId) {
    if (!_live.contains(webViewId)) return _disposedFailure();
    if (_headless.stateOf(webViewId) == HeadlessViewState.queued) {
      return _queuedFailure();
    }
    return null;
  }

  bool _supports(String operation) =>
      capabilities.supportedOperations.contains(operation);

  AppFailure _unsupportedFailure(String operation) => AppFailure.unexpected(
    message: 'The platform does not support $operation',
    code: 'webview.unsupported',
  );
}

/// One in-flight port operation that [HostWebViewAdapter.disposeView] can
/// settle early with a typed disposed failure (FR-007).
final class _PendingOperation {
  _PendingOperation(this.settle);

  /// Completes the caller with [failure] unless it already settled.
  final void Function(AppFailure failure) settle;
}

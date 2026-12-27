part of '../host_webview_adapter.dart';

extension _HostWebViewServices on _HostWebViewAdapterBase {
  // ---- Platform services (proxy, credentials, server, workers, tracing, web-auth, print jobs) ----

  Future<Result<ProxySettings, AppFailure>> _setProxyImpl(
    SetProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('setProxy')) {
      return Result.err(_unsupportedFailure('setProxy'));
    }
    final problem = _proxyProblem(intent.host, intent.port);
    if (problem != null) return Result.err(problem);
    final refused = _darwinRefusedProxy(intent);
    if (refused.isNotEmpty) {
      return Result.err(_unsupportedFailure('proxy ${refused.join(', ')}'));
    }
    final result = await _host.setProxy(<String, Object?>{
      'profileId': intent.profileId,
      'host': intent.host,
      'port': intent.port,
      'username': intent.username,
      'password': intent.password,
      'bypassList': intent.bypassList,
    });
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_appliedProxy(intent));
  }

  Future<Result<ProxySettings, AppFailure>> _readProxyImpl(
    ReadProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('readProxy')) {
      return Result.err(_unsupportedFailure('readProxy'));
    }
    final result = await _host.readProxy(profileId: intent.profileId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_proxyOf(result.valueOrNull));
  }

  Future<Result<ProxySettings, AppFailure>> _clearProxyImpl(
    ClearProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('clearProxy')) {
      return Result.err(_unsupportedFailure('clearProxy'));
    }
    final result = await _host.clearProxy(profileId: intent.profileId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(ProxySettings.fromTrusted(bypassList: const <String>[]));
  }

  Future<Result<AuthCredentials, AppFailure>> _storeCredentialsImpl(
    StoreCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('storeCredentials')) {
      return Result.err(_unsupportedFailure('storeCredentials'));
    }
    final problem = _credentialsProblem(
      intent.host,
      intent.realm,
      intent.username,
    );
    if (problem != null) return Result.err(problem);
    final result = await _host.storeCredentials(<String, Object?>{
      'host': intent.host,
      'realm': intent.realm,
      'username': intent.username,
      'password': intent.password,
    });
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      _credentialsOf(
        result.valueOrNull,
        host: intent.host,
        realm: intent.realm,
        username: intent.username,
        password: intent.password,
      ),
    );
  }

  Future<Result<AuthCredentials, AppFailure>> _readCredentialsImpl(
    ReadCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('readCredentials')) {
      return Result.err(_unsupportedFailure('readCredentials'));
    }
    final problem = _credentialsProblem(intent.host, intent.realm, null);
    if (problem != null) return Result.err(problem);
    final result = await _host.readCredentials(intent.host, intent.realm);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      _credentialsOf(
        result.valueOrNull,
        host: intent.host,
        realm: intent.realm,
        username: '',
        password: '',
      ),
    );
  }

  Future<Result<AuthCredentials, AppFailure>> _deleteCredentialsImpl(
    DeleteCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('deleteCredentials')) {
      return Result.err(_unsupportedFailure('deleteCredentials'));
    }
    final problem = _credentialsProblem(intent.host, intent.realm, null);
    if (problem != null) return Result.err(problem);
    final result = await _host.deleteCredentials(intent.host, intent.realm);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      AuthCredentials.fromTrusted(
        host: intent.host,
        realm: intent.realm,
        username: '',
        password: '',
      ),
    );
  }

  Future<Result<LocalhostServer, AppFailure>> _startLocalhostServerImpl(
    StartLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('startLocalhostServer')) {
      return Result.err(_unsupportedFailure('startLocalhostServer'));
    }
    if (intent.root.isEmpty) {
      return Result.err(_invalidRequest('The server root must not be empty'));
    }
    if (intent.port < 1 || intent.port > 65535) {
      return Result.err(_invalidRequest('The server port must be 1..65535'));
    }
    final result = await _host.startLocalhostServer(intent.root, intent.port);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      _serverOf(
        result.valueOrNull,
        root: intent.root,
        port: intent.port,
        running: true,
      ),
    );
  }

  Future<Result<LocalhostServer, AppFailure>> _stopLocalhostServerImpl(
    StopLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('stopLocalhostServer')) {
      return Result.err(_unsupportedFailure('stopLocalhostServer'));
    }
    final result = await _host.stopLocalhostServer();
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      _serverOf(result.valueOrNull, root: '', port: 0, running: false),
    );
  }

  Future<Result<ServiceWorkerList, AppFailure>> _listServiceWorkersImpl(
    ListServiceWorkersIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('listServiceWorkers')) {
      return Result.err(_unsupportedFailure('listServiceWorkers'));
    }
    final result = await _host.listServiceWorkers();
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_workersOf(result.valueOrNull));
  }

  Future<Result<ServiceWorkerList, AppFailure>> _unregisterServiceWorkerImpl(
    UnregisterServiceWorkerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('unregisterServiceWorker')) {
      return Result.err(_unsupportedFailure('unregisterServiceWorker'));
    }
    if (intent.scope.isEmpty) {
      return Result.err(
        _invalidRequest('A service-worker scope must not be empty'),
      );
    }
    final result = await _host.unregisterServiceWorker(intent.scope);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_workersOf(result.valueOrNull));
  }

  Future<Result<TracingSettings, AppFailure>> _configureTracingImpl(
    ConfigureTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('configureTracing')) {
      return Result.err(_unsupportedFailure('configureTracing'));
    }
    if (intent.categories.isEmpty) {
      return Result.err(
        _invalidRequest('At least one tracing category is required'),
      );
    }
    final result = await _host.configureTracing(<String, Object?>{
      'categories': intent.categories,
      'destination': intent.destination,
    });
    if (result.isErr) return Result.err(result.errorOrNull!);
    _tracing = TracingSettings.fromTrusted(
      categories: intent.categories,
      destination: intent.destination,
    );
    return Result.ok(_tracing);
  }

  Future<Result<TracingSettings, AppFailure>> _startTracingImpl(
    StartTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('startTracing')) {
      return Result.err(_unsupportedFailure('startTracing'));
    }
    final result = await _host.startTracing();
    if (result.isErr) return Result.err(result.errorOrNull!);
    _tracing = _tracingOf(result.valueOrNull) ?? _tracing;
    return Result.ok(_tracing);
  }

  Future<Result<TracingSettings, AppFailure>> _stopTracingImpl(
    StopTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('stopTracing')) {
      return Result.err(_unsupportedFailure('stopTracing'));
    }
    final result = await _host.stopTracing();
    if (result.isErr) return Result.err(result.errorOrNull!);
    _tracing = _tracingOf(result.valueOrNull) ?? _tracing;
    return Result.ok(_tracing);
  }

  Future<Result<WebAuthSessionResult, AppFailure>> _startWebAuthSessionImpl(
    StartWebAuthSessionIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('startWebAuthSession')) {
      return Result.err(_unsupportedFailure('startWebAuthSession'));
    }
    final uri = Uri.tryParse(intent.url);
    if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) {
      return Result.err(
        _invalidRequest('The session URL must be http or https'),
      );
    }
    if (intent.callbackScheme.isEmpty) {
      return Result.err(_invalidRequest('A callback scheme is required'));
    }
    final result = await _host.startWebAuthSession(
      intent.url,
      intent.callbackScheme,
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_webAuthOf(result.valueOrNull));
  }

  Future<Result<PrintJobList, AppFailure>> _listPrintJobsImpl(
    ListPrintJobsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('listPrintJobs')) {
      return Result.err(_unsupportedFailure('listPrintJobs'));
    }
    final result = await _host.listPrintJobs();
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_printJobsOf(result.valueOrNull));
  }

  Future<Result<PrintJobList, AppFailure>> _cancelPrintJobImpl(
    CancelPrintJobIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('cancelPrintJob')) {
      return Result.err(_unsupportedFailure('cancelPrintJob'));
    }
    if (intent.jobId.isEmpty) {
      return Result.err(_invalidRequest('A print job id must not be empty'));
    }
    final result = await _host.cancelPrintJob(intent.jobId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_printJobsOf(result.valueOrNull));
  }

  Map<Object?, Object?> _rawMap(Object? raw) =>
      raw is Map ? raw.cast<Object?, Object?>() : const <Object?, Object?>{};

  String? _stringOf(Object? value) => value is String ? value : null;

  List<String> _stringsOf(Object? value) => <String>[
    for (final entry in value is List ? value : const <Object?>[])
      if (entry is String) entry,
  ];

  AppFailure? _proxyProblem(String? host, int? port) {
    if (host != null && host.isEmpty) {
      return _invalidRequest('A proxy host must not be empty');
    }
    if (port != null && (port < 1 || port > 65535)) {
      return _invalidRequest('A proxy port must be 1..65535');
    }
    return null;
  }

  /// The proxy features the Darwin WebKit proxy cannot honor (issue 181).
  ///
  /// WebKit's `ProxyConfiguration` carries only a plaintext CONNECT
  /// endpoint: it has no field for proxy credentials, a bypass list or a TLS
  /// proxy leg. Reporting such a configuration as applied would be a silent
  /// lie, so the Darwin boundary refuses it with `webview.unsupported`
  /// instead. A URL-shaped host is refused too: the port takes a bare host,
  /// so its scheme (TLS) and userinfo (credentials) cannot cross the boundary.
  List<String> _darwinRefusedProxy(SetProxyIntent intent) {
    const darwinPlatforms = <String>{'macos', 'ios'};
    if (!darwinPlatforms.contains(_host.capabilities.platform)) {
      return const <String>[];
    }
    return <String>{
      if ((intent.username ?? '').isNotEmpty ||
          (intent.password ?? '').isNotEmpty ||
          intent.host.contains('@'))
        'credentials',
      if (intent.bypassList.isNotEmpty) 'bypassList',
      if (intent.host.contains('://')) 'tls',
    }.toList()..sort();
  }

  AppFailure? _credentialsProblem(String host, String realm, String? username) {
    if (host.isEmpty) return _invalidRequest('A credentials host is required');
    if (realm.isEmpty) {
      return _invalidRequest('A credentials realm is required');
    }
    if (username != null && username.isEmpty) {
      return _invalidRequest('A credentials username is required');
    }
    return null;
  }

  ProxySettings _appliedProxy(SetProxyIntent intent) =>
      ProxySettings.fromTrusted(
        host: intent.host,
        port: intent.port,
        username: intent.username,
        password: intent.password,
        bypassList: intent.bypassList,
      );

  ProxySettings _proxyOf(Object? raw) {
    final map = _rawMap(raw);
    final port = map['port'];
    return ProxySettings.fromTrusted(
      host: _stringOf(map['host']),
      port: port is int ? port : null,
      username: _stringOf(map['username']),
      password: _stringOf(map['password']),
      bypassList: _stringsOf(map['bypassList']),
    );
  }

  TracingSettings? _tracingOf(Object? raw) {
    if (raw is! Map) return null;
    final categories = raw['categories'];
    if (categories is! List) return null;
    final destination = raw['destination'];
    return TracingSettings.fromTrusted(
      categories: categories.whereType<String>().toList(growable: false),
      destination: destination is String ? destination : null,
    );
  }

  AuthCredentials _credentialsOf(
    Object? raw, {
    required String host,
    required String realm,
    required String username,
    required String password,
  }) {
    final map = _rawMap(raw);
    return AuthCredentials.fromTrusted(
      host: _stringOf(map['host']) ?? host,
      realm: _stringOf(map['realm']) ?? realm,
      username: _stringOf(map['username']) ?? username,
      password: _stringOf(map['password']) ?? password,
    );
  }

  LocalhostServer _serverOf(
    Object? raw, {
    required String root,
    required int port,
    required bool running,
  }) {
    final map = _rawMap(raw);
    final rawPort = map['port'];
    return LocalhostServer.fromTrusted(
      root: _stringOf(map['root']) ?? root,
      port: rawPort is int ? rawPort : port,
      running: map['running'] is bool ? map['running']! as bool : running,
    );
  }

  ServiceWorkerList _workersOf(Object? raw) {
    final entries = raw is List ? raw : const <Object?>[];
    return ServiceWorkerList.fromTrusted(
      workers: <ServiceWorkerInfo>[
        for (final entry in entries)
          if (entry is Map)
            ServiceWorkerInfo.fromTrusted(
              scope: _stringOf(entry['scope']) ?? '',
              state: _stringOf(entry['state']) ?? '',
              origin: _stringOf(entry['origin']) ?? '',
            ),
      ],
    );
  }

  WebAuthSessionResult _webAuthOf(Object? raw) {
    final map = _rawMap(raw);
    return WebAuthSessionResult.fromTrusted(
      callbackUrl: _stringOf(map['callbackUrl']),
      cancelled: map['cancelled'] == true,
      errorMessage: _stringOf(map['errorMessage']),
    );
  }

  PrintJobList _printJobsOf(Object? raw) {
    final entries = raw is List ? raw : const <Object?>[];
    return PrintJobList.fromTrusted(
      jobs: <PrintJobInfo>[
        for (final entry in entries)
          if (entry is Map)
            PrintJobInfo.fromTrusted(
              id: _stringOf(entry['id']) ?? '',
              name: _stringOf(entry['name']) ?? '',
              state: _stringOf(entry['state']) ?? '',
            ),
      ],
    );
  }
}

/// The full port implementation of [HostWebViewAdapter] (issue #272):
/// the private state, the `_run` plumbing and every interface method live here
/// so the adapter stays a thin subclass. Library-private: no new public surface.
final class _HostWebViewAdapterBase implements WebViewPlatformPort {
  _HostWebViewAdapterBase(
    this._host, {
    HeadlessViewPool? headless,
    InjectionContentResolver? injectionResolver,
    CredentialChallengeRegistry? credentialChallenges,
    DateTime Function()? clock,
    Duration defaultResponseTimeout = const Duration(minutes: 5),
    Duration navigationTimeout = const Duration(seconds: 30),
    Timer Function(Duration, void Function())? timerFactory,
  }) : _headless = headless ?? HeadlessViewPool(),
       _injection = injectionResolver ?? InjectionContentResolver(),
       _credentialChallenges =
           credentialChallenges ?? CredentialChallengeRegistry(),
       _clock = clock ?? DateTime.now,
       _responseTimeout = defaultResponseTimeout,
       _navigationResponseTimeout = navigationTimeout,
       _timerFactory = timerFactory ?? Timer.new;

  final WebViewContentHost _host;
  @override
  ProfileStoreKeyResolver get profileStoreKeys => ProfileStoreRegistry.shared;
  @override
  PrintJobRegistry createPrintJobRegistry() => PrintJobManager();
  @override
  NavigationState initialNavigationStateOf(String webViewId) =>
      NavigationState.fromTrusted(
        url: null,
        title: null,
        isLoading: false,
        progress: 0,
        canGoBack: false,
        canGoForward: false,
      );
  final HeadlessViewPool _headless;
  final InjectionContentResolver _injection;
  int _nextInjectionId = 0;
  final Map<String, Map<String, List<String>>> _scriptGroups =
      <String, Map<String, List<String>>>{};
  final Map<String, Set<String>> _messageChannels = <String, Set<String>>{};

  /// The wall clock for cookie expiry decisions (FR-004).
  final DateTime Function() _clock;
  final Set<String> _live = <String>{};
  final Map<String, WebViewEventStream> _events =
      <String, WebViewEventStream>{};
  final Map<String, CaptureSession> _captureSessions =
      <String, CaptureSession>{};
  final Map<String, CaptureFeed> _captureFeeds = <String, CaptureFeed>{};

  /// The capture instrumentation user-script installed per view, if any.
  final Map<String, String> _captureScripts = <String, String>{};
  final Map<String, BridgeRuntime> _bridges = <String, BridgeRuntime>{};
  final Map<String, BridgeProtocol> _bridgeProtocols =
      <String, BridgeProtocol>{};
  final Map<String, Set<_PendingOperation>> _pending =
      <String, Set<_PendingOperation>>{};
  final Map<String, Map<String, UserScript>> _userScripts =
      <String, Map<String, UserScript>>{};
  final Map<String, String> _settingsById = <String, String>{};
  final Map<String, SettingsReport> _settingsReportById =
      <String, SettingsReport>{};
  final Map<String, InterceptionEvaluator> _interceptors =
      <String, InterceptionEvaluator>{};
  final Map<String, String> _notificationPermissions = <String, String>{};
  final Map<String, Set<String>> _pendingPermissionRequests =
      <String, Set<String>>{};
  final Map<String, Set<String>> _deliveredClicks = <String, Set<String>>{};
  final Map<String, Map<String, _PendingEvent>> _pendingEvents =
      <String, Map<String, _PendingEvent>>{};
  final Duration _responseTimeout;

  /// How long a held navigation decision waits for the app's answer.
  ///
  /// WebKit blocks the page on the decision, so this is deliberately much
  /// shorter than [_responseTimeout]: enabling `useShouldOverrideUrlLoading`
  /// without answering `navigationRequests` must not stall every main-frame
  /// navigation for minutes.
  final Duration _navigationResponseTimeout;
  final Timer Function(Duration, void Function()) _timerFactory;

  /// Challenges waiting for the app's answer, on a [ZfaStore]: auth kinds for
  /// HTTP auth, certificates, trust and SSL, and the passkey requests.
  final CredentialChallengeRegistry _credentialChallenges;
  @override
  String get platform => _host.capabilities.platform;
  @override
  PlatformCapabilities get capabilities => _host.capabilities;
  @override
  Stream<WebViewEvent> eventsOf(String webViewId) =>
      _eventStream(webViewId).stream;
  @override
  Future<Result<WebViewHandle, AppFailure>> createView(
    CreateWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _createViewImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<WebViewHandle, AppFailure>> createHeadlessView(
    CreateHeadlessWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _createHeadlessViewImpl(intent, requestId: requestId, context: context);

  /// The live/queued state of headless view [id], or null when it is not one.
  HeadlessViewState? headlessStateOf(String id) => _headless.stateOf(id);

  /// Ids of headless views promoted from the queue to a live slot (FR-007).
  ///
  /// The owner of a queued view listens here to learn that a slot freed
  /// instead of polling [headlessStateOf].
  Stream<String> get headlessResumed => _headless.resumed;
  @override
  Future<Result<WebViewHandle, AppFailure>> disposeView(
    DisposeWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _disposeViewImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<NavigationState, AppFailure>> loadRequest(
    LoadRequestIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _loadRequestImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<NavigationState, AppFailure>> reload(
    ReloadIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _reloadImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<NavigationState, AppFailure>> stopLoading(
    StopLoadingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _stopLoadingImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<NavigationState, AppFailure>> goBack(
    GoBackIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _goBackImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<NavigationState, AppFailure>> goForward(
    GoForwardIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _goForwardImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    ReadNavigationStateIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _readNavigationStateImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<NavigationState, AppFailure>> goToHistoryEntry(
    GoToHistoryEntryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _goToHistoryEntryImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<WebHistory, AppFailure>> readWebHistory(
    ReadWebHistoryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _readWebHistoryImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<NavigationState, AppFailure>> reloadFromOrigin(
    ReloadFromOriginIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _reloadFromOriginImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<PageInfo, AppFailure>> readPageInfo(
    ReadPageInfoIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _readPageInfoImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<EffectiveSettings, AppFailure>> readEffectiveSettings(
    ReadEffectiveSettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _readEffectiveSettingsImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  @override
  Future<Result<void, AppFailure>> respondToPasskey(
    String webViewId,
    String requestId,
    PasskeyResult result,
  ) => _respondToPasskeyImpl(webViewId, requestId, result);
  @override
  Future<Result<void, AppFailure>> respondToNotificationPermission(
    String webViewId,
    String requestId,
    NotificationPermission permission,
  ) => _respondToNotificationPermissionImpl(webViewId, requestId, permission);
  @override
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  ) => _respondToJavaScriptDialogImpl(webViewId, requestId, response);
  @override
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  ) => _respondToPermissionImpl(webViewId, requestId, granted);
  @override
  Future<Result<WebViewHandle?, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  ) => _respondToWindowImpl(webViewId, requestId, allow);
  @override
  Future<Result<void, AppFailure>> respondToNavigation(
    String webViewId,
    String requestId,
    bool allow, {
    bool download = false,
  }) =>
      _respondToNavigationImpl(webViewId, requestId, allow, download: download);
  @override
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  ) => _respondToFileChooserImpl(webViewId, requestId, paths);
  @override
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow, {
    String? destinationPath,
  }) => _respondToDownloadImpl(
    webViewId,
    requestId,
    allow,
    destinationPath: destinationPath,
  );
  @override
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  ) => _respondToContextMenuImpl(webViewId, requestId);
  @override
  Future<Result<void, AppFailure>> addContentBlockerRules(
    String webViewId,
    List<ContentBlockerRule> rules,
  ) => _addContentBlockerRulesImpl(webViewId, rules);
  @override
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    String webViewId,
    List<String> identifiers,
  ) => _removeContentBlockerRulesImpl(webViewId, identifiers);
  @override
  Future<Result<void, AppFailure>> respondToAuthChallenge(
    String webViewId,
    String challengeId,
    AuthChallengeResponse response,
  ) => _respondToAuthChallengeImpl(webViewId, challengeId, response);
  @override
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  ) => _showNotificationImpl(webViewId, notification);
  @override
  Future<Result<JavaScriptResult, AppFailure>> evaluateJavaScript(
    EvaluateJavaScriptIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _evaluateJavaScriptImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<Cookie, AppFailure>> setCookie(
    SetCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _setCookieImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<CookieCollection, AppFailure>> readCookies(
    ReadCookiesIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _readCookiesImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<void, AppFailure>> clearCookies(String webViewId) =>
      _clearCookiesImpl(webViewId);
  @override
  Future<Result<WebViewHandle, AppFailure>> deleteCookie(
    DeleteCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _deleteCookieImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<StorageSnapshot, AppFailure>> writeStorage(
    WriteStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _writeStorageImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<StorageSnapshot, AppFailure>> readStorage(
    ReadStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _readStorageImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<StorageSnapshot, AppFailure>> clearStorage(
    ClearStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _clearStorageImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<List<String>, AppFailure>> listStorageOrigins(
    String webViewId, {
    String? area,
  }) => _listStorageOriginsImpl(webViewId, area: area);
  @override
  Future<Result<StorageSnapshot, AppFailure>> readOriginStorage(
    String webViewId,
    String origin,
    String area,
  ) => _readOriginStorageImpl(webViewId, origin, area);
  @override
  Future<Result<void, AppFailure>> deleteOriginStorage(
    String webViewId,
    String origin, {
    String? area,
  }) => _deleteOriginStorageImpl(webViewId, origin, area: area);
  @override
  Future<Result<void, AppFailure>> deleteAllStorage(String webViewId) =>
      _deleteAllStorageImpl(webViewId);
  @override
  Future<Result<CaptureLog, AppFailure>> startCapture(
    StartCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _startCaptureImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<CaptureLog, AppFailure>> stopCapture(
    StopCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _stopCaptureImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<CaptureLog, AppFailure>> readCapturedExchanges(
    ReadCapturedExchangesIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _readCapturedExchangesImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  @override
  Future<Result<void, AppFailure>> setInterceptionRules(
    String webViewId,
    List<InterceptionRule> rules,
  ) => _setInterceptionRulesImpl(webViewId, rules);
  @override
  Future<Result<WebViewHandle, AppFailure>> applySettings(
    ApplySettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _applySettingsImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<void, AppFailure>> addUserScript(
    String webViewId,
    UserScript script,
  ) => _addUserScriptImpl(webViewId, script);
  @override
  Future<Result<void, AppFailure>> removeUserScript(
    String webViewId,
    String scriptId,
  ) => _removeUserScriptImpl(webViewId, scriptId);
  @override
  Future<Result<List<UserScript>, AppFailure>> userScripts(String webViewId) =>
      _userScriptsImpl(webViewId);
  @override
  Future<Result<void, AppFailure>> registerBridgeHandler(
    String webViewId,
    String handler,
    Future<String> Function(String payloadJson) callback,
  ) => _registerBridgeHandlerImpl(webViewId, handler, callback);
  @override
  Future<Result<void, AppFailure>> unregisterBridgeHandler(
    String webViewId,
    String handler,
  ) => _unregisterBridgeHandlerImpl(webViewId, handler);
  @override
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  ) => _sendBridgeMessageImpl(webViewId, handler, payloadJson);
  @override
  Future<Result<void, AppFailure>> injectStyle(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  }) => _injectStyleImpl(webViewId, content, injectionTime: injectionTime);
  @override
  Future<Result<void, AppFailure>> injectJavaScript(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  }) => _injectJavaScriptImpl(webViewId, content, injectionTime: injectionTime);
  @override
  Future<Result<void, AppFailure>> addUserScriptGroup(
    String webViewId,
    UserScriptGroup group,
  ) => _addUserScriptGroupImpl(webViewId, group);
  @override
  Future<Result<void, AppFailure>> removeUserScriptGroup(
    String webViewId,
    String groupId,
  ) => _removeUserScriptGroupImpl(webViewId, groupId);
  @override
  Future<Result<WebMessageChannel, AppFailure>> createWebMessageChannel(
    String webViewId,
  ) => _createWebMessageChannelImpl(webViewId);
  @override
  Future<Result<void, AppFailure>> postWebMessage(
    String webViewId,
    String channelId,
    String dataJson,
  ) => _postWebMessageImpl(webViewId, channelId, dataJson);
  @override
  Future<Result<void, AppFailure>> closeWebMessageChannel(
    String webViewId,
    String channelId,
  ) => _closeWebMessageChannelImpl(webViewId, channelId);
  @override
  Stream<WebMessage> webMessagesOf(String webViewId) =>
      eventsOf(webViewId)
          .where((event) => event is WebMessageReceived)
          .map((event) => (event as WebMessageReceived).message);
  @override
  Future<Result<WebViewHandle, AppFailure>> openBrowser(
    OpenBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _openBrowserImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<WebViewHandle, AppFailure>> closeBrowser(
    CloseBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _closeBrowserImpl(intent, requestId: requestId, context: context);
  Future<Result<T, AppFailure>> _run<T>(
    String capability,
    String webViewId,
    Future<Result<T, AppFailure>> Function() body,
  ) {
    if (!_supports(capability)) {
      return Future.value(Result.err(_unsupportedFailure(capability)));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Future.value(Result.err(problem));
    final completer = Completer<Result<T, AppFailure>>();
    final pending = _PendingOperation((failure) {
      if (!completer.isCompleted) completer.complete(Result.err(failure));
    });
    (_pending[webViewId] ??= <_PendingOperation>{}).add(pending);
    final Future<Result<T, AppFailure>> outcome;
    try {
      outcome = body();
    } on Object catch (error, stackTrace) {
      _pending[webViewId]?.remove(pending);
      return Future.value(Result.err(AppFailure.from(error, stackTrace)));
    }
    unawaited(
      outcome.then(
        (result) {
          _pending[webViewId]?.remove(pending);
          if (!completer.isCompleted) completer.complete(result);
        },
        onError: (Object error, StackTrace stackTrace) {
          _pending[webViewId]?.remove(pending);
          if (!completer.isCompleted) {
            completer.complete(Result.err(AppFailure.from(error, stackTrace)));
          }
        },
      ),
    );
    return completer.future;
  }

  TracingSettings _tracing = TracingSettings.fromTrusted(
    categories: const <String>[],
    destination: null,
  );
  @override
  Stream<TraceEvent> get traceEvents => _host.traceEvents;
  @override
  Future<Result<ProxySettings, AppFailure>> setProxy(
    SetProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _setProxyImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<ProxySettings, AppFailure>> readProxy(
    ReadProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _readProxyImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<ProxySettings, AppFailure>> clearProxy(
    ClearProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _clearProxyImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<AuthCredentials, AppFailure>> storeCredentials(
    StoreCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _storeCredentialsImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<AuthCredentials, AppFailure>> readCredentials(
    ReadCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _readCredentialsImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<AuthCredentials, AppFailure>> deleteCredentials(
    DeleteCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _deleteCredentialsImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<LocalhostServer, AppFailure>> startLocalhostServer(
    StartLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _startLocalhostServerImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<LocalhostServer, AppFailure>> stopLocalhostServer(
    StopLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _stopLocalhostServerImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<ServiceWorkerList, AppFailure>> listServiceWorkers(
    ListServiceWorkersIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _listServiceWorkersImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<ServiceWorkerList, AppFailure>> unregisterServiceWorker(
    UnregisterServiceWorkerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _unregisterServiceWorkerImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  @override
  Future<Result<TracingSettings, AppFailure>> configureTracing(
    ConfigureTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _configureTracingImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<TracingSettings, AppFailure>> startTracing(
    StartTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _startTracingImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<TracingSettings, AppFailure>> stopTracing(
    StopTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _stopTracingImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<WebAuthSessionResult, AppFailure>> startWebAuthSession(
    StartWebAuthSessionIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _startWebAuthSessionImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<PrintJobList, AppFailure>> listPrintJobs(
    ListPrintJobsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _listPrintJobsImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<PrintJobList, AppFailure>> cancelPrintJob(
    CancelPrintJobIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _cancelPrintJobImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<void, AppFailure>> setPullToRefresh(
    String webViewId,
    bool enabled,
  ) => _setPullToRefreshImpl(webViewId, enabled);
  @override
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles(
    String webViewId,
  ) => _takeDroppedFilesImpl(webViewId);
  @override
  Future<Result<void, AppFailure>> setContextMenuEntries(
    String webViewId,
    List<({String id, String label})> entries,
  ) => _setContextMenuEntriesImpl(webViewId, entries);
  @override
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId, {
    required int width,
    required int height,
    required double devicePixelRatio,
  }) => _reportViewSizeImpl(
    webViewId,
    width: width,
    height: height,
    devicePixelRatio: devicePixelRatio,
  );
  @override
  Future<Result<void, AppFailure>> insertText(String webViewId, String text) =>
      _insertTextImpl(webViewId, text);
  @override
  Future<Result<PrintJob, AppFailure>> printPage(
    PrintPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _printPageImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<PdfDocument, AppFailure>> createPdf(
    CreatePdfIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _createPdfImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<Screenshot, AppFailure>> captureScreenshot(
    CaptureScreenshotIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _captureScreenshotImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<WebArchive, AppFailure>> saveWebArchive(
    SaveWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _saveWebArchiveImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<WebViewHandle, AppFailure>> openWebArchive(
    OpenWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _openWebArchiveImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<FindSession, AppFailure>> findInPage(
    FindInPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _findInPageImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<FindSession, AppFailure>> findNext(
    FindNextIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _findNextImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<FindSession, AppFailure>> findPrevious(
    FindPreviousIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _findPreviousImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<FindSession, AppFailure>> clearFind(
    ClearFindIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _clearFindImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<MediaCaptureState, AppFailure>> stopMediaCapture(
    StopMediaCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _stopMediaCaptureImpl(intent, requestId: requestId, context: context);
  @override
  Future<Result<SweptStoresResult, AppFailure>> sweepOrphanedStores(
    SweepOrphanedStoresIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _sweepOrphanedStoresImpl(intent, requestId: requestId, context: context);
}

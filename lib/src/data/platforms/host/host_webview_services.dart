part of '../host_webview_adapter.dart';

extension _HostWebViewServices on HostWebViewAdapter {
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
  /// `WKWebsiteDataStore.proxyConfigurations` is process-wide and WebKit's
  /// `ProxyConfiguration` carries only a plaintext CONNECT endpoint: it has
  /// no field for proxy credentials, a bypass list or a TLS proxy leg.
  /// Reporting such a configuration as applied would be a silent lie, so the
  /// Darwin boundary refuses it with `webview.unsupported` instead. A
  /// URL-shaped host is refused too: the port takes a bare host, so its
  /// scheme (TLS) and userinfo (credentials) cannot cross the boundary.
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

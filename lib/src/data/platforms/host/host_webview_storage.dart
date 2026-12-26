part of '../host_webview_adapter.dart';

const Set<String> _storageAreas = {'local', 'session'};

extension _HostWebViewStorage on _HostWebViewAdapterBase {
  // ---- Settings, cookies and DOM storage ----

  Future<Result<EffectiveSettings, AppFailure>> _readEffectiveSettingsImpl(
    ReadEffectiveSettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('readEffectiveSettings', intent.webViewId, () async {
    final result = await _host.readEffectiveSettings(intent.webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return _effectiveFrom(result.valueOrNull);
  });

  /// Decodes a raw effective-settings reply into its typed halves.
  ///
  /// The halves are decoded independently and every failure is returned typed,
  /// naming the half and the offending field paths: a host that reports
  /// defaults stays distinguishable from a host reply that does not decode.
  Result<EffectiveSettings, AppFailure> _effectiveFrom(Object? raw) {
    if (raw is! Map) {
      return Result.err(
        _platformFailure(
          'readEffectiveSettings',
          'answered with a ${raw.runtimeType}, not a map',
        ),
      );
    }
    final map = raw.cast<Object?, Object?>();
    final settings = _settingsFrom(map['settings']);
    if (settings.isErr) return Result.err(settings.errorOrNull!);
    final report = _reportFrom(map['report']);
    if (report.isErr) return Result.err(report.errorOrNull!);
    return Result.ok(
      EffectiveSettings.fromTrusted(
        settings: settings.valueOrNull!,
        report: report.valueOrNull!,
      ),
    );
  }

  Result<WebViewSettings, AppFailure> _settingsFrom(Object? raw) {
    if (raw is! Map) {
      return Result.err(
        _platformFailure('readEffectiveSettings', 'reported no settings map'),
      );
    }
    return WebViewSettings.fromWire(
      raw.cast<String, Object?>(),
      mode: ZorphyWireMode.tolerant,
    ).fold<Result<WebViewSettings, AppFailure>>(
      Result.ok,
      (error) => Result.err(
        _platformFailure(
          'readEffectiveSettings',
          'reported settings that do not decode '
              '(${error.violations.map((violation) => violation.path).join(', ')})',
        ),
      ),
    );
  }

  Result<SettingsReport, AppFailure> _reportFrom(Object? raw) {
    if (raw is! Map) {
      return Result.err(
        _platformFailure('readEffectiveSettings', 'reported no report map'),
      );
    }
    return SettingsReport.fromWire(
      raw.cast<String, Object?>(),
      mode: ZorphyWireMode.tolerant,
    ).fold<Result<SettingsReport, AppFailure>>(
      Result.ok,
      (error) => Result.err(
        _platformFailure(
          'readEffectiveSettings',
          'reported a report that does not decode '
              '(${error.violations.map((violation) => violation.path).join(', ')})',
        ),
      ),
    );
  }

  AppFailure _platformFailure(String operation, String detail) =>
      AppFailure.unexpected(
        message: '$operation $detail',
        code: 'webview.platformFailure',
      );

  Future<Result<Cookie, AppFailure>> _setCookieImpl(
    SetCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('setCookie', intent.webViewId, () async {
    final invalid = _validateCookie(intent);
    if (invalid != null) return Result.err(invalid);
    final result = await _host.setCookie(intent.webViewId, {
      'name': intent.name,
      'value': intent.value,
      'domain': intent.domain,
      'path': intent.path,
      'expiresAt': intent.expiresAt,
      'secure': intent.secure,
      'httpOnly': intent.httpOnly,
      'sameSite': intent.sameSite,
    });
    if (result.isErr) return Result.err(result.errorOrNull!);
    final expiresAt = intent.expiresAt;
    return Result.ok(
      Cookie.fromTrusted(
        name: intent.name,
        value: intent.value,
        domain: intent.domain,
        path: intent.path,
        expiresAt: expiresAt == null ? null : DateTime.tryParse(expiresAt),
        secure: intent.secure,
        httpOnly: intent.httpOnly,
        sameSite: _sameSitePolicy(intent.sameSite),
      ),
    );
  });

  Future<Result<CookieCollection, AppFailure>> _readCookiesImpl(
    ReadCookiesIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    final url = Uri.tryParse(intent.url);
    if (url == null || !url.hasScheme || url.host.isEmpty) {
      return Result.err(
        AppFailure.unexpected(
          message: 'url is not a valid URI',
          code: 'webview.invalidRequest',
        ),
      );
    }
    return _run('readCookies', intent.webViewId, () async {
      final result = await _host.readCookies(intent.webViewId, url);
      if (result.isErr) return Result.err(result.errorOrNull!);
      final raw = result.valueOrNull;
      final entries = raw is List ? raw : const <Object?>[];
      return Result.ok(
        CookieCollection.fromTrusted(
          cookies: [
            for (final entry in entries)
              if (entry is Map) _cookieFromNative(entry),
          ].where((cookie) => !_isExpired(cookie)).toList(),
        ),
      );
    });
  }

  /// Whether [cookie]'s expiry is at or before the current clock (FR-004).
  bool _isExpired(Cookie cookie) {
    final expiresAt = cookie.expiresAt;
    return expiresAt != null && !expiresAt.isAfter(_clock());
  }

  /// The typed refusal for an invalid [SetCookieIntent], or null when valid.
  ///
  /// Validation happens before the platform is called, so a bad cookie is
  /// never partially written (FR-014).
  AppFailure? _validateCookie(SetCookieIntent intent) {
    if (intent.name.isEmpty) {
      return _invalidRequest('Cookie name must not be empty');
    }
    if (intent.domain.isEmpty) {
      return _invalidRequest('Cookie domain must not be empty');
    }
    if (!intent.path.startsWith('/')) {
      return _invalidRequest('Cookie path must start with /');
    }
    final expiresAt = intent.expiresAt;
    if (expiresAt != null && DateTime.tryParse(expiresAt) == null) {
      return _invalidRequest('Cookie expiry is not an ISO-8601 date');
    }
    if (intent.sameSite.toLowerCase() == 'none' && !intent.secure) {
      return _invalidRequest('SameSite=None requires Secure');
    }
    return null;
  }

  Future<Result<void, AppFailure>> _clearCookiesImpl(String webViewId) async {
    if (!_supports('clearCookies')) {
      return Result.err(_unsupportedFailure('clearCookies'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    return _host.clearCookies(webViewId);
  }

  Cookie _cookieFromNative(Map<Object?, Object?> map) => Cookie.fromTrusted(
    name: map['name'] as String? ?? '',
    value: map['value'] as String? ?? '',
    domain: map['domain'] as String? ?? '',
    path: map['path'] as String? ?? '/',
    expiresAt: DateTime.tryParse(map['expiresAt'] as String? ?? ''),
    secure: map['secure'] == true,
    httpOnly: map['httpOnly'] == true,
    sameSite: _sameSitePolicy(map['sameSite'] as String? ?? ''),
  );

  SameSitePolicy _sameSitePolicy(String raw) => switch (raw.toLowerCase()) {
    'none' => const NonePolicy(),
    'lax' => const LaxPolicy(),
    'strict' => const StrictPolicy(),
    _ => const UnspecifiedPolicy(),
  };

  Future<Result<WebViewHandle, AppFailure>> _deleteCookieImpl(
    DeleteCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('deleteCookie')) {
      return Result.err(_unsupportedFailure('deleteCookie'));
    }
    final problem = _unavailableFailure(intent.webViewId);
    if (problem != null) return Result.err(problem);
    if (intent.name.isEmpty) {
      return Result.err(_invalidRequest('Cookie name must not be empty'));
    }
    final result = await _host.deleteCookie(
      intent.webViewId,
      intent.name,
      intent.domain,
      intent.path,
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(WebViewHandle.fromTrusted(id: intent.webViewId));
  }

  Future<Result<StorageSnapshot, AppFailure>> _writeStorageImpl(
    WriteStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    return _run('writeStorage', intent.webViewId, () async {
      final origin = await _checkOrigin(intent.webViewId, intent.origin);
      if (origin.isErr) return Result.err(origin.errorOrNull!);
      final area = intent.area;
      if (area != 'local' && area != 'session') {
        return Result.err(
          AppFailure.unexpected(
            message: 'Unknown storage area $area',
            code: 'webview.invalidRequest',
          ),
        );
      }
      final Map<String, String> entries;
      try {
        final decoded = jsonDecode(intent.entriesJson);
        if (decoded is! Map) {
          return Result.err(_invalidStoragePayload());
        }
        entries = <String, String>{
          for (final entry in decoded.entries)
            '${entry.key}': entry.value is String
                ? entry.value as String
                : '${entry.value}',
        };
      } on FormatException {
        return Result.err(_invalidStoragePayload());
      }
      final result = await _host.writeStorage(intent.webViewId, area, entries);
      if (result.isErr) return Result.err(result.errorOrNull!);
      return Result.ok(
        StorageSnapshot.fromTrusted(area: area, entries: entries),
      );
    });
  }

  Future<Result<StorageSnapshot, AppFailure>> _readStorageImpl(
    ReadStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    return _run('readStorage', intent.webViewId, () async {
      final origin = await _checkOrigin(intent.webViewId, intent.origin);
      if (origin.isErr) return Result.err(origin.errorOrNull!);
      final area = intent.area;
      if (area != 'local' && area != 'session') {
        return Result.err(
          AppFailure.unexpected(
            message: 'Unknown storage area $area',
            code: 'webview.invalidRequest',
          ),
        );
      }
      final result = await _host.readStorage(intent.webViewId, area);
      if (result.isErr) return Result.err(result.errorOrNull!);
      final raw = result.valueOrNull;
      try {
        final decoded = raw is String ? jsonDecode(raw) : raw;
        final entries = <String, String>{};
        if (decoded is Map) {
          for (final entry in decoded.entries) {
            entries['${entry.key}'] = '${entry.value}';
          }
        }
        return Result.ok(
          StorageSnapshot.fromTrusted(area: area, entries: entries),
        );
      } on FormatException {
        return Result.err(_invalidStoragePayload());
      }
    });
  }

  Future<Result<StorageSnapshot, AppFailure>> _clearStorageImpl(
    ClearStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    return _run('clearStorage', intent.webViewId, () async {
      final origin = await _checkOrigin(intent.webViewId, intent.origin);
      if (origin.isErr) return Result.err(origin.errorOrNull!);
      final area = intent.area;
      if (area != 'local' && area != 'session') {
        return Result.err(
          AppFailure.unexpected(
            message: 'Unknown storage area $area',
            code: 'webview.invalidRequest',
          ),
        );
      }
      final result = await _host.clearStorage(intent.webViewId, area);
      if (result.isErr) return Result.err(result.errorOrNull!);
      return Result.ok(
        StorageSnapshot.fromTrusted(
          area: area,
          entries: const <String, String>{},
        ),
      );
    });
  }

  Future<Result<List<String>, AppFailure>> _listStorageOriginsImpl(
    String webViewId, {
    String? area,
  }) async {
    if (!_supports('listStorageOrigins')) {
      return Result.err(_unsupportedFailure('listStorageOrigins'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    if (area != null && !_storageAreas.contains(area)) {
      return Result.err(_invalidRequest('Unknown storage area $area'));
    }
    final result = await _host.listStorageOrigins(webViewId, area);
    if (result.isErr) return Result.err(result.errorOrNull!);
    final raw = result.valueOrNull;
    final origins = <String>{};
    if (raw is List) {
      for (final entry in raw) {
        final origin = entry is String ? _normalizedOrigin(entry) : null;
        if (origin != null) origins.add(origin);
      }
    }
    return Result.ok(origins.toList()..sort());
  }

  Future<Result<StorageSnapshot, AppFailure>> _readOriginStorageImpl(
    String webViewId,
    String origin,
    String area,
  ) async {
    if (!_supports('readOriginStorage')) {
      return Result.err(_unsupportedFailure('readOriginStorage'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    if (!_storageAreas.contains(area)) {
      return Result.err(_invalidRequest('Unknown storage area $area'));
    }
    final normalized = _normalizedOrigin(origin);
    if (normalized == null) {
      return Result.err(_invalidRequest('Origin must be scheme://host[:port]'));
    }
    final result = await _host.readOriginStorage(webViewId, normalized, area);
    if (result.isErr) return Result.err(result.errorOrNull!);
    final raw = result.valueOrNull;
    try {
      final decoded = raw is String ? jsonDecode(raw) : raw;
      final entries = <String, String>{};
      if (decoded is Map) {
        for (final entry in decoded.entries) {
          entries['${entry.key}'] = '${entry.value}';
        }
      }
      return Result.ok(
        StorageSnapshot.fromTrusted(area: area, entries: entries),
      );
    } on FormatException {
      return Result.err(_invalidStoragePayload());
    }
  }

  Future<Result<void, AppFailure>> _deleteOriginStorageImpl(
    String webViewId,
    String origin, {
    String? area,
  }) async {
    if (!_supports('deleteOriginStorage')) {
      return Result.err(_unsupportedFailure('deleteOriginStorage'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    if (area != null && !_storageAreas.contains(area)) {
      return Result.err(_invalidRequest('Unknown storage area $area'));
    }
    final normalized = _normalizedOrigin(origin);
    if (normalized == null) {
      return Result.err(_invalidRequest('Origin must be scheme://host[:port]'));
    }
    return _host.deleteOriginStorage(webViewId, normalized, area);
  }

  Future<Result<void, AppFailure>> _deleteAllStorageImpl(
    String webViewId,
  ) async {
    if (!_supports('deleteAllStorage')) {
      return Result.err(_unsupportedFailure('deleteAllStorage'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    return _host.deleteAllStorage(webViewId);
  }

  /// The canonical `scheme://host[:port]` form of [origin], or null when
  /// [origin] is not a bare origin.
  String? _normalizedOrigin(String origin) {
    final uri = Uri.tryParse(origin);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) return null;
    if (uri.hasQuery || uri.hasFragment) return null;
    if (uri.userInfo.isNotEmpty) return null;
    if (uri.path.isNotEmpty && uri.path != '/') return null;
    final port = uri.hasPort ? ':${uri.port}' : '';
    return '${uri.scheme}://${uri.host}$port';
  }

  AppFailure _invalidStoragePayload() => AppFailure.unexpected(
    message: 'entriesJson is not a JSON object',
    code: 'webview.invalidRequest',
  );

  /// Refuses a storage operation whose caller names a different origin than
  /// the one the view is on (FR-022).
  Future<Result<void, AppFailure>> _checkOrigin(
    String webViewId,
    String? expected,
  ) async {
    if (expected == null) return Result.ok(null);
    final state = await _host.readNavigationState(webViewId);
    if (state.isErr) return Result.err(state.errorOrNull!);
    final url = state.valueOrNull?.url;
    final origin = url == null ? null : '${url.scheme}://${url.authority}';
    if (origin == expected) return Result.ok(null);
    return Result.err(
      AppFailure.policyDenied(
        message: 'The page origin $origin is not $expected',
        code: 'webview.originMismatch',
      ),
    );
  }

  Future<Result<WebViewHandle, AppFailure>> _applySettingsImpl(
    ApplySettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    return _run('applySettings', intent.webViewId, () async {
      const policy = WebViewSettingsPolicy();
      final previous = _settingsById[intent.webViewId] ?? '{}';
      final plan = policy.plan(
        intent.settingsJson,
        platform: _host.capabilities.platform,
        previousJson: previous,
      );
      if (plan.isErr) return Result.err(plan.errorOrNull!);
      final settings = plan.valueOrNull!;
      final refused = _darwinRefused(settings);
      if (refused.isNotEmpty) {
        return Result.err(
          _unsupportedFailure('settings ${refused.join(', ')}'),
        );
      }
      if (settings.appliedSettings.isNotEmpty) {
        final applied = await _host.applySettings(
          intent.webViewId,
          jsonEncode(settings.appliedSettings),
        );
        if (applied.isErr) return Result.err(applied.errorOrNull!);
      }
      // Track only what the host actually received: merge the applied values
      // onto the previous profile. Storing the full effective profile would
      // record ignored/unsupported changes the host never applied, so a repeat
      // of one would look unchanged and stop being reported as ignored.
      final tracked = <String, Object?>{
        ...(jsonDecode(previous) as Map).cast<String, Object?>(),
        ...settings.appliedSettings,
      };
      _settingsById[intent.webViewId] = jsonEncode(tracked);
      return Result.ok(
        WebViewHandle.fromTrusted(
          id: intent.webViewId,
          settingsReport: settings.toReport(),
        ),
      );
    });
  }

  Future<Result<SweptStoresResult, AppFailure>> _sweepOrphanedStoresImpl(
    SweepOrphanedStoresIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('sweepOrphanedStores')) {
      return Result.err(_unsupportedFailure('sweepOrphanedStores'));
    }
    final result = await _host.sweepOrphanedStores(intent.activeProfileIds);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_sweptStoresOf(result.valueOrNull));
  }

  /// Builds a [SweptStoresResult] from a raw host reply.
  ///
  /// A malformed report degrades to a zero sweep instead of pretending a
  /// removal: the identifiers are the only proof of what was deleted.
  SweptStoresResult _sweptStoresOf(Object? raw) {
    final map = _mapOf(raw);
    final removed = _stringsOf(map?['removedIdentifiers']);
    return SweptStoresResult.fromTrusted(
      sweptCount: removed.length,
      removedIdentifiers: removed,
    );
  }
}

part of '../webview_controller.dart';

/// Storage facet: settings, cookies, DOM and origin storage operations.
base mixin _WebViewControllerStorage {
  WebViewHandle get handle;
  WebViewPlatformPort get _port;
  ZfaContext get _context;
  Result<T, AppFailure>? _refuseIfDisposed<T>();

  /// The settings report of the latest settings call, when it carried one.
  SettingsReport? _settingsReport;

  /// The effective settings report of this view (FR-007).
  ///
  /// It is the creation plan until a successful [applySettings] replaces it,
  /// so a runtime change is visible here right after the call. The report is
  /// already typed on the handle: the platform boundary decodes it once, and
  /// this getter never re-parses JSON.
  SettingsReport? get settingsReport =>
      _settingsReport ?? handle.settingsReport;

  /// Reads the cookies visible to [url].
  Future<Result<CookieCollection, AppFailure>> readCookies({required Uri url}) {
    final refusal = _refuseIfDisposed<CookieCollection>();
    if (refusal != null) return Future.value(refusal);
    return ReadCookiesUseCase(_port).call(
      ReadCookiesIntent(webViewId: handle.id, url: url.toString()),
      _context,
    );
  }

  /// Removes every cookie in this view's profile.
  Future<Result<void, AppFailure>> clearCookies() {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.clearCookies(handle.id);
  }

  /// Creates or updates the cookie identified by `(name, domain, path)`.
  Future<Result<Cookie, AppFailure>> setCookie({
    required String name,
    required String value,
    required String domain,
    required String path,
    DateTime? expiresAt,
    bool secure = false,
    bool httpOnly = false,
    String sameSite = 'unspecified',
  }) {
    final refusal = _refuseIfDisposed<Cookie>();
    if (refusal != null) return Future.value(refusal);
    return SetCookieUseCase(_port).call(
      SetCookieIntent(
        webViewId: handle.id,
        name: name,
        value: value,
        domain: domain,
        path: path,
        expiresAt: expiresAt?.toUtc().toIso8601String(),
        secure: secure,
        httpOnly: httpOnly,
        sameSite: sameSite,
      ),
      _context,
    );
  }

  /// Deletes the cookie named [name], optionally scoped by domain and path.
  Future<Result<WebViewHandle, AppFailure>> deleteCookie({
    required String name,
    String? domain,
    String? path,
  }) {
    final refusal = _refuseIfDisposed<WebViewHandle>();
    if (refusal != null) return Future.value(refusal);
    return DeleteCookieUseCase(_port).call(
      DeleteCookieIntent(
        webViewId: handle.id,
        name: name,
        domain: domain,
        path: path,
      ),
      _context,
    );
  }

  /// Writes [entries] into [area] of the page's web storage.
  Future<Result<StorageSnapshot, AppFailure>> writeStorage({
    required String area,
    required Map<String, String> entries,
    String? origin,
  }) {
    final refusal = _refuseIfDisposed<StorageSnapshot>();
    if (refusal != null) return Future.value(refusal);
    return WriteStorageUseCase(_port).call(
      WriteStorageIntent(
        webViewId: handle.id,
        area: area,
        entriesJson: jsonEncode(entries),
        origin: origin,
      ),
      _context,
    );
  }

  /// Reads [area] of the page's web storage.
  Future<Result<StorageSnapshot, AppFailure>> readStorage({
    required String area,
    String? origin,
  }) {
    final refusal = _refuseIfDisposed<StorageSnapshot>();
    if (refusal != null) return Future.value(refusal);
    return ReadStorageUseCase(_port).call(
      ReadStorageIntent(webViewId: handle.id, area: area, origin: origin),
      _context,
    );
  }

  /// Clears [area] of the page's web storage.
  Future<Result<StorageSnapshot, AppFailure>> clearStorage({
    required String area,
    String? origin,
  }) {
    final refusal = _refuseIfDisposed<StorageSnapshot>();
    if (refusal != null) return Future.value(refusal);
    return ClearStorageUseCase(_port).call(
      ClearStorageIntent(webViewId: handle.id, area: area, origin: origin),
      _context,
    );
  }

  /// Lists the origins holding storage data in this view's profile.
  ///
  /// A null [area] asks for every area; each origin appears exactly once
  /// (FR-009).
  Future<Result<List<String>, AppFailure>> listStorageOrigins({String? area}) {
    final refusal = _refuseIfDisposed<List<String>>();
    if (refusal != null) return Future.value(refusal);
    return _port.listStorageOrigins(handle.id, area: area);
  }

  /// Reads [area] of [origin] from this view's profile (FR-010).
  Future<Result<StorageSnapshot, AppFailure>> readOriginStorage({
    required String origin,
    required String area,
  }) {
    final refusal = _refuseIfDisposed<StorageSnapshot>();
    if (refusal != null) return Future.value(refusal);
    return _port.readOriginStorage(handle.id, origin, area);
  }

  /// Deletes [area] of [origin] (every area when null) from this view's
  /// profile (FR-011).
  Future<Result<void, AppFailure>> deleteOriginStorage({
    required String origin,
    String? area,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.deleteOriginStorage(handle.id, origin, area: area);
  }

  /// Deletes every storage origin of this view's profile (FR-011).
  Future<Result<void, AppFailure>> deleteAllStorage() {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.deleteAllStorage(handle.id);
  }

  /// Applies a settings change to this view.
  ///
  /// Only the fields that differ from the view's current settings reach the
  /// platform (FR-012).
  Future<Result<WebViewHandle, AppFailure>> applySettings({
    required String settingsJson,
  }) {
    final refusal = _refuseIfDisposed<WebViewHandle>();
    if (refusal != null) return Future.value(refusal);
    return ApplySettingsUseCase(_port)
        .call(
          ApplySettingsIntent(webViewId: handle.id, settingsJson: settingsJson),
          _context,
        )
        .then((result) {
          final updated = result.valueOrNull;
          if (updated != null) _settingsReport = updated.settingsReport;
          return result;
        });
  }

  /// Reads the effective settings and the last apply report.
  Future<Result<EffectiveSettings, AppFailure>> readEffectiveSettings() {
    final refusal = _refuseIfDisposed<EffectiveSettings>();
    if (refusal != null) return Future.value(refusal);
    return ReadEffectiveSettingsUseCase(_port)
        .call(ReadEffectiveSettingsIntent(webViewId: handle.id), _context);
  }
}

/// The store key of a profile, or null when its name is empty.
String? _storeKey(
  String profileId,
  bool incognito,
  ProfileStoreKeyResolver profiles,
) {
  if (profileId.isEmpty) return null;
  return profiles.storeKey(profileId, incognito: incognito);
}

Result<WebViewController, AppFailure> _invalidProfile() => Result.err(
  AppFailure.unexpected(
    message: 'profileId must not be empty',
    code: 'webview.invalidRequest',
  ),
);

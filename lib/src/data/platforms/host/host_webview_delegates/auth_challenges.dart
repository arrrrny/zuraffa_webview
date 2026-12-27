part of '../../host_webview_adapter.dart';

extension _HostWebViewDelegatesAuth on _HostWebViewAdapterBase {
  // ---- passkeys, notification permission, auth challenges and the wire encoder ----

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
}

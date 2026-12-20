import 'dart:async';
import 'dart:convert';

import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/bridge_message/bridge_message.dart';

/// The app side of the JavaScript bridge.
///
/// Owns the handler registry, the origin and payload policy, and exactly-once
/// reply settlement. It knows nothing about platforms or widgets: an adapter
/// delivers page messages here and posts the replies back
/// (contracts/bridge-protocol.md).
final class BridgeProtocol {
  BridgeProtocol({
    required List<String> allowedOrigins,
    this.maxPayloadBytes = 1024 * 1024,
    this.replyTimeout = const Duration(seconds: 30),
  }) : allowedOrigins = List<String>.unmodifiable(allowedOrigins) {
    if (maxPayloadBytes <= 0) {
      throw ArgumentError.value(
        maxPayloadBytes,
        'maxPayloadBytes',
        'must be positive',
      );
    }
    for (final entry in this.allowedOrigins) {
      if (entry.contains('*')) {
        _wildcardPatterns.add(
          RegExp('^${entry.split('*').map(RegExp.escape).join('.*')}\$'),
        );
      }
    }
  }

  /// Origins permitted to call the bridge.
  ///
  /// An entry is an exact origin (`scheme://host[:port]`), a glob where `*`
  /// matches any run of characters (`https://*.example.com` serves its
  /// subdomains), or the single entry `*` for every origin. The list is empty
  /// by default, so the bridge stays deny-by-default.
  final List<String> allowedOrigins;

  final List<RegExp> _wildcardPatterns = <RegExp>[];

  /// Maximum JSON payload size in UTF-8 bytes, inclusive.
  final int maxPayloadBytes;

  /// How long an app-to-page request waits for its reply.
  final Duration replyTimeout;

  final Map<String, Future<String> Function(BridgeMessage)> _handlers =
      <String, Future<String> Function(BridgeMessage)>{};
  final Map<String, _InFlightRequest> _inFlight = <String, _InFlightRequest>{};
  final Map<String, Completer<Result<String, AppFailure>>> _pendingReplies =
      <String, Completer<Result<String, AppFailure>>>{};
  int _nextId = 0;
  bool _disposed = false;

  /// Whether the bridge may serve calls: enabled by an allowlist, not disposed.
  bool get isEnabled => allowedOrigins.isNotEmpty && !_disposed;

  static final RegExp _handlerName = RegExp(r'^[A-Za-z][A-Za-z0-9_.-]{0,63}$');

  /// Registers [handler] under [name].
  Result<void, AppFailure> registerHandler(
    String name,
    Future<String> Function(BridgeMessage) handler,
  ) {
    if (_disposed) return Result.err(_disposedFailure);
    if (!_handlerName.hasMatch(name)) {
      return Result.err(
        AppFailure.unexpected(
          message: 'Handler name must match $_handlerName',
          code: 'webview.invalidRequest',
        ),
      );
    }
    if (_handlers.containsKey(name)) {
      return Result.err(
        AppFailure.conflict(
          message: 'Handler $name is already registered',
          code: 'webview.bridgeHandlerExists',
        ),
      );
    }
    _handlers[name] = handler;
    return Result.ok(null);
  }

  /// Removes [name] and settles its in-flight requests as handler-gone.
  Result<void, AppFailure> unregisterHandler(String name) {
    if (_disposed) return Result.err(_disposedFailure);
    if (_handlers.remove(name) == null) {
      return Result.err(
        AppFailure.notFound(
          message: 'Handler $name is not registered',
          code: 'webview.bridgeHandlerGone',
        ),
      );
    }
    for (final entry
        in _inFlight.entries
            .where((entry) => entry.value.handler == name)
            .toList()) {
      _inFlight.remove(entry.key);
      entry.value.completer.complete(
        Result.err(
          AppFailure.notFound(
            message: 'Handler $name was unregistered',
            code: 'webview.bridgeHandlerGone',
          ),
        ),
      );
    }
    return Result.ok(null);
  }

  /// Validates and runs one page-to-app request, returning its typed reply.
  Future<Result<String, AppFailure>> handlePageRequest(BridgeMessage request) {
    if (_disposed) return Future.value(Result.err(_disposedFailure));
    if (allowedOrigins.isEmpty) {
      return Future.value(Result.err(_disabled()));
    }
    if (!_originAllowed(request.origin)) {
      return Future.value(
        Result.err(
          AppFailure.policyDenied(
            message: 'Origin ${request.origin} is not allowed',
            code: 'webview.bridgeOriginDenied',
          ),
        ),
      );
    }
    if (utf8.encode(request.payloadJson).length > maxPayloadBytes) {
      return Future.value(Result.err(_tooLarge()));
    }
    if (!_isJson(request.payloadJson)) {
      return Future.value(
        Result.err(
          AppFailure.unexpected(
            message: 'The payload is not valid JSON',
            code: 'webview.invalidRequest',
          ),
        ),
      );
    }
    final handler = _handlers[request.handler];
    if (handler == null) {
      return Future.value(
        Result.err(
          AppFailure.notFound(
            message: 'No handler named ${request.handler}',
            code: 'webview.bridgeHandlerGone',
          ),
        ),
      );
    }

    final completer = Completer<Result<String, AppFailure>>();
    _inFlight[request.id] = _InFlightRequest(
      handler: request.handler,
      completer: completer,
    );
    unawaited(
      handler(request)
          .then(
            (reply) {
              if (!completer.isCompleted) completer.complete(Result.ok(reply));
            },
            onError: (Object error, StackTrace stackTrace) {
              if (!completer.isCompleted) {
                completer.complete(
                  Result.err(AppFailure.from(error, stackTrace)),
                );
              }
            },
          )
          .whenComplete(() => _inFlight.remove(request.id)),
    );
    return completer.future;
  }

  /// Posts an app-to-page message and returns its correlation id and reply.
  ///
  /// The caller is responsible for scheduling [expire] after [replyTimeout];
  /// keeping the timer outside makes the settlement logic deterministic.
  ({String id, Future<Result<String, AppFailure>> reply}) sendToPage({
    required String handler,
    required String payloadJson,
  }) {
    final id = 'app-${_nextId++}';
    if (_disposed) {
      return (id: id, reply: Future.value(Result.err(_disposedFailure)));
    }
    if (allowedOrigins.isEmpty) {
      return (id: id, reply: Future.value(Result.err(_disabled())));
    }
    if (utf8.encode(payloadJson).length > maxPayloadBytes) {
      return (id: id, reply: Future.value(Result.err(_tooLarge())));
    }
    if (!_isJson(payloadJson)) {
      return (
        id: id,
        reply: Future.value(
          Result.err(
            AppFailure.unexpected(
              message: 'The payload is not valid JSON',
              code: 'webview.invalidRequest',
            ),
          ),
        ),
      );
    }
    final completer = Completer<Result<String, AppFailure>>();
    _pendingReplies[id] = completer;
    return (id: id, reply: completer.future);
  }

  /// Settles the outstanding request [replyTo] with the page's answer.
  ///
  /// A duplicate or late reply is ignored.
  void completePageReply({
    required String replyTo,
    required String payloadJson,
  }) {
    final completer = _pendingReplies.remove(replyTo);
    if (completer == null || completer.isCompleted) return;
    completer.complete(Result.ok(payloadJson));
  }

  /// Settles the outstanding request [id] as timed out; a late reply is ignored.
  void expire(String id) {
    final completer = _pendingReplies.remove(id);
    if (completer == null || completer.isCompleted) return;
    completer.complete(
      Result.err(
        AppFailure.timeout(
          message: 'The page did not reply within $replyTimeout',
          code: 'webview.timeout',
        ),
      ),
    );
  }

  /// Settles everything outstanding and clears the registry. Idempotent.
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    for (final request in _inFlight.values) {
      if (!request.completer.isCompleted) {
        request.completer.complete(Result.err(_disposedFailure));
      }
    }
    _inFlight.clear();
    for (final completer in _pendingReplies.values) {
      if (!completer.isCompleted) {
        completer.complete(Result.err(_disposedFailure));
      }
    }
    _pendingReplies.clear();
    _handlers.clear();
  }

  bool _isJson(String raw) {
    try {
      jsonDecode(raw);
      return true;
    } on FormatException {
      return false;
    }
  }

  /// Whether [origin] is served by [allowedOrigins].
  ///
  /// An empty origin is never served, an exact entry matches only itself, and
  /// a wildcard entry matches the compiled glob. A parseable http(s) origin is
  /// normalized to its `scheme://host[:port]` form first, so a path or query
  /// cannot satisfy a host glob. An empty allowlist serves nothing.
  bool _originAllowed(String origin) {
    if (origin.isEmpty) return false;
    final parsed = Uri.tryParse(origin);
    final candidate =
        parsed != null &&
            (parsed.scheme == 'http' || parsed.scheme == 'https') &&
            parsed.host.isNotEmpty
        ? parsed.origin
        : origin;
    if (allowedOrigins.contains(candidate)) return true;
    for (final pattern in _wildcardPatterns) {
      if (pattern.hasMatch(candidate)) return true;
    }
    return false;
  }

  AppFailure get _disposedFailure => AppFailure.conflict(
    message: 'The bridge has been disposed',
    code: 'webview.disposed',
  );

  AppFailure _disabled() => AppFailure.policyDenied(
    message: 'The bridge is disabled',
    code: 'webview.bridgeDisabled',
  );

  AppFailure _tooLarge() => AppFailure.boundaryViolation(
    message: 'The payload exceeds $maxPayloadBytes bytes',
    violations: const [],
    code: 'webview.resultTooLarge',
  );
}

final class _InFlightRequest {
  _InFlightRequest({required this.handler, required this.completer});

  final String handler;
  final Completer<Result<String, AppFailure>> completer;
}

// dart format width=80
part of 'web_resource_error.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

sealed class WebResourceError
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const WebResourceError();

  static const String messagePointer = '/message';

  static const String statusCodePointer = '/statusCode';

  static const String capabilityPointer = '/capability';

  static const String originPointer = '/origin';

  static const String capPointer = '/cap';

  static const String limitBytesPointer = '/limitBytes';

  static const String platformCodePointer = '/platformCode';

  static ZorphyBoundaryResult<WebResourceError> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'network_error':
          return NetworkError.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebResourceError>>(
            (value) => BoundaryOk<WebResourceError>(value),
            (error) => BoundaryErr<WebResourceError>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'timeout_error':
          return TimeoutError.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebResourceError>>(
            (value) => BoundaryOk<WebResourceError>(value),
            (error) => BoundaryErr<WebResourceError>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'http_error':
          return HttpError.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebResourceError>>(
            (value) => BoundaryOk<WebResourceError>(value),
            (error) => BoundaryErr<WebResourceError>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'cancelled_error':
          return CancelledError.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebResourceError>>(
            (value) => BoundaryOk<WebResourceError>(value),
            (error) => BoundaryErr<WebResourceError>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'tls_error':
          return TlsError.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebResourceError>>(
            (value) => BoundaryOk<WebResourceError>(value),
            (error) => BoundaryErr<WebResourceError>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'platform_unsupported_error':
          return PlatformUnsupportedError.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebResourceError>>(
            (value) => BoundaryOk<WebResourceError>(value),
            (error) => BoundaryErr<WebResourceError>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'permission_error':
          return PermissionError.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebResourceError>>(
            (value) => BoundaryOk<WebResourceError>(value),
            (error) => BoundaryErr<WebResourceError>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'disposed_error':
          return DisposedError.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebResourceError>>(
            (value) => BoundaryOk<WebResourceError>(value),
            (error) => BoundaryErr<WebResourceError>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'capacity_exceeded_error':
          return CapacityExceededError.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebResourceError>>(
            (value) => BoundaryOk<WebResourceError>(value),
            (error) => BoundaryErr<WebResourceError>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'result_too_large_error':
          return ResultTooLargeError.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebResourceError>>(
            (value) => BoundaryOk<WebResourceError>(value),
            (error) => BoundaryErr<WebResourceError>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'bridge_origin_denied_error':
          return BridgeOriginDeniedError.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebResourceError>>(
            (value) => BoundaryOk<WebResourceError>(value),
            (error) => BoundaryErr<WebResourceError>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'unknown_platform_error':
          return UnknownPlatformError.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebResourceError>>(
            (value) => BoundaryOk<WebResourceError>(value),
            (error) => BoundaryErr<WebResourceError>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<WebResourceError>(
      targetType: 'WebResourceError',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: network_error, timeout_error, http_error, cancelled_error, tls_error, platform_unsupported_error, permission_error, disposed_error, capacity_exceeded_error, result_too_large_error, bridge_origin_denied_error, unknown_platform_error)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<WebResourceError> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebResourceError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebResourceError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebResourceError, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messagePointer => ZorphyLens<WebResourceError, Object?>(
        path: messagePointer,
        get: (root) => switch (root) {
          NetworkError _node => _node.message,
          TimeoutError _node => _node.message,
          HttpError _node => _node.message,
          CancelledError _node => _node.message,
          TlsError _node => _node.message,
          PlatformUnsupportedError _node => _node.message,
          PermissionError _node => _node.message,
          DisposedError _node => _node.message,
          CapacityExceededError _node => _node.message,
          ResultTooLargeError _node => _node.message,
          UnknownPlatformError _node => _node.message,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NetworkError _node => _node.copyWith(message: value as String),
          TimeoutError _node => _node.copyWith(message: value as String),
          HttpError _node => _node.copyWith(message: value as String),
          CancelledError _node => _node.copyWith(message: value as String),
          TlsError _node => _node.copyWith(message: value as String),
          PlatformUnsupportedError _node => _node.copyWith(
            message: value as String,
          ),
          PermissionError _node => _node.copyWith(message: value as String),
          DisposedError _node => _node.copyWith(message: value as String),
          CapacityExceededError _node => _node.copyWith(
            message: value as String,
          ),
          ResultTooLargeError _node => _node.copyWith(message: value as String),
          UnknownPlatformError _node => _node.copyWith(
            message: value as String,
          ),
          _ => root,
        },
      ),
      statusCodePointer => ZorphyLens<WebResourceError, Object?>(
        path: statusCodePointer,
        get: (root) => switch (root) {
          NetworkError _node => _node.statusCode,
          HttpError _node => _node.statusCode,
          _ => null,
        },
        set: (root, value) => switch (root) {
          NetworkError _node => _node.copyWith(statusCode: value as int?),
          HttpError _node => _node.copyWith(statusCode: value as int),
          _ => root,
        },
      ),
      capabilityPointer => ZorphyLens<WebResourceError, Object?>(
        path: capabilityPointer,
        get: (root) => switch (root) {
          PlatformUnsupportedError _node => _node.capability,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PlatformUnsupportedError _node => _node.copyWith(
            capability: value as String,
          ),
          _ => root,
        },
      ),
      originPointer => ZorphyLens<WebResourceError, Object?>(
        path: originPointer,
        get: (root) => switch (root) {
          PermissionError _node => _node.origin,
          BridgeOriginDeniedError _node => _node.origin,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PermissionError _node => _node.copyWith(origin: value as String?),
          BridgeOriginDeniedError _node => _node.copyWith(
            origin: value as String,
          ),
          _ => root,
        },
      ),
      capPointer => ZorphyLens<WebResourceError, Object?>(
        path: capPointer,
        get: (root) => switch (root) {
          CapacityExceededError _node => _node.cap,
          _ => null,
        },
        set: (root, value) => switch (root) {
          CapacityExceededError _node => _node.copyWith(cap: value as int),
          _ => root,
        },
      ),
      limitBytesPointer => ZorphyLens<WebResourceError, Object?>(
        path: limitBytesPointer,
        get: (root) => switch (root) {
          ResultTooLargeError _node => _node.limitBytes,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ResultTooLargeError _node => _node.copyWith(limitBytes: value as int),
          _ => root,
        },
      ),
      platformCodePointer => ZorphyLens<WebResourceError, Object?>(
        path: platformCodePointer,
        get: (root) => switch (root) {
          UnknownPlatformError _node => _node.platformCode,
          _ => null,
        },
        set: (root, value) => switch (root) {
          UnknownPlatformError _node => _node.copyWith(
            platformCode: value as String?,
          ),
          _ => root,
        },
      ),
      _ => null,
    };
  }
}

final class NetworkError extends WebResourceError
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const NetworkError.fromTrusted({required this.message, this.statusCode});

  final String message;

  final int? statusCode;

  static const NetworkErrorLenses lenses = NetworkErrorLenses();

  static const String messagePointer = '/message';

  static const String statusCodePointer = '/statusCode';

  NetworkErrorCopyWith get copyWith => _NetworkErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NetworkError &&
        this.message == other.message &&
        this.statusCode == other.statusCode;
  }

  @override
  int get hashCode => Object.hashAll([message, statusCode]);

  @override
  String toString() =>
      'NetworkError(message: ${message}, statusCode: ${statusCode})';

  static ZorphyBoundaryResult<NetworkError> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<NetworkError>(
        targetType: 'NetworkError',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'message', 'statusCode', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    final Object? raw_statusCode = rawMap['statusCode'];
    int? _statusCode;
    if (raw_statusCode != null) {
      _statusCode = _boundaryAs<int>(
        raw_statusCode,
        statusCodePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<NetworkError>(
        targetType: 'NetworkError',
        violations: violations,
      );
    }
    return BoundaryOk<NetworkError>(
      NetworkError.fromTrusted(message: _message!, statusCode: _statusCode),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NetworkError',
      );
    }
    final map = <String, Object?>{'kind': 'network_error'};
    map['message'] = this.message;
    final _statusCode = this.statusCode;
    if (_statusCode != null) {
      map['statusCode'] = _statusCode;
    }
    return map;
  }

  static ZorphyBoundaryResult<NetworkError> fromJson(
    Map<String, dynamic> json,
  ) {
    return NetworkError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NetworkError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NetworkError, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messagePointer => ZorphyLens<NetworkError, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      statusCodePointer => ZorphyLens<NetworkError, Object?>(
        path: statusCodePointer,
        get: (root) => root.statusCode,
        set: (root, value) => root.copyWith(statusCode: value as int?),
      ),
      _ => null,
    };
  }
}

abstract interface class NetworkErrorCopyWith {
  NetworkError call({String? message, Object? statusCode = _sentinel});
}

final class _NetworkErrorCopyWith implements NetworkErrorCopyWith {
  const _NetworkErrorCopyWith(this._value);

  final NetworkError _value;

  @override
  NetworkError call({Object? message, Object? statusCode = _sentinel}) {
    _value;
    return NetworkError.fromTrusted(
      message: message == null ? _value.message : message as String,
      statusCode: _zorphyCopyWithIdentical(statusCode, _sentinel)
          ? _value.statusCode
          : statusCode as int?,
    );
  }
}

final class TimeoutError extends WebResourceError
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const TimeoutError.fromTrusted({required this.message});

  final String message;

  static const TimeoutErrorLenses lenses = TimeoutErrorLenses();

  static const String messagePointer = '/message';

  TimeoutErrorCopyWith get copyWith => _TimeoutErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TimeoutError && this.message == other.message;
  }

  @override
  int get hashCode => Object.hashAll([message]);

  @override
  String toString() => 'TimeoutError(message: ${message})';

  static ZorphyBoundaryResult<TimeoutError> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<TimeoutError>(
        targetType: 'TimeoutError',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'message', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<TimeoutError>(
        targetType: 'TimeoutError',
        violations: violations,
      );
    }
    return BoundaryOk<TimeoutError>(
      TimeoutError.fromTrusted(message: _message!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding TimeoutError',
      );
    }
    final map = <String, Object?>{'kind': 'timeout_error'};
    map['message'] = this.message;
    return map;
  }

  static ZorphyBoundaryResult<TimeoutError> fromJson(
    Map<String, dynamic> json,
  ) {
    return TimeoutError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [TimeoutError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<TimeoutError, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messagePointer => ZorphyLens<TimeoutError, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class TimeoutErrorCopyWith {
  TimeoutError call({String? message});
}

final class _TimeoutErrorCopyWith implements TimeoutErrorCopyWith {
  const _TimeoutErrorCopyWith(this._value);

  final TimeoutError _value;

  @override
  TimeoutError call({Object? message}) {
    _value;
    return TimeoutError.fromTrusted(
      message: message == null ? _value.message : message as String,
    );
  }
}

final class HttpError extends WebResourceError
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const HttpError.fromTrusted({
    required this.message,
    required this.statusCode,
  });

  final String message;

  final int statusCode;

  static const HttpErrorLenses lenses = HttpErrorLenses();

  static const String messagePointer = '/message';

  static const String statusCodePointer = '/statusCode';

  HttpErrorCopyWith get copyWith => _HttpErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HttpError &&
        this.message == other.message &&
        this.statusCode == other.statusCode;
  }

  @override
  int get hashCode => Object.hashAll([message, statusCode]);

  @override
  String toString() =>
      'HttpError(message: ${message}, statusCode: ${statusCode})';

  static ZorphyBoundaryResult<HttpError> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<HttpError>(
        targetType: 'HttpError',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'message', 'statusCode', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    final Object? raw_statusCode = rawMap['statusCode'];
    final int? _statusCode = _boundaryAs<int>(
      raw_statusCode,
      statusCodePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<HttpError>(
        targetType: 'HttpError',
        violations: violations,
      );
    }
    return BoundaryOk<HttpError>(
      HttpError.fromTrusted(message: _message!, statusCode: _statusCode!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding HttpError',
      );
    }
    final map = <String, Object?>{'kind': 'http_error'};
    map['message'] = this.message;
    map['statusCode'] = this.statusCode;
    return map;
  }

  static ZorphyBoundaryResult<HttpError> fromJson(Map<String, dynamic> json) {
    return HttpError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [HttpError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<HttpError, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messagePointer => ZorphyLens<HttpError, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      statusCodePointer => ZorphyLens<HttpError, Object?>(
        path: statusCodePointer,
        get: (root) => root.statusCode,
        set: (root, value) => root.copyWith(statusCode: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class HttpErrorCopyWith {
  HttpError call({String? message, int? statusCode});
}

final class _HttpErrorCopyWith implements HttpErrorCopyWith {
  const _HttpErrorCopyWith(this._value);

  final HttpError _value;

  @override
  HttpError call({Object? message, Object? statusCode}) {
    _value;
    return HttpError.fromTrusted(
      message: message == null ? _value.message : message as String,
      statusCode: statusCode == null ? _value.statusCode : statusCode as int,
    );
  }
}

final class CancelledError extends WebResourceError
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const CancelledError.fromTrusted({required this.message});

  final String message;

  static const CancelledErrorLenses lenses = CancelledErrorLenses();

  static const String messagePointer = '/message';

  CancelledErrorCopyWith get copyWith => _CancelledErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CancelledError && this.message == other.message;
  }

  @override
  int get hashCode => Object.hashAll([message]);

  @override
  String toString() => 'CancelledError(message: ${message})';

  static ZorphyBoundaryResult<CancelledError> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<CancelledError>(
        targetType: 'CancelledError',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'message', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<CancelledError>(
        targetType: 'CancelledError',
        violations: violations,
      );
    }
    return BoundaryOk<CancelledError>(
      CancelledError.fromTrusted(message: _message!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding CancelledError',
      );
    }
    final map = <String, Object?>{'kind': 'cancelled_error'};
    map['message'] = this.message;
    return map;
  }

  static ZorphyBoundaryResult<CancelledError> fromJson(
    Map<String, dynamic> json,
  ) {
    return CancelledError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CancelledError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CancelledError, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messagePointer => ZorphyLens<CancelledError, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class CancelledErrorCopyWith {
  CancelledError call({String? message});
}

final class _CancelledErrorCopyWith implements CancelledErrorCopyWith {
  const _CancelledErrorCopyWith(this._value);

  final CancelledError _value;

  @override
  CancelledError call({Object? message}) {
    _value;
    return CancelledError.fromTrusted(
      message: message == null ? _value.message : message as String,
    );
  }
}

final class TlsError extends WebResourceError
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const TlsError.fromTrusted({required this.message});

  final String message;

  static const TlsErrorLenses lenses = TlsErrorLenses();

  static const String messagePointer = '/message';

  TlsErrorCopyWith get copyWith => _TlsErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TlsError && this.message == other.message;
  }

  @override
  int get hashCode => Object.hashAll([message]);

  @override
  String toString() => 'TlsError(message: ${message})';

  static ZorphyBoundaryResult<TlsError> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<TlsError>(
        targetType: 'TlsError',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'message', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<TlsError>(
        targetType: 'TlsError',
        violations: violations,
      );
    }
    return BoundaryOk<TlsError>(TlsError.fromTrusted(message: _message!));
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding TlsError',
      );
    }
    final map = <String, Object?>{'kind': 'tls_error'};
    map['message'] = this.message;
    return map;
  }

  static ZorphyBoundaryResult<TlsError> fromJson(Map<String, dynamic> json) {
    return TlsError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [TlsError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<TlsError, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messagePointer => ZorphyLens<TlsError, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class TlsErrorCopyWith {
  TlsError call({String? message});
}

final class _TlsErrorCopyWith implements TlsErrorCopyWith {
  const _TlsErrorCopyWith(this._value);

  final TlsError _value;

  @override
  TlsError call({Object? message}) {
    _value;
    return TlsError.fromTrusted(
      message: message == null ? _value.message : message as String,
    );
  }
}

final class PlatformUnsupportedError extends WebResourceError
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PlatformUnsupportedError.fromTrusted({
    required this.message,
    required this.capability,
  });

  final String message;

  final String capability;

  static const PlatformUnsupportedErrorLenses lenses =
      PlatformUnsupportedErrorLenses();

  static const String messagePointer = '/message';

  static const String capabilityPointer = '/capability';

  PlatformUnsupportedErrorCopyWith get copyWith =>
      _PlatformUnsupportedErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PlatformUnsupportedError &&
        this.message == other.message &&
        this.capability == other.capability;
  }

  @override
  int get hashCode => Object.hashAll([message, capability]);

  @override
  String toString() =>
      'PlatformUnsupportedError(message: ${message}, capability: ${capability})';

  static ZorphyBoundaryResult<PlatformUnsupportedError> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<PlatformUnsupportedError>(
        targetType: 'PlatformUnsupportedError',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'message', 'capability', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    final Object? raw_capability = rawMap['capability'];
    final String? _capability = _boundaryAs<String>(
      raw_capability,
      capabilityPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PlatformUnsupportedError>(
        targetType: 'PlatformUnsupportedError',
        violations: violations,
      );
    }
    return BoundaryOk<PlatformUnsupportedError>(
      PlatformUnsupportedError.fromTrusted(
        message: _message!,
        capability: _capability!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PlatformUnsupportedError',
      );
    }
    final map = <String, Object?>{'kind': 'platform_unsupported_error'};
    map['message'] = this.message;
    map['capability'] = this.capability;
    return map;
  }

  static ZorphyBoundaryResult<PlatformUnsupportedError> fromJson(
    Map<String, dynamic> json,
  ) {
    return PlatformUnsupportedError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PlatformUnsupportedError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PlatformUnsupportedError, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      messagePointer => ZorphyLens<PlatformUnsupportedError, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      capabilityPointer => ZorphyLens<PlatformUnsupportedError, Object?>(
        path: capabilityPointer,
        get: (root) => root.capability,
        set: (root, value) => root.copyWith(capability: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class PlatformUnsupportedErrorCopyWith {
  PlatformUnsupportedError call({String? message, String? capability});
}

final class _PlatformUnsupportedErrorCopyWith
    implements PlatformUnsupportedErrorCopyWith {
  const _PlatformUnsupportedErrorCopyWith(this._value);

  final PlatformUnsupportedError _value;

  @override
  PlatformUnsupportedError call({Object? message, Object? capability}) {
    _value;
    return PlatformUnsupportedError.fromTrusted(
      message: message == null ? _value.message : message as String,
      capability: capability == null ? _value.capability : capability as String,
    );
  }
}

final class PermissionError extends WebResourceError
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PermissionError.fromTrusted({required this.message, this.origin});

  final String message;

  final String? origin;

  static const PermissionErrorLenses lenses = PermissionErrorLenses();

  static const String messagePointer = '/message';

  static const String originPointer = '/origin';

  PermissionErrorCopyWith get copyWith => _PermissionErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PermissionError &&
        this.message == other.message &&
        this.origin == other.origin;
  }

  @override
  int get hashCode => Object.hashAll([message, origin]);

  @override
  String toString() =>
      'PermissionError(message: ${message}, origin: ${origin})';

  static ZorphyBoundaryResult<PermissionError> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<PermissionError>(
        targetType: 'PermissionError',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'message', 'origin', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    final Object? raw_origin = rawMap['origin'];
    String? _origin;
    if (raw_origin != null) {
      _origin = _boundaryAs<String>(raw_origin, originPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PermissionError>(
        targetType: 'PermissionError',
        violations: violations,
      );
    }
    return BoundaryOk<PermissionError>(
      PermissionError.fromTrusted(message: _message!, origin: _origin),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PermissionError',
      );
    }
    final map = <String, Object?>{'kind': 'permission_error'};
    map['message'] = this.message;
    final _origin = this.origin;
    if (_origin != null) {
      map['origin'] = _origin;
    }
    return map;
  }

  static ZorphyBoundaryResult<PermissionError> fromJson(
    Map<String, dynamic> json,
  ) {
    return PermissionError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PermissionError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PermissionError, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messagePointer => ZorphyLens<PermissionError, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      originPointer => ZorphyLens<PermissionError, Object?>(
        path: originPointer,
        get: (root) => root.origin,
        set: (root, value) => root.copyWith(origin: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class PermissionErrorCopyWith {
  PermissionError call({String? message, Object? origin = _sentinel});
}

final class _PermissionErrorCopyWith implements PermissionErrorCopyWith {
  const _PermissionErrorCopyWith(this._value);

  final PermissionError _value;

  @override
  PermissionError call({Object? message, Object? origin = _sentinel}) {
    _value;
    return PermissionError.fromTrusted(
      message: message == null ? _value.message : message as String,
      origin: _zorphyCopyWithIdentical(origin, _sentinel)
          ? _value.origin
          : origin as String?,
    );
  }
}

final class DisposedError extends WebResourceError
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const DisposedError.fromTrusted({required this.message});

  final String message;

  static const DisposedErrorLenses lenses = DisposedErrorLenses();

  static const String messagePointer = '/message';

  DisposedErrorCopyWith get copyWith => _DisposedErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DisposedError && this.message == other.message;
  }

  @override
  int get hashCode => Object.hashAll([message]);

  @override
  String toString() => 'DisposedError(message: ${message})';

  static ZorphyBoundaryResult<DisposedError> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<DisposedError>(
        targetType: 'DisposedError',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'message', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<DisposedError>(
        targetType: 'DisposedError',
        violations: violations,
      );
    }
    return BoundaryOk<DisposedError>(
      DisposedError.fromTrusted(message: _message!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding DisposedError',
      );
    }
    final map = <String, Object?>{'kind': 'disposed_error'};
    map['message'] = this.message;
    return map;
  }

  static ZorphyBoundaryResult<DisposedError> fromJson(
    Map<String, dynamic> json,
  ) {
    return DisposedError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [DisposedError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<DisposedError, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messagePointer => ZorphyLens<DisposedError, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class DisposedErrorCopyWith {
  DisposedError call({String? message});
}

final class _DisposedErrorCopyWith implements DisposedErrorCopyWith {
  const _DisposedErrorCopyWith(this._value);

  final DisposedError _value;

  @override
  DisposedError call({Object? message}) {
    _value;
    return DisposedError.fromTrusted(
      message: message == null ? _value.message : message as String,
    );
  }
}

final class CapacityExceededError extends WebResourceError
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const CapacityExceededError.fromTrusted({
    required this.message,
    required this.cap,
  });

  final String message;

  final int cap;

  static const CapacityExceededErrorLenses lenses =
      CapacityExceededErrorLenses();

  static const String messagePointer = '/message';

  static const String capPointer = '/cap';

  CapacityExceededErrorCopyWith get copyWith =>
      _CapacityExceededErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CapacityExceededError &&
        this.message == other.message &&
        this.cap == other.cap;
  }

  @override
  int get hashCode => Object.hashAll([message, cap]);

  @override
  String toString() =>
      'CapacityExceededError(message: ${message}, cap: ${cap})';

  static ZorphyBoundaryResult<CapacityExceededError> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<CapacityExceededError>(
        targetType: 'CapacityExceededError',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'message', 'cap', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    final Object? raw_cap = rawMap['cap'];
    final int? _cap = _boundaryAs<int>(raw_cap, capPointer, violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<CapacityExceededError>(
        targetType: 'CapacityExceededError',
        violations: violations,
      );
    }
    return BoundaryOk<CapacityExceededError>(
      CapacityExceededError.fromTrusted(message: _message!, cap: _cap!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding CapacityExceededError',
      );
    }
    final map = <String, Object?>{'kind': 'capacity_exceeded_error'};
    map['message'] = this.message;
    map['cap'] = this.cap;
    return map;
  }

  static ZorphyBoundaryResult<CapacityExceededError> fromJson(
    Map<String, dynamic> json,
  ) {
    return CapacityExceededError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CapacityExceededError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CapacityExceededError, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      messagePointer => ZorphyLens<CapacityExceededError, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      capPointer => ZorphyLens<CapacityExceededError, Object?>(
        path: capPointer,
        get: (root) => root.cap,
        set: (root, value) => root.copyWith(cap: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class CapacityExceededErrorCopyWith {
  CapacityExceededError call({String? message, int? cap});
}

final class _CapacityExceededErrorCopyWith
    implements CapacityExceededErrorCopyWith {
  const _CapacityExceededErrorCopyWith(this._value);

  final CapacityExceededError _value;

  @override
  CapacityExceededError call({Object? message, Object? cap}) {
    _value;
    return CapacityExceededError.fromTrusted(
      message: message == null ? _value.message : message as String,
      cap: cap == null ? _value.cap : cap as int,
    );
  }
}

final class ResultTooLargeError extends WebResourceError
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ResultTooLargeError.fromTrusted({
    required this.message,
    required this.limitBytes,
  });

  final String message;

  final int limitBytes;

  static const ResultTooLargeErrorLenses lenses = ResultTooLargeErrorLenses();

  static const String messagePointer = '/message';

  static const String limitBytesPointer = '/limitBytes';

  ResultTooLargeErrorCopyWith get copyWith =>
      _ResultTooLargeErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ResultTooLargeError &&
        this.message == other.message &&
        this.limitBytes == other.limitBytes;
  }

  @override
  int get hashCode => Object.hashAll([message, limitBytes]);

  @override
  String toString() =>
      'ResultTooLargeError(message: ${message}, limitBytes: ${limitBytes})';

  static ZorphyBoundaryResult<ResultTooLargeError> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<ResultTooLargeError>(
        targetType: 'ResultTooLargeError',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'message', 'limitBytes', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    final Object? raw_limitBytes = rawMap['limitBytes'];
    final int? _limitBytes = _boundaryAs<int>(
      raw_limitBytes,
      limitBytesPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ResultTooLargeError>(
        targetType: 'ResultTooLargeError',
        violations: violations,
      );
    }
    return BoundaryOk<ResultTooLargeError>(
      ResultTooLargeError.fromTrusted(
        message: _message!,
        limitBytes: _limitBytes!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ResultTooLargeError',
      );
    }
    final map = <String, Object?>{'kind': 'result_too_large_error'};
    map['message'] = this.message;
    map['limitBytes'] = this.limitBytes;
    return map;
  }

  static ZorphyBoundaryResult<ResultTooLargeError> fromJson(
    Map<String, dynamic> json,
  ) {
    return ResultTooLargeError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ResultTooLargeError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ResultTooLargeError, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messagePointer => ZorphyLens<ResultTooLargeError, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      limitBytesPointer => ZorphyLens<ResultTooLargeError, Object?>(
        path: limitBytesPointer,
        get: (root) => root.limitBytes,
        set: (root, value) => root.copyWith(limitBytes: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class ResultTooLargeErrorCopyWith {
  ResultTooLargeError call({String? message, int? limitBytes});
}

final class _ResultTooLargeErrorCopyWith
    implements ResultTooLargeErrorCopyWith {
  const _ResultTooLargeErrorCopyWith(this._value);

  final ResultTooLargeError _value;

  @override
  ResultTooLargeError call({Object? message, Object? limitBytes}) {
    _value;
    return ResultTooLargeError.fromTrusted(
      message: message == null ? _value.message : message as String,
      limitBytes: limitBytes == null ? _value.limitBytes : limitBytes as int,
    );
  }
}

final class BridgeOriginDeniedError extends WebResourceError
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const BridgeOriginDeniedError.fromTrusted({required this.origin});

  final String origin;

  static const BridgeOriginDeniedErrorLenses lenses =
      BridgeOriginDeniedErrorLenses();

  static const String originPointer = '/origin';

  BridgeOriginDeniedErrorCopyWith get copyWith =>
      _BridgeOriginDeniedErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BridgeOriginDeniedError && this.origin == other.origin;
  }

  @override
  int get hashCode => Object.hashAll([origin]);

  @override
  String toString() => 'BridgeOriginDeniedError(origin: ${origin})';

  static ZorphyBoundaryResult<BridgeOriginDeniedError> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<BridgeOriginDeniedError>(
        targetType: 'BridgeOriginDeniedError',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'origin', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_origin = rawMap['origin'];
    final String? _origin = _boundaryAs<String>(
      raw_origin,
      originPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<BridgeOriginDeniedError>(
        targetType: 'BridgeOriginDeniedError',
        violations: violations,
      );
    }
    return BoundaryOk<BridgeOriginDeniedError>(
      BridgeOriginDeniedError.fromTrusted(origin: _origin!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding BridgeOriginDeniedError',
      );
    }
    final map = <String, Object?>{'kind': 'bridge_origin_denied_error'};
    map['origin'] = this.origin;
    return map;
  }

  static ZorphyBoundaryResult<BridgeOriginDeniedError> fromJson(
    Map<String, dynamic> json,
  ) {
    return BridgeOriginDeniedError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [BridgeOriginDeniedError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<BridgeOriginDeniedError, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      originPointer => ZorphyLens<BridgeOriginDeniedError, Object?>(
        path: originPointer,
        get: (root) => root.origin,
        set: (root, value) => root.copyWith(origin: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class BridgeOriginDeniedErrorCopyWith {
  BridgeOriginDeniedError call({String? origin});
}

final class _BridgeOriginDeniedErrorCopyWith
    implements BridgeOriginDeniedErrorCopyWith {
  const _BridgeOriginDeniedErrorCopyWith(this._value);

  final BridgeOriginDeniedError _value;

  @override
  BridgeOriginDeniedError call({Object? origin}) {
    _value;
    return BridgeOriginDeniedError.fromTrusted(
      origin: origin == null ? _value.origin : origin as String,
    );
  }
}

final class UnknownPlatformError extends WebResourceError
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const UnknownPlatformError.fromTrusted({
    required this.message,
    this.platformCode,
  });

  final String message;

  final String? platformCode;

  static const UnknownPlatformErrorLenses lenses = UnknownPlatformErrorLenses();

  static const String messagePointer = '/message';

  static const String platformCodePointer = '/platformCode';

  UnknownPlatformErrorCopyWith get copyWith =>
      _UnknownPlatformErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UnknownPlatformError &&
        this.message == other.message &&
        this.platformCode == other.platformCode;
  }

  @override
  int get hashCode => Object.hashAll([message, platformCode]);

  @override
  String toString() =>
      'UnknownPlatformError(message: ${message}, platformCode: ${platformCode})';

  static ZorphyBoundaryResult<UnknownPlatformError> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<UnknownPlatformError>(
        targetType: 'UnknownPlatformError',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'message', 'platformCode', 'kind'}.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    final Object? raw_platformCode = rawMap['platformCode'];
    String? _platformCode;
    if (raw_platformCode != null) {
      _platformCode = _boundaryAs<String>(
        raw_platformCode,
        platformCodePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<UnknownPlatformError>(
        targetType: 'UnknownPlatformError',
        violations: violations,
      );
    }
    return BoundaryOk<UnknownPlatformError>(
      UnknownPlatformError.fromTrusted(
        message: _message!,
        platformCode: _platformCode,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding UnknownPlatformError',
      );
    }
    final map = <String, Object?>{'kind': 'unknown_platform_error'};
    map['message'] = this.message;
    final _platformCode = this.platformCode;
    if (_platformCode != null) {
      map['platformCode'] = _platformCode;
    }
    return map;
  }

  static ZorphyBoundaryResult<UnknownPlatformError> fromJson(
    Map<String, dynamic> json,
  ) {
    return UnknownPlatformError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [UnknownPlatformError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<UnknownPlatformError, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      messagePointer => ZorphyLens<UnknownPlatformError, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      platformCodePointer => ZorphyLens<UnknownPlatformError, Object?>(
        path: platformCodePointer,
        get: (root) => root.platformCode,
        set: (root, value) => root.copyWith(platformCode: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class UnknownPlatformErrorCopyWith {
  UnknownPlatformError call({
    String? message,
    Object? platformCode = _sentinel,
  });
}

final class _UnknownPlatformErrorCopyWith
    implements UnknownPlatformErrorCopyWith {
  const _UnknownPlatformErrorCopyWith(this._value);

  final UnknownPlatformError _value;

  @override
  UnknownPlatformError call({
    Object? message,
    Object? platformCode = _sentinel,
  }) {
    _value;
    return UnknownPlatformError.fromTrusted(
      message: message == null ? _value.message : message as String,
      platformCode: _zorphyCopyWithIdentical(platformCode, _sentinel)
          ? _value.platformCode
          : platformCode as String?,
    );
  }
}

class WebResourceErrorMockData {
  WebResourceErrorMockData._();

  static WebResourceError single({int seed = 0, int depth = 0}) {
    return switch (seed % 12) {
      0 => NetworkErrorMockData.single(seed: seed, depth: depth),
      1 => TimeoutErrorMockData.single(seed: seed, depth: depth),
      2 => HttpErrorMockData.single(seed: seed, depth: depth),
      3 => CancelledErrorMockData.single(seed: seed, depth: depth),
      4 => TlsErrorMockData.single(seed: seed, depth: depth),
      5 => PlatformUnsupportedErrorMockData.single(seed: seed, depth: depth),
      6 => PermissionErrorMockData.single(seed: seed, depth: depth),
      7 => DisposedErrorMockData.single(seed: seed, depth: depth),
      8 => CapacityExceededErrorMockData.single(seed: seed, depth: depth),
      9 => ResultTooLargeErrorMockData.single(seed: seed, depth: depth),
      10 => BridgeOriginDeniedErrorMockData.single(seed: seed, depth: depth),
      11 => UnknownPlatformErrorMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static WebResourceError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebResourceError> list({int count = 10}) {
    return List<WebResourceError>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class NetworkErrorMockData {
  NetworkErrorMockData._();

  static NetworkError single({int seed = 0, int depth = 0}) {
    return NetworkError.fromTrusted(
      message: 'message-${seed}',
      statusCode: seed % 97 + 535,
    );
  }

  static NetworkError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NetworkError> list({int count = 10}) {
    return List<NetworkError>.generate(count, (index) => single(seed: index));
  }
}

class TimeoutErrorMockData {
  TimeoutErrorMockData._();

  static TimeoutError single({int seed = 0, int depth = 0}) {
    return TimeoutError.fromTrusted(message: 'message-${seed}');
  }

  static TimeoutError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<TimeoutError> list({int count = 10}) {
    return List<TimeoutError>.generate(count, (index) => single(seed: index));
  }
}

class HttpErrorMockData {
  HttpErrorMockData._();

  static HttpError single({int seed = 0, int depth = 0}) {
    return HttpError.fromTrusted(
      message: 'message-${seed}',
      statusCode: seed % 97 + 535,
    );
  }

  static HttpError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<HttpError> list({int count = 10}) {
    return List<HttpError>.generate(count, (index) => single(seed: index));
  }
}

class CancelledErrorMockData {
  CancelledErrorMockData._();

  static CancelledError single({int seed = 0, int depth = 0}) {
    return CancelledError.fromTrusted(message: 'message-${seed}');
  }

  static CancelledError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CancelledError> list({int count = 10}) {
    return List<CancelledError>.generate(count, (index) => single(seed: index));
  }
}

class TlsErrorMockData {
  TlsErrorMockData._();

  static TlsError single({int seed = 0, int depth = 0}) {
    return TlsError.fromTrusted(message: 'message-${seed}');
  }

  static TlsError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<TlsError> list({int count = 10}) {
    return List<TlsError>.generate(count, (index) => single(seed: index));
  }
}

class PlatformUnsupportedErrorMockData {
  PlatformUnsupportedErrorMockData._();

  static PlatformUnsupportedError single({int seed = 0, int depth = 0}) {
    return PlatformUnsupportedError.fromTrusted(
      message: 'message-${seed}',
      capability: 'capability-${seed}',
    );
  }

  static PlatformUnsupportedError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PlatformUnsupportedError> list({int count = 10}) {
    return List<PlatformUnsupportedError>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class PermissionErrorMockData {
  PermissionErrorMockData._();

  static PermissionError single({int seed = 0, int depth = 0}) {
    return PermissionError.fromTrusted(
      message: 'message-${seed}',
      origin: 'origin-${seed}',
    );
  }

  static PermissionError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PermissionError> list({int count = 10}) {
    return List<PermissionError>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class DisposedErrorMockData {
  DisposedErrorMockData._();

  static DisposedError single({int seed = 0, int depth = 0}) {
    return DisposedError.fromTrusted(message: 'message-${seed}');
  }

  static DisposedError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<DisposedError> list({int count = 10}) {
    return List<DisposedError>.generate(count, (index) => single(seed: index));
  }
}

class CapacityExceededErrorMockData {
  CapacityExceededErrorMockData._();

  static CapacityExceededError single({int seed = 0, int depth = 0}) {
    return CapacityExceededError.fromTrusted(
      message: 'message-${seed}',
      cap: seed % 97 + 258,
    );
  }

  static CapacityExceededError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CapacityExceededError> list({int count = 10}) {
    return List<CapacityExceededError>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ResultTooLargeErrorMockData {
  ResultTooLargeErrorMockData._();

  static ResultTooLargeError single({int seed = 0, int depth = 0}) {
    return ResultTooLargeError.fromTrusted(
      message: 'message-${seed}',
      limitBytes: seed % 97 + 712,
    );
  }

  static ResultTooLargeError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ResultTooLargeError> list({int count = 10}) {
    return List<ResultTooLargeError>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class BridgeOriginDeniedErrorMockData {
  BridgeOriginDeniedErrorMockData._();

  static BridgeOriginDeniedError single({int seed = 0, int depth = 0}) {
    return BridgeOriginDeniedError.fromTrusted(origin: 'origin-${seed}');
  }

  static BridgeOriginDeniedError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<BridgeOriginDeniedError> list({int count = 10}) {
    return List<BridgeOriginDeniedError>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class UnknownPlatformErrorMockData {
  UnknownPlatformErrorMockData._();

  static UnknownPlatformError single({int seed = 0, int depth = 0}) {
    return UnknownPlatformError.fromTrusted(
      message: 'message-${seed}',
      platformCode: 'platformcode-${seed}',
    );
  }

  static UnknownPlatformError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<UnknownPlatformError> list({int count = 10}) {
    return List<UnknownPlatformError>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

T? _boundaryAs<T>(Object? value, String path, List<FieldViolation> violations) {
  if (value is T) {
    return value;
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: '$T',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [NetworkError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `NetworkError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class NetworkErrorLenses {
  const NetworkErrorLenses();

  ZorphyLens<NetworkError, String> get message =>
      const ZorphyLens<NetworkError, String>(
        path: NetworkError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(NetworkError root) => root.message;

  static NetworkError _setMessage(NetworkError root, String value) =>
      root.copyWith(message: value);

  ZorphyLens<NetworkError, int?> get statusCode =>
      const ZorphyLens<NetworkError, int?>(
        path: NetworkError.statusCodePointer,
        get: _getStatusCode,
        set: _setStatusCode,
      );

  static int? _getStatusCode(NetworkError root) => root.statusCode;

  static NetworkError _setStatusCode(NetworkError root, int? value) =>
      root.copyWith(statusCode: value);
}

/// Typed lenses over [TimeoutError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `TimeoutError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class TimeoutErrorLenses {
  const TimeoutErrorLenses();

  ZorphyLens<TimeoutError, String> get message =>
      const ZorphyLens<TimeoutError, String>(
        path: TimeoutError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(TimeoutError root) => root.message;

  static TimeoutError _setMessage(TimeoutError root, String value) =>
      root.copyWith(message: value);
}

/// Typed lenses over [HttpError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `HttpError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class HttpErrorLenses {
  const HttpErrorLenses();

  ZorphyLens<HttpError, String> get message =>
      const ZorphyLens<HttpError, String>(
        path: HttpError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(HttpError root) => root.message;

  static HttpError _setMessage(HttpError root, String value) =>
      root.copyWith(message: value);

  ZorphyLens<HttpError, int> get statusCode => const ZorphyLens<HttpError, int>(
    path: HttpError.statusCodePointer,
    get: _getStatusCode,
    set: _setStatusCode,
  );

  static int _getStatusCode(HttpError root) => root.statusCode;

  static HttpError _setStatusCode(HttpError root, int value) =>
      root.copyWith(statusCode: value);
}

/// Typed lenses over [CancelledError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CancelledError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CancelledErrorLenses {
  const CancelledErrorLenses();

  ZorphyLens<CancelledError, String> get message =>
      const ZorphyLens<CancelledError, String>(
        path: CancelledError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(CancelledError root) => root.message;

  static CancelledError _setMessage(CancelledError root, String value) =>
      root.copyWith(message: value);
}

/// Typed lenses over [TlsError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `TlsError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class TlsErrorLenses {
  const TlsErrorLenses();

  ZorphyLens<TlsError, String> get message =>
      const ZorphyLens<TlsError, String>(
        path: TlsError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(TlsError root) => root.message;

  static TlsError _setMessage(TlsError root, String value) =>
      root.copyWith(message: value);
}

/// Typed lenses over [PlatformUnsupportedError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PlatformUnsupportedError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PlatformUnsupportedErrorLenses {
  const PlatformUnsupportedErrorLenses();

  ZorphyLens<PlatformUnsupportedError, String> get message =>
      const ZorphyLens<PlatformUnsupportedError, String>(
        path: PlatformUnsupportedError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(PlatformUnsupportedError root) => root.message;

  static PlatformUnsupportedError _setMessage(
    PlatformUnsupportedError root,
    String value,
  ) => root.copyWith(message: value);

  ZorphyLens<PlatformUnsupportedError, String> get capability =>
      const ZorphyLens<PlatformUnsupportedError, String>(
        path: PlatformUnsupportedError.capabilityPointer,
        get: _getCapability,
        set: _setCapability,
      );

  static String _getCapability(PlatformUnsupportedError root) =>
      root.capability;

  static PlatformUnsupportedError _setCapability(
    PlatformUnsupportedError root,
    String value,
  ) => root.copyWith(capability: value);
}

/// Typed lenses over [PermissionError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PermissionError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PermissionErrorLenses {
  const PermissionErrorLenses();

  ZorphyLens<PermissionError, String> get message =>
      const ZorphyLens<PermissionError, String>(
        path: PermissionError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(PermissionError root) => root.message;

  static PermissionError _setMessage(PermissionError root, String value) =>
      root.copyWith(message: value);

  ZorphyLens<PermissionError, String?> get origin =>
      const ZorphyLens<PermissionError, String?>(
        path: PermissionError.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static String? _getOrigin(PermissionError root) => root.origin;

  static PermissionError _setOrigin(PermissionError root, String? value) =>
      root.copyWith(origin: value);
}

/// Typed lenses over [DisposedError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `DisposedError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class DisposedErrorLenses {
  const DisposedErrorLenses();

  ZorphyLens<DisposedError, String> get message =>
      const ZorphyLens<DisposedError, String>(
        path: DisposedError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(DisposedError root) => root.message;

  static DisposedError _setMessage(DisposedError root, String value) =>
      root.copyWith(message: value);
}

/// Typed lenses over [CapacityExceededError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CapacityExceededError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CapacityExceededErrorLenses {
  const CapacityExceededErrorLenses();

  ZorphyLens<CapacityExceededError, String> get message =>
      const ZorphyLens<CapacityExceededError, String>(
        path: CapacityExceededError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(CapacityExceededError root) => root.message;

  static CapacityExceededError _setMessage(
    CapacityExceededError root,
    String value,
  ) => root.copyWith(message: value);

  ZorphyLens<CapacityExceededError, int> get cap =>
      const ZorphyLens<CapacityExceededError, int>(
        path: CapacityExceededError.capPointer,
        get: _getCap,
        set: _setCap,
      );

  static int _getCap(CapacityExceededError root) => root.cap;

  static CapacityExceededError _setCap(CapacityExceededError root, int value) =>
      root.copyWith(cap: value);
}

/// Typed lenses over [ResultTooLargeError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ResultTooLargeError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ResultTooLargeErrorLenses {
  const ResultTooLargeErrorLenses();

  ZorphyLens<ResultTooLargeError, String> get message =>
      const ZorphyLens<ResultTooLargeError, String>(
        path: ResultTooLargeError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(ResultTooLargeError root) => root.message;

  static ResultTooLargeError _setMessage(
    ResultTooLargeError root,
    String value,
  ) => root.copyWith(message: value);

  ZorphyLens<ResultTooLargeError, int> get limitBytes =>
      const ZorphyLens<ResultTooLargeError, int>(
        path: ResultTooLargeError.limitBytesPointer,
        get: _getLimitBytes,
        set: _setLimitBytes,
      );

  static int _getLimitBytes(ResultTooLargeError root) => root.limitBytes;

  static ResultTooLargeError _setLimitBytes(
    ResultTooLargeError root,
    int value,
  ) => root.copyWith(limitBytes: value);
}

/// Typed lenses over [BridgeOriginDeniedError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `BridgeOriginDeniedError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class BridgeOriginDeniedErrorLenses {
  const BridgeOriginDeniedErrorLenses();

  ZorphyLens<BridgeOriginDeniedError, String> get origin =>
      const ZorphyLens<BridgeOriginDeniedError, String>(
        path: BridgeOriginDeniedError.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static String _getOrigin(BridgeOriginDeniedError root) => root.origin;

  static BridgeOriginDeniedError _setOrigin(
    BridgeOriginDeniedError root,
    String value,
  ) => root.copyWith(origin: value);
}

/// Typed lenses over [UnknownPlatformError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `UnknownPlatformError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class UnknownPlatformErrorLenses {
  const UnknownPlatformErrorLenses();

  ZorphyLens<UnknownPlatformError, String> get message =>
      const ZorphyLens<UnknownPlatformError, String>(
        path: UnknownPlatformError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(UnknownPlatformError root) => root.message;

  static UnknownPlatformError _setMessage(
    UnknownPlatformError root,
    String value,
  ) => root.copyWith(message: value);

  ZorphyLens<UnknownPlatformError, String?> get platformCode =>
      const ZorphyLens<UnknownPlatformError, String?>(
        path: UnknownPlatformError.platformCodePointer,
        get: _getPlatformCode,
        set: _setPlatformCode,
      );

  static String? _getPlatformCode(UnknownPlatformError root) =>
      root.platformCode;

  static UnknownPlatformError _setPlatformCode(
    UnknownPlatformError root,
    String? value,
  ) => root.copyWith(platformCode: value);
}

/// Typed field descriptors over [NetworkError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `NetworkErrorFields.all`.
abstract final class NetworkErrorFields {
  static const ZorphyField<NetworkError, String> message =
      ZorphyField<NetworkError, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: NetworkError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<NetworkError, int?> statusCode =
      ZorphyField<NetworkError, int?>(
        name: 'statusCode',
        jsonKey: 'statusCode',
        pointer: NetworkError.statusCodePointer,
        get: _getStatusCode,
        set: _setStatusCode,
      );

  static final List<ZorphyField<NetworkError, Object?>> all = List.unmodifiable(
    [message.asObject, statusCode.asObject],
  );

  static String _getMessage(NetworkError root) => root.message;

  static NetworkError _setMessage(NetworkError root, String value) =>
      root.copyWith(message: value);

  static int? _getStatusCode(NetworkError root) => root.statusCode;

  static NetworkError _setStatusCode(NetworkError root, int? value) =>
      root.copyWith(statusCode: value);
}

/// Typed field descriptors over [TimeoutError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `TimeoutErrorFields.all`.
abstract final class TimeoutErrorFields {
  static const ZorphyField<TimeoutError, String> message =
      ZorphyField<TimeoutError, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: TimeoutError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static final List<ZorphyField<TimeoutError, Object?>> all = List.unmodifiable(
    [message.asObject],
  );

  static String _getMessage(TimeoutError root) => root.message;

  static TimeoutError _setMessage(TimeoutError root, String value) =>
      root.copyWith(message: value);
}

/// Typed field descriptors over [HttpError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `HttpErrorFields.all`.
abstract final class HttpErrorFields {
  static const ZorphyField<HttpError, String> message =
      ZorphyField<HttpError, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: HttpError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<HttpError, int> statusCode =
      ZorphyField<HttpError, int>(
        name: 'statusCode',
        jsonKey: 'statusCode',
        pointer: HttpError.statusCodePointer,
        get: _getStatusCode,
        set: _setStatusCode,
      );

  static final List<ZorphyField<HttpError, Object?>> all = List.unmodifiable([
    message.asObject,
    statusCode.asObject,
  ]);

  static String _getMessage(HttpError root) => root.message;

  static HttpError _setMessage(HttpError root, String value) =>
      root.copyWith(message: value);

  static int _getStatusCode(HttpError root) => root.statusCode;

  static HttpError _setStatusCode(HttpError root, int value) =>
      root.copyWith(statusCode: value);
}

/// Typed field descriptors over [CancelledError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `CancelledErrorFields.all`.
abstract final class CancelledErrorFields {
  static const ZorphyField<CancelledError, String> message =
      ZorphyField<CancelledError, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: CancelledError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static final List<ZorphyField<CancelledError, Object?>> all =
      List.unmodifiable([message.asObject]);

  static String _getMessage(CancelledError root) => root.message;

  static CancelledError _setMessage(CancelledError root, String value) =>
      root.copyWith(message: value);
}

/// Typed field descriptors over [TlsError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `TlsErrorFields.all`.
abstract final class TlsErrorFields {
  static const ZorphyField<TlsError, String> message =
      ZorphyField<TlsError, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: TlsError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static final List<ZorphyField<TlsError, Object?>> all = List.unmodifiable([
    message.asObject,
  ]);

  static String _getMessage(TlsError root) => root.message;

  static TlsError _setMessage(TlsError root, String value) =>
      root.copyWith(message: value);
}

/// Typed field descriptors over [PlatformUnsupportedError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PlatformUnsupportedErrorFields.all`.
abstract final class PlatformUnsupportedErrorFields {
  static const ZorphyField<PlatformUnsupportedError, String> message =
      ZorphyField<PlatformUnsupportedError, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: PlatformUnsupportedError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<PlatformUnsupportedError, String> capability =
      ZorphyField<PlatformUnsupportedError, String>(
        name: 'capability',
        jsonKey: 'capability',
        pointer: PlatformUnsupportedError.capabilityPointer,
        get: _getCapability,
        set: _setCapability,
      );

  static final List<ZorphyField<PlatformUnsupportedError, Object?>> all =
      List.unmodifiable([message.asObject, capability.asObject]);

  static String _getMessage(PlatformUnsupportedError root) => root.message;

  static PlatformUnsupportedError _setMessage(
    PlatformUnsupportedError root,
    String value,
  ) => root.copyWith(message: value);

  static String _getCapability(PlatformUnsupportedError root) =>
      root.capability;

  static PlatformUnsupportedError _setCapability(
    PlatformUnsupportedError root,
    String value,
  ) => root.copyWith(capability: value);
}

/// Typed field descriptors over [PermissionError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PermissionErrorFields.all`.
abstract final class PermissionErrorFields {
  static const ZorphyField<PermissionError, String> message =
      ZorphyField<PermissionError, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: PermissionError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<PermissionError, String?> origin =
      ZorphyField<PermissionError, String?>(
        name: 'origin',
        jsonKey: 'origin',
        pointer: PermissionError.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static final List<ZorphyField<PermissionError, Object?>> all =
      List.unmodifiable([message.asObject, origin.asObject]);

  static String _getMessage(PermissionError root) => root.message;

  static PermissionError _setMessage(PermissionError root, String value) =>
      root.copyWith(message: value);

  static String? _getOrigin(PermissionError root) => root.origin;

  static PermissionError _setOrigin(PermissionError root, String? value) =>
      root.copyWith(origin: value);
}

/// Typed field descriptors over [DisposedError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `DisposedErrorFields.all`.
abstract final class DisposedErrorFields {
  static const ZorphyField<DisposedError, String> message =
      ZorphyField<DisposedError, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: DisposedError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static final List<ZorphyField<DisposedError, Object?>> all =
      List.unmodifiable([message.asObject]);

  static String _getMessage(DisposedError root) => root.message;

  static DisposedError _setMessage(DisposedError root, String value) =>
      root.copyWith(message: value);
}

/// Typed field descriptors over [CapacityExceededError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `CapacityExceededErrorFields.all`.
abstract final class CapacityExceededErrorFields {
  static const ZorphyField<CapacityExceededError, String> message =
      ZorphyField<CapacityExceededError, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: CapacityExceededError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<CapacityExceededError, int> cap =
      ZorphyField<CapacityExceededError, int>(
        name: 'cap',
        jsonKey: 'cap',
        pointer: CapacityExceededError.capPointer,
        get: _getCap,
        set: _setCap,
      );

  static final List<ZorphyField<CapacityExceededError, Object?>> all =
      List.unmodifiable([message.asObject, cap.asObject]);

  static String _getMessage(CapacityExceededError root) => root.message;

  static CapacityExceededError _setMessage(
    CapacityExceededError root,
    String value,
  ) => root.copyWith(message: value);

  static int _getCap(CapacityExceededError root) => root.cap;

  static CapacityExceededError _setCap(CapacityExceededError root, int value) =>
      root.copyWith(cap: value);
}

/// Typed field descriptors over [ResultTooLargeError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ResultTooLargeErrorFields.all`.
abstract final class ResultTooLargeErrorFields {
  static const ZorphyField<ResultTooLargeError, String> message =
      ZorphyField<ResultTooLargeError, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: ResultTooLargeError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<ResultTooLargeError, int> limitBytes =
      ZorphyField<ResultTooLargeError, int>(
        name: 'limitBytes',
        jsonKey: 'limitBytes',
        pointer: ResultTooLargeError.limitBytesPointer,
        get: _getLimitBytes,
        set: _setLimitBytes,
      );

  static final List<ZorphyField<ResultTooLargeError, Object?>> all =
      List.unmodifiable([message.asObject, limitBytes.asObject]);

  static String _getMessage(ResultTooLargeError root) => root.message;

  static ResultTooLargeError _setMessage(
    ResultTooLargeError root,
    String value,
  ) => root.copyWith(message: value);

  static int _getLimitBytes(ResultTooLargeError root) => root.limitBytes;

  static ResultTooLargeError _setLimitBytes(
    ResultTooLargeError root,
    int value,
  ) => root.copyWith(limitBytes: value);
}

/// Typed field descriptors over [BridgeOriginDeniedError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `BridgeOriginDeniedErrorFields.all`.
abstract final class BridgeOriginDeniedErrorFields {
  static const ZorphyField<BridgeOriginDeniedError, String> origin =
      ZorphyField<BridgeOriginDeniedError, String>(
        name: 'origin',
        jsonKey: 'origin',
        pointer: BridgeOriginDeniedError.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static final List<ZorphyField<BridgeOriginDeniedError, Object?>> all =
      List.unmodifiable([origin.asObject]);

  static String _getOrigin(BridgeOriginDeniedError root) => root.origin;

  static BridgeOriginDeniedError _setOrigin(
    BridgeOriginDeniedError root,
    String value,
  ) => root.copyWith(origin: value);
}

/// Typed field descriptors over [UnknownPlatformError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `UnknownPlatformErrorFields.all`.
abstract final class UnknownPlatformErrorFields {
  static const ZorphyField<UnknownPlatformError, String> message =
      ZorphyField<UnknownPlatformError, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: UnknownPlatformError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<UnknownPlatformError, String?> platformCode =
      ZorphyField<UnknownPlatformError, String?>(
        name: 'platformCode',
        jsonKey: 'platformCode',
        pointer: UnknownPlatformError.platformCodePointer,
        get: _getPlatformCode,
        set: _setPlatformCode,
      );

  static final List<ZorphyField<UnknownPlatformError, Object?>> all =
      List.unmodifiable([message.asObject, platformCode.asObject]);

  static String _getMessage(UnknownPlatformError root) => root.message;

  static UnknownPlatformError _setMessage(
    UnknownPlatformError root,
    String value,
  ) => root.copyWith(message: value);

  static String? _getPlatformCode(UnknownPlatformError root) =>
      root.platformCode;

  static UnknownPlatformError _setPlatformCode(
    UnknownPlatformError root,
    String? value,
  ) => root.copyWith(platformCode: value);
}

extension WebResourceErrorWhenE on WebResourceError {
  T when<T>({
    required T Function(NetworkError) networkError,
    required T Function(TimeoutError) timeoutError,
    required T Function(HttpError) httpError,
    required T Function(CancelledError) cancelledError,
    required T Function(TlsError) tlsError,
    required T Function(PlatformUnsupportedError) platformUnsupportedError,
    required T Function(PermissionError) permissionError,
    required T Function(DisposedError) disposedError,
    required T Function(CapacityExceededError) capacityExceededError,
    required T Function(ResultTooLargeError) resultTooLargeError,
    required T Function(BridgeOriginDeniedError) bridgeOriginDeniedError,
    required T Function(UnknownPlatformError) unknownPlatformError,
  }) {
    return switch (this) {
      NetworkError value => networkError(value),
      TimeoutError value => timeoutError(value),
      HttpError value => httpError(value),
      CancelledError value => cancelledError(value),
      TlsError value => tlsError(value),
      PlatformUnsupportedError value => platformUnsupportedError(value),
      PermissionError value => permissionError(value),
      DisposedError value => disposedError(value),
      CapacityExceededError value => capacityExceededError(value),
      ResultTooLargeError value => resultTooLargeError(value),
      BridgeOriginDeniedError value => bridgeOriginDeniedError(value),
      UnknownPlatformError value => unknownPlatformError(value),
    };
  }

  T maybeWhen<T>({
    T Function(NetworkError)? networkError,
    T Function(TimeoutError)? timeoutError,
    T Function(HttpError)? httpError,
    T Function(CancelledError)? cancelledError,
    T Function(TlsError)? tlsError,
    T Function(PlatformUnsupportedError)? platformUnsupportedError,
    T Function(PermissionError)? permissionError,
    T Function(DisposedError)? disposedError,
    T Function(CapacityExceededError)? capacityExceededError,
    T Function(ResultTooLargeError)? resultTooLargeError,
    T Function(BridgeOriginDeniedError)? bridgeOriginDeniedError,
    T Function(UnknownPlatformError)? unknownPlatformError,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is NetworkError) {
      final callback = networkError;
      return callback == null ? orElse() : callback(self);
    }
    if (self is TimeoutError) {
      final callback = timeoutError;
      return callback == null ? orElse() : callback(self);
    }
    if (self is HttpError) {
      final callback = httpError;
      return callback == null ? orElse() : callback(self);
    }
    if (self is CancelledError) {
      final callback = cancelledError;
      return callback == null ? orElse() : callback(self);
    }
    if (self is TlsError) {
      final callback = tlsError;
      return callback == null ? orElse() : callback(self);
    }
    if (self is PlatformUnsupportedError) {
      final callback = platformUnsupportedError;
      return callback == null ? orElse() : callback(self);
    }
    if (self is PermissionError) {
      final callback = permissionError;
      return callback == null ? orElse() : callback(self);
    }
    if (self is DisposedError) {
      final callback = disposedError;
      return callback == null ? orElse() : callback(self);
    }
    if (self is CapacityExceededError) {
      final callback = capacityExceededError;
      return callback == null ? orElse() : callback(self);
    }
    if (self is ResultTooLargeError) {
      final callback = resultTooLargeError;
      return callback == null ? orElse() : callback(self);
    }
    if (self is BridgeOriginDeniedError) {
      final callback = bridgeOriginDeniedError;
      return callback == null ? orElse() : callback(self);
    }
    if (self is UnknownPlatformError) {
      final callback = unknownPlatformError;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension NetworkErrorMorphing on NetworkError {
  TimeoutError changeToTimeoutError() {
    return TimeoutError.fromTrusted(message: message);
  }

  HttpError changeToHttpError({required int statusCode}) {
    return HttpError.fromTrusted(message: message, statusCode: statusCode);
  }

  CancelledError changeToCancelledError() {
    return CancelledError.fromTrusted(message: message);
  }

  TlsError changeToTlsError() {
    return TlsError.fromTrusted(message: message);
  }

  PlatformUnsupportedError changeToPlatformUnsupportedError({
    required String capability,
  }) {
    return PlatformUnsupportedError.fromTrusted(
      message: message,
      capability: capability,
    );
  }

  PermissionError changeToPermissionError({String? origin}) {
    return PermissionError.fromTrusted(message: message, origin: origin);
  }

  DisposedError changeToDisposedError() {
    return DisposedError.fromTrusted(message: message);
  }

  CapacityExceededError changeToCapacityExceededError({required int cap}) {
    return CapacityExceededError.fromTrusted(message: message, cap: cap);
  }

  ResultTooLargeError changeToResultTooLargeError({required int limitBytes}) {
    return ResultTooLargeError.fromTrusted(
      message: message,
      limitBytes: limitBytes,
    );
  }

  BridgeOriginDeniedError changeToBridgeOriginDeniedError({
    required String origin,
  }) {
    return BridgeOriginDeniedError.fromTrusted(origin: origin);
  }

  UnknownPlatformError changeToUnknownPlatformError({String? platformCode}) {
    return UnknownPlatformError.fromTrusted(
      message: message,
      platformCode: platformCode,
    );
  }
}

extension TimeoutErrorMorphing on TimeoutError {
  NetworkError changeToNetworkError({int? statusCode}) {
    return NetworkError.fromTrusted(message: message, statusCode: statusCode);
  }

  HttpError changeToHttpError({required int statusCode}) {
    return HttpError.fromTrusted(message: message, statusCode: statusCode);
  }

  CancelledError changeToCancelledError() {
    return CancelledError.fromTrusted(message: message);
  }

  TlsError changeToTlsError() {
    return TlsError.fromTrusted(message: message);
  }

  PlatformUnsupportedError changeToPlatformUnsupportedError({
    required String capability,
  }) {
    return PlatformUnsupportedError.fromTrusted(
      message: message,
      capability: capability,
    );
  }

  PermissionError changeToPermissionError({String? origin}) {
    return PermissionError.fromTrusted(message: message, origin: origin);
  }

  DisposedError changeToDisposedError() {
    return DisposedError.fromTrusted(message: message);
  }

  CapacityExceededError changeToCapacityExceededError({required int cap}) {
    return CapacityExceededError.fromTrusted(message: message, cap: cap);
  }

  ResultTooLargeError changeToResultTooLargeError({required int limitBytes}) {
    return ResultTooLargeError.fromTrusted(
      message: message,
      limitBytes: limitBytes,
    );
  }

  BridgeOriginDeniedError changeToBridgeOriginDeniedError({
    required String origin,
  }) {
    return BridgeOriginDeniedError.fromTrusted(origin: origin);
  }

  UnknownPlatformError changeToUnknownPlatformError({String? platformCode}) {
    return UnknownPlatformError.fromTrusted(
      message: message,
      platformCode: platformCode,
    );
  }
}

extension HttpErrorMorphing on HttpError {
  NetworkError changeToNetworkError({int? statusCode}) {
    return NetworkError.fromTrusted(
      message: message,
      statusCode: statusCode ?? this.statusCode,
    );
  }

  TimeoutError changeToTimeoutError() {
    return TimeoutError.fromTrusted(message: message);
  }

  CancelledError changeToCancelledError() {
    return CancelledError.fromTrusted(message: message);
  }

  TlsError changeToTlsError() {
    return TlsError.fromTrusted(message: message);
  }

  PlatformUnsupportedError changeToPlatformUnsupportedError({
    required String capability,
  }) {
    return PlatformUnsupportedError.fromTrusted(
      message: message,
      capability: capability,
    );
  }

  PermissionError changeToPermissionError({String? origin}) {
    return PermissionError.fromTrusted(message: message, origin: origin);
  }

  DisposedError changeToDisposedError() {
    return DisposedError.fromTrusted(message: message);
  }

  CapacityExceededError changeToCapacityExceededError({required int cap}) {
    return CapacityExceededError.fromTrusted(message: message, cap: cap);
  }

  ResultTooLargeError changeToResultTooLargeError({required int limitBytes}) {
    return ResultTooLargeError.fromTrusted(
      message: message,
      limitBytes: limitBytes,
    );
  }

  BridgeOriginDeniedError changeToBridgeOriginDeniedError({
    required String origin,
  }) {
    return BridgeOriginDeniedError.fromTrusted(origin: origin);
  }

  UnknownPlatformError changeToUnknownPlatformError({String? platformCode}) {
    return UnknownPlatformError.fromTrusted(
      message: message,
      platformCode: platformCode,
    );
  }
}

extension CancelledErrorMorphing on CancelledError {
  NetworkError changeToNetworkError({int? statusCode}) {
    return NetworkError.fromTrusted(message: message, statusCode: statusCode);
  }

  TimeoutError changeToTimeoutError() {
    return TimeoutError.fromTrusted(message: message);
  }

  HttpError changeToHttpError({required int statusCode}) {
    return HttpError.fromTrusted(message: message, statusCode: statusCode);
  }

  TlsError changeToTlsError() {
    return TlsError.fromTrusted(message: message);
  }

  PlatformUnsupportedError changeToPlatformUnsupportedError({
    required String capability,
  }) {
    return PlatformUnsupportedError.fromTrusted(
      message: message,
      capability: capability,
    );
  }

  PermissionError changeToPermissionError({String? origin}) {
    return PermissionError.fromTrusted(message: message, origin: origin);
  }

  DisposedError changeToDisposedError() {
    return DisposedError.fromTrusted(message: message);
  }

  CapacityExceededError changeToCapacityExceededError({required int cap}) {
    return CapacityExceededError.fromTrusted(message: message, cap: cap);
  }

  ResultTooLargeError changeToResultTooLargeError({required int limitBytes}) {
    return ResultTooLargeError.fromTrusted(
      message: message,
      limitBytes: limitBytes,
    );
  }

  BridgeOriginDeniedError changeToBridgeOriginDeniedError({
    required String origin,
  }) {
    return BridgeOriginDeniedError.fromTrusted(origin: origin);
  }

  UnknownPlatformError changeToUnknownPlatformError({String? platformCode}) {
    return UnknownPlatformError.fromTrusted(
      message: message,
      platformCode: platformCode,
    );
  }
}

extension TlsErrorMorphing on TlsError {
  NetworkError changeToNetworkError({int? statusCode}) {
    return NetworkError.fromTrusted(message: message, statusCode: statusCode);
  }

  TimeoutError changeToTimeoutError() {
    return TimeoutError.fromTrusted(message: message);
  }

  HttpError changeToHttpError({required int statusCode}) {
    return HttpError.fromTrusted(message: message, statusCode: statusCode);
  }

  CancelledError changeToCancelledError() {
    return CancelledError.fromTrusted(message: message);
  }

  PlatformUnsupportedError changeToPlatformUnsupportedError({
    required String capability,
  }) {
    return PlatformUnsupportedError.fromTrusted(
      message: message,
      capability: capability,
    );
  }

  PermissionError changeToPermissionError({String? origin}) {
    return PermissionError.fromTrusted(message: message, origin: origin);
  }

  DisposedError changeToDisposedError() {
    return DisposedError.fromTrusted(message: message);
  }

  CapacityExceededError changeToCapacityExceededError({required int cap}) {
    return CapacityExceededError.fromTrusted(message: message, cap: cap);
  }

  ResultTooLargeError changeToResultTooLargeError({required int limitBytes}) {
    return ResultTooLargeError.fromTrusted(
      message: message,
      limitBytes: limitBytes,
    );
  }

  BridgeOriginDeniedError changeToBridgeOriginDeniedError({
    required String origin,
  }) {
    return BridgeOriginDeniedError.fromTrusted(origin: origin);
  }

  UnknownPlatformError changeToUnknownPlatformError({String? platformCode}) {
    return UnknownPlatformError.fromTrusted(
      message: message,
      platformCode: platformCode,
    );
  }
}

extension PlatformUnsupportedErrorMorphing on PlatformUnsupportedError {
  NetworkError changeToNetworkError({int? statusCode}) {
    return NetworkError.fromTrusted(message: message, statusCode: statusCode);
  }

  TimeoutError changeToTimeoutError() {
    return TimeoutError.fromTrusted(message: message);
  }

  HttpError changeToHttpError({required int statusCode}) {
    return HttpError.fromTrusted(message: message, statusCode: statusCode);
  }

  CancelledError changeToCancelledError() {
    return CancelledError.fromTrusted(message: message);
  }

  TlsError changeToTlsError() {
    return TlsError.fromTrusted(message: message);
  }

  PermissionError changeToPermissionError({String? origin}) {
    return PermissionError.fromTrusted(message: message, origin: origin);
  }

  DisposedError changeToDisposedError() {
    return DisposedError.fromTrusted(message: message);
  }

  CapacityExceededError changeToCapacityExceededError({required int cap}) {
    return CapacityExceededError.fromTrusted(message: message, cap: cap);
  }

  ResultTooLargeError changeToResultTooLargeError({required int limitBytes}) {
    return ResultTooLargeError.fromTrusted(
      message: message,
      limitBytes: limitBytes,
    );
  }

  BridgeOriginDeniedError changeToBridgeOriginDeniedError({
    required String origin,
  }) {
    return BridgeOriginDeniedError.fromTrusted(origin: origin);
  }

  UnknownPlatformError changeToUnknownPlatformError({String? platformCode}) {
    return UnknownPlatformError.fromTrusted(
      message: message,
      platformCode: platformCode,
    );
  }
}

extension PermissionErrorMorphing on PermissionError {
  NetworkError changeToNetworkError({int? statusCode}) {
    return NetworkError.fromTrusted(message: message, statusCode: statusCode);
  }

  TimeoutError changeToTimeoutError() {
    return TimeoutError.fromTrusted(message: message);
  }

  HttpError changeToHttpError({required int statusCode}) {
    return HttpError.fromTrusted(message: message, statusCode: statusCode);
  }

  CancelledError changeToCancelledError() {
    return CancelledError.fromTrusted(message: message);
  }

  TlsError changeToTlsError() {
    return TlsError.fromTrusted(message: message);
  }

  PlatformUnsupportedError changeToPlatformUnsupportedError({
    required String capability,
  }) {
    return PlatformUnsupportedError.fromTrusted(
      message: message,
      capability: capability,
    );
  }

  DisposedError changeToDisposedError() {
    return DisposedError.fromTrusted(message: message);
  }

  CapacityExceededError changeToCapacityExceededError({required int cap}) {
    return CapacityExceededError.fromTrusted(message: message, cap: cap);
  }

  ResultTooLargeError changeToResultTooLargeError({required int limitBytes}) {
    return ResultTooLargeError.fromTrusted(
      message: message,
      limitBytes: limitBytes,
    );
  }

  BridgeOriginDeniedError changeToBridgeOriginDeniedError({
    required String origin,
  }) {
    return BridgeOriginDeniedError.fromTrusted(origin: origin);
  }

  UnknownPlatformError changeToUnknownPlatformError({String? platformCode}) {
    return UnknownPlatformError.fromTrusted(
      message: message,
      platformCode: platformCode,
    );
  }
}

extension DisposedErrorMorphing on DisposedError {
  NetworkError changeToNetworkError({int? statusCode}) {
    return NetworkError.fromTrusted(message: message, statusCode: statusCode);
  }

  TimeoutError changeToTimeoutError() {
    return TimeoutError.fromTrusted(message: message);
  }

  HttpError changeToHttpError({required int statusCode}) {
    return HttpError.fromTrusted(message: message, statusCode: statusCode);
  }

  CancelledError changeToCancelledError() {
    return CancelledError.fromTrusted(message: message);
  }

  TlsError changeToTlsError() {
    return TlsError.fromTrusted(message: message);
  }

  PlatformUnsupportedError changeToPlatformUnsupportedError({
    required String capability,
  }) {
    return PlatformUnsupportedError.fromTrusted(
      message: message,
      capability: capability,
    );
  }

  PermissionError changeToPermissionError({String? origin}) {
    return PermissionError.fromTrusted(message: message, origin: origin);
  }

  CapacityExceededError changeToCapacityExceededError({required int cap}) {
    return CapacityExceededError.fromTrusted(message: message, cap: cap);
  }

  ResultTooLargeError changeToResultTooLargeError({required int limitBytes}) {
    return ResultTooLargeError.fromTrusted(
      message: message,
      limitBytes: limitBytes,
    );
  }

  BridgeOriginDeniedError changeToBridgeOriginDeniedError({
    required String origin,
  }) {
    return BridgeOriginDeniedError.fromTrusted(origin: origin);
  }

  UnknownPlatformError changeToUnknownPlatformError({String? platformCode}) {
    return UnknownPlatformError.fromTrusted(
      message: message,
      platformCode: platformCode,
    );
  }
}

extension CapacityExceededErrorMorphing on CapacityExceededError {
  NetworkError changeToNetworkError({int? statusCode}) {
    return NetworkError.fromTrusted(message: message, statusCode: statusCode);
  }

  TimeoutError changeToTimeoutError() {
    return TimeoutError.fromTrusted(message: message);
  }

  HttpError changeToHttpError({required int statusCode}) {
    return HttpError.fromTrusted(message: message, statusCode: statusCode);
  }

  CancelledError changeToCancelledError() {
    return CancelledError.fromTrusted(message: message);
  }

  TlsError changeToTlsError() {
    return TlsError.fromTrusted(message: message);
  }

  PlatformUnsupportedError changeToPlatformUnsupportedError({
    required String capability,
  }) {
    return PlatformUnsupportedError.fromTrusted(
      message: message,
      capability: capability,
    );
  }

  PermissionError changeToPermissionError({String? origin}) {
    return PermissionError.fromTrusted(message: message, origin: origin);
  }

  DisposedError changeToDisposedError() {
    return DisposedError.fromTrusted(message: message);
  }

  ResultTooLargeError changeToResultTooLargeError({required int limitBytes}) {
    return ResultTooLargeError.fromTrusted(
      message: message,
      limitBytes: limitBytes,
    );
  }

  BridgeOriginDeniedError changeToBridgeOriginDeniedError({
    required String origin,
  }) {
    return BridgeOriginDeniedError.fromTrusted(origin: origin);
  }

  UnknownPlatformError changeToUnknownPlatformError({String? platformCode}) {
    return UnknownPlatformError.fromTrusted(
      message: message,
      platformCode: platformCode,
    );
  }
}

extension ResultTooLargeErrorMorphing on ResultTooLargeError {
  NetworkError changeToNetworkError({int? statusCode}) {
    return NetworkError.fromTrusted(message: message, statusCode: statusCode);
  }

  TimeoutError changeToTimeoutError() {
    return TimeoutError.fromTrusted(message: message);
  }

  HttpError changeToHttpError({required int statusCode}) {
    return HttpError.fromTrusted(message: message, statusCode: statusCode);
  }

  CancelledError changeToCancelledError() {
    return CancelledError.fromTrusted(message: message);
  }

  TlsError changeToTlsError() {
    return TlsError.fromTrusted(message: message);
  }

  PlatformUnsupportedError changeToPlatformUnsupportedError({
    required String capability,
  }) {
    return PlatformUnsupportedError.fromTrusted(
      message: message,
      capability: capability,
    );
  }

  PermissionError changeToPermissionError({String? origin}) {
    return PermissionError.fromTrusted(message: message, origin: origin);
  }

  DisposedError changeToDisposedError() {
    return DisposedError.fromTrusted(message: message);
  }

  CapacityExceededError changeToCapacityExceededError({required int cap}) {
    return CapacityExceededError.fromTrusted(message: message, cap: cap);
  }

  BridgeOriginDeniedError changeToBridgeOriginDeniedError({
    required String origin,
  }) {
    return BridgeOriginDeniedError.fromTrusted(origin: origin);
  }

  UnknownPlatformError changeToUnknownPlatformError({String? platformCode}) {
    return UnknownPlatformError.fromTrusted(
      message: message,
      platformCode: platformCode,
    );
  }
}

extension BridgeOriginDeniedErrorMorphing on BridgeOriginDeniedError {
  NetworkError changeToNetworkError({
    required String message,
    int? statusCode,
  }) {
    return NetworkError.fromTrusted(message: message, statusCode: statusCode);
  }

  TimeoutError changeToTimeoutError({required String message}) {
    return TimeoutError.fromTrusted(message: message);
  }

  HttpError changeToHttpError({
    required String message,
    required int statusCode,
  }) {
    return HttpError.fromTrusted(message: message, statusCode: statusCode);
  }

  CancelledError changeToCancelledError({required String message}) {
    return CancelledError.fromTrusted(message: message);
  }

  TlsError changeToTlsError({required String message}) {
    return TlsError.fromTrusted(message: message);
  }

  PlatformUnsupportedError changeToPlatformUnsupportedError({
    required String message,
    required String capability,
  }) {
    return PlatformUnsupportedError.fromTrusted(
      message: message,
      capability: capability,
    );
  }

  PermissionError changeToPermissionError({
    required String message,
    String? origin,
  }) {
    return PermissionError.fromTrusted(
      message: message,
      origin: origin ?? this.origin,
    );
  }

  DisposedError changeToDisposedError({required String message}) {
    return DisposedError.fromTrusted(message: message);
  }

  CapacityExceededError changeToCapacityExceededError({
    required String message,
    required int cap,
  }) {
    return CapacityExceededError.fromTrusted(message: message, cap: cap);
  }

  ResultTooLargeError changeToResultTooLargeError({
    required String message,
    required int limitBytes,
  }) {
    return ResultTooLargeError.fromTrusted(
      message: message,
      limitBytes: limitBytes,
    );
  }

  UnknownPlatformError changeToUnknownPlatformError({
    required String message,
    String? platformCode,
  }) {
    return UnknownPlatformError.fromTrusted(
      message: message,
      platformCode: platformCode,
    );
  }
}

extension UnknownPlatformErrorMorphing on UnknownPlatformError {
  NetworkError changeToNetworkError({int? statusCode}) {
    return NetworkError.fromTrusted(message: message, statusCode: statusCode);
  }

  TimeoutError changeToTimeoutError() {
    return TimeoutError.fromTrusted(message: message);
  }

  HttpError changeToHttpError({required int statusCode}) {
    return HttpError.fromTrusted(message: message, statusCode: statusCode);
  }

  CancelledError changeToCancelledError() {
    return CancelledError.fromTrusted(message: message);
  }

  TlsError changeToTlsError() {
    return TlsError.fromTrusted(message: message);
  }

  PlatformUnsupportedError changeToPlatformUnsupportedError({
    required String capability,
  }) {
    return PlatformUnsupportedError.fromTrusted(
      message: message,
      capability: capability,
    );
  }

  PermissionError changeToPermissionError({String? origin}) {
    return PermissionError.fromTrusted(message: message, origin: origin);
  }

  DisposedError changeToDisposedError() {
    return DisposedError.fromTrusted(message: message);
  }

  CapacityExceededError changeToCapacityExceededError({required int cap}) {
    return CapacityExceededError.fromTrusted(message: message, cap: cap);
  }

  ResultTooLargeError changeToResultTooLargeError({required int limitBytes}) {
    return ResultTooLargeError.fromTrusted(
      message: message,
      limitBytes: limitBytes,
    );
  }

  BridgeOriginDeniedError changeToBridgeOriginDeniedError({
    required String origin,
  }) {
    return BridgeOriginDeniedError.fromTrusted(origin: origin);
  }
}

final class WebResourceErrorWireCodecs {
  WebResourceErrorWireCodecs._();

  static final ZorphyWireCodecTable<WebResourceError> table =
      ZorphyWireCodecTable<WebResourceError>(
        <ZorphyWireCodecEntry<WebResourceError>>[
          ZorphyWireCodecEntry<WebResourceError>(
            typeName: 'network_error',
            matches: (Object? value) => value is NetworkError,
            encode: (WebResourceError value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                NetworkError.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebResourceError>(
            typeName: 'timeout_error',
            matches: (Object? value) => value is TimeoutError,
            encode: (WebResourceError value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                TimeoutError.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebResourceError>(
            typeName: 'http_error',
            matches: (Object? value) => value is HttpError,
            encode: (WebResourceError value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                HttpError.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebResourceError>(
            typeName: 'cancelled_error',
            matches: (Object? value) => value is CancelledError,
            encode: (WebResourceError value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                CancelledError.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebResourceError>(
            typeName: 'tls_error',
            matches: (Object? value) => value is TlsError,
            encode: (WebResourceError value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                TlsError.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebResourceError>(
            typeName: 'platform_unsupported_error',
            matches: (Object? value) => value is PlatformUnsupportedError,
            encode: (WebResourceError value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                PlatformUnsupportedError.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebResourceError>(
            typeName: 'permission_error',
            matches: (Object? value) => value is PermissionError,
            encode: (WebResourceError value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                PermissionError.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebResourceError>(
            typeName: 'disposed_error',
            matches: (Object? value) => value is DisposedError,
            encode: (WebResourceError value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                DisposedError.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebResourceError>(
            typeName: 'capacity_exceeded_error',
            matches: (Object? value) => value is CapacityExceededError,
            encode: (WebResourceError value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                CapacityExceededError.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebResourceError>(
            typeName: 'result_too_large_error',
            matches: (Object? value) => value is ResultTooLargeError,
            encode: (WebResourceError value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ResultTooLargeError.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebResourceError>(
            typeName: 'bridge_origin_denied_error',
            matches: (Object? value) => value is BridgeOriginDeniedError,
            encode: (WebResourceError value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                BridgeOriginDeniedError.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebResourceError>(
            typeName: 'unknown_platform_error',
            matches: (Object? value) => value is UnknownPlatformError,
            encode: (WebResourceError value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                UnknownPlatformError.fromWire(wire).valueOrNull,
          ),
        ],
      );
}

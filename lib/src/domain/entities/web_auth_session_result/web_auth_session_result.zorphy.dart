// dart format width=80
part of 'web_auth_session_result.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebAuthSessionResult
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const WebAuthSessionResult.fromTrusted({
    this.callbackUrl,
    required this.cancelled,
    this.errorMessage,
  });

  final String? callbackUrl;

  final bool cancelled;

  final String? errorMessage;

  static const WebAuthSessionResultLenses lenses = WebAuthSessionResultLenses();

  static const ZorphyValueDescriptor<WebAuthSessionResult> descriptor =
      _WebAuthSessionResultDescriptor._();

  static const String callbackUrlPointer = '/callbackUrl';

  static const String cancelledPointer = '/cancelled';

  static const String errorMessagePointer = '/errorMessage';

  WebAuthSessionResultCopyWith get copyWith =>
      _WebAuthSessionResultCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebAuthSessionResult &&
        this.callbackUrl == other.callbackUrl &&
        this.cancelled == other.cancelled &&
        this.errorMessage == other.errorMessage;
  }

  @override
  int get hashCode => Object.hashAll([callbackUrl, cancelled, errorMessage]);

  @override
  String toString() =>
      'WebAuthSessionResult(callbackUrl: ${callbackUrl}, cancelled: ${cancelled}, errorMessage: ${errorMessage})';

  static ZorphyBoundaryResult<WebAuthSessionResult> fromWire(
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
      return BoundaryErr<WebAuthSessionResult>(
        targetType: 'WebAuthSessionResult',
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
        if (!<String>{
          'callbackUrl',
          'cancelled',
          'errorMessage',
        }.contains(key)) {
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
    final Object? raw_callbackUrl = rawMap['callbackUrl'];
    String? _callbackUrl;
    if (raw_callbackUrl != null) {
      _callbackUrl = _boundaryAs<String>(
        raw_callbackUrl,
        callbackUrlPointer,
        violations,
      );
    }
    final Object? raw_cancelled = rawMap['cancelled'];
    final bool? _cancelled = _boundaryAs<bool>(
      raw_cancelled,
      cancelledPointer,
      violations,
    );
    final Object? raw_errorMessage = rawMap['errorMessage'];
    String? _errorMessage;
    if (raw_errorMessage != null) {
      _errorMessage = _boundaryAs<String>(
        raw_errorMessage,
        errorMessagePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebAuthSessionResult>(
        targetType: 'WebAuthSessionResult',
        violations: violations,
      );
    }
    return BoundaryOk<WebAuthSessionResult>(
      WebAuthSessionResult.fromTrusted(
        callbackUrl: _callbackUrl,
        cancelled: _cancelled!,
        errorMessage: _errorMessage,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebAuthSessionResult',
      );
    }
    final map = <String, Object?>{};
    final _callbackUrl = this.callbackUrl;
    if (_callbackUrl != null) {
      map['callbackUrl'] = _callbackUrl;
    }
    map['cancelled'] = this.cancelled;
    final _errorMessage = this.errorMessage;
    if (_errorMessage != null) {
      map['errorMessage'] = _errorMessage;
    }
    return map;
  }

  static ZorphyBoundaryResult<WebAuthSessionResult> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebAuthSessionResult.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebAuthSessionResult].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebAuthSessionResult, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      callbackUrlPointer => ZorphyLens<WebAuthSessionResult, Object?>(
        path: callbackUrlPointer,
        get: (root) => root.callbackUrl,
        set: (root, value) => root.copyWith(callbackUrl: value as String?),
      ),
      cancelledPointer => ZorphyLens<WebAuthSessionResult, Object?>(
        path: cancelledPointer,
        get: (root) => root.cancelled,
        set: (root, value) => root.copyWith(cancelled: value as bool),
      ),
      errorMessagePointer => ZorphyLens<WebAuthSessionResult, Object?>(
        path: errorMessagePointer,
        get: (root) => root.errorMessage,
        set: (root, value) => root.copyWith(errorMessage: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebAuthSessionResultCopyWith {
  WebAuthSessionResult call({
    Object? callbackUrl = _sentinel,
    bool? cancelled,
    Object? errorMessage = _sentinel,
  });
}

final class _WebAuthSessionResultCopyWith
    implements WebAuthSessionResultCopyWith {
  const _WebAuthSessionResultCopyWith(this._value);

  final WebAuthSessionResult _value;

  @override
  WebAuthSessionResult call({
    Object? callbackUrl = _sentinel,
    Object? cancelled,
    Object? errorMessage = _sentinel,
  }) {
    _value;
    return WebAuthSessionResult.fromTrusted(
      callbackUrl: _zorphyCopyWithIdentical(callbackUrl, _sentinel)
          ? _value.callbackUrl
          : callbackUrl as String?,
      cancelled: cancelled == null ? _value.cancelled : cancelled as bool,
      errorMessage: _zorphyCopyWithIdentical(errorMessage, _sentinel)
          ? _value.errorMessage
          : errorMessage as String?,
    );
  }
}

class WebAuthSessionResultMockData {
  WebAuthSessionResultMockData._();

  static WebAuthSessionResult single({int seed = 0, int depth = 0}) {
    return WebAuthSessionResult.fromTrusted(
      callbackUrl: 'callbackurl-${seed}',
      cancelled: (seed + 353) % 2 == 0,
      errorMessage: 'errormessage-${seed}',
    );
  }

  static WebAuthSessionResult? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebAuthSessionResult> list({int count = 10}) {
    return List<WebAuthSessionResult>.generate(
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

/// Typed lenses over [WebAuthSessionResult] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebAuthSessionResult.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebAuthSessionResultLenses {
  const WebAuthSessionResultLenses();

  ZorphyLens<WebAuthSessionResult, String?> get callbackUrl =>
      const ZorphyLens<WebAuthSessionResult, String?>(
        path: WebAuthSessionResult.callbackUrlPointer,
        get: _getCallbackUrl,
        set: _setCallbackUrl,
      );

  static String? _getCallbackUrl(WebAuthSessionResult root) => root.callbackUrl;

  static WebAuthSessionResult _setCallbackUrl(
    WebAuthSessionResult root,
    String? value,
  ) => root.copyWith(callbackUrl: value);

  ZorphyLens<WebAuthSessionResult, bool> get cancelled =>
      const ZorphyLens<WebAuthSessionResult, bool>(
        path: WebAuthSessionResult.cancelledPointer,
        get: _getCancelled,
        set: _setCancelled,
      );

  static bool _getCancelled(WebAuthSessionResult root) => root.cancelled;

  static WebAuthSessionResult _setCancelled(
    WebAuthSessionResult root,
    bool value,
  ) => root.copyWith(cancelled: value);

  ZorphyLens<WebAuthSessionResult, String?> get errorMessage =>
      const ZorphyLens<WebAuthSessionResult, String?>(
        path: WebAuthSessionResult.errorMessagePointer,
        get: _getErrorMessage,
        set: _setErrorMessage,
      );

  static String? _getErrorMessage(WebAuthSessionResult root) =>
      root.errorMessage;

  static WebAuthSessionResult _setErrorMessage(
    WebAuthSessionResult root,
    String? value,
  ) => root.copyWith(errorMessage: value);
}

/// Typed field descriptors over [WebAuthSessionResult] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebAuthSessionResultFields.all`.
abstract final class WebAuthSessionResultFields {
  static const ZorphyField<WebAuthSessionResult, String?> callbackUrl =
      ZorphyField<WebAuthSessionResult, String?>(
        name: 'callbackUrl',
        jsonKey: 'callbackUrl',
        pointer: WebAuthSessionResult.callbackUrlPointer,
        get: _getCallbackUrl,
        set: _setCallbackUrl,
      );

  static const ZorphyField<WebAuthSessionResult, bool> cancelled =
      ZorphyField<WebAuthSessionResult, bool>(
        name: 'cancelled',
        jsonKey: 'cancelled',
        pointer: WebAuthSessionResult.cancelledPointer,
        get: _getCancelled,
        set: _setCancelled,
      );

  static const ZorphyField<WebAuthSessionResult, String?> errorMessage =
      ZorphyField<WebAuthSessionResult, String?>(
        name: 'errorMessage',
        jsonKey: 'errorMessage',
        pointer: WebAuthSessionResult.errorMessagePointer,
        get: _getErrorMessage,
        set: _setErrorMessage,
      );

  static final List<ZorphyField<WebAuthSessionResult, Object?>> all =
      List.unmodifiable([
        callbackUrl.asObject,
        cancelled.asObject,
        errorMessage.asObject,
      ]);

  static String? _getCallbackUrl(WebAuthSessionResult root) => root.callbackUrl;

  static WebAuthSessionResult _setCallbackUrl(
    WebAuthSessionResult root,
    String? value,
  ) => root.copyWith(callbackUrl: value);

  static bool _getCancelled(WebAuthSessionResult root) => root.cancelled;

  static WebAuthSessionResult _setCancelled(
    WebAuthSessionResult root,
    bool value,
  ) => root.copyWith(cancelled: value);

  static String? _getErrorMessage(WebAuthSessionResult root) =>
      root.errorMessage;

  static WebAuthSessionResult _setErrorMessage(
    WebAuthSessionResult root,
    String? value,
  ) => root.copyWith(errorMessage: value);
}

/// The reflection-free value descriptor for [WebAuthSessionResult] (arrrrny/zorphy#1167).
final class _WebAuthSessionResultDescriptor
    implements ZorphyValueDescriptor<WebAuthSessionResult> {
  const _WebAuthSessionResultDescriptor._();

  String get typeName {
    return 'WebAuthSessionResult';
  }

  List<Field<WebAuthSessionResult, Object?>> get fields {
    return [
      Field<WebAuthSessionResult, Object?>(
        'callbackUrl',
        (entity) => entity.callbackUrl,
        (entity, value) => entity.copyWith(callbackUrl: value as String?),
      ),
      Field<WebAuthSessionResult, Object?>(
        'cancelled',
        (entity) => entity.cancelled,
        (entity, value) => entity.copyWith(cancelled: value as bool),
      ),
      Field<WebAuthSessionResult, Object?>(
        'errorMessage',
        (entity) => entity.errorMessage,
        (entity, value) => entity.copyWith(errorMessage: value as String?),
      ),
    ];
  }

  Map<String, Object?> toWire(WebAuthSessionResult entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<WebAuthSessionResult> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return WebAuthSessionResult.fromWire(raw, mode: mode);
  }

  Field<WebAuthSessionResult, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

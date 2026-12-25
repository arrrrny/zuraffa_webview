// dart format width=80
part of 'window_request.dart';

// ignore_for_file: type=lint
final class WindowRequest
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const WindowRequest.fromTrusted({
    required this.targetUrl,
    required this.windowFeaturesJson,
  });

  final String targetUrl;

  final String windowFeaturesJson;

  static const WindowRequestLenses lenses = WindowRequestLenses();

  static const ZorphyValueDescriptor<WindowRequest> descriptor =
      _WindowRequestDescriptor._();

  static const String targetUrlPointer = '/targetUrl';

  static const String windowFeaturesJsonPointer = '/windowFeaturesJson';

  WindowRequestCopyWith get copyWith => _WindowRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WindowRequest &&
        this.targetUrl == other.targetUrl &&
        this.windowFeaturesJson == other.windowFeaturesJson;
  }

  @override
  int get hashCode => Object.hashAll([targetUrl, windowFeaturesJson]);

  @override
  String toString() =>
      'WindowRequest(targetUrl: ${targetUrl}, windowFeaturesJson: ${windowFeaturesJson})';

  static ZorphyBoundaryResult<WindowRequest> fromWire(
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
      return BoundaryErr<WindowRequest>(
        targetType: 'WindowRequest',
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
        if (!<String>{'targetUrl', 'windowFeaturesJson'}.contains(key)) {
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
    final Object? raw_targetUrl = rawMap['targetUrl'];
    final String? _targetUrl = _boundaryAs<String>(
      raw_targetUrl,
      targetUrlPointer,
      violations,
    );
    final Object? raw_windowFeaturesJson = rawMap['windowFeaturesJson'];
    final String? _windowFeaturesJson = _boundaryAs<String>(
      raw_windowFeaturesJson,
      windowFeaturesJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<WindowRequest>(
        targetType: 'WindowRequest',
        violations: violations,
      );
    }
    return BoundaryOk<WindowRequest>(
      WindowRequest.fromTrusted(
        targetUrl: _targetUrl!,
        windowFeaturesJson: _windowFeaturesJson!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WindowRequest',
      );
    }
    final map = <String, Object?>{};
    map['targetUrl'] = this.targetUrl;
    map['windowFeaturesJson'] = this.windowFeaturesJson;
    return map;
  }

  static ZorphyBoundaryResult<WindowRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return WindowRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WindowRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WindowRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      targetUrlPointer => ZorphyLens<WindowRequest, Object?>(
        path: targetUrlPointer,
        get: (root) => root.targetUrl,
        set: (root, value) => root.copyWith(targetUrl: value as String),
      ),
      windowFeaturesJsonPointer => ZorphyLens<WindowRequest, Object?>(
        path: windowFeaturesJsonPointer,
        get: (root) => root.windowFeaturesJson,
        set: (root, value) =>
            root.copyWith(windowFeaturesJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class WindowRequestCopyWith {
  WindowRequest call({String? targetUrl, String? windowFeaturesJson});
}

final class _WindowRequestCopyWith implements WindowRequestCopyWith {
  const _WindowRequestCopyWith(this._value);

  final WindowRequest _value;

  @override
  WindowRequest call({Object? targetUrl, Object? windowFeaturesJson}) {
    _value;
    return WindowRequest.fromTrusted(
      targetUrl: targetUrl == null ? _value.targetUrl : targetUrl as String,
      windowFeaturesJson: windowFeaturesJson == null
          ? _value.windowFeaturesJson
          : windowFeaturesJson as String,
    );
  }
}

class WindowRequestMockData {
  WindowRequestMockData._();

  static WindowRequest single({int seed = 0, int depth = 0}) {
    return WindowRequest.fromTrusted(
      targetUrl: 'https://example.com/targeturl',
      windowFeaturesJson: 'windowfeaturesjson-${seed}',
    );
  }

  static WindowRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WindowRequest> list({int count = 10}) {
    return List<WindowRequest>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [WindowRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WindowRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WindowRequestLenses {
  const WindowRequestLenses();

  ZorphyLens<WindowRequest, String> get targetUrl =>
      const ZorphyLens<WindowRequest, String>(
        path: WindowRequest.targetUrlPointer,
        get: _getTargetUrl,
        set: _setTargetUrl,
      );

  static String _getTargetUrl(WindowRequest root) => root.targetUrl;

  static WindowRequest _setTargetUrl(WindowRequest root, String value) =>
      root.copyWith(targetUrl: value);

  ZorphyLens<WindowRequest, String> get windowFeaturesJson =>
      const ZorphyLens<WindowRequest, String>(
        path: WindowRequest.windowFeaturesJsonPointer,
        get: _getWindowFeaturesJson,
        set: _setWindowFeaturesJson,
      );

  static String _getWindowFeaturesJson(WindowRequest root) =>
      root.windowFeaturesJson;

  static WindowRequest _setWindowFeaturesJson(
    WindowRequest root,
    String value,
  ) => root.copyWith(windowFeaturesJson: value);
}

/// Typed field descriptors over [WindowRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WindowRequestFields.all`.
abstract final class WindowRequestFields {
  static const ZorphyField<WindowRequest, String> targetUrl =
      ZorphyField<WindowRequest, String>(
        name: 'targetUrl',
        jsonKey: 'targetUrl',
        pointer: WindowRequest.targetUrlPointer,
        get: _getTargetUrl,
        set: _setTargetUrl,
      );

  static const ZorphyField<WindowRequest, String> windowFeaturesJson =
      ZorphyField<WindowRequest, String>(
        name: 'windowFeaturesJson',
        jsonKey: 'windowFeaturesJson',
        pointer: WindowRequest.windowFeaturesJsonPointer,
        get: _getWindowFeaturesJson,
        set: _setWindowFeaturesJson,
      );

  static final List<ZorphyField<WindowRequest, Object?>> all =
      List.unmodifiable([targetUrl.asObject, windowFeaturesJson.asObject]);

  static String _getTargetUrl(WindowRequest root) => root.targetUrl;

  static WindowRequest _setTargetUrl(WindowRequest root, String value) =>
      root.copyWith(targetUrl: value);

  static String _getWindowFeaturesJson(WindowRequest root) =>
      root.windowFeaturesJson;

  static WindowRequest _setWindowFeaturesJson(
    WindowRequest root,
    String value,
  ) => root.copyWith(windowFeaturesJson: value);
}

/// The reflection-free value descriptor for [WindowRequest] (arrrrny/zorphy#1167).
final class _WindowRequestDescriptor
    implements ZorphyValueDescriptor<WindowRequest> {
  const _WindowRequestDescriptor._();

  String get typeName {
    return 'WindowRequest';
  }

  List<Field<WindowRequest, Object?>> get fields {
    return [
      Field<WindowRequest, Object?>(
        'targetUrl',
        (entity) => entity.targetUrl,
        (entity, value) => entity.copyWith(targetUrl: value as String),
      ),
      Field<WindowRequest, Object?>(
        'windowFeaturesJson',
        (entity) => entity.windowFeaturesJson,
        (entity, value) => entity.copyWith(windowFeaturesJson: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(WindowRequest entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<WindowRequest> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return WindowRequest.fromWire(raw, mode: mode);
  }

  Field<WindowRequest, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

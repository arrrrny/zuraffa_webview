// dart format width=80
part of 'web_message_channel.dart';

// ignore_for_file: type=lint
final class WebMessageChannel
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const WebMessageChannel.fromTrusted({
    required this.id,
    required this.webViewId,
  });

  final String id;

  final String webViewId;

  static const WebMessageChannelLenses lenses = WebMessageChannelLenses();

  static const ZorphyValueDescriptor<WebMessageChannel> descriptor =
      _WebMessageChannelDescriptor._();

  static const String idPointer = '/id';

  static const String webViewIdPointer = '/webViewId';

  WebMessageChannelCopyWith get copyWith => _WebMessageChannelCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebMessageChannel &&
        this.id == other.id &&
        this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([id, webViewId]);

  @override
  String toString() => 'WebMessageChannel(id: ${id}, webViewId: ${webViewId})';

  static ZorphyBoundaryResult<WebMessageChannel> fromWire(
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
      return BoundaryErr<WebMessageChannel>(
        targetType: 'WebMessageChannel',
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
        if (!<String>{'id', 'webViewId'}.contains(key)) {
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
    final Object? raw_id = rawMap['id'];
    final String? _id = _boundaryAs<String>(raw_id, idPointer, violations);
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<WebMessageChannel>(
        targetType: 'WebMessageChannel',
        violations: violations,
      );
    }
    return BoundaryOk<WebMessageChannel>(
      WebMessageChannel.fromTrusted(id: _id!, webViewId: _webViewId!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebMessageChannel',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['webViewId'] = this.webViewId;
    return map;
  }

  static ZorphyBoundaryResult<WebMessageChannel> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebMessageChannel.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebMessageChannel].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebMessageChannel, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<WebMessageChannel, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      webViewIdPointer => ZorphyLens<WebMessageChannel, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class WebMessageChannelCopyWith {
  WebMessageChannel call({String? id, String? webViewId});
}

final class _WebMessageChannelCopyWith implements WebMessageChannelCopyWith {
  const _WebMessageChannelCopyWith(this._value);

  final WebMessageChannel _value;

  @override
  WebMessageChannel call({Object? id, Object? webViewId}) {
    _value;
    return WebMessageChannel.fromTrusted(
      id: id == null ? _value.id : id as String,
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class WebMessageChannelMockData {
  WebMessageChannelMockData._();

  static WebMessageChannel single({int seed = 0, int depth = 0}) {
    return WebMessageChannel.fromTrusted(
      id: 'id-${seed}',
      webViewId: 'webviewid-${seed}',
    );
  }

  static WebMessageChannel? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebMessageChannel> list({int count = 10}) {
    return List<WebMessageChannel>.generate(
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

/// Typed lenses over [WebMessageChannel] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebMessageChannel.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebMessageChannelLenses {
  const WebMessageChannelLenses();

  ZorphyLens<WebMessageChannel, String> get id =>
      const ZorphyLens<WebMessageChannel, String>(
        path: WebMessageChannel.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(WebMessageChannel root) => root.id;

  static WebMessageChannel _setId(WebMessageChannel root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<WebMessageChannel, String> get webViewId =>
      const ZorphyLens<WebMessageChannel, String>(
        path: WebMessageChannel.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(WebMessageChannel root) => root.webViewId;

  static WebMessageChannel _setWebViewId(
    WebMessageChannel root,
    String value,
  ) => root.copyWith(webViewId: value);
}

/// Typed field descriptors over [WebMessageChannel] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebMessageChannelFields.all`.
abstract final class WebMessageChannelFields {
  static const ZorphyField<WebMessageChannel, String> id =
      ZorphyField<WebMessageChannel, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: WebMessageChannel.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<WebMessageChannel, String> webViewId =
      ZorphyField<WebMessageChannel, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: WebMessageChannel.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static final List<ZorphyField<WebMessageChannel, Object?>> all =
      List.unmodifiable([id.asObject, webViewId.asObject]);

  static String _getId(WebMessageChannel root) => root.id;

  static WebMessageChannel _setId(WebMessageChannel root, String value) =>
      root.copyWith(id: value);

  static String _getWebViewId(WebMessageChannel root) => root.webViewId;

  static WebMessageChannel _setWebViewId(
    WebMessageChannel root,
    String value,
  ) => root.copyWith(webViewId: value);
}

/// The reflection-free value descriptor for [WebMessageChannel] (arrrrny/zorphy#1167).
final class _WebMessageChannelDescriptor
    implements ZorphyValueDescriptor<WebMessageChannel> {
  const _WebMessageChannelDescriptor._();

  String get typeName {
    return 'WebMessageChannel';
  }

  List<Field<WebMessageChannel, Object?>> get fields {
    return [
      Field<WebMessageChannel, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<WebMessageChannel, Object?>(
        'webViewId',
        (entity) => entity.webViewId,
        (entity, value) => entity.copyWith(webViewId: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(WebMessageChannel entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<WebMessageChannel> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return WebMessageChannel.fromWire(raw, mode: mode);
  }

  Field<WebMessageChannel, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

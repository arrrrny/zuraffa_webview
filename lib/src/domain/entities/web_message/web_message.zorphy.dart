// dart format width=80
part of 'web_message.dart';

// ignore_for_file: type=lint
final class WebMessage implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const WebMessage.fromTrusted({
    required this.channelId,
    required this.dataJson,
    required this.sourceOrigin,
    required this.sourceFrameId,
  });

  final String channelId;

  final String dataJson;

  final String sourceOrigin;

  final String sourceFrameId;

  static const WebMessageLenses lenses = WebMessageLenses();

  static const ZorphyValueDescriptor<WebMessage> descriptor =
      _WebMessageDescriptor._();

  static const String channelIdPointer = '/channelId';

  static const String dataJsonPointer = '/dataJson';

  static const String sourceOriginPointer = '/sourceOrigin';

  static const String sourceFrameIdPointer = '/sourceFrameId';

  WebMessageCopyWith get copyWith => _WebMessageCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebMessage &&
        this.channelId == other.channelId &&
        this.dataJson == other.dataJson &&
        this.sourceOrigin == other.sourceOrigin &&
        this.sourceFrameId == other.sourceFrameId;
  }

  @override
  int get hashCode =>
      Object.hashAll([channelId, dataJson, sourceOrigin, sourceFrameId]);

  @override
  String toString() =>
      'WebMessage(channelId: ${channelId}, dataJson: ${dataJson}, sourceOrigin: ${sourceOrigin}, sourceFrameId: ${sourceFrameId})';

  static ZorphyBoundaryResult<WebMessage> fromWire(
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
      return BoundaryErr<WebMessage>(
        targetType: 'WebMessage',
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
          'channelId',
          'dataJson',
          'sourceOrigin',
          'sourceFrameId',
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
    final Object? raw_channelId = rawMap['channelId'];
    final String? _channelId = _boundaryAs<String>(
      raw_channelId,
      channelIdPointer,
      violations,
    );
    final Object? raw_dataJson = rawMap['dataJson'];
    final String? _dataJson = _boundaryAs<String>(
      raw_dataJson,
      dataJsonPointer,
      violations,
    );
    final Object? raw_sourceOrigin = rawMap['sourceOrigin'];
    final String? _sourceOrigin = _boundaryAs<String>(
      raw_sourceOrigin,
      sourceOriginPointer,
      violations,
    );
    final Object? raw_sourceFrameId = rawMap['sourceFrameId'];
    final String? _sourceFrameId = _boundaryAs<String>(
      raw_sourceFrameId,
      sourceFrameIdPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<WebMessage>(
        targetType: 'WebMessage',
        violations: violations,
      );
    }
    return BoundaryOk<WebMessage>(
      WebMessage.fromTrusted(
        channelId: _channelId!,
        dataJson: _dataJson!,
        sourceOrigin: _sourceOrigin!,
        sourceFrameId: _sourceFrameId!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebMessage',
      );
    }
    final map = <String, Object?>{};
    map['channelId'] = this.channelId;
    map['dataJson'] = this.dataJson;
    map['sourceOrigin'] = this.sourceOrigin;
    map['sourceFrameId'] = this.sourceFrameId;
    return map;
  }

  static ZorphyBoundaryResult<WebMessage> fromJson(Map<String, dynamic> json) {
    return WebMessage.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebMessage].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebMessage, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      channelIdPointer => ZorphyLens<WebMessage, Object?>(
        path: channelIdPointer,
        get: (root) => root.channelId,
        set: (root, value) => root.copyWith(channelId: value as String),
      ),
      dataJsonPointer => ZorphyLens<WebMessage, Object?>(
        path: dataJsonPointer,
        get: (root) => root.dataJson,
        set: (root, value) => root.copyWith(dataJson: value as String),
      ),
      sourceOriginPointer => ZorphyLens<WebMessage, Object?>(
        path: sourceOriginPointer,
        get: (root) => root.sourceOrigin,
        set: (root, value) => root.copyWith(sourceOrigin: value as String),
      ),
      sourceFrameIdPointer => ZorphyLens<WebMessage, Object?>(
        path: sourceFrameIdPointer,
        get: (root) => root.sourceFrameId,
        set: (root, value) => root.copyWith(sourceFrameId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class WebMessageCopyWith {
  WebMessage call({
    String? channelId,
    String? dataJson,
    String? sourceOrigin,
    String? sourceFrameId,
  });
}

final class _WebMessageCopyWith implements WebMessageCopyWith {
  const _WebMessageCopyWith(this._value);

  final WebMessage _value;

  @override
  WebMessage call({
    Object? channelId,
    Object? dataJson,
    Object? sourceOrigin,
    Object? sourceFrameId,
  }) {
    _value;
    return WebMessage.fromTrusted(
      channelId: channelId == null ? _value.channelId : channelId as String,
      dataJson: dataJson == null ? _value.dataJson : dataJson as String,
      sourceOrigin: sourceOrigin == null
          ? _value.sourceOrigin
          : sourceOrigin as String,
      sourceFrameId: sourceFrameId == null
          ? _value.sourceFrameId
          : sourceFrameId as String,
    );
  }
}

class WebMessageMockData {
  WebMessageMockData._();

  static WebMessage single({int seed = 0, int depth = 0}) {
    return WebMessage.fromTrusted(
      channelId: 'channelid-${seed}',
      dataJson: 'datajson-${seed}',
      sourceOrigin: 'sourceorigin-${seed}',
      sourceFrameId: 'sourceframeid-${seed}',
    );
  }

  static WebMessage? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebMessage> list({int count = 10}) {
    return List<WebMessage>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [WebMessage] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebMessage.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebMessageLenses {
  const WebMessageLenses();

  ZorphyLens<WebMessage, String> get channelId =>
      const ZorphyLens<WebMessage, String>(
        path: WebMessage.channelIdPointer,
        get: _getChannelId,
        set: _setChannelId,
      );

  static String _getChannelId(WebMessage root) => root.channelId;

  static WebMessage _setChannelId(WebMessage root, String value) =>
      root.copyWith(channelId: value);

  ZorphyLens<WebMessage, String> get dataJson =>
      const ZorphyLens<WebMessage, String>(
        path: WebMessage.dataJsonPointer,
        get: _getDataJson,
        set: _setDataJson,
      );

  static String _getDataJson(WebMessage root) => root.dataJson;

  static WebMessage _setDataJson(WebMessage root, String value) =>
      root.copyWith(dataJson: value);

  ZorphyLens<WebMessage, String> get sourceOrigin =>
      const ZorphyLens<WebMessage, String>(
        path: WebMessage.sourceOriginPointer,
        get: _getSourceOrigin,
        set: _setSourceOrigin,
      );

  static String _getSourceOrigin(WebMessage root) => root.sourceOrigin;

  static WebMessage _setSourceOrigin(WebMessage root, String value) =>
      root.copyWith(sourceOrigin: value);

  ZorphyLens<WebMessage, String> get sourceFrameId =>
      const ZorphyLens<WebMessage, String>(
        path: WebMessage.sourceFrameIdPointer,
        get: _getSourceFrameId,
        set: _setSourceFrameId,
      );

  static String _getSourceFrameId(WebMessage root) => root.sourceFrameId;

  static WebMessage _setSourceFrameId(WebMessage root, String value) =>
      root.copyWith(sourceFrameId: value);
}

/// Typed field descriptors over [WebMessage] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebMessageFields.all`.
abstract final class WebMessageFields {
  static const ZorphyField<WebMessage, String> channelId =
      ZorphyField<WebMessage, String>(
        name: 'channelId',
        jsonKey: 'channelId',
        pointer: WebMessage.channelIdPointer,
        get: _getChannelId,
        set: _setChannelId,
      );

  static const ZorphyField<WebMessage, String> dataJson =
      ZorphyField<WebMessage, String>(
        name: 'dataJson',
        jsonKey: 'dataJson',
        pointer: WebMessage.dataJsonPointer,
        get: _getDataJson,
        set: _setDataJson,
      );

  static const ZorphyField<WebMessage, String> sourceOrigin =
      ZorphyField<WebMessage, String>(
        name: 'sourceOrigin',
        jsonKey: 'sourceOrigin',
        pointer: WebMessage.sourceOriginPointer,
        get: _getSourceOrigin,
        set: _setSourceOrigin,
      );

  static const ZorphyField<WebMessage, String> sourceFrameId =
      ZorphyField<WebMessage, String>(
        name: 'sourceFrameId',
        jsonKey: 'sourceFrameId',
        pointer: WebMessage.sourceFrameIdPointer,
        get: _getSourceFrameId,
        set: _setSourceFrameId,
      );

  static final List<ZorphyField<WebMessage, Object?>> all = List.unmodifiable([
    channelId.asObject,
    dataJson.asObject,
    sourceOrigin.asObject,
    sourceFrameId.asObject,
  ]);

  static String _getChannelId(WebMessage root) => root.channelId;

  static WebMessage _setChannelId(WebMessage root, String value) =>
      root.copyWith(channelId: value);

  static String _getDataJson(WebMessage root) => root.dataJson;

  static WebMessage _setDataJson(WebMessage root, String value) =>
      root.copyWith(dataJson: value);

  static String _getSourceOrigin(WebMessage root) => root.sourceOrigin;

  static WebMessage _setSourceOrigin(WebMessage root, String value) =>
      root.copyWith(sourceOrigin: value);

  static String _getSourceFrameId(WebMessage root) => root.sourceFrameId;

  static WebMessage _setSourceFrameId(WebMessage root, String value) =>
      root.copyWith(sourceFrameId: value);
}

/// The reflection-free value descriptor for [WebMessage] (arrrrny/zorphy#1167).
final class _WebMessageDescriptor implements ZorphyValueDescriptor<WebMessage> {
  const _WebMessageDescriptor._();

  String get typeName {
    return 'WebMessage';
  }

  List<Field<WebMessage, Object?>> get fields {
    return [
      Field<WebMessage, Object?>(
        'channelId',
        (entity) => entity.channelId,
        (entity, value) => entity.copyWith(channelId: value as String),
      ),
      Field<WebMessage, Object?>(
        'dataJson',
        (entity) => entity.dataJson,
        (entity, value) => entity.copyWith(dataJson: value as String),
      ),
      Field<WebMessage, Object?>(
        'sourceOrigin',
        (entity) => entity.sourceOrigin,
        (entity, value) => entity.copyWith(sourceOrigin: value as String),
      ),
      Field<WebMessage, Object?>(
        'sourceFrameId',
        (entity) => entity.sourceFrameId,
        (entity, value) => entity.copyWith(sourceFrameId: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(WebMessage entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<WebMessage> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return WebMessage.fromWire(raw, mode: mode);
  }

  Field<WebMessage, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

// dart format width=80
part of 'web_notification.dart';

// ignore_for_file: type=lint
final class WebNotification
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const WebNotification.fromTrusted({
    required this.id,
    required this.title,
    required this.body,
    required this.dataJson,
  });

  final String id;

  final String title;

  final String body;

  final String dataJson;

  static const WebNotificationLenses lenses = WebNotificationLenses();

  static const ZorphyValueDescriptor<WebNotification> descriptor =
      _WebNotificationDescriptor._();

  static const String idPointer = '/id';

  static const String titlePointer = '/title';

  static const String bodyPointer = '/body';

  static const String dataJsonPointer = '/dataJson';

  WebNotificationCopyWith get copyWith => _WebNotificationCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebNotification &&
        this.id == other.id &&
        this.title == other.title &&
        this.body == other.body &&
        this.dataJson == other.dataJson;
  }

  @override
  int get hashCode => Object.hashAll([id, title, body, dataJson]);

  @override
  String toString() =>
      'WebNotification(id: ${id}, title: ${title}, body: ${body}, dataJson: ${dataJson})';

  static ZorphyBoundaryResult<WebNotification> fromWire(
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
      return BoundaryErr<WebNotification>(
        targetType: 'WebNotification',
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
        if (!<String>{'id', 'title', 'body', 'dataJson'}.contains(key)) {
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
    final Object? raw_title = rawMap['title'];
    final String? _title = _boundaryAs<String>(
      raw_title,
      titlePointer,
      violations,
    );
    final Object? raw_body = rawMap['body'];
    final String? _body = _boundaryAs<String>(
      raw_body,
      bodyPointer,
      violations,
    );
    final Object? raw_dataJson = rawMap['dataJson'];
    final String? _dataJson = _boundaryAs<String>(
      raw_dataJson,
      dataJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<WebNotification>(
        targetType: 'WebNotification',
        violations: violations,
      );
    }
    return BoundaryOk<WebNotification>(
      WebNotification.fromTrusted(
        id: _id!,
        title: _title!,
        body: _body!,
        dataJson: _dataJson!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebNotification',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['title'] = this.title;
    map['body'] = this.body;
    map['dataJson'] = this.dataJson;
    return map;
  }

  static ZorphyBoundaryResult<WebNotification> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebNotification.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebNotification].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebNotification, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<WebNotification, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      titlePointer => ZorphyLens<WebNotification, Object?>(
        path: titlePointer,
        get: (root) => root.title,
        set: (root, value) => root.copyWith(title: value as String),
      ),
      bodyPointer => ZorphyLens<WebNotification, Object?>(
        path: bodyPointer,
        get: (root) => root.body,
        set: (root, value) => root.copyWith(body: value as String),
      ),
      dataJsonPointer => ZorphyLens<WebNotification, Object?>(
        path: dataJsonPointer,
        get: (root) => root.dataJson,
        set: (root, value) => root.copyWith(dataJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class WebNotificationCopyWith {
  WebNotification call({
    String? id,
    String? title,
    String? body,
    String? dataJson,
  });
}

final class _WebNotificationCopyWith implements WebNotificationCopyWith {
  const _WebNotificationCopyWith(this._value);

  final WebNotification _value;

  @override
  WebNotification call({
    Object? id,
    Object? title,
    Object? body,
    Object? dataJson,
  }) {
    _value;
    return WebNotification.fromTrusted(
      id: id == null ? _value.id : id as String,
      title: title == null ? _value.title : title as String,
      body: body == null ? _value.body : body as String,
      dataJson: dataJson == null ? _value.dataJson : dataJson as String,
    );
  }
}

class WebNotificationMockData {
  WebNotificationMockData._();

  static WebNotification single({int seed = 0, int depth = 0}) {
    return WebNotification.fromTrusted(
      id: 'id-${seed}',
      title: 'title-${seed}',
      body: 'body-${seed}',
      dataJson: 'datajson-${seed}',
    );
  }

  static WebNotification? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebNotification> list({int count = 10}) {
    return List<WebNotification>.generate(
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

/// Typed lenses over [WebNotification] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebNotification.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebNotificationLenses {
  const WebNotificationLenses();

  ZorphyLens<WebNotification, String> get id =>
      const ZorphyLens<WebNotification, String>(
        path: WebNotification.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(WebNotification root) => root.id;

  static WebNotification _setId(WebNotification root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<WebNotification, String> get title =>
      const ZorphyLens<WebNotification, String>(
        path: WebNotification.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static String _getTitle(WebNotification root) => root.title;

  static WebNotification _setTitle(WebNotification root, String value) =>
      root.copyWith(title: value);

  ZorphyLens<WebNotification, String> get body =>
      const ZorphyLens<WebNotification, String>(
        path: WebNotification.bodyPointer,
        get: _getBody,
        set: _setBody,
      );

  static String _getBody(WebNotification root) => root.body;

  static WebNotification _setBody(WebNotification root, String value) =>
      root.copyWith(body: value);

  ZorphyLens<WebNotification, String> get dataJson =>
      const ZorphyLens<WebNotification, String>(
        path: WebNotification.dataJsonPointer,
        get: _getDataJson,
        set: _setDataJson,
      );

  static String _getDataJson(WebNotification root) => root.dataJson;

  static WebNotification _setDataJson(WebNotification root, String value) =>
      root.copyWith(dataJson: value);
}

/// Typed field descriptors over [WebNotification] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebNotificationFields.all`.
abstract final class WebNotificationFields {
  static const ZorphyField<WebNotification, String> id =
      ZorphyField<WebNotification, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: WebNotification.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<WebNotification, String> title =
      ZorphyField<WebNotification, String>(
        name: 'title',
        jsonKey: 'title',
        pointer: WebNotification.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static const ZorphyField<WebNotification, String> body =
      ZorphyField<WebNotification, String>(
        name: 'body',
        jsonKey: 'body',
        pointer: WebNotification.bodyPointer,
        get: _getBody,
        set: _setBody,
      );

  static const ZorphyField<WebNotification, String> dataJson =
      ZorphyField<WebNotification, String>(
        name: 'dataJson',
        jsonKey: 'dataJson',
        pointer: WebNotification.dataJsonPointer,
        get: _getDataJson,
        set: _setDataJson,
      );

  static final List<ZorphyField<WebNotification, Object?>> all =
      List.unmodifiable([
        id.asObject,
        title.asObject,
        body.asObject,
        dataJson.asObject,
      ]);

  static String _getId(WebNotification root) => root.id;

  static WebNotification _setId(WebNotification root, String value) =>
      root.copyWith(id: value);

  static String _getTitle(WebNotification root) => root.title;

  static WebNotification _setTitle(WebNotification root, String value) =>
      root.copyWith(title: value);

  static String _getBody(WebNotification root) => root.body;

  static WebNotification _setBody(WebNotification root, String value) =>
      root.copyWith(body: value);

  static String _getDataJson(WebNotification root) => root.dataJson;

  static WebNotification _setDataJson(WebNotification root, String value) =>
      root.copyWith(dataJson: value);
}

/// The reflection-free value descriptor for [WebNotification] (arrrrny/zorphy#1167).
final class _WebNotificationDescriptor
    implements ZorphyValueDescriptor<WebNotification> {
  const _WebNotificationDescriptor._();

  String get typeName {
    return 'WebNotification';
  }

  List<Field<WebNotification, Object?>> get fields {
    return [
      Field<WebNotification, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<WebNotification, Object?>(
        'title',
        (entity) => entity.title,
        (entity, value) => entity.copyWith(title: value as String),
      ),
      Field<WebNotification, Object?>(
        'body',
        (entity) => entity.body,
        (entity, value) => entity.copyWith(body: value as String),
      ),
      Field<WebNotification, Object?>(
        'dataJson',
        (entity) => entity.dataJson,
        (entity, value) => entity.copyWith(dataJson: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(WebNotification entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<WebNotification> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return WebNotification.fromWire(raw, mode: mode);
  }

  Field<WebNotification, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

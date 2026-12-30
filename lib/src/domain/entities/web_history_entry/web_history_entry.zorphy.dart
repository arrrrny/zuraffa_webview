// dart format width=80
part of 'web_history_entry.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebHistoryEntry
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const WebHistoryEntry.fromTrusted({
    required this.index,
    this.url,
    this.title,
    required this.isCurrent,
  });

  final int index;

  final Uri? url;

  final String? title;

  final bool isCurrent;

  static const WebHistoryEntryLenses lenses = WebHistoryEntryLenses();

  static const ZorphyValueDescriptor<WebHistoryEntry> descriptor =
      _WebHistoryEntryDescriptor._();

  static const String indexPointer = '/index';

  static const String urlPointer = '/url';

  static const String titlePointer = '/title';

  static const String isCurrentPointer = '/isCurrent';

  WebHistoryEntryCopyWith get copyWith => _WebHistoryEntryCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebHistoryEntry &&
        this.index == other.index &&
        this.url == other.url &&
        this.title == other.title &&
        this.isCurrent == other.isCurrent;
  }

  @override
  int get hashCode => Object.hashAll([index, url, title, isCurrent]);

  @override
  String toString() =>
      'WebHistoryEntry(index: ${index}, url: ${url}, title: ${title}, isCurrent: ${isCurrent})';

  static ZorphyBoundaryResult<WebHistoryEntry> fromWire(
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
      return BoundaryErr<WebHistoryEntry>(
        targetType: 'WebHistoryEntry',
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
        if (!<String>{'index', 'url', 'title', 'isCurrent'}.contains(key)) {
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
    final Object? raw_index = rawMap['index'];
    final int? _index = _boundaryAs<int>(raw_index, indexPointer, violations);
    final Object? raw_url = rawMap['url'];
    Uri? _url;
    if (raw_url != null) {
      _url = _boundaryUri(raw_url, urlPointer, violations);
    }
    final Object? raw_title = rawMap['title'];
    String? _title;
    if (raw_title != null) {
      _title = _boundaryAs<String>(raw_title, titlePointer, violations);
    }
    final Object? raw_isCurrent = rawMap['isCurrent'];
    final bool? _isCurrent = _boundaryAs<bool>(
      raw_isCurrent,
      isCurrentPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<WebHistoryEntry>(
        targetType: 'WebHistoryEntry',
        violations: violations,
      );
    }
    return BoundaryOk<WebHistoryEntry>(
      WebHistoryEntry.fromTrusted(
        index: _index!,
        url: _url,
        title: _title,
        isCurrent: _isCurrent!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebHistoryEntry',
      );
    }
    final map = <String, Object?>{};
    map['index'] = this.index;
    final _url = this.url;
    if (_url != null) {
      map['url'] = _url.toString();
    }
    final _title = this.title;
    if (_title != null) {
      map['title'] = _title;
    }
    map['isCurrent'] = this.isCurrent;
    return map;
  }

  static ZorphyBoundaryResult<WebHistoryEntry> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebHistoryEntry.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebHistoryEntry].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebHistoryEntry, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      indexPointer => ZorphyLens<WebHistoryEntry, Object?>(
        path: indexPointer,
        get: (root) => root.index,
        set: (root, value) => root.copyWith(index: value as int),
      ),
      urlPointer => ZorphyLens<WebHistoryEntry, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as Uri?),
      ),
      titlePointer => ZorphyLens<WebHistoryEntry, Object?>(
        path: titlePointer,
        get: (root) => root.title,
        set: (root, value) => root.copyWith(title: value as String?),
      ),
      isCurrentPointer => ZorphyLens<WebHistoryEntry, Object?>(
        path: isCurrentPointer,
        get: (root) => root.isCurrent,
        set: (root, value) => root.copyWith(isCurrent: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class WebHistoryEntryCopyWith {
  WebHistoryEntry call({
    int? index,
    Object? url = _sentinel,
    Object? title = _sentinel,
    bool? isCurrent,
  });
}

final class _WebHistoryEntryCopyWith implements WebHistoryEntryCopyWith {
  const _WebHistoryEntryCopyWith(this._value);

  final WebHistoryEntry _value;

  @override
  WebHistoryEntry call({
    Object? index,
    Object? url = _sentinel,
    Object? title = _sentinel,
    Object? isCurrent,
  }) {
    _value;
    return WebHistoryEntry.fromTrusted(
      index: index == null ? _value.index : index as int,
      url: _zorphyCopyWithIdentical(url, _sentinel) ? _value.url : url as Uri?,
      title: _zorphyCopyWithIdentical(title, _sentinel)
          ? _value.title
          : title as String?,
      isCurrent: isCurrent == null ? _value.isCurrent : isCurrent as bool,
    );
  }
}

class WebHistoryEntryMockData {
  WebHistoryEntryMockData._();

  static WebHistoryEntry single({int seed = 0, int depth = 0}) {
    return WebHistoryEntry.fromTrusted(
      index: seed % 97 + 66,
      url: Uri.parse('https://example.com/${seed}'),
      title: 'title-${seed}',
      isCurrent: (seed + 519) % 2 == 0,
    );
  }

  static WebHistoryEntry? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebHistoryEntry> list({int count = 10}) {
    return List<WebHistoryEntry>.generate(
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

Uri? _boundaryUri(Object? value, String path, List<FieldViolation> violations) {
  if (value is Uri) {
    return value;
  }
  if (value is String) {
    final parsed = Uri.tryParse(value);
    if (parsed != null) {
      return parsed;
    }
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Uri (String)',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [WebHistoryEntry] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebHistoryEntry.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebHistoryEntryLenses {
  const WebHistoryEntryLenses();

  ZorphyLens<WebHistoryEntry, int> get index =>
      const ZorphyLens<WebHistoryEntry, int>(
        path: WebHistoryEntry.indexPointer,
        get: _getIndex,
        set: _setIndex,
      );

  static int _getIndex(WebHistoryEntry root) => root.index;

  static WebHistoryEntry _setIndex(WebHistoryEntry root, int value) =>
      root.copyWith(index: value);

  ZorphyLens<WebHistoryEntry, Uri?> get url =>
      const ZorphyLens<WebHistoryEntry, Uri?>(
        path: WebHistoryEntry.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static Uri? _getUrl(WebHistoryEntry root) => root.url;

  static WebHistoryEntry _setUrl(WebHistoryEntry root, Uri? value) =>
      root.copyWith(url: value);

  ZorphyLens<WebHistoryEntry, String?> get title =>
      const ZorphyLens<WebHistoryEntry, String?>(
        path: WebHistoryEntry.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static String? _getTitle(WebHistoryEntry root) => root.title;

  static WebHistoryEntry _setTitle(WebHistoryEntry root, String? value) =>
      root.copyWith(title: value);

  ZorphyLens<WebHistoryEntry, bool> get isCurrent =>
      const ZorphyLens<WebHistoryEntry, bool>(
        path: WebHistoryEntry.isCurrentPointer,
        get: _getIsCurrent,
        set: _setIsCurrent,
      );

  static bool _getIsCurrent(WebHistoryEntry root) => root.isCurrent;

  static WebHistoryEntry _setIsCurrent(WebHistoryEntry root, bool value) =>
      root.copyWith(isCurrent: value);
}

/// Typed field descriptors over [WebHistoryEntry] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebHistoryEntryFields.all`.
abstract final class WebHistoryEntryFields {
  static const ZorphyField<WebHistoryEntry, int> index =
      ZorphyField<WebHistoryEntry, int>(
        name: 'index',
        jsonKey: 'index',
        pointer: WebHistoryEntry.indexPointer,
        get: _getIndex,
        set: _setIndex,
      );

  static const ZorphyField<WebHistoryEntry, Uri?> url =
      ZorphyField<WebHistoryEntry, Uri?>(
        name: 'url',
        jsonKey: 'url',
        pointer: WebHistoryEntry.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static const ZorphyField<WebHistoryEntry, String?> title =
      ZorphyField<WebHistoryEntry, String?>(
        name: 'title',
        jsonKey: 'title',
        pointer: WebHistoryEntry.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static const ZorphyField<WebHistoryEntry, bool> isCurrent =
      ZorphyField<WebHistoryEntry, bool>(
        name: 'isCurrent',
        jsonKey: 'isCurrent',
        pointer: WebHistoryEntry.isCurrentPointer,
        get: _getIsCurrent,
        set: _setIsCurrent,
      );

  static final List<ZorphyField<WebHistoryEntry, Object?>> all =
      List.unmodifiable([
        index.asObject,
        url.asObject,
        title.asObject,
        isCurrent.asObject,
      ]);

  static int _getIndex(WebHistoryEntry root) => root.index;

  static WebHistoryEntry _setIndex(WebHistoryEntry root, int value) =>
      root.copyWith(index: value);

  static Uri? _getUrl(WebHistoryEntry root) => root.url;

  static WebHistoryEntry _setUrl(WebHistoryEntry root, Uri? value) =>
      root.copyWith(url: value);

  static String? _getTitle(WebHistoryEntry root) => root.title;

  static WebHistoryEntry _setTitle(WebHistoryEntry root, String? value) =>
      root.copyWith(title: value);

  static bool _getIsCurrent(WebHistoryEntry root) => root.isCurrent;

  static WebHistoryEntry _setIsCurrent(WebHistoryEntry root, bool value) =>
      root.copyWith(isCurrent: value);
}

/// The reflection-free value descriptor for [WebHistoryEntry] (arrrrny/zorphy#1167).
final class _WebHistoryEntryDescriptor
    implements ZorphyValueDescriptor<WebHistoryEntry> {
  const _WebHistoryEntryDescriptor._();

  String get typeName {
    return 'WebHistoryEntry';
  }

  List<Field<WebHistoryEntry, Object?>> get fields {
    return [
      Field<WebHistoryEntry, Object?>(
        'index',
        (entity) => entity.index,
        (entity, value) => entity.copyWith(index: value as int),
      ),
      Field<WebHistoryEntry, Object?>(
        'url',
        (entity) => entity.url,
        (entity, value) => entity.copyWith(url: value as Uri?),
      ),
      Field<WebHistoryEntry, Object?>(
        'title',
        (entity) => entity.title,
        (entity, value) => entity.copyWith(title: value as String?),
      ),
      Field<WebHistoryEntry, Object?>(
        'isCurrent',
        (entity) => entity.isCurrent,
        (entity, value) => entity.copyWith(isCurrent: value as bool),
      ),
    ];
  }

  Map<String, Object?> toWire(WebHistoryEntry entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<WebHistoryEntry> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return WebHistoryEntry.fromWire(raw, mode: mode);
  }

  Field<WebHistoryEntry, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

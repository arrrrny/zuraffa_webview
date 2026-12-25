// dart format width=80
part of 'injection_content.dart';

// ignore_for_file: type=lint
sealed class InjectionContent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const InjectionContent();

  static const String contentPointer = '/content';

  static const String assetPathPointer = '/assetPath';

  static const String urlPointer = '/url';

  static ZorphyBoundaryResult<InjectionContent> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'string_injection':
          return StringInjection.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<InjectionContent>>(
            (value) => BoundaryOk<InjectionContent>(value),
            (error) => BoundaryErr<InjectionContent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'asset_injection':
          return AssetInjection.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<InjectionContent>>(
            (value) => BoundaryOk<InjectionContent>(value),
            (error) => BoundaryErr<InjectionContent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'url_injection':
          return UrlInjection.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<InjectionContent>>(
            (value) => BoundaryOk<InjectionContent>(value),
            (error) => BoundaryErr<InjectionContent>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<InjectionContent>(
      targetType: 'InjectionContent',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: string_injection, asset_injection, url_injection)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<InjectionContent> fromJson(
    Map<String, dynamic> json,
  ) {
    return InjectionContent.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [InjectionContent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<InjectionContent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      contentPointer => ZorphyLens<InjectionContent, Object?>(
        path: contentPointer,
        get: (root) => switch (root) {
          StringInjection _node => _node.content,
          _ => null,
        },
        set: (root, value) => switch (root) {
          StringInjection _node => _node.copyWith(content: value as String),
          _ => root,
        },
      ),
      assetPathPointer => ZorphyLens<InjectionContent, Object?>(
        path: assetPathPointer,
        get: (root) => switch (root) {
          AssetInjection _node => _node.assetPath,
          _ => null,
        },
        set: (root, value) => switch (root) {
          AssetInjection _node => _node.copyWith(assetPath: value as String),
          _ => root,
        },
      ),
      urlPointer => ZorphyLens<InjectionContent, Object?>(
        path: urlPointer,
        get: (root) => switch (root) {
          UrlInjection _node => _node.url,
          _ => null,
        },
        set: (root, value) => switch (root) {
          UrlInjection _node => _node.copyWith(url: value as String),
          _ => root,
        },
      ),
      _ => null,
    };
  }
}

final class StringInjection extends InjectionContent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const StringInjection.fromTrusted({required this.content});

  final String content;

  static const StringInjectionLenses lenses = StringInjectionLenses();

  static const String contentPointer = '/content';

  StringInjectionCopyWith get copyWith => _StringInjectionCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StringInjection && this.content == other.content;
  }

  @override
  int get hashCode => Object.hashAll([content]);

  @override
  String toString() => 'StringInjection(content: ${content})';

  static ZorphyBoundaryResult<StringInjection> fromWire(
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
      return BoundaryErr<StringInjection>(
        targetType: 'StringInjection',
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
        if (!<String>{'content', 'kind'}.contains(key)) {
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
    final Object? raw_content = rawMap['content'];
    final String? _content = _boundaryAs<String>(
      raw_content,
      contentPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<StringInjection>(
        targetType: 'StringInjection',
        violations: violations,
      );
    }
    return BoundaryOk<StringInjection>(
      StringInjection.fromTrusted(content: _content!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding StringInjection',
      );
    }
    final map = <String, Object?>{'kind': 'string_injection'};
    map['content'] = this.content;
    return map;
  }

  static ZorphyBoundaryResult<StringInjection> fromJson(
    Map<String, dynamic> json,
  ) {
    return StringInjection.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [StringInjection].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<StringInjection, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      contentPointer => ZorphyLens<StringInjection, Object?>(
        path: contentPointer,
        get: (root) => root.content,
        set: (root, value) => root.copyWith(content: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class StringInjectionCopyWith {
  StringInjection call({String? content});
}

final class _StringInjectionCopyWith implements StringInjectionCopyWith {
  const _StringInjectionCopyWith(this._value);

  final StringInjection _value;

  @override
  StringInjection call({Object? content}) {
    _value;
    return StringInjection.fromTrusted(
      content: content == null ? _value.content : content as String,
    );
  }
}

final class AssetInjection extends InjectionContent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const AssetInjection.fromTrusted({required this.assetPath});

  final String assetPath;

  static const AssetInjectionLenses lenses = AssetInjectionLenses();

  static const String assetPathPointer = '/assetPath';

  AssetInjectionCopyWith get copyWith => _AssetInjectionCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AssetInjection && this.assetPath == other.assetPath;
  }

  @override
  int get hashCode => Object.hashAll([assetPath]);

  @override
  String toString() => 'AssetInjection(assetPath: ${assetPath})';

  static ZorphyBoundaryResult<AssetInjection> fromWire(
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
      return BoundaryErr<AssetInjection>(
        targetType: 'AssetInjection',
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
        if (!<String>{'assetPath', 'kind'}.contains(key)) {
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
    final Object? raw_assetPath = rawMap['assetPath'];
    final String? _assetPath = _boundaryAs<String>(
      raw_assetPath,
      assetPathPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<AssetInjection>(
        targetType: 'AssetInjection',
        violations: violations,
      );
    }
    return BoundaryOk<AssetInjection>(
      AssetInjection.fromTrusted(assetPath: _assetPath!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding AssetInjection',
      );
    }
    final map = <String, Object?>{'kind': 'asset_injection'};
    map['assetPath'] = this.assetPath;
    return map;
  }

  static ZorphyBoundaryResult<AssetInjection> fromJson(
    Map<String, dynamic> json,
  ) {
    return AssetInjection.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [AssetInjection].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<AssetInjection, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      assetPathPointer => ZorphyLens<AssetInjection, Object?>(
        path: assetPathPointer,
        get: (root) => root.assetPath,
        set: (root, value) => root.copyWith(assetPath: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class AssetInjectionCopyWith {
  AssetInjection call({String? assetPath});
}

final class _AssetInjectionCopyWith implements AssetInjectionCopyWith {
  const _AssetInjectionCopyWith(this._value);

  final AssetInjection _value;

  @override
  AssetInjection call({Object? assetPath}) {
    _value;
    return AssetInjection.fromTrusted(
      assetPath: assetPath == null ? _value.assetPath : assetPath as String,
    );
  }
}

final class UrlInjection extends InjectionContent
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const UrlInjection.fromTrusted({required this.url});

  final String url;

  static const UrlInjectionLenses lenses = UrlInjectionLenses();

  static const String urlPointer = '/url';

  UrlInjectionCopyWith get copyWith => _UrlInjectionCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UrlInjection && this.url == other.url;
  }

  @override
  int get hashCode => Object.hashAll([url]);

  @override
  String toString() => 'UrlInjection(url: ${url})';

  static ZorphyBoundaryResult<UrlInjection> fromWire(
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
      return BoundaryErr<UrlInjection>(
        targetType: 'UrlInjection',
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
        if (!<String>{'url', 'kind'}.contains(key)) {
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
    final Object? raw_url = rawMap['url'];
    final String? _url = _boundaryAs<String>(raw_url, urlPointer, violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<UrlInjection>(
        targetType: 'UrlInjection',
        violations: violations,
      );
    }
    return BoundaryOk<UrlInjection>(UrlInjection.fromTrusted(url: _url!));
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding UrlInjection',
      );
    }
    final map = <String, Object?>{'kind': 'url_injection'};
    map['url'] = this.url;
    return map;
  }

  static ZorphyBoundaryResult<UrlInjection> fromJson(
    Map<String, dynamic> json,
  ) {
    return UrlInjection.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [UrlInjection].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<UrlInjection, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      urlPointer => ZorphyLens<UrlInjection, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class UrlInjectionCopyWith {
  UrlInjection call({String? url});
}

final class _UrlInjectionCopyWith implements UrlInjectionCopyWith {
  const _UrlInjectionCopyWith(this._value);

  final UrlInjection _value;

  @override
  UrlInjection call({Object? url}) {
    _value;
    return UrlInjection.fromTrusted(
      url: url == null ? _value.url : url as String,
    );
  }
}

class InjectionContentMockData {
  InjectionContentMockData._();

  static InjectionContent single({int seed = 0, int depth = 0}) {
    return switch (seed % 3) {
      0 => StringInjectionMockData.single(seed: seed, depth: depth),
      1 => AssetInjectionMockData.single(seed: seed, depth: depth),
      2 => UrlInjectionMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static InjectionContent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<InjectionContent> list({int count = 10}) {
    return List<InjectionContent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StringInjectionMockData {
  StringInjectionMockData._();

  static StringInjection single({int seed = 0, int depth = 0}) {
    return StringInjection.fromTrusted(content: 'content-${seed}');
  }

  static StringInjection? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StringInjection> list({int count = 10}) {
    return List<StringInjection>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class AssetInjectionMockData {
  AssetInjectionMockData._();

  static AssetInjection single({int seed = 0, int depth = 0}) {
    return AssetInjection.fromTrusted(assetPath: 'assetpath-${seed}');
  }

  static AssetInjection? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<AssetInjection> list({int count = 10}) {
    return List<AssetInjection>.generate(count, (index) => single(seed: index));
  }
}

class UrlInjectionMockData {
  UrlInjectionMockData._();

  static UrlInjection single({int seed = 0, int depth = 0}) {
    return UrlInjection.fromTrusted(url: 'url-${seed}');
  }

  static UrlInjection? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<UrlInjection> list({int count = 10}) {
    return List<UrlInjection>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [StringInjection] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `StringInjection.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class StringInjectionLenses {
  const StringInjectionLenses();

  ZorphyLens<StringInjection, String> get content =>
      const ZorphyLens<StringInjection, String>(
        path: StringInjection.contentPointer,
        get: _getContent,
        set: _setContent,
      );

  static String _getContent(StringInjection root) => root.content;

  static StringInjection _setContent(StringInjection root, String value) =>
      root.copyWith(content: value);
}

/// Typed lenses over [AssetInjection] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `AssetInjection.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class AssetInjectionLenses {
  const AssetInjectionLenses();

  ZorphyLens<AssetInjection, String> get assetPath =>
      const ZorphyLens<AssetInjection, String>(
        path: AssetInjection.assetPathPointer,
        get: _getAssetPath,
        set: _setAssetPath,
      );

  static String _getAssetPath(AssetInjection root) => root.assetPath;

  static AssetInjection _setAssetPath(AssetInjection root, String value) =>
      root.copyWith(assetPath: value);
}

/// Typed lenses over [UrlInjection] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `UrlInjection.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class UrlInjectionLenses {
  const UrlInjectionLenses();

  ZorphyLens<UrlInjection, String> get url =>
      const ZorphyLens<UrlInjection, String>(
        path: UrlInjection.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static String _getUrl(UrlInjection root) => root.url;

  static UrlInjection _setUrl(UrlInjection root, String value) =>
      root.copyWith(url: value);
}

/// Typed field descriptors over [StringInjection] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `StringInjectionFields.all`.
abstract final class StringInjectionFields {
  static const ZorphyField<StringInjection, String> content =
      ZorphyField<StringInjection, String>(
        name: 'content',
        jsonKey: 'content',
        pointer: StringInjection.contentPointer,
        get: _getContent,
        set: _setContent,
      );

  static final List<ZorphyField<StringInjection, Object?>> all =
      List.unmodifiable([content.asObject]);

  static String _getContent(StringInjection root) => root.content;

  static StringInjection _setContent(StringInjection root, String value) =>
      root.copyWith(content: value);
}

/// Typed field descriptors over [AssetInjection] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `AssetInjectionFields.all`.
abstract final class AssetInjectionFields {
  static const ZorphyField<AssetInjection, String> assetPath =
      ZorphyField<AssetInjection, String>(
        name: 'assetPath',
        jsonKey: 'assetPath',
        pointer: AssetInjection.assetPathPointer,
        get: _getAssetPath,
        set: _setAssetPath,
      );

  static final List<ZorphyField<AssetInjection, Object?>> all =
      List.unmodifiable([assetPath.asObject]);

  static String _getAssetPath(AssetInjection root) => root.assetPath;

  static AssetInjection _setAssetPath(AssetInjection root, String value) =>
      root.copyWith(assetPath: value);
}

/// Typed field descriptors over [UrlInjection] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `UrlInjectionFields.all`.
abstract final class UrlInjectionFields {
  static const ZorphyField<UrlInjection, String> url =
      ZorphyField<UrlInjection, String>(
        name: 'url',
        jsonKey: 'url',
        pointer: UrlInjection.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static final List<ZorphyField<UrlInjection, Object?>> all = List.unmodifiable(
    [url.asObject],
  );

  static String _getUrl(UrlInjection root) => root.url;

  static UrlInjection _setUrl(UrlInjection root, String value) =>
      root.copyWith(url: value);
}

extension InjectionContentWhenE on InjectionContent {
  T when<T>({
    required T Function(StringInjection) stringInjection,
    required T Function(AssetInjection) assetInjection,
    required T Function(UrlInjection) urlInjection,
  }) {
    return switch (this) {
      StringInjection value => stringInjection(value),
      AssetInjection value => assetInjection(value),
      UrlInjection value => urlInjection(value),
    };
  }

  T maybeWhen<T>({
    T Function(StringInjection)? stringInjection,
    T Function(AssetInjection)? assetInjection,
    T Function(UrlInjection)? urlInjection,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is StringInjection) {
      final callback = stringInjection;
      return callback == null ? orElse() : callback(self);
    }
    if (self is AssetInjection) {
      final callback = assetInjection;
      return callback == null ? orElse() : callback(self);
    }
    if (self is UrlInjection) {
      final callback = urlInjection;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension StringInjectionMorphing on StringInjection {
  AssetInjection changeToAssetInjection({required String assetPath}) {
    return AssetInjection.fromTrusted(assetPath: assetPath);
  }

  UrlInjection changeToUrlInjection({required String url}) {
    return UrlInjection.fromTrusted(url: url);
  }
}

extension AssetInjectionMorphing on AssetInjection {
  StringInjection changeToStringInjection({required String content}) {
    return StringInjection.fromTrusted(content: content);
  }

  UrlInjection changeToUrlInjection({required String url}) {
    return UrlInjection.fromTrusted(url: url);
  }
}

extension UrlInjectionMorphing on UrlInjection {
  StringInjection changeToStringInjection({required String content}) {
    return StringInjection.fromTrusted(content: content);
  }

  AssetInjection changeToAssetInjection({required String assetPath}) {
    return AssetInjection.fromTrusted(assetPath: assetPath);
  }
}

final class InjectionContentWireCodecs {
  InjectionContentWireCodecs._();

  static final ZorphyWireCodecTable<InjectionContent> table =
      ZorphyWireCodecTable<InjectionContent>(
        <ZorphyWireCodecEntry<InjectionContent>>[
          ZorphyWireCodecEntry<InjectionContent>(
            typeName: 'string_injection',
            matches: (Object? value) => value is StringInjection,
            encode: (InjectionContent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                StringInjection.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<InjectionContent>(
            typeName: 'asset_injection',
            matches: (Object? value) => value is AssetInjection,
            encode: (InjectionContent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                AssetInjection.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<InjectionContent>(
            typeName: 'url_injection',
            matches: (Object? value) => value is UrlInjection,
            encode: (InjectionContent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                UrlInjection.fromWire(wire).valueOrNull,
          ),
        ],
      );
}

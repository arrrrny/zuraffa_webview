// dart format width=80
part of 'delete_cookie_intent.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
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

/// Typed lenses over [DeleteCookieIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `DeleteCookieIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class DeleteCookieIntentLenses {
  const DeleteCookieIntentLenses();

  ZorphyLens<DeleteCookieIntent, String> get webViewId =>
      const ZorphyLens<DeleteCookieIntent, String>(
        path: DeleteCookieIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(DeleteCookieIntent root) => root.webViewId;

  static DeleteCookieIntent _setWebViewId(
    DeleteCookieIntent root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<DeleteCookieIntent, String> get name =>
      const ZorphyLens<DeleteCookieIntent, String>(
        path: DeleteCookieIntent.namePointer,
        get: _getName,
        set: _setName,
      );

  static String _getName(DeleteCookieIntent root) => root.name;

  static DeleteCookieIntent _setName(DeleteCookieIntent root, String value) =>
      root.copyWith(name: value);

  ZorphyLens<DeleteCookieIntent, String?> get domain =>
      const ZorphyLens<DeleteCookieIntent, String?>(
        path: DeleteCookieIntent.domainPointer,
        get: _getDomain,
        set: _setDomain,
      );

  static String? _getDomain(DeleteCookieIntent root) => root.domain;

  static DeleteCookieIntent _setDomain(
    DeleteCookieIntent root,
    String? value,
  ) => root.copyWith(domain: value);

  ZorphyLens<DeleteCookieIntent, String?> get path =>
      const ZorphyLens<DeleteCookieIntent, String?>(
        path: DeleteCookieIntent.pathPointer,
        get: _getPath,
        set: _setPath,
      );

  static String? _getPath(DeleteCookieIntent root) => root.path;

  static DeleteCookieIntent _setPath(DeleteCookieIntent root, String? value) =>
      root.copyWith(path: value);
}

final class DeleteCookieIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  DeleteCookieIntent({
    required this.webViewId,
    required this.name,
    this.domain,
    this.path,
  });

  final String webViewId;

  final String name;

  final String? domain;

  final String? path;

  static const ZorphyIntentDescriptor<DeleteCookieIntent> descriptor =
      _DeleteCookieIntentDescriptor._();

  static const DeleteCookieIntentLenses lenses = DeleteCookieIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String namePointer = '/name';

  static const String domainPointer = '/domain';

  static const String pathPointer = '/path';

  static ZorphyBoundaryResult<DeleteCookieIntent> fromWire(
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
      return BoundaryErr<DeleteCookieIntent>(
        targetType: 'DeleteCookieIntent',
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
    final Object? tag = rawMap['kind'];
    if (tag != 'delete_cookie_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'delete_cookie_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'name',
          'domain',
          'path',
          'kind',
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
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      '/webViewId',
      violations,
    );
    final Object? raw_name = rawMap['name'];
    final String? _name = _boundaryAs<String>(raw_name, '/name', violations);
    final Object? raw_domain = rawMap['domain'];
    String? _domain;
    if (raw_domain != null) {
      _domain = _boundaryAs<String>(raw_domain, '/domain', violations);
    }
    final Object? raw_path = rawMap['path'];
    String? _path;
    if (raw_path != null) {
      _path = _boundaryAs<String>(raw_path, '/path', violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<DeleteCookieIntent>(
        targetType: 'DeleteCookieIntent',
        violations: violations,
      );
    }
    return BoundaryOk<DeleteCookieIntent>(
      DeleteCookieIntent(
        webViewId: _webViewId!,
        name: _name!,
        domain: _domain,
        path: _path,
      ),
    );
  }

  String get intentName => r'DeleteCookieIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'delete_cookie_intent',
      'webViewId': this.webViewId,
      'name': this.name,
      'domain': (() {
        final _domain = this.domain;
        return _domain == null ? null : _domain;
      })(),
      'path': (() {
        final _path = this.path;
        return _path == null ? null : _path;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'name': this.name,
    'domain': (() {
      final _domain = this.domain;
      return _domain == null ? null : _domain;
    })(),
    'path': (() {
      final _path = this.path;
      return _path == null ? null : _path;
    })(),
  });

  DeleteCookieIntentCopyWith get copyWith => _DeleteCookieIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is DeleteCookieIntent &&
        this.webViewId == other.webViewId &&
        this.name == other.name &&
        this.domain == other.domain &&
        this.path == other.path;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, name, domain, path]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [DeleteCookieIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<DeleteCookieIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<DeleteCookieIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      namePointer => ZorphyLens<DeleteCookieIntent, Object?>(
        path: namePointer,
        get: (root) => root.name,
        set: (root, value) => root.copyWith(name: value as String),
      ),
      domainPointer => ZorphyLens<DeleteCookieIntent, Object?>(
        path: domainPointer,
        get: (root) => root.domain,
        set: (root, value) => root.copyWith(domain: value as String?),
      ),
      pathPointer => ZorphyLens<DeleteCookieIntent, Object?>(
        path: pathPointer,
        get: (root) => root.path,
        set: (root, value) => root.copyWith(path: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class DeleteCookieIntentCopyWith {
  DeleteCookieIntent call({
    String? webViewId,
    String? name,
    String? domain,
    String? path,
  });
}

final class _DeleteCookieIntentCopyWith implements DeleteCookieIntentCopyWith {
  const _DeleteCookieIntentCopyWith(this._value);

  final DeleteCookieIntent _value;

  @override
  DeleteCookieIntent call({
    Object? webViewId,
    Object? name,
    Object? domain = _sentinel,
    Object? path = _sentinel,
  }) {
    _value;
    return DeleteCookieIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      name: name == null ? _value.name : name as String,
      domain: _zorphyCopyWithIdentical(domain, _sentinel)
          ? _value.domain
          : domain as String?,
      path: _zorphyCopyWithIdentical(path, _sentinel)
          ? _value.path
          : path as String?,
    );
  }
}

class _DeleteCookieIntentDescriptor
    implements ZorphyIntentDescriptor<DeleteCookieIntent> {
  const _DeleteCookieIntentDescriptor._();

  String get intentName => r'DeleteCookieIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<DeleteCookieIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<DeleteCookieIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return DeleteCookieIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class DeleteCookieIntentMockData {
  DeleteCookieIntentMockData._();

  static DeleteCookieIntent single({int seed = 0, int depth = 0}) {
    return DeleteCookieIntent(
      webViewId: 'webviewid-${seed}',
      name: 'name-${seed}',
      domain: 'domain-${seed}',
      path: 'path-${seed}',
    );
  }

  static DeleteCookieIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<DeleteCookieIntent> list({int count = 10}) {
    return List<DeleteCookieIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class DeleteCookieIntentWireFixtures {
  DeleteCookieIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return DeleteCookieIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('name'));
    maps.add(Map<String, Object?>.of(base)..['name'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['domain'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['path'] = 12345);
    return maps;
  }
}

final class DeleteCookieIntentWireCodecs {
  DeleteCookieIntentWireCodecs._();

  static final ZorphyWireCodecTable<DeleteCookieIntent> table =
      ZorphyWireCodecTable<DeleteCookieIntent>(
        <ZorphyWireCodecEntry<DeleteCookieIntent>>[
          ZorphyWireCodecEntry<DeleteCookieIntent>(
            typeName: 'delete_cookie_intent',
            matches: (Object? value) => value is DeleteCookieIntent,
            encode: (DeleteCookieIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                DeleteCookieIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}

// dart format width=80
part of 'web_view_http_method.dart';

// ignore_for_file: type=lint
sealed class WebViewHttpMethod
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const WebViewHttpMethod();

  static ZorphyBoundaryResult<WebViewHttpMethod> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'get':
          return Get.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewHttpMethod>>(
            (value) => BoundaryOk<WebViewHttpMethod>(value),
            (error) => BoundaryErr<WebViewHttpMethod>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'post':
          return Post.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewHttpMethod>>(
            (value) => BoundaryOk<WebViewHttpMethod>(value),
            (error) => BoundaryErr<WebViewHttpMethod>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<WebViewHttpMethod>(
      targetType: 'WebViewHttpMethod',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: get, post)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<WebViewHttpMethod> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebViewHttpMethod.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebViewHttpMethod].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebViewHttpMethod, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

final class Get extends WebViewHttpMethod
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const Get.fromTrusted();

  const Get();

  GetCopyWith get copyWith => _GetCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Get;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'Get';

  static ZorphyBoundaryResult<Get> fromWire(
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
      return BoundaryErr<Get>(
        targetType: 'Get',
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
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<Get>(targetType: 'Get', violations: violations);
    }
    return BoundaryOk<Get>(Get.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Get',
      );
    }
    final map = <String, Object?>{'kind': 'get'};
    return map;
  }

  static ZorphyBoundaryResult<Get> fromJson(Map<String, dynamic> json) {
    return Get.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Get].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Get, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class GetCopyWith {
  Get call();
}

final class _GetCopyWith implements GetCopyWith {
  const _GetCopyWith(this._value);

  final Get _value;

  @override
  Get call() {
    _value;
    return Get.fromTrusted();
  }
}

final class Post extends WebViewHttpMethod
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const Post.fromTrusted();

  const Post();

  PostCopyWith get copyWith => _PostCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Post;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'Post';

  static ZorphyBoundaryResult<Post> fromWire(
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
      return BoundaryErr<Post>(
        targetType: 'Post',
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
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<Post>(targetType: 'Post', violations: violations);
    }
    return BoundaryOk<Post>(Post.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Post',
      );
    }
    final map = <String, Object?>{'kind': 'post'};
    return map;
  }

  static ZorphyBoundaryResult<Post> fromJson(Map<String, dynamic> json) {
    return Post.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Post].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Post, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class PostCopyWith {
  Post call();
}

final class _PostCopyWith implements PostCopyWith {
  const _PostCopyWith(this._value);

  final Post _value;

  @override
  Post call() {
    _value;
    return Post.fromTrusted();
  }
}

class WebViewHttpMethodMockData {
  WebViewHttpMethodMockData._();

  static WebViewHttpMethod single({int seed = 0, int depth = 0}) {
    return switch (seed % 2) {
      0 => GetMockData.single(seed: seed, depth: depth),
      1 => PostMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static WebViewHttpMethod? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebViewHttpMethod> list({int count = 10}) {
    return List<WebViewHttpMethod>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class GetMockData {
  GetMockData._();

  static Get single({int seed = 0, int depth = 0}) {
    return const Get();
  }

  static Get? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Get> list({int count = 10}) {
    return List<Get>.generate(count, (index) => single(seed: index));
  }
}

class PostMockData {
  PostMockData._();

  static Post single({int seed = 0, int depth = 0}) {
    return const Post();
  }

  static Post? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Post> list({int count = 10}) {
    return List<Post>.generate(count, (index) => single(seed: index));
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

extension WebViewHttpMethodWhenE on WebViewHttpMethod {
  T when<T>({required T Function(Get) get, required T Function(Post) post}) {
    return switch (this) {
      Get value => get(value),
      Post value => post(value),
    };
  }

  T maybeWhen<T>({
    T Function(Get)? get,
    T Function(Post)? post,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is Get) {
      final callback = get;
      return callback == null ? orElse() : callback(self);
    }
    if (self is Post) {
      final callback = post;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension GetMorphing on Get {
  Post changeToPost() {
    return Post.fromTrusted();
  }
}

extension PostMorphing on Post {
  Get changeToGet() {
    return Get.fromTrusted();
  }
}

final class WebViewHttpMethodWireCodecs {
  WebViewHttpMethodWireCodecs._();

  static final ZorphyWireCodecTable<WebViewHttpMethod> table =
      ZorphyWireCodecTable<WebViewHttpMethod>(
        <ZorphyWireCodecEntry<WebViewHttpMethod>>[
          ZorphyWireCodecEntry<WebViewHttpMethod>(
            typeName: 'get',
            matches: (Object? value) => value is Get,
            encode: (WebViewHttpMethod value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                Get.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebViewHttpMethod>(
            typeName: 'post',
            matches: (Object? value) => value is Post,
            encode: (WebViewHttpMethod value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                Post.fromWire(wire).valueOrNull,
          ),
        ],
      );
}

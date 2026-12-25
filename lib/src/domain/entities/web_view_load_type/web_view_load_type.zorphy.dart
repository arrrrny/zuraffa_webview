// dart format width=80
part of 'web_view_load_type.dart';

// ignore_for_file: type=lint
sealed class WebViewLoadType
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const WebViewLoadType();

  static ZorphyBoundaryResult<WebViewLoadType> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'remote':
          return Remote.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewLoadType>>(
            (value) => BoundaryOk<WebViewLoadType>(value),
            (error) => BoundaryErr<WebViewLoadType>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'asset':
          return Asset.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewLoadType>>(
            (value) => BoundaryOk<WebViewLoadType>(value),
            (error) => BoundaryErr<WebViewLoadType>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'file':
          return File.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewLoadType>>(
            (value) => BoundaryOk<WebViewLoadType>(value),
            (error) => BoundaryErr<WebViewLoadType>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'html_string':
          return HtmlString.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<WebViewLoadType>>(
            (value) => BoundaryOk<WebViewLoadType>(value),
            (error) => BoundaryErr<WebViewLoadType>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<WebViewLoadType>(
      targetType: 'WebViewLoadType',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: remote, asset, file, html_string)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<WebViewLoadType> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebViewLoadType.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebViewLoadType].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebViewLoadType, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

final class Remote extends WebViewLoadType
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const Remote.fromTrusted();

  const Remote();

  RemoteCopyWith get copyWith => _RemoteCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Remote;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'Remote';

  static ZorphyBoundaryResult<Remote> fromWire(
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
      return BoundaryErr<Remote>(
        targetType: 'Remote',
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
      return BoundaryErr<Remote>(targetType: 'Remote', violations: violations);
    }
    return BoundaryOk<Remote>(Remote.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Remote',
      );
    }
    final map = <String, Object?>{'kind': 'remote'};
    return map;
  }

  static ZorphyBoundaryResult<Remote> fromJson(Map<String, dynamic> json) {
    return Remote.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Remote].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Remote, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class RemoteCopyWith {
  Remote call();
}

final class _RemoteCopyWith implements RemoteCopyWith {
  const _RemoteCopyWith(this._value);

  final Remote _value;

  @override
  Remote call() {
    _value;
    return Remote.fromTrusted();
  }
}

final class Asset extends WebViewLoadType
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const Asset.fromTrusted();

  const Asset();

  AssetCopyWith get copyWith => _AssetCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Asset;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'Asset';

  static ZorphyBoundaryResult<Asset> fromWire(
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
      return BoundaryErr<Asset>(
        targetType: 'Asset',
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
      return BoundaryErr<Asset>(targetType: 'Asset', violations: violations);
    }
    return BoundaryOk<Asset>(Asset.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Asset',
      );
    }
    final map = <String, Object?>{'kind': 'asset'};
    return map;
  }

  static ZorphyBoundaryResult<Asset> fromJson(Map<String, dynamic> json) {
    return Asset.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Asset].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Asset, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class AssetCopyWith {
  Asset call();
}

final class _AssetCopyWith implements AssetCopyWith {
  const _AssetCopyWith(this._value);

  final Asset _value;

  @override
  Asset call() {
    _value;
    return Asset.fromTrusted();
  }
}

final class File extends WebViewLoadType
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const File.fromTrusted();

  const File();

  FileCopyWith get copyWith => _FileCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is File;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'File';

  static ZorphyBoundaryResult<File> fromWire(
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
      return BoundaryErr<File>(
        targetType: 'File',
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
      return BoundaryErr<File>(targetType: 'File', violations: violations);
    }
    return BoundaryOk<File>(File.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding File',
      );
    }
    final map = <String, Object?>{'kind': 'file'};
    return map;
  }

  static ZorphyBoundaryResult<File> fromJson(Map<String, dynamic> json) {
    return File.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [File].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<File, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class FileCopyWith {
  File call();
}

final class _FileCopyWith implements FileCopyWith {
  const _FileCopyWith(this._value);

  final File _value;

  @override
  File call() {
    _value;
    return File.fromTrusted();
  }
}

final class HtmlString extends WebViewLoadType
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const HtmlString.fromTrusted();

  const HtmlString();

  HtmlStringCopyWith get copyWith => _HtmlStringCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HtmlString;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'HtmlString';

  static ZorphyBoundaryResult<HtmlString> fromWire(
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
      return BoundaryErr<HtmlString>(
        targetType: 'HtmlString',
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
      return BoundaryErr<HtmlString>(
        targetType: 'HtmlString',
        violations: violations,
      );
    }
    return BoundaryOk<HtmlString>(HtmlString.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding HtmlString',
      );
    }
    final map = <String, Object?>{'kind': 'html_string'};
    return map;
  }

  static ZorphyBoundaryResult<HtmlString> fromJson(Map<String, dynamic> json) {
    return HtmlString.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [HtmlString].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<HtmlString, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class HtmlStringCopyWith {
  HtmlString call();
}

final class _HtmlStringCopyWith implements HtmlStringCopyWith {
  const _HtmlStringCopyWith(this._value);

  final HtmlString _value;

  @override
  HtmlString call() {
    _value;
    return HtmlString.fromTrusted();
  }
}

class WebViewLoadTypeMockData {
  WebViewLoadTypeMockData._();

  static WebViewLoadType single({int seed = 0, int depth = 0}) {
    return switch (seed % 4) {
      0 => RemoteMockData.single(seed: seed, depth: depth),
      1 => AssetMockData.single(seed: seed, depth: depth),
      2 => FileMockData.single(seed: seed, depth: depth),
      3 => HtmlStringMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static WebViewLoadType? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebViewLoadType> list({int count = 10}) {
    return List<WebViewLoadType>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class RemoteMockData {
  RemoteMockData._();

  static Remote single({int seed = 0, int depth = 0}) {
    return const Remote();
  }

  static Remote? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Remote> list({int count = 10}) {
    return List<Remote>.generate(count, (index) => single(seed: index));
  }
}

class AssetMockData {
  AssetMockData._();

  static Asset single({int seed = 0, int depth = 0}) {
    return const Asset();
  }

  static Asset? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Asset> list({int count = 10}) {
    return List<Asset>.generate(count, (index) => single(seed: index));
  }
}

class FileMockData {
  FileMockData._();

  static File single({int seed = 0, int depth = 0}) {
    return const File();
  }

  static File? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<File> list({int count = 10}) {
    return List<File>.generate(count, (index) => single(seed: index));
  }
}

class HtmlStringMockData {
  HtmlStringMockData._();

  static HtmlString single({int seed = 0, int depth = 0}) {
    return const HtmlString();
  }

  static HtmlString? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<HtmlString> list({int count = 10}) {
    return List<HtmlString>.generate(count, (index) => single(seed: index));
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

extension WebViewLoadTypeWhenE on WebViewLoadType {
  T when<T>({
    required T Function(Remote) remote,
    required T Function(Asset) asset,
    required T Function(File) file,
    required T Function(HtmlString) htmlString,
  }) {
    return switch (this) {
      Remote value => remote(value),
      Asset value => asset(value),
      File value => file(value),
      HtmlString value => htmlString(value),
    };
  }

  T maybeWhen<T>({
    T Function(Remote)? remote,
    T Function(Asset)? asset,
    T Function(File)? file,
    T Function(HtmlString)? htmlString,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is Remote) {
      final callback = remote;
      return callback == null ? orElse() : callback(self);
    }
    if (self is Asset) {
      final callback = asset;
      return callback == null ? orElse() : callback(self);
    }
    if (self is File) {
      final callback = file;
      return callback == null ? orElse() : callback(self);
    }
    if (self is HtmlString) {
      final callback = htmlString;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension RemoteMorphing on Remote {
  Asset changeToAsset() {
    return Asset.fromTrusted();
  }

  File changeToFile() {
    return File.fromTrusted();
  }

  HtmlString changeToHtmlString() {
    return HtmlString.fromTrusted();
  }
}

extension AssetMorphing on Asset {
  Remote changeToRemote() {
    return Remote.fromTrusted();
  }

  File changeToFile() {
    return File.fromTrusted();
  }

  HtmlString changeToHtmlString() {
    return HtmlString.fromTrusted();
  }
}

extension FileMorphing on File {
  Remote changeToRemote() {
    return Remote.fromTrusted();
  }

  Asset changeToAsset() {
    return Asset.fromTrusted();
  }

  HtmlString changeToHtmlString() {
    return HtmlString.fromTrusted();
  }
}

extension HtmlStringMorphing on HtmlString {
  Remote changeToRemote() {
    return Remote.fromTrusted();
  }

  Asset changeToAsset() {
    return Asset.fromTrusted();
  }

  File changeToFile() {
    return File.fromTrusted();
  }
}

final class WebViewLoadTypeWireCodecs {
  WebViewLoadTypeWireCodecs._();

  static final ZorphyWireCodecTable<WebViewLoadType> table =
      ZorphyWireCodecTable<WebViewLoadType>(
        <ZorphyWireCodecEntry<WebViewLoadType>>[
          ZorphyWireCodecEntry<WebViewLoadType>(
            typeName: 'remote',
            matches: (Object? value) => value is Remote,
            encode: (WebViewLoadType value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                Remote.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebViewLoadType>(
            typeName: 'asset',
            matches: (Object? value) => value is Asset,
            encode: (WebViewLoadType value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                Asset.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebViewLoadType>(
            typeName: 'file',
            matches: (Object? value) => value is File,
            encode: (WebViewLoadType value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                File.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<WebViewLoadType>(
            typeName: 'html_string',
            matches: (Object? value) => value is HtmlString,
            encode: (WebViewLoadType value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                HtmlString.fromWire(wire).valueOrNull,
          ),
        ],
      );
}

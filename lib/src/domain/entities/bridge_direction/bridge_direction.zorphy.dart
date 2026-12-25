// dart format width=80
part of 'bridge_direction.dart';

// ignore_for_file: type=lint
sealed class BridgeDirection
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const BridgeDirection();

  static ZorphyBoundaryResult<BridgeDirection> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'page_to_app':
          return PageToApp.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<BridgeDirection>>(
            (value) => BoundaryOk<BridgeDirection>(value),
            (error) => BoundaryErr<BridgeDirection>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'app_to_page':
          return AppToPage.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<BridgeDirection>>(
            (value) => BoundaryOk<BridgeDirection>(value),
            (error) => BoundaryErr<BridgeDirection>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<BridgeDirection>(
      targetType: 'BridgeDirection',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: page_to_app, app_to_page)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<BridgeDirection> fromJson(
    Map<String, dynamic> json,
  ) {
    return BridgeDirection.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [BridgeDirection].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<BridgeDirection, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

final class PageToApp extends BridgeDirection
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PageToApp.fromTrusted();

  const PageToApp();

  PageToAppCopyWith get copyWith => _PageToAppCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PageToApp;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'PageToApp';

  static ZorphyBoundaryResult<PageToApp> fromWire(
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
      return BoundaryErr<PageToApp>(
        targetType: 'PageToApp',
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
      return BoundaryErr<PageToApp>(
        targetType: 'PageToApp',
        violations: violations,
      );
    }
    return BoundaryOk<PageToApp>(PageToApp.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PageToApp',
      );
    }
    final map = <String, Object?>{'kind': 'page_to_app'};
    return map;
  }

  static ZorphyBoundaryResult<PageToApp> fromJson(Map<String, dynamic> json) {
    return PageToApp.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PageToApp].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PageToApp, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class PageToAppCopyWith {
  PageToApp call();
}

final class _PageToAppCopyWith implements PageToAppCopyWith {
  const _PageToAppCopyWith(this._value);

  final PageToApp _value;

  @override
  PageToApp call() {
    _value;
    return PageToApp.fromTrusted();
  }
}

final class AppToPage extends BridgeDirection
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const AppToPage.fromTrusted();

  const AppToPage();

  AppToPageCopyWith get copyWith => _AppToPageCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AppToPage;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'AppToPage';

  static ZorphyBoundaryResult<AppToPage> fromWire(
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
      return BoundaryErr<AppToPage>(
        targetType: 'AppToPage',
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
      return BoundaryErr<AppToPage>(
        targetType: 'AppToPage',
        violations: violations,
      );
    }
    return BoundaryOk<AppToPage>(AppToPage.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding AppToPage',
      );
    }
    final map = <String, Object?>{'kind': 'app_to_page'};
    return map;
  }

  static ZorphyBoundaryResult<AppToPage> fromJson(Map<String, dynamic> json) {
    return AppToPage.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [AppToPage].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<AppToPage, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class AppToPageCopyWith {
  AppToPage call();
}

final class _AppToPageCopyWith implements AppToPageCopyWith {
  const _AppToPageCopyWith(this._value);

  final AppToPage _value;

  @override
  AppToPage call() {
    _value;
    return AppToPage.fromTrusted();
  }
}

class BridgeDirectionMockData {
  BridgeDirectionMockData._();

  static BridgeDirection single({int seed = 0, int depth = 0}) {
    return switch (seed % 2) {
      0 => PageToAppMockData.single(seed: seed, depth: depth),
      1 => AppToPageMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static BridgeDirection? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<BridgeDirection> list({int count = 10}) {
    return List<BridgeDirection>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class PageToAppMockData {
  PageToAppMockData._();

  static PageToApp single({int seed = 0, int depth = 0}) {
    return const PageToApp();
  }

  static PageToApp? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PageToApp> list({int count = 10}) {
    return List<PageToApp>.generate(count, (index) => single(seed: index));
  }
}

class AppToPageMockData {
  AppToPageMockData._();

  static AppToPage single({int seed = 0, int depth = 0}) {
    return const AppToPage();
  }

  static AppToPage? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<AppToPage> list({int count = 10}) {
    return List<AppToPage>.generate(count, (index) => single(seed: index));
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

extension BridgeDirectionWhenE on BridgeDirection {
  T when<T>({
    required T Function(PageToApp) pageToApp,
    required T Function(AppToPage) appToPage,
  }) {
    return switch (this) {
      PageToApp value => pageToApp(value),
      AppToPage value => appToPage(value),
    };
  }

  T maybeWhen<T>({
    T Function(PageToApp)? pageToApp,
    T Function(AppToPage)? appToPage,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is PageToApp) {
      final callback = pageToApp;
      return callback == null ? orElse() : callback(self);
    }
    if (self is AppToPage) {
      final callback = appToPage;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension PageToAppMorphing on PageToApp {
  AppToPage changeToAppToPage() {
    return AppToPage.fromTrusted();
  }
}

extension AppToPageMorphing on AppToPage {
  PageToApp changeToPageToApp() {
    return PageToApp.fromTrusted();
  }
}

final class BridgeDirectionWireCodecs {
  BridgeDirectionWireCodecs._();

  static final ZorphyWireCodecTable<BridgeDirection> table =
      ZorphyWireCodecTable<BridgeDirection>(
        <ZorphyWireCodecEntry<BridgeDirection>>[
          ZorphyWireCodecEntry<BridgeDirection>(
            typeName: 'page_to_app',
            matches: (Object? value) => value is PageToApp,
            encode: (BridgeDirection value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                PageToApp.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<BridgeDirection>(
            typeName: 'app_to_page',
            matches: (Object? value) => value is AppToPage,
            encode: (BridgeDirection value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                AppToPage.fromWire(wire).valueOrNull,
          ),
        ],
      );
}

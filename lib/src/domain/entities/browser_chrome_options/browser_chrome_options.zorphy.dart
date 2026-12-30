// dart format width=80
part of 'browser_chrome_options.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class BrowserChromeOptions
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const BrowserChromeOptions.fromTrusted({
    this.title,
    required this.showToolbar,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.showShareAction,
    required this.showCopyAction,
  });

  final String? title;

  final bool showToolbar;

  final int backgroundColor;

  final int foregroundColor;

  final bool showShareAction;

  final bool showCopyAction;

  static const BrowserChromeOptionsLenses lenses = BrowserChromeOptionsLenses();

  static const ZorphyValueDescriptor<BrowserChromeOptions> descriptor =
      _BrowserChromeOptionsDescriptor._();

  static const String titlePointer = '/title';

  static const String showToolbarPointer = '/showToolbar';

  static const String backgroundColorPointer = '/backgroundColor';

  static const String foregroundColorPointer = '/foregroundColor';

  static const String showShareActionPointer = '/showShareAction';

  static const String showCopyActionPointer = '/showCopyAction';

  BrowserChromeOptionsCopyWith get copyWith =>
      _BrowserChromeOptionsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BrowserChromeOptions &&
        this.title == other.title &&
        this.showToolbar == other.showToolbar &&
        this.backgroundColor == other.backgroundColor &&
        this.foregroundColor == other.foregroundColor &&
        this.showShareAction == other.showShareAction &&
        this.showCopyAction == other.showCopyAction;
  }

  @override
  int get hashCode => Object.hashAll([
    title,
    showToolbar,
    backgroundColor,
    foregroundColor,
    showShareAction,
    showCopyAction,
  ]);

  @override
  String toString() =>
      'BrowserChromeOptions(title: ${title}, showToolbar: ${showToolbar}, backgroundColor: ${backgroundColor}, foregroundColor: ${foregroundColor}, showShareAction: ${showShareAction}, showCopyAction: ${showCopyAction})';

  static ZorphyBoundaryResult<BrowserChromeOptions> fromWire(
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
      return BoundaryErr<BrowserChromeOptions>(
        targetType: 'BrowserChromeOptions',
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
          'title',
          'showToolbar',
          'backgroundColor',
          'foregroundColor',
          'showShareAction',
          'showCopyAction',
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
    final Object? raw_title = rawMap['title'];
    String? _title;
    if (raw_title != null) {
      _title = _boundaryAs<String>(raw_title, titlePointer, violations);
    }
    final Object? raw_showToolbar = rawMap['showToolbar'];
    final bool? _showToolbar = _boundaryAs<bool>(
      raw_showToolbar,
      showToolbarPointer,
      violations,
    );
    final Object? raw_backgroundColor = rawMap['backgroundColor'];
    final int? _backgroundColor = _boundaryAs<int>(
      raw_backgroundColor,
      backgroundColorPointer,
      violations,
    );
    final Object? raw_foregroundColor = rawMap['foregroundColor'];
    final int? _foregroundColor = _boundaryAs<int>(
      raw_foregroundColor,
      foregroundColorPointer,
      violations,
    );
    final Object? raw_showShareAction = rawMap['showShareAction'];
    final bool? _showShareAction = _boundaryAs<bool>(
      raw_showShareAction,
      showShareActionPointer,
      violations,
    );
    final Object? raw_showCopyAction = rawMap['showCopyAction'];
    final bool? _showCopyAction = _boundaryAs<bool>(
      raw_showCopyAction,
      showCopyActionPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<BrowserChromeOptions>(
        targetType: 'BrowserChromeOptions',
        violations: violations,
      );
    }
    return BoundaryOk<BrowserChromeOptions>(
      BrowserChromeOptions.fromTrusted(
        title: _title,
        showToolbar: _showToolbar!,
        backgroundColor: _backgroundColor!,
        foregroundColor: _foregroundColor!,
        showShareAction: _showShareAction!,
        showCopyAction: _showCopyAction!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding BrowserChromeOptions',
      );
    }
    final map = <String, Object?>{};
    final _title = this.title;
    if (_title != null) {
      map['title'] = _title;
    }
    map['showToolbar'] = this.showToolbar;
    map['backgroundColor'] = this.backgroundColor;
    map['foregroundColor'] = this.foregroundColor;
    map['showShareAction'] = this.showShareAction;
    map['showCopyAction'] = this.showCopyAction;
    return map;
  }

  static ZorphyBoundaryResult<BrowserChromeOptions> fromJson(
    Map<String, dynamic> json,
  ) {
    return BrowserChromeOptions.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [BrowserChromeOptions].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<BrowserChromeOptions, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      titlePointer => ZorphyLens<BrowserChromeOptions, Object?>(
        path: titlePointer,
        get: (root) => root.title,
        set: (root, value) => root.copyWith(title: value as String?),
      ),
      showToolbarPointer => ZorphyLens<BrowserChromeOptions, Object?>(
        path: showToolbarPointer,
        get: (root) => root.showToolbar,
        set: (root, value) => root.copyWith(showToolbar: value as bool),
      ),
      backgroundColorPointer => ZorphyLens<BrowserChromeOptions, Object?>(
        path: backgroundColorPointer,
        get: (root) => root.backgroundColor,
        set: (root, value) => root.copyWith(backgroundColor: value as int),
      ),
      foregroundColorPointer => ZorphyLens<BrowserChromeOptions, Object?>(
        path: foregroundColorPointer,
        get: (root) => root.foregroundColor,
        set: (root, value) => root.copyWith(foregroundColor: value as int),
      ),
      showShareActionPointer => ZorphyLens<BrowserChromeOptions, Object?>(
        path: showShareActionPointer,
        get: (root) => root.showShareAction,
        set: (root, value) => root.copyWith(showShareAction: value as bool),
      ),
      showCopyActionPointer => ZorphyLens<BrowserChromeOptions, Object?>(
        path: showCopyActionPointer,
        get: (root) => root.showCopyAction,
        set: (root, value) => root.copyWith(showCopyAction: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class BrowserChromeOptionsCopyWith {
  BrowserChromeOptions call({
    Object? title = _sentinel,
    bool? showToolbar,
    int? backgroundColor,
    int? foregroundColor,
    bool? showShareAction,
    bool? showCopyAction,
  });
}

final class _BrowserChromeOptionsCopyWith
    implements BrowserChromeOptionsCopyWith {
  const _BrowserChromeOptionsCopyWith(this._value);

  final BrowserChromeOptions _value;

  @override
  BrowserChromeOptions call({
    Object? title = _sentinel,
    Object? showToolbar,
    Object? backgroundColor,
    Object? foregroundColor,
    Object? showShareAction,
    Object? showCopyAction,
  }) {
    _value;
    return BrowserChromeOptions.fromTrusted(
      title: _zorphyCopyWithIdentical(title, _sentinel)
          ? _value.title
          : title as String?,
      showToolbar: showToolbar == null
          ? _value.showToolbar
          : showToolbar as bool,
      backgroundColor: backgroundColor == null
          ? _value.backgroundColor
          : backgroundColor as int,
      foregroundColor: foregroundColor == null
          ? _value.foregroundColor
          : foregroundColor as int,
      showShareAction: showShareAction == null
          ? _value.showShareAction
          : showShareAction as bool,
      showCopyAction: showCopyAction == null
          ? _value.showCopyAction
          : showCopyAction as bool,
    );
  }
}

class BrowserChromeOptionsMockData {
  BrowserChromeOptionsMockData._();

  static BrowserChromeOptions single({int seed = 0, int depth = 0}) {
    return BrowserChromeOptions.fromTrusted(
      title: 'title-${seed}',
      showToolbar: seed.isEven,
      backgroundColor: seed % 97 + 37,
      foregroundColor: seed % 97 + 24,
      showShareAction: seed.isEven,
      showCopyAction: seed.isEven,
    );
  }

  static BrowserChromeOptions? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<BrowserChromeOptions> list({int count = 10}) {
    return List<BrowserChromeOptions>.generate(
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

/// Typed lenses over [BrowserChromeOptions] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `BrowserChromeOptions.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class BrowserChromeOptionsLenses {
  const BrowserChromeOptionsLenses();

  ZorphyLens<BrowserChromeOptions, String?> get title =>
      const ZorphyLens<BrowserChromeOptions, String?>(
        path: BrowserChromeOptions.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static String? _getTitle(BrowserChromeOptions root) => root.title;

  static BrowserChromeOptions _setTitle(
    BrowserChromeOptions root,
    String? value,
  ) => root.copyWith(title: value);

  ZorphyLens<BrowserChromeOptions, bool> get showToolbar =>
      const ZorphyLens<BrowserChromeOptions, bool>(
        path: BrowserChromeOptions.showToolbarPointer,
        get: _getShowToolbar,
        set: _setShowToolbar,
      );

  static bool _getShowToolbar(BrowserChromeOptions root) => root.showToolbar;

  static BrowserChromeOptions _setShowToolbar(
    BrowserChromeOptions root,
    bool value,
  ) => root.copyWith(showToolbar: value);

  ZorphyLens<BrowserChromeOptions, int> get backgroundColor =>
      const ZorphyLens<BrowserChromeOptions, int>(
        path: BrowserChromeOptions.backgroundColorPointer,
        get: _getBackgroundColor,
        set: _setBackgroundColor,
      );

  static int _getBackgroundColor(BrowserChromeOptions root) =>
      root.backgroundColor;

  static BrowserChromeOptions _setBackgroundColor(
    BrowserChromeOptions root,
    int value,
  ) => root.copyWith(backgroundColor: value);

  ZorphyLens<BrowserChromeOptions, int> get foregroundColor =>
      const ZorphyLens<BrowserChromeOptions, int>(
        path: BrowserChromeOptions.foregroundColorPointer,
        get: _getForegroundColor,
        set: _setForegroundColor,
      );

  static int _getForegroundColor(BrowserChromeOptions root) =>
      root.foregroundColor;

  static BrowserChromeOptions _setForegroundColor(
    BrowserChromeOptions root,
    int value,
  ) => root.copyWith(foregroundColor: value);

  ZorphyLens<BrowserChromeOptions, bool> get showShareAction =>
      const ZorphyLens<BrowserChromeOptions, bool>(
        path: BrowserChromeOptions.showShareActionPointer,
        get: _getShowShareAction,
        set: _setShowShareAction,
      );

  static bool _getShowShareAction(BrowserChromeOptions root) =>
      root.showShareAction;

  static BrowserChromeOptions _setShowShareAction(
    BrowserChromeOptions root,
    bool value,
  ) => root.copyWith(showShareAction: value);

  ZorphyLens<BrowserChromeOptions, bool> get showCopyAction =>
      const ZorphyLens<BrowserChromeOptions, bool>(
        path: BrowserChromeOptions.showCopyActionPointer,
        get: _getShowCopyAction,
        set: _setShowCopyAction,
      );

  static bool _getShowCopyAction(BrowserChromeOptions root) =>
      root.showCopyAction;

  static BrowserChromeOptions _setShowCopyAction(
    BrowserChromeOptions root,
    bool value,
  ) => root.copyWith(showCopyAction: value);
}

/// Typed field descriptors over [BrowserChromeOptions] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `BrowserChromeOptionsFields.all`.
abstract final class BrowserChromeOptionsFields {
  static const ZorphyField<BrowserChromeOptions, String?> title =
      ZorphyField<BrowserChromeOptions, String?>(
        name: 'title',
        jsonKey: 'title',
        pointer: BrowserChromeOptions.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static const ZorphyField<BrowserChromeOptions, bool> showToolbar =
      ZorphyField<BrowserChromeOptions, bool>(
        name: 'showToolbar',
        jsonKey: 'showToolbar',
        pointer: BrowserChromeOptions.showToolbarPointer,
        get: _getShowToolbar,
        set: _setShowToolbar,
      );

  static const ZorphyField<BrowserChromeOptions, int> backgroundColor =
      ZorphyField<BrowserChromeOptions, int>(
        name: 'backgroundColor',
        jsonKey: 'backgroundColor',
        pointer: BrowserChromeOptions.backgroundColorPointer,
        get: _getBackgroundColor,
        set: _setBackgroundColor,
      );

  static const ZorphyField<BrowserChromeOptions, int> foregroundColor =
      ZorphyField<BrowserChromeOptions, int>(
        name: 'foregroundColor',
        jsonKey: 'foregroundColor',
        pointer: BrowserChromeOptions.foregroundColorPointer,
        get: _getForegroundColor,
        set: _setForegroundColor,
      );

  static const ZorphyField<BrowserChromeOptions, bool> showShareAction =
      ZorphyField<BrowserChromeOptions, bool>(
        name: 'showShareAction',
        jsonKey: 'showShareAction',
        pointer: BrowserChromeOptions.showShareActionPointer,
        get: _getShowShareAction,
        set: _setShowShareAction,
      );

  static const ZorphyField<BrowserChromeOptions, bool> showCopyAction =
      ZorphyField<BrowserChromeOptions, bool>(
        name: 'showCopyAction',
        jsonKey: 'showCopyAction',
        pointer: BrowserChromeOptions.showCopyActionPointer,
        get: _getShowCopyAction,
        set: _setShowCopyAction,
      );

  static final List<ZorphyField<BrowserChromeOptions, Object?>> all =
      List.unmodifiable([
        title.asObject,
        showToolbar.asObject,
        backgroundColor.asObject,
        foregroundColor.asObject,
        showShareAction.asObject,
        showCopyAction.asObject,
      ]);

  static String? _getTitle(BrowserChromeOptions root) => root.title;

  static BrowserChromeOptions _setTitle(
    BrowserChromeOptions root,
    String? value,
  ) => root.copyWith(title: value);

  static bool _getShowToolbar(BrowserChromeOptions root) => root.showToolbar;

  static BrowserChromeOptions _setShowToolbar(
    BrowserChromeOptions root,
    bool value,
  ) => root.copyWith(showToolbar: value);

  static int _getBackgroundColor(BrowserChromeOptions root) =>
      root.backgroundColor;

  static BrowserChromeOptions _setBackgroundColor(
    BrowserChromeOptions root,
    int value,
  ) => root.copyWith(backgroundColor: value);

  static int _getForegroundColor(BrowserChromeOptions root) =>
      root.foregroundColor;

  static BrowserChromeOptions _setForegroundColor(
    BrowserChromeOptions root,
    int value,
  ) => root.copyWith(foregroundColor: value);

  static bool _getShowShareAction(BrowserChromeOptions root) =>
      root.showShareAction;

  static BrowserChromeOptions _setShowShareAction(
    BrowserChromeOptions root,
    bool value,
  ) => root.copyWith(showShareAction: value);

  static bool _getShowCopyAction(BrowserChromeOptions root) =>
      root.showCopyAction;

  static BrowserChromeOptions _setShowCopyAction(
    BrowserChromeOptions root,
    bool value,
  ) => root.copyWith(showCopyAction: value);
}

/// The reflection-free value descriptor for [BrowserChromeOptions] (arrrrny/zorphy#1167).
final class _BrowserChromeOptionsDescriptor
    implements ZorphyValueDescriptor<BrowserChromeOptions> {
  const _BrowserChromeOptionsDescriptor._();

  String get typeName {
    return 'BrowserChromeOptions';
  }

  List<Field<BrowserChromeOptions, Object?>> get fields {
    return [
      Field<BrowserChromeOptions, Object?>(
        'title',
        (entity) => entity.title,
        (entity, value) => entity.copyWith(title: value as String?),
      ),
      Field<BrowserChromeOptions, Object?>(
        'showToolbar',
        (entity) => entity.showToolbar,
        (entity, value) => entity.copyWith(showToolbar: value as bool),
      ),
      Field<BrowserChromeOptions, Object?>(
        'backgroundColor',
        (entity) => entity.backgroundColor,
        (entity, value) => entity.copyWith(backgroundColor: value as int),
      ),
      Field<BrowserChromeOptions, Object?>(
        'foregroundColor',
        (entity) => entity.foregroundColor,
        (entity, value) => entity.copyWith(foregroundColor: value as int),
      ),
      Field<BrowserChromeOptions, Object?>(
        'showShareAction',
        (entity) => entity.showShareAction,
        (entity, value) => entity.copyWith(showShareAction: value as bool),
      ),
      Field<BrowserChromeOptions, Object?>(
        'showCopyAction',
        (entity) => entity.showCopyAction,
        (entity, value) => entity.copyWith(showCopyAction: value as bool),
      ),
    ];
  }

  Map<String, Object?> toWire(BrowserChromeOptions entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<BrowserChromeOptions> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return BrowserChromeOptions.fromWire(raw, mode: mode);
  }

  Field<BrowserChromeOptions, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

// dart format width=80
part of 'navigation_state.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class NavigationState
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const NavigationState.fromTrusted({
    this.url,
    this.title,
    required this.isLoading,
    required this.progress,
    required this.canGoBack,
    required this.canGoForward,
  });

  final Uri? url;

  final String? title;

  final bool isLoading;

  final double progress;

  final bool canGoBack;

  final bool canGoForward;

  static const NavigationStateLenses lenses = NavigationStateLenses();

  static const ZorphyValueDescriptor<NavigationState> descriptor =
      _NavigationStateDescriptor._();

  static const String urlPointer = '/url';

  static const String titlePointer = '/title';

  static const String isLoadingPointer = '/isLoading';

  static const String progressPointer = '/progress';

  static const String canGoBackPointer = '/canGoBack';

  static const String canGoForwardPointer = '/canGoForward';

  NavigationStateCopyWith get copyWith => _NavigationStateCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NavigationState &&
        this.url == other.url &&
        this.title == other.title &&
        this.isLoading == other.isLoading &&
        this.progress == other.progress &&
        this.canGoBack == other.canGoBack &&
        this.canGoForward == other.canGoForward;
  }

  @override
  int get hashCode => Object.hashAll([
    url,
    title,
    isLoading,
    progress,
    canGoBack,
    canGoForward,
  ]);

  @override
  String toString() =>
      'NavigationState(url: ${url}, title: ${title}, isLoading: ${isLoading}, progress: ${progress}, canGoBack: ${canGoBack}, canGoForward: ${canGoForward})';

  static ZorphyBoundaryResult<NavigationState> fromWire(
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
      return BoundaryErr<NavigationState>(
        targetType: 'NavigationState',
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
          'url',
          'title',
          'isLoading',
          'progress',
          'canGoBack',
          'canGoForward',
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
    final Object? raw_isLoading = rawMap['isLoading'];
    final bool? _isLoading = _boundaryAs<bool>(
      raw_isLoading,
      isLoadingPointer,
      violations,
    );
    final Object? raw_progress = rawMap['progress'];
    final double? _progress = _boundaryDouble(
      raw_progress,
      progressPointer,
      violations,
    );
    final Object? raw_canGoBack = rawMap['canGoBack'];
    final bool? _canGoBack = _boundaryAs<bool>(
      raw_canGoBack,
      canGoBackPointer,
      violations,
    );
    final Object? raw_canGoForward = rawMap['canGoForward'];
    final bool? _canGoForward = _boundaryAs<bool>(
      raw_canGoForward,
      canGoForwardPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<NavigationState>(
        targetType: 'NavigationState',
        violations: violations,
      );
    }
    return BoundaryOk<NavigationState>(
      NavigationState.fromTrusted(
        url: _url,
        title: _title,
        isLoading: _isLoading!,
        progress: _progress!,
        canGoBack: _canGoBack!,
        canGoForward: _canGoForward!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NavigationState',
      );
    }
    final map = <String, Object?>{};
    final _url = this.url;
    if (_url != null) {
      map['url'] = _url.toString();
    }
    final _title = this.title;
    if (_title != null) {
      map['title'] = _title;
    }
    map['isLoading'] = this.isLoading;
    map['progress'] = this.progress;
    map['canGoBack'] = this.canGoBack;
    map['canGoForward'] = this.canGoForward;
    return map;
  }

  static ZorphyBoundaryResult<NavigationState> fromJson(
    Map<String, dynamic> json,
  ) {
    return NavigationState.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NavigationState].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NavigationState, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      urlPointer => ZorphyLens<NavigationState, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as Uri?),
      ),
      titlePointer => ZorphyLens<NavigationState, Object?>(
        path: titlePointer,
        get: (root) => root.title,
        set: (root, value) => root.copyWith(title: value as String?),
      ),
      isLoadingPointer => ZorphyLens<NavigationState, Object?>(
        path: isLoadingPointer,
        get: (root) => root.isLoading,
        set: (root, value) => root.copyWith(isLoading: value as bool),
      ),
      progressPointer => ZorphyLens<NavigationState, Object?>(
        path: progressPointer,
        get: (root) => root.progress,
        set: (root, value) => root.copyWith(progress: value as double),
      ),
      canGoBackPointer => ZorphyLens<NavigationState, Object?>(
        path: canGoBackPointer,
        get: (root) => root.canGoBack,
        set: (root, value) => root.copyWith(canGoBack: value as bool),
      ),
      canGoForwardPointer => ZorphyLens<NavigationState, Object?>(
        path: canGoForwardPointer,
        get: (root) => root.canGoForward,
        set: (root, value) => root.copyWith(canGoForward: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class NavigationStateCopyWith {
  NavigationState call({
    Object? url = _sentinel,
    Object? title = _sentinel,
    bool? isLoading,
    double? progress,
    bool? canGoBack,
    bool? canGoForward,
  });
}

final class _NavigationStateCopyWith implements NavigationStateCopyWith {
  const _NavigationStateCopyWith(this._value);

  final NavigationState _value;

  @override
  NavigationState call({
    Object? url = _sentinel,
    Object? title = _sentinel,
    Object? isLoading,
    Object? progress,
    Object? canGoBack,
    Object? canGoForward,
  }) {
    _value;
    return NavigationState.fromTrusted(
      url: _zorphyCopyWithIdentical(url, _sentinel) ? _value.url : url as Uri?,
      title: _zorphyCopyWithIdentical(title, _sentinel)
          ? _value.title
          : title as String?,
      isLoading: isLoading == null ? _value.isLoading : isLoading as bool,
      progress: progress == null ? _value.progress : progress as double,
      canGoBack: canGoBack == null ? _value.canGoBack : canGoBack as bool,
      canGoForward: canGoForward == null
          ? _value.canGoForward
          : canGoForward as bool,
    );
  }
}

class NavigationStateMockData {
  NavigationStateMockData._();

  static NavigationState single({int seed = 0, int depth = 0}) {
    return NavigationState.fromTrusted(
      url: Uri.parse('https://example.com/${seed}'),
      title: 'title-${seed}',
      isLoading: seed.isEven,
      progress: (seed % 97 + 405).toDouble() + 0.5,
      canGoBack: (seed + 487) % 2 == 0,
      canGoForward: (seed + 213) % 2 == 0,
    );
  }

  static NavigationState? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NavigationState> list({int count = 10}) {
    return List<NavigationState>.generate(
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

double? _boundaryDouble(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is double) {
    return value;
  }
  if (value is num) {
    return value.toDouble();
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'double',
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

/// Typed lenses over [NavigationState] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `NavigationState.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class NavigationStateLenses {
  const NavigationStateLenses();

  ZorphyLens<NavigationState, Uri?> get url =>
      const ZorphyLens<NavigationState, Uri?>(
        path: NavigationState.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static Uri? _getUrl(NavigationState root) => root.url;

  static NavigationState _setUrl(NavigationState root, Uri? value) =>
      root.copyWith(url: value);

  ZorphyLens<NavigationState, String?> get title =>
      const ZorphyLens<NavigationState, String?>(
        path: NavigationState.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static String? _getTitle(NavigationState root) => root.title;

  static NavigationState _setTitle(NavigationState root, String? value) =>
      root.copyWith(title: value);

  ZorphyLens<NavigationState, bool> get isLoading =>
      const ZorphyLens<NavigationState, bool>(
        path: NavigationState.isLoadingPointer,
        get: _getIsLoading,
        set: _setIsLoading,
      );

  static bool _getIsLoading(NavigationState root) => root.isLoading;

  static NavigationState _setIsLoading(NavigationState root, bool value) =>
      root.copyWith(isLoading: value);

  ZorphyLens<NavigationState, double> get progress =>
      const ZorphyLens<NavigationState, double>(
        path: NavigationState.progressPointer,
        get: _getProgress,
        set: _setProgress,
      );

  static double _getProgress(NavigationState root) => root.progress;

  static NavigationState _setProgress(NavigationState root, double value) =>
      root.copyWith(progress: value);

  ZorphyLens<NavigationState, bool> get canGoBack =>
      const ZorphyLens<NavigationState, bool>(
        path: NavigationState.canGoBackPointer,
        get: _getCanGoBack,
        set: _setCanGoBack,
      );

  static bool _getCanGoBack(NavigationState root) => root.canGoBack;

  static NavigationState _setCanGoBack(NavigationState root, bool value) =>
      root.copyWith(canGoBack: value);

  ZorphyLens<NavigationState, bool> get canGoForward =>
      const ZorphyLens<NavigationState, bool>(
        path: NavigationState.canGoForwardPointer,
        get: _getCanGoForward,
        set: _setCanGoForward,
      );

  static bool _getCanGoForward(NavigationState root) => root.canGoForward;

  static NavigationState _setCanGoForward(NavigationState root, bool value) =>
      root.copyWith(canGoForward: value);
}

/// Typed field descriptors over [NavigationState] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `NavigationStateFields.all`.
abstract final class NavigationStateFields {
  static const ZorphyField<NavigationState, Uri?> url =
      ZorphyField<NavigationState, Uri?>(
        name: 'url',
        jsonKey: 'url',
        pointer: NavigationState.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static const ZorphyField<NavigationState, String?> title =
      ZorphyField<NavigationState, String?>(
        name: 'title',
        jsonKey: 'title',
        pointer: NavigationState.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static const ZorphyField<NavigationState, bool> isLoading =
      ZorphyField<NavigationState, bool>(
        name: 'isLoading',
        jsonKey: 'isLoading',
        pointer: NavigationState.isLoadingPointer,
        get: _getIsLoading,
        set: _setIsLoading,
      );

  static const ZorphyField<NavigationState, double> progress =
      ZorphyField<NavigationState, double>(
        name: 'progress',
        jsonKey: 'progress',
        pointer: NavigationState.progressPointer,
        get: _getProgress,
        set: _setProgress,
      );

  static const ZorphyField<NavigationState, bool> canGoBack =
      ZorphyField<NavigationState, bool>(
        name: 'canGoBack',
        jsonKey: 'canGoBack',
        pointer: NavigationState.canGoBackPointer,
        get: _getCanGoBack,
        set: _setCanGoBack,
      );

  static const ZorphyField<NavigationState, bool> canGoForward =
      ZorphyField<NavigationState, bool>(
        name: 'canGoForward',
        jsonKey: 'canGoForward',
        pointer: NavigationState.canGoForwardPointer,
        get: _getCanGoForward,
        set: _setCanGoForward,
      );

  static final List<ZorphyField<NavigationState, Object?>> all =
      List.unmodifiable([
        url.asObject,
        title.asObject,
        isLoading.asObject,
        progress.asObject,
        canGoBack.asObject,
        canGoForward.asObject,
      ]);

  static Uri? _getUrl(NavigationState root) => root.url;

  static NavigationState _setUrl(NavigationState root, Uri? value) =>
      root.copyWith(url: value);

  static String? _getTitle(NavigationState root) => root.title;

  static NavigationState _setTitle(NavigationState root, String? value) =>
      root.copyWith(title: value);

  static bool _getIsLoading(NavigationState root) => root.isLoading;

  static NavigationState _setIsLoading(NavigationState root, bool value) =>
      root.copyWith(isLoading: value);

  static double _getProgress(NavigationState root) => root.progress;

  static NavigationState _setProgress(NavigationState root, double value) =>
      root.copyWith(progress: value);

  static bool _getCanGoBack(NavigationState root) => root.canGoBack;

  static NavigationState _setCanGoBack(NavigationState root, bool value) =>
      root.copyWith(canGoBack: value);

  static bool _getCanGoForward(NavigationState root) => root.canGoForward;

  static NavigationState _setCanGoForward(NavigationState root, bool value) =>
      root.copyWith(canGoForward: value);
}

/// The reflection-free value descriptor for [NavigationState] (arrrrny/zorphy#1167).
final class _NavigationStateDescriptor
    implements ZorphyValueDescriptor<NavigationState> {
  const _NavigationStateDescriptor._();

  String get typeName {
    return 'NavigationState';
  }

  List<Field<NavigationState, Object?>> get fields {
    return [
      Field<NavigationState, Object?>(
        'url',
        (entity) => entity.url,
        (entity, value) => entity.copyWith(url: value as Uri?),
      ),
      Field<NavigationState, Object?>(
        'title',
        (entity) => entity.title,
        (entity, value) => entity.copyWith(title: value as String?),
      ),
      Field<NavigationState, Object?>(
        'isLoading',
        (entity) => entity.isLoading,
        (entity, value) => entity.copyWith(isLoading: value as bool),
      ),
      Field<NavigationState, Object?>(
        'progress',
        (entity) => entity.progress,
        (entity, value) => entity.copyWith(progress: value as double),
      ),
      Field<NavigationState, Object?>(
        'canGoBack',
        (entity) => entity.canGoBack,
        (entity, value) => entity.copyWith(canGoBack: value as bool),
      ),
      Field<NavigationState, Object?>(
        'canGoForward',
        (entity) => entity.canGoForward,
        (entity, value) => entity.copyWith(canGoForward: value as bool),
      ),
    ];
  }

  Map<String, Object?> toWire(NavigationState entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<NavigationState> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return NavigationState.fromWire(raw, mode: mode);
  }

  Field<NavigationState, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

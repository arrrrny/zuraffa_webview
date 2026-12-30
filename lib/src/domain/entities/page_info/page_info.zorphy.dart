// dart format width=80
part of 'page_info.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class PageInfo implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const PageInfo.fromTrusted({
    this.url,
    this.originalUrl,
    this.title,
    required this.progress,
    required this.isLoading,
    required this.hasOnlySecureContent,
  });

  final Uri? url;

  final Uri? originalUrl;

  final String? title;

  final double progress;

  final bool isLoading;

  final bool hasOnlySecureContent;

  static const PageInfoLenses lenses = PageInfoLenses();

  static const ZorphyValueDescriptor<PageInfo> descriptor =
      _PageInfoDescriptor._();

  static const String urlPointer = '/url';

  static const String originalUrlPointer = '/originalUrl';

  static const String titlePointer = '/title';

  static const String progressPointer = '/progress';

  static const String isLoadingPointer = '/isLoading';

  static const String hasOnlySecureContentPointer = '/hasOnlySecureContent';

  PageInfoCopyWith get copyWith => _PageInfoCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PageInfo &&
        this.url == other.url &&
        this.originalUrl == other.originalUrl &&
        this.title == other.title &&
        this.progress == other.progress &&
        this.isLoading == other.isLoading &&
        this.hasOnlySecureContent == other.hasOnlySecureContent;
  }

  @override
  int get hashCode => Object.hashAll([
    url,
    originalUrl,
    title,
    progress,
    isLoading,
    hasOnlySecureContent,
  ]);

  @override
  String toString() =>
      'PageInfo(url: ${url}, originalUrl: ${originalUrl}, title: ${title}, progress: ${progress}, isLoading: ${isLoading}, hasOnlySecureContent: ${hasOnlySecureContent})';

  static ZorphyBoundaryResult<PageInfo> fromWire(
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
      return BoundaryErr<PageInfo>(
        targetType: 'PageInfo',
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
          'originalUrl',
          'title',
          'progress',
          'isLoading',
          'hasOnlySecureContent',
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
    final Object? raw_originalUrl = rawMap['originalUrl'];
    Uri? _originalUrl;
    if (raw_originalUrl != null) {
      _originalUrl = _boundaryUri(
        raw_originalUrl,
        originalUrlPointer,
        violations,
      );
    }
    final Object? raw_title = rawMap['title'];
    String? _title;
    if (raw_title != null) {
      _title = _boundaryAs<String>(raw_title, titlePointer, violations);
    }
    final Object? raw_progress = rawMap['progress'];
    final double? _progress = _boundaryDouble(
      raw_progress,
      progressPointer,
      violations,
    );
    final Object? raw_isLoading = rawMap['isLoading'];
    final bool? _isLoading = _boundaryAs<bool>(
      raw_isLoading,
      isLoadingPointer,
      violations,
    );
    final Object? raw_hasOnlySecureContent = rawMap['hasOnlySecureContent'];
    final bool? _hasOnlySecureContent = _boundaryAs<bool>(
      raw_hasOnlySecureContent,
      hasOnlySecureContentPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PageInfo>(
        targetType: 'PageInfo',
        violations: violations,
      );
    }
    return BoundaryOk<PageInfo>(
      PageInfo.fromTrusted(
        url: _url,
        originalUrl: _originalUrl,
        title: _title,
        progress: _progress!,
        isLoading: _isLoading!,
        hasOnlySecureContent: _hasOnlySecureContent!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PageInfo',
      );
    }
    final map = <String, Object?>{};
    final _url = this.url;
    if (_url != null) {
      map['url'] = _url.toString();
    }
    final _originalUrl = this.originalUrl;
    if (_originalUrl != null) {
      map['originalUrl'] = _originalUrl.toString();
    }
    final _title = this.title;
    if (_title != null) {
      map['title'] = _title;
    }
    map['progress'] = this.progress;
    map['isLoading'] = this.isLoading;
    map['hasOnlySecureContent'] = this.hasOnlySecureContent;
    return map;
  }

  static ZorphyBoundaryResult<PageInfo> fromJson(Map<String, dynamic> json) {
    return PageInfo.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PageInfo].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PageInfo, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      urlPointer => ZorphyLens<PageInfo, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as Uri?),
      ),
      originalUrlPointer => ZorphyLens<PageInfo, Object?>(
        path: originalUrlPointer,
        get: (root) => root.originalUrl,
        set: (root, value) => root.copyWith(originalUrl: value as Uri?),
      ),
      titlePointer => ZorphyLens<PageInfo, Object?>(
        path: titlePointer,
        get: (root) => root.title,
        set: (root, value) => root.copyWith(title: value as String?),
      ),
      progressPointer => ZorphyLens<PageInfo, Object?>(
        path: progressPointer,
        get: (root) => root.progress,
        set: (root, value) => root.copyWith(progress: value as double),
      ),
      isLoadingPointer => ZorphyLens<PageInfo, Object?>(
        path: isLoadingPointer,
        get: (root) => root.isLoading,
        set: (root, value) => root.copyWith(isLoading: value as bool),
      ),
      hasOnlySecureContentPointer => ZorphyLens<PageInfo, Object?>(
        path: hasOnlySecureContentPointer,
        get: (root) => root.hasOnlySecureContent,
        set: (root, value) =>
            root.copyWith(hasOnlySecureContent: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class PageInfoCopyWith {
  PageInfo call({
    Object? url = _sentinel,
    Object? originalUrl = _sentinel,
    Object? title = _sentinel,
    double? progress,
    bool? isLoading,
    bool? hasOnlySecureContent,
  });
}

final class _PageInfoCopyWith implements PageInfoCopyWith {
  const _PageInfoCopyWith(this._value);

  final PageInfo _value;

  @override
  PageInfo call({
    Object? url = _sentinel,
    Object? originalUrl = _sentinel,
    Object? title = _sentinel,
    Object? progress,
    Object? isLoading,
    Object? hasOnlySecureContent,
  }) {
    _value;
    return PageInfo.fromTrusted(
      url: _zorphyCopyWithIdentical(url, _sentinel) ? _value.url : url as Uri?,
      originalUrl: _zorphyCopyWithIdentical(originalUrl, _sentinel)
          ? _value.originalUrl
          : originalUrl as Uri?,
      title: _zorphyCopyWithIdentical(title, _sentinel)
          ? _value.title
          : title as String?,
      progress: progress == null ? _value.progress : progress as double,
      isLoading: isLoading == null ? _value.isLoading : isLoading as bool,
      hasOnlySecureContent: hasOnlySecureContent == null
          ? _value.hasOnlySecureContent
          : hasOnlySecureContent as bool,
    );
  }
}

class PageInfoMockData {
  PageInfoMockData._();

  static PageInfo single({int seed = 0, int depth = 0}) {
    return PageInfo.fromTrusted(
      url: Uri.parse('https://example.com/${seed}'),
      originalUrl: Uri.parse('https://example.com/${seed}'),
      title: 'title-${seed}',
      progress: (seed % 97 + 405).toDouble() + 0.5,
      isLoading: seed.isEven,
      hasOnlySecureContent: seed.isEven,
    );
  }

  static PageInfo? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PageInfo> list({int count = 10}) {
    return List<PageInfo>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [PageInfo] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PageInfo.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PageInfoLenses {
  const PageInfoLenses();

  ZorphyLens<PageInfo, Uri?> get url => const ZorphyLens<PageInfo, Uri?>(
    path: PageInfo.urlPointer,
    get: _getUrl,
    set: _setUrl,
  );

  static Uri? _getUrl(PageInfo root) => root.url;

  static PageInfo _setUrl(PageInfo root, Uri? value) =>
      root.copyWith(url: value);

  ZorphyLens<PageInfo, Uri?> get originalUrl =>
      const ZorphyLens<PageInfo, Uri?>(
        path: PageInfo.originalUrlPointer,
        get: _getOriginalUrl,
        set: _setOriginalUrl,
      );

  static Uri? _getOriginalUrl(PageInfo root) => root.originalUrl;

  static PageInfo _setOriginalUrl(PageInfo root, Uri? value) =>
      root.copyWith(originalUrl: value);

  ZorphyLens<PageInfo, String?> get title =>
      const ZorphyLens<PageInfo, String?>(
        path: PageInfo.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static String? _getTitle(PageInfo root) => root.title;

  static PageInfo _setTitle(PageInfo root, String? value) =>
      root.copyWith(title: value);

  ZorphyLens<PageInfo, double> get progress =>
      const ZorphyLens<PageInfo, double>(
        path: PageInfo.progressPointer,
        get: _getProgress,
        set: _setProgress,
      );

  static double _getProgress(PageInfo root) => root.progress;

  static PageInfo _setProgress(PageInfo root, double value) =>
      root.copyWith(progress: value);

  ZorphyLens<PageInfo, bool> get isLoading => const ZorphyLens<PageInfo, bool>(
    path: PageInfo.isLoadingPointer,
    get: _getIsLoading,
    set: _setIsLoading,
  );

  static bool _getIsLoading(PageInfo root) => root.isLoading;

  static PageInfo _setIsLoading(PageInfo root, bool value) =>
      root.copyWith(isLoading: value);

  ZorphyLens<PageInfo, bool> get hasOnlySecureContent =>
      const ZorphyLens<PageInfo, bool>(
        path: PageInfo.hasOnlySecureContentPointer,
        get: _getHasOnlySecureContent,
        set: _setHasOnlySecureContent,
      );

  static bool _getHasOnlySecureContent(PageInfo root) =>
      root.hasOnlySecureContent;

  static PageInfo _setHasOnlySecureContent(PageInfo root, bool value) =>
      root.copyWith(hasOnlySecureContent: value);
}

/// Typed field descriptors over [PageInfo] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PageInfoFields.all`.
abstract final class PageInfoFields {
  static const ZorphyField<PageInfo, Uri?> url = ZorphyField<PageInfo, Uri?>(
    name: 'url',
    jsonKey: 'url',
    pointer: PageInfo.urlPointer,
    get: _getUrl,
    set: _setUrl,
  );

  static const ZorphyField<PageInfo, Uri?> originalUrl =
      ZorphyField<PageInfo, Uri?>(
        name: 'originalUrl',
        jsonKey: 'originalUrl',
        pointer: PageInfo.originalUrlPointer,
        get: _getOriginalUrl,
        set: _setOriginalUrl,
      );

  static const ZorphyField<PageInfo, String?> title =
      ZorphyField<PageInfo, String?>(
        name: 'title',
        jsonKey: 'title',
        pointer: PageInfo.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static const ZorphyField<PageInfo, double> progress =
      ZorphyField<PageInfo, double>(
        name: 'progress',
        jsonKey: 'progress',
        pointer: PageInfo.progressPointer,
        get: _getProgress,
        set: _setProgress,
      );

  static const ZorphyField<PageInfo, bool> isLoading =
      ZorphyField<PageInfo, bool>(
        name: 'isLoading',
        jsonKey: 'isLoading',
        pointer: PageInfo.isLoadingPointer,
        get: _getIsLoading,
        set: _setIsLoading,
      );

  static const ZorphyField<PageInfo, bool> hasOnlySecureContent =
      ZorphyField<PageInfo, bool>(
        name: 'hasOnlySecureContent',
        jsonKey: 'hasOnlySecureContent',
        pointer: PageInfo.hasOnlySecureContentPointer,
        get: _getHasOnlySecureContent,
        set: _setHasOnlySecureContent,
      );

  static final List<ZorphyField<PageInfo, Object?>> all = List.unmodifiable([
    url.asObject,
    originalUrl.asObject,
    title.asObject,
    progress.asObject,
    isLoading.asObject,
    hasOnlySecureContent.asObject,
  ]);

  static Uri? _getUrl(PageInfo root) => root.url;

  static PageInfo _setUrl(PageInfo root, Uri? value) =>
      root.copyWith(url: value);

  static Uri? _getOriginalUrl(PageInfo root) => root.originalUrl;

  static PageInfo _setOriginalUrl(PageInfo root, Uri? value) =>
      root.copyWith(originalUrl: value);

  static String? _getTitle(PageInfo root) => root.title;

  static PageInfo _setTitle(PageInfo root, String? value) =>
      root.copyWith(title: value);

  static double _getProgress(PageInfo root) => root.progress;

  static PageInfo _setProgress(PageInfo root, double value) =>
      root.copyWith(progress: value);

  static bool _getIsLoading(PageInfo root) => root.isLoading;

  static PageInfo _setIsLoading(PageInfo root, bool value) =>
      root.copyWith(isLoading: value);

  static bool _getHasOnlySecureContent(PageInfo root) =>
      root.hasOnlySecureContent;

  static PageInfo _setHasOnlySecureContent(PageInfo root, bool value) =>
      root.copyWith(hasOnlySecureContent: value);
}

/// The reflection-free value descriptor for [PageInfo] (arrrrny/zorphy#1167).
final class _PageInfoDescriptor implements ZorphyValueDescriptor<PageInfo> {
  const _PageInfoDescriptor._();

  String get typeName {
    return 'PageInfo';
  }

  List<Field<PageInfo, Object?>> get fields {
    return [
      Field<PageInfo, Object?>(
        'url',
        (entity) => entity.url,
        (entity, value) => entity.copyWith(url: value as Uri?),
      ),
      Field<PageInfo, Object?>(
        'originalUrl',
        (entity) => entity.originalUrl,
        (entity, value) => entity.copyWith(originalUrl: value as Uri?),
      ),
      Field<PageInfo, Object?>(
        'title',
        (entity) => entity.title,
        (entity, value) => entity.copyWith(title: value as String?),
      ),
      Field<PageInfo, Object?>(
        'progress',
        (entity) => entity.progress,
        (entity, value) => entity.copyWith(progress: value as double),
      ),
      Field<PageInfo, Object?>(
        'isLoading',
        (entity) => entity.isLoading,
        (entity, value) => entity.copyWith(isLoading: value as bool),
      ),
      Field<PageInfo, Object?>(
        'hasOnlySecureContent',
        (entity) => entity.hasOnlySecureContent,
        (entity, value) => entity.copyWith(hasOnlySecureContent: value as bool),
      ),
    ];
  }

  Map<String, Object?> toWire(PageInfo entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PageInfo> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PageInfo.fromWire(raw, mode: mode);
  }

  Field<PageInfo, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

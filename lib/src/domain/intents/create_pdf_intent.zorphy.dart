// dart format width=80
part of 'create_pdf_intent.dart';

// ignore_for_file: type=lint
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

/// Typed lenses over [CreatePdfIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CreatePdfIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CreatePdfIntentLenses {
  const CreatePdfIntentLenses();

  ZorphyLens<CreatePdfIntent, String> get webViewId =>
      const ZorphyLens<CreatePdfIntent, String>(
        path: CreatePdfIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(CreatePdfIntent root) => root.webViewId;

  static CreatePdfIntent _setWebViewId(CreatePdfIntent root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<CreatePdfIntent, double> get pageWidth =>
      const ZorphyLens<CreatePdfIntent, double>(
        path: CreatePdfIntent.pageWidthPointer,
        get: _getPageWidth,
        set: _setPageWidth,
      );

  static double _getPageWidth(CreatePdfIntent root) => root.pageWidth;

  static CreatePdfIntent _setPageWidth(CreatePdfIntent root, double value) =>
      root.copyWith(pageWidth: value);

  ZorphyLens<CreatePdfIntent, double> get pageHeight =>
      const ZorphyLens<CreatePdfIntent, double>(
        path: CreatePdfIntent.pageHeightPointer,
        get: _getPageHeight,
        set: _setPageHeight,
      );

  static double _getPageHeight(CreatePdfIntent root) => root.pageHeight;

  static CreatePdfIntent _setPageHeight(CreatePdfIntent root, double value) =>
      root.copyWith(pageHeight: value);

  ZorphyLens<CreatePdfIntent, double> get marginTop =>
      const ZorphyLens<CreatePdfIntent, double>(
        path: CreatePdfIntent.marginTopPointer,
        get: _getMarginTop,
        set: _setMarginTop,
      );

  static double _getMarginTop(CreatePdfIntent root) => root.marginTop;

  static CreatePdfIntent _setMarginTop(CreatePdfIntent root, double value) =>
      root.copyWith(marginTop: value);

  ZorphyLens<CreatePdfIntent, double> get marginRight =>
      const ZorphyLens<CreatePdfIntent, double>(
        path: CreatePdfIntent.marginRightPointer,
        get: _getMarginRight,
        set: _setMarginRight,
      );

  static double _getMarginRight(CreatePdfIntent root) => root.marginRight;

  static CreatePdfIntent _setMarginRight(CreatePdfIntent root, double value) =>
      root.copyWith(marginRight: value);

  ZorphyLens<CreatePdfIntent, double> get marginBottom =>
      const ZorphyLens<CreatePdfIntent, double>(
        path: CreatePdfIntent.marginBottomPointer,
        get: _getMarginBottom,
        set: _setMarginBottom,
      );

  static double _getMarginBottom(CreatePdfIntent root) => root.marginBottom;

  static CreatePdfIntent _setMarginBottom(CreatePdfIntent root, double value) =>
      root.copyWith(marginBottom: value);

  ZorphyLens<CreatePdfIntent, double> get marginLeft =>
      const ZorphyLens<CreatePdfIntent, double>(
        path: CreatePdfIntent.marginLeftPointer,
        get: _getMarginLeft,
        set: _setMarginLeft,
      );

  static double _getMarginLeft(CreatePdfIntent root) => root.marginLeft;

  static CreatePdfIntent _setMarginLeft(CreatePdfIntent root, double value) =>
      root.copyWith(marginLeft: value);

  ZorphyLens<CreatePdfIntent, bool> get background =>
      const ZorphyLens<CreatePdfIntent, bool>(
        path: CreatePdfIntent.backgroundPointer,
        get: _getBackground,
        set: _setBackground,
      );

  static bool _getBackground(CreatePdfIntent root) => root.background;

  static CreatePdfIntent _setBackground(CreatePdfIntent root, bool value) =>
      root.copyWith(background: value);
}

final class CreatePdfIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  CreatePdfIntent({
    required this.webViewId,
    required this.pageWidth,
    required this.pageHeight,
    required this.marginTop,
    required this.marginRight,
    required this.marginBottom,
    required this.marginLeft,
    required this.background,
  });

  final String webViewId;

  final double pageWidth;

  final double pageHeight;

  final double marginTop;

  final double marginRight;

  final double marginBottom;

  final double marginLeft;

  final bool background;

  static const ZorphyIntentDescriptor<CreatePdfIntent> descriptor =
      _CreatePdfIntentDescriptor._();

  static const CreatePdfIntentLenses lenses = CreatePdfIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String pageWidthPointer = '/pageWidth';

  static const String pageHeightPointer = '/pageHeight';

  static const String marginTopPointer = '/marginTop';

  static const String marginRightPointer = '/marginRight';

  static const String marginBottomPointer = '/marginBottom';

  static const String marginLeftPointer = '/marginLeft';

  static const String backgroundPointer = '/background';

  static ZorphyBoundaryResult<CreatePdfIntent> fromWire(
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
      return BoundaryErr<CreatePdfIntent>(
        targetType: 'CreatePdfIntent',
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
    if (tag != 'create_pdf_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'create_pdf_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'pageWidth',
          'pageHeight',
          'marginTop',
          'marginRight',
          'marginBottom',
          'marginLeft',
          'background',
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
    final Object? raw_pageWidth = rawMap['pageWidth'];
    final double? _pageWidth = _boundaryDouble(
      raw_pageWidth,
      '/pageWidth',
      violations,
    );
    final Object? raw_pageHeight = rawMap['pageHeight'];
    final double? _pageHeight = _boundaryDouble(
      raw_pageHeight,
      '/pageHeight',
      violations,
    );
    final Object? raw_marginTop = rawMap['marginTop'];
    final double? _marginTop = _boundaryDouble(
      raw_marginTop,
      '/marginTop',
      violations,
    );
    final Object? raw_marginRight = rawMap['marginRight'];
    final double? _marginRight = _boundaryDouble(
      raw_marginRight,
      '/marginRight',
      violations,
    );
    final Object? raw_marginBottom = rawMap['marginBottom'];
    final double? _marginBottom = _boundaryDouble(
      raw_marginBottom,
      '/marginBottom',
      violations,
    );
    final Object? raw_marginLeft = rawMap['marginLeft'];
    final double? _marginLeft = _boundaryDouble(
      raw_marginLeft,
      '/marginLeft',
      violations,
    );
    final Object? raw_background = rawMap['background'];
    final bool? _background = _boundaryAs<bool>(
      raw_background,
      '/background',
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<CreatePdfIntent>(
        targetType: 'CreatePdfIntent',
        violations: violations,
      );
    }
    return BoundaryOk<CreatePdfIntent>(
      CreatePdfIntent(
        webViewId: _webViewId!,
        pageWidth: _pageWidth!,
        pageHeight: _pageHeight!,
        marginTop: _marginTop!,
        marginRight: _marginRight!,
        marginBottom: _marginBottom!,
        marginLeft: _marginLeft!,
        background: _background!,
      ),
    );
  }

  String get intentName => r'CreatePdfIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'create_pdf_intent',
      'webViewId': this.webViewId,
      'pageWidth': this.pageWidth,
      'pageHeight': this.pageHeight,
      'marginTop': this.marginTop,
      'marginRight': this.marginRight,
      'marginBottom': this.marginBottom,
      'marginLeft': this.marginLeft,
      'background': this.background,
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'pageWidth': this.pageWidth,
    'pageHeight': this.pageHeight,
    'marginTop': this.marginTop,
    'marginRight': this.marginRight,
    'marginBottom': this.marginBottom,
    'marginLeft': this.marginLeft,
    'background': this.background,
  });

  CreatePdfIntentCopyWith get copyWith => _CreatePdfIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is CreatePdfIntent &&
        this.webViewId == other.webViewId &&
        this.pageWidth == other.pageWidth &&
        this.pageHeight == other.pageHeight &&
        this.marginTop == other.marginTop &&
        this.marginRight == other.marginRight &&
        this.marginBottom == other.marginBottom &&
        this.marginLeft == other.marginLeft &&
        this.background == other.background;
  }

  @override
  int get hashCode => Object.hashAll([
    webViewId,
    pageWidth,
    pageHeight,
    marginTop,
    marginRight,
    marginBottom,
    marginLeft,
    background,
  ]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CreatePdfIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CreatePdfIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<CreatePdfIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      pageWidthPointer => ZorphyLens<CreatePdfIntent, Object?>(
        path: pageWidthPointer,
        get: (root) => root.pageWidth,
        set: (root, value) => root.copyWith(pageWidth: value as double),
      ),
      pageHeightPointer => ZorphyLens<CreatePdfIntent, Object?>(
        path: pageHeightPointer,
        get: (root) => root.pageHeight,
        set: (root, value) => root.copyWith(pageHeight: value as double),
      ),
      marginTopPointer => ZorphyLens<CreatePdfIntent, Object?>(
        path: marginTopPointer,
        get: (root) => root.marginTop,
        set: (root, value) => root.copyWith(marginTop: value as double),
      ),
      marginRightPointer => ZorphyLens<CreatePdfIntent, Object?>(
        path: marginRightPointer,
        get: (root) => root.marginRight,
        set: (root, value) => root.copyWith(marginRight: value as double),
      ),
      marginBottomPointer => ZorphyLens<CreatePdfIntent, Object?>(
        path: marginBottomPointer,
        get: (root) => root.marginBottom,
        set: (root, value) => root.copyWith(marginBottom: value as double),
      ),
      marginLeftPointer => ZorphyLens<CreatePdfIntent, Object?>(
        path: marginLeftPointer,
        get: (root) => root.marginLeft,
        set: (root, value) => root.copyWith(marginLeft: value as double),
      ),
      backgroundPointer => ZorphyLens<CreatePdfIntent, Object?>(
        path: backgroundPointer,
        get: (root) => root.background,
        set: (root, value) => root.copyWith(background: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class CreatePdfIntentCopyWith {
  CreatePdfIntent call({
    String? webViewId,
    double? pageWidth,
    double? pageHeight,
    double? marginTop,
    double? marginRight,
    double? marginBottom,
    double? marginLeft,
    bool? background,
  });
}

final class _CreatePdfIntentCopyWith implements CreatePdfIntentCopyWith {
  const _CreatePdfIntentCopyWith(this._value);

  final CreatePdfIntent _value;

  @override
  CreatePdfIntent call({
    Object? webViewId,
    Object? pageWidth,
    Object? pageHeight,
    Object? marginTop,
    Object? marginRight,
    Object? marginBottom,
    Object? marginLeft,
    Object? background,
  }) {
    _value;
    return CreatePdfIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      pageWidth: pageWidth == null ? _value.pageWidth : pageWidth as double,
      pageHeight: pageHeight == null ? _value.pageHeight : pageHeight as double,
      marginTop: marginTop == null ? _value.marginTop : marginTop as double,
      marginRight: marginRight == null
          ? _value.marginRight
          : marginRight as double,
      marginBottom: marginBottom == null
          ? _value.marginBottom
          : marginBottom as double,
      marginLeft: marginLeft == null ? _value.marginLeft : marginLeft as double,
      background: background == null ? _value.background : background as bool,
    );
  }
}

class _CreatePdfIntentDescriptor
    implements ZorphyIntentDescriptor<CreatePdfIntent> {
  const _CreatePdfIntentDescriptor._();

  String get intentName => r'CreatePdfIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<CreatePdfIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<CreatePdfIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return CreatePdfIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class CreatePdfIntentMockData {
  CreatePdfIntentMockData._();

  static CreatePdfIntent single({int seed = 0, int depth = 0}) {
    return CreatePdfIntent(
      webViewId: 'webviewid-${seed}',
      pageWidth: (seed % 97 + 735).toDouble() + 0.5,
      pageHeight: (seed % 97 + 14).toDouble() + 0.5,
      marginTop: (seed % 97 + 15).toDouble() + 0.5,
      marginRight: (seed % 97 + 318).toDouble() + 0.5,
      marginBottom: (seed % 97 + 337).toDouble() + 0.5,
      marginLeft: (seed % 97 + 333).toDouble() + 0.5,
      background: seed.isEven,
    );
  }

  static CreatePdfIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CreatePdfIntent> list({int count = 10}) {
    return List<CreatePdfIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class CreatePdfIntentWireFixtures {
  CreatePdfIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return CreatePdfIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('pageWidth'));
    maps.add(Map<String, Object?>.of(base)..['pageWidth'] = 'not-a-number');
    maps.add(Map<String, Object?>.of(base)..remove('pageHeight'));
    maps.add(Map<String, Object?>.of(base)..['pageHeight'] = 'not-a-number');
    maps.add(Map<String, Object?>.of(base)..remove('marginTop'));
    maps.add(Map<String, Object?>.of(base)..['marginTop'] = 'not-a-number');
    maps.add(Map<String, Object?>.of(base)..remove('marginRight'));
    maps.add(Map<String, Object?>.of(base)..['marginRight'] = 'not-a-number');
    maps.add(Map<String, Object?>.of(base)..remove('marginBottom'));
    maps.add(Map<String, Object?>.of(base)..['marginBottom'] = 'not-a-number');
    maps.add(Map<String, Object?>.of(base)..remove('marginLeft'));
    maps.add(Map<String, Object?>.of(base)..['marginLeft'] = 'not-a-number');
    maps.add(Map<String, Object?>.of(base)..remove('background'));
    maps.add(Map<String, Object?>.of(base)..['background'] = 'not-a-bool');
    return maps;
  }
}

final class CreatePdfIntentWireCodecs {
  CreatePdfIntentWireCodecs._();

  static final ZorphyWireCodecTable<CreatePdfIntent> table =
      ZorphyWireCodecTable<CreatePdfIntent>(
        <ZorphyWireCodecEntry<CreatePdfIntent>>[
          ZorphyWireCodecEntry<CreatePdfIntent>(
            typeName: 'create_pdf_intent',
            matches: (Object? value) => value is CreatePdfIntent,
            encode: (CreatePdfIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                CreatePdfIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}

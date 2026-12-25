// dart format width=80
part of 'print_page_intent.dart';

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

/// Typed lenses over [PrintPageIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrintPageIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrintPageIntentLenses {
  const PrintPageIntentLenses();

  ZorphyLens<PrintPageIntent, String> get webViewId =>
      const ZorphyLens<PrintPageIntent, String>(
        path: PrintPageIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(PrintPageIntent root) => root.webViewId;

  static PrintPageIntent _setWebViewId(PrintPageIntent root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<PrintPageIntent, String> get jobName =>
      const ZorphyLens<PrintPageIntent, String>(
        path: PrintPageIntent.jobNamePointer,
        get: _getJobName,
        set: _setJobName,
      );

  static String _getJobName(PrintPageIntent root) => root.jobName;

  static PrintPageIntent _setJobName(PrintPageIntent root, String value) =>
      root.copyWith(jobName: value);

  ZorphyLens<PrintPageIntent, String?> get frameName =>
      const ZorphyLens<PrintPageIntent, String?>(
        path: PrintPageIntent.frameNamePointer,
        get: _getFrameName,
        set: _setFrameName,
      );

  static String? _getFrameName(PrintPageIntent root) => root.frameName;

  static PrintPageIntent _setFrameName(PrintPageIntent root, String? value) =>
      root.copyWith(frameName: value);

  ZorphyLens<PrintPageIntent, double> get pageWidth =>
      const ZorphyLens<PrintPageIntent, double>(
        path: PrintPageIntent.pageWidthPointer,
        get: _getPageWidth,
        set: _setPageWidth,
      );

  static double _getPageWidth(PrintPageIntent root) => root.pageWidth;

  static PrintPageIntent _setPageWidth(PrintPageIntent root, double value) =>
      root.copyWith(pageWidth: value);

  ZorphyLens<PrintPageIntent, double> get pageHeight =>
      const ZorphyLens<PrintPageIntent, double>(
        path: PrintPageIntent.pageHeightPointer,
        get: _getPageHeight,
        set: _setPageHeight,
      );

  static double _getPageHeight(PrintPageIntent root) => root.pageHeight;

  static PrintPageIntent _setPageHeight(PrintPageIntent root, double value) =>
      root.copyWith(pageHeight: value);

  ZorphyLens<PrintPageIntent, double> get marginTop =>
      const ZorphyLens<PrintPageIntent, double>(
        path: PrintPageIntent.marginTopPointer,
        get: _getMarginTop,
        set: _setMarginTop,
      );

  static double _getMarginTop(PrintPageIntent root) => root.marginTop;

  static PrintPageIntent _setMarginTop(PrintPageIntent root, double value) =>
      root.copyWith(marginTop: value);

  ZorphyLens<PrintPageIntent, double> get marginRight =>
      const ZorphyLens<PrintPageIntent, double>(
        path: PrintPageIntent.marginRightPointer,
        get: _getMarginRight,
        set: _setMarginRight,
      );

  static double _getMarginRight(PrintPageIntent root) => root.marginRight;

  static PrintPageIntent _setMarginRight(PrintPageIntent root, double value) =>
      root.copyWith(marginRight: value);

  ZorphyLens<PrintPageIntent, double> get marginBottom =>
      const ZorphyLens<PrintPageIntent, double>(
        path: PrintPageIntent.marginBottomPointer,
        get: _getMarginBottom,
        set: _setMarginBottom,
      );

  static double _getMarginBottom(PrintPageIntent root) => root.marginBottom;

  static PrintPageIntent _setMarginBottom(PrintPageIntent root, double value) =>
      root.copyWith(marginBottom: value);

  ZorphyLens<PrintPageIntent, double> get marginLeft =>
      const ZorphyLens<PrintPageIntent, double>(
        path: PrintPageIntent.marginLeftPointer,
        get: _getMarginLeft,
        set: _setMarginLeft,
      );

  static double _getMarginLeft(PrintPageIntent root) => root.marginLeft;

  static PrintPageIntent _setMarginLeft(PrintPageIntent root, double value) =>
      root.copyWith(marginLeft: value);

  ZorphyLens<PrintPageIntent, bool> get background =>
      const ZorphyLens<PrintPageIntent, bool>(
        path: PrintPageIntent.backgroundPointer,
        get: _getBackground,
        set: _setBackground,
      );

  static bool _getBackground(PrintPageIntent root) => root.background;

  static PrintPageIntent _setBackground(PrintPageIntent root, bool value) =>
      root.copyWith(background: value);

  ZorphyLens<PrintPageIntent, int> get copies =>
      const ZorphyLens<PrintPageIntent, int>(
        path: PrintPageIntent.copiesPointer,
        get: _getCopies,
        set: _setCopies,
      );

  static int _getCopies(PrintPageIntent root) => root.copies;

  static PrintPageIntent _setCopies(PrintPageIntent root, int value) =>
      root.copyWith(copies: value);
}

final class PrintPageIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  PrintPageIntent({
    required this.webViewId,
    required this.jobName,
    this.frameName,
    required this.pageWidth,
    required this.pageHeight,
    required this.marginTop,
    required this.marginRight,
    required this.marginBottom,
    required this.marginLeft,
    required this.background,
    required this.copies,
  });

  final String webViewId;

  final String jobName;

  final String? frameName;

  final double pageWidth;

  final double pageHeight;

  final double marginTop;

  final double marginRight;

  final double marginBottom;

  final double marginLeft;

  final bool background;

  final int copies;

  static const ZorphyIntentDescriptor<PrintPageIntent> descriptor =
      _PrintPageIntentDescriptor._();

  static const PrintPageIntentLenses lenses = PrintPageIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String jobNamePointer = '/jobName';

  static const String frameNamePointer = '/frameName';

  static const String pageWidthPointer = '/pageWidth';

  static const String pageHeightPointer = '/pageHeight';

  static const String marginTopPointer = '/marginTop';

  static const String marginRightPointer = '/marginRight';

  static const String marginBottomPointer = '/marginBottom';

  static const String marginLeftPointer = '/marginLeft';

  static const String backgroundPointer = '/background';

  static const String copiesPointer = '/copies';

  static ZorphyBoundaryResult<PrintPageIntent> fromWire(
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
      return BoundaryErr<PrintPageIntent>(
        targetType: 'PrintPageIntent',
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
    if (tag != 'print_page_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'print_page_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'jobName',
          'frameName',
          'pageWidth',
          'pageHeight',
          'marginTop',
          'marginRight',
          'marginBottom',
          'marginLeft',
          'background',
          'copies',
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
    final Object? raw_jobName = rawMap['jobName'];
    final String? _jobName = _boundaryAs<String>(
      raw_jobName,
      '/jobName',
      violations,
    );
    final Object? raw_frameName = rawMap['frameName'];
    String? _frameName;
    if (raw_frameName != null) {
      _frameName = _boundaryAs<String>(raw_frameName, '/frameName', violations);
    }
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
    final Object? raw_copies = rawMap['copies'];
    final int? _copies = _boundaryAs<int>(raw_copies, '/copies', violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintPageIntent>(
        targetType: 'PrintPageIntent',
        violations: violations,
      );
    }
    return BoundaryOk<PrintPageIntent>(
      PrintPageIntent(
        webViewId: _webViewId!,
        jobName: _jobName!,
        frameName: _frameName,
        pageWidth: _pageWidth!,
        pageHeight: _pageHeight!,
        marginTop: _marginTop!,
        marginRight: _marginRight!,
        marginBottom: _marginBottom!,
        marginLeft: _marginLeft!,
        background: _background!,
        copies: _copies!,
      ),
    );
  }

  String get intentName => r'PrintPageIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'print_page_intent',
      'webViewId': this.webViewId,
      'jobName': this.jobName,
      'frameName': (() {
        final _frameName = this.frameName;
        return _frameName == null ? null : _frameName;
      })(),
      'pageWidth': this.pageWidth,
      'pageHeight': this.pageHeight,
      'marginTop': this.marginTop,
      'marginRight': this.marginRight,
      'marginBottom': this.marginBottom,
      'marginLeft': this.marginLeft,
      'background': this.background,
      'copies': this.copies,
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'jobName': this.jobName,
    'frameName': (() {
      final _frameName = this.frameName;
      return _frameName == null ? null : _frameName;
    })(),
    'pageWidth': this.pageWidth,
    'pageHeight': this.pageHeight,
    'marginTop': this.marginTop,
    'marginRight': this.marginRight,
    'marginBottom': this.marginBottom,
    'marginLeft': this.marginLeft,
    'background': this.background,
    'copies': this.copies,
  });

  PrintPageIntentCopyWith get copyWith => _PrintPageIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is PrintPageIntent &&
        this.webViewId == other.webViewId &&
        this.jobName == other.jobName &&
        this.frameName == other.frameName &&
        this.pageWidth == other.pageWidth &&
        this.pageHeight == other.pageHeight &&
        this.marginTop == other.marginTop &&
        this.marginRight == other.marginRight &&
        this.marginBottom == other.marginBottom &&
        this.marginLeft == other.marginLeft &&
        this.background == other.background &&
        this.copies == other.copies;
  }

  @override
  int get hashCode => Object.hashAll([
    webViewId,
    jobName,
    frameName,
    pageWidth,
    pageHeight,
    marginTop,
    marginRight,
    marginBottom,
    marginLeft,
    background,
    copies,
  ]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintPageIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintPageIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<PrintPageIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      jobNamePointer => ZorphyLens<PrintPageIntent, Object?>(
        path: jobNamePointer,
        get: (root) => root.jobName,
        set: (root, value) => root.copyWith(jobName: value as String),
      ),
      frameNamePointer => ZorphyLens<PrintPageIntent, Object?>(
        path: frameNamePointer,
        get: (root) => root.frameName,
        set: (root, value) => root.copyWith(frameName: value as String?),
      ),
      pageWidthPointer => ZorphyLens<PrintPageIntent, Object?>(
        path: pageWidthPointer,
        get: (root) => root.pageWidth,
        set: (root, value) => root.copyWith(pageWidth: value as double),
      ),
      pageHeightPointer => ZorphyLens<PrintPageIntent, Object?>(
        path: pageHeightPointer,
        get: (root) => root.pageHeight,
        set: (root, value) => root.copyWith(pageHeight: value as double),
      ),
      marginTopPointer => ZorphyLens<PrintPageIntent, Object?>(
        path: marginTopPointer,
        get: (root) => root.marginTop,
        set: (root, value) => root.copyWith(marginTop: value as double),
      ),
      marginRightPointer => ZorphyLens<PrintPageIntent, Object?>(
        path: marginRightPointer,
        get: (root) => root.marginRight,
        set: (root, value) => root.copyWith(marginRight: value as double),
      ),
      marginBottomPointer => ZorphyLens<PrintPageIntent, Object?>(
        path: marginBottomPointer,
        get: (root) => root.marginBottom,
        set: (root, value) => root.copyWith(marginBottom: value as double),
      ),
      marginLeftPointer => ZorphyLens<PrintPageIntent, Object?>(
        path: marginLeftPointer,
        get: (root) => root.marginLeft,
        set: (root, value) => root.copyWith(marginLeft: value as double),
      ),
      backgroundPointer => ZorphyLens<PrintPageIntent, Object?>(
        path: backgroundPointer,
        get: (root) => root.background,
        set: (root, value) => root.copyWith(background: value as bool),
      ),
      copiesPointer => ZorphyLens<PrintPageIntent, Object?>(
        path: copiesPointer,
        get: (root) => root.copies,
        set: (root, value) => root.copyWith(copies: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class PrintPageIntentCopyWith {
  PrintPageIntent call({
    String? webViewId,
    String? jobName,
    String? frameName,
    double? pageWidth,
    double? pageHeight,
    double? marginTop,
    double? marginRight,
    double? marginBottom,
    double? marginLeft,
    bool? background,
    int? copies,
  });
}

final class _PrintPageIntentCopyWith implements PrintPageIntentCopyWith {
  const _PrintPageIntentCopyWith(this._value);

  final PrintPageIntent _value;

  @override
  PrintPageIntent call({
    Object? webViewId,
    Object? jobName,
    Object? frameName = _sentinel,
    Object? pageWidth,
    Object? pageHeight,
    Object? marginTop,
    Object? marginRight,
    Object? marginBottom,
    Object? marginLeft,
    Object? background,
    Object? copies,
  }) {
    _value;
    return PrintPageIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      jobName: jobName == null ? _value.jobName : jobName as String,
      frameName: _zorphyCopyWithIdentical(frameName, _sentinel)
          ? _value.frameName
          : frameName as String?,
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
      copies: copies == null ? _value.copies : copies as int,
    );
  }
}

class _PrintPageIntentDescriptor
    implements ZorphyIntentDescriptor<PrintPageIntent> {
  const _PrintPageIntentDescriptor._();

  String get intentName => r'PrintPageIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<PrintPageIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<PrintPageIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return PrintPageIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class PrintPageIntentMockData {
  PrintPageIntentMockData._();

  static PrintPageIntent single({int seed = 0, int depth = 0}) {
    return PrintPageIntent(
      webViewId: 'webviewid-${seed}',
      jobName: 'jobname-${seed}',
      frameName: 'framename-${seed}',
      pageWidth: (seed % 97 + 735).toDouble() + 0.5,
      pageHeight: (seed % 97 + 14).toDouble() + 0.5,
      marginTop: (seed % 97 + 15).toDouble() + 0.5,
      marginRight: (seed % 97 + 318).toDouble() + 0.5,
      marginBottom: (seed % 97 + 337).toDouble() + 0.5,
      marginLeft: (seed % 97 + 333).toDouble() + 0.5,
      background: seed.isEven,
      copies: seed % 97 + 523,
    );
  }

  static PrintPageIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintPageIntent> list({int count = 10}) {
    return List<PrintPageIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class PrintPageIntentWireFixtures {
  PrintPageIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return PrintPageIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('jobName'));
    maps.add(Map<String, Object?>.of(base)..['jobName'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['frameName'] = 12345);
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
    maps.add(Map<String, Object?>.of(base)..remove('copies'));
    maps.add(Map<String, Object?>.of(base)..['copies'] = 'not-an-int');
    return maps;
  }
}

final class PrintPageIntentWireCodecs {
  PrintPageIntentWireCodecs._();

  static final ZorphyWireCodecTable<PrintPageIntent> table =
      ZorphyWireCodecTable<PrintPageIntent>(
        <ZorphyWireCodecEntry<PrintPageIntent>>[
          ZorphyWireCodecEntry<PrintPageIntent>(
            typeName: 'print_page_intent',
            matches: (Object? value) => value is PrintPageIntent,
            encode: (PrintPageIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                PrintPageIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}

// dart format width=80
part of 'print_page_intent.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

T? _boundaryAs<T>(Object? value, String path, List<FieldViolation> violations) {
  if (value is T) return value;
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
  if (value is double) return value;
  if (value is num) return value.toDouble();
  violations.add(
    FieldViolation(
      path: path,
      expected: 'double',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

class PrintPageIntent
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
    this.requestNonce,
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

  final String? requestNonce;

  static const ZorphyIntentDescriptor<PrintPageIntent> descriptor =
      _PrintPageIntentDescriptor._();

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
          'requestNonce',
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
    final Object? raw_requestNonce = rawMap['requestNonce'];
    String? _requestNonce;
    if (raw_requestNonce != null) {
      _requestNonce = _boundaryAs<String>(
        raw_requestNonce,
        '/requestNonce',
        violations,
      );
    }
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
        requestNonce: _requestNonce,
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
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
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
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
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
      requestNonce: 'requestnonce-${seed}',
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
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}

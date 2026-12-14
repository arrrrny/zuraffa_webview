// dart format width=80
part of 'create_pdf_intent.dart';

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

class CreatePdfIntent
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
    this.requestNonce,
  });

  final String webViewId;

  final double pageWidth;

  final double pageHeight;

  final double marginTop;

  final double marginRight;

  final double marginBottom;

  final double marginLeft;

  final bool background;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<CreatePdfIntent> descriptor =
      _CreatePdfIntentDescriptor._();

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
        requestNonce: _requestNonce,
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
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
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
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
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
      requestNonce: 'requestnonce-${seed}',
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
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}

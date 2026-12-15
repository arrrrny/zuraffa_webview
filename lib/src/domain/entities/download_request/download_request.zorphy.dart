// dart format width=80
part of 'download_request.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class DownloadRequest
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const DownloadRequest.fromTrusted({
    required this.url,
    required this.mimeType,
    required this.filename,
    required this.disposition,
  });

  final String url;

  final String mimeType;

  final String filename;

  final String disposition;

  static const DownloadRequestLenses lenses = DownloadRequestLenses();

  static const String urlPointer = '/url';

  static const String mimeTypePointer = '/mimeType';

  static const String filenamePointer = '/filename';

  static const String dispositionPointer = '/disposition';

  DownloadRequestCopyWith get copyWith => _DownloadRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DownloadRequest &&
        this.url == other.url &&
        this.mimeType == other.mimeType &&
        this.filename == other.filename &&
        this.disposition == other.disposition;
  }

  @override
  int get hashCode => Object.hashAll([url, mimeType, filename, disposition]);

  @override
  String toString() =>
      'DownloadRequest(url: ${url}, mimeType: ${mimeType}, filename: ${filename}, disposition: ${disposition})';

  static ZorphyBoundaryResult<DownloadRequest> fromWire(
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
      return BoundaryErr<DownloadRequest>(
        targetType: 'DownloadRequest',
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
          'mimeType',
          'filename',
          'disposition',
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
    final String? _url = _boundaryAs<String>(raw_url, urlPointer, violations);
    final Object? raw_mimeType = rawMap['mimeType'];
    final String? _mimeType = _boundaryAs<String>(
      raw_mimeType,
      mimeTypePointer,
      violations,
    );
    final Object? raw_filename = rawMap['filename'];
    final String? _filename = _boundaryAs<String>(
      raw_filename,
      filenamePointer,
      violations,
    );
    final Object? raw_disposition = rawMap['disposition'];
    final String? _disposition = _boundaryAs<String>(
      raw_disposition,
      dispositionPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<DownloadRequest>(
        targetType: 'DownloadRequest',
        violations: violations,
      );
    }
    return BoundaryOk<DownloadRequest>(
      DownloadRequest.fromTrusted(
        url: _url!,
        mimeType: _mimeType!,
        filename: _filename!,
        disposition: _disposition!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding DownloadRequest',
      );
    }
    final map = <String, Object?>{};
    map['url'] = this.url;
    map['mimeType'] = this.mimeType;
    map['filename'] = this.filename;
    map['disposition'] = this.disposition;
    return map;
  }

  static ZorphyBoundaryResult<DownloadRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return DownloadRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [DownloadRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<DownloadRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      urlPointer => ZorphyLens<DownloadRequest, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as String),
      ),
      mimeTypePointer => ZorphyLens<DownloadRequest, Object?>(
        path: mimeTypePointer,
        get: (root) => root.mimeType,
        set: (root, value) => root.copyWith(mimeType: value as String),
      ),
      filenamePointer => ZorphyLens<DownloadRequest, Object?>(
        path: filenamePointer,
        get: (root) => root.filename,
        set: (root, value) => root.copyWith(filename: value as String),
      ),
      dispositionPointer => ZorphyLens<DownloadRequest, Object?>(
        path: dispositionPointer,
        get: (root) => root.disposition,
        set: (root, value) => root.copyWith(disposition: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class DownloadRequestCopyWith {
  DownloadRequest call({
    String? url,
    String? mimeType,
    String? filename,
    String? disposition,
  });
}

final class _DownloadRequestCopyWith implements DownloadRequestCopyWith {
  const _DownloadRequestCopyWith(this._value);

  final DownloadRequest _value;

  @override
  DownloadRequest call({
    Object? url,
    Object? mimeType,
    Object? filename,
    Object? disposition,
  }) {
    _value;
    return DownloadRequest.fromTrusted(
      url: url == null ? _value.url : url as String,
      mimeType: mimeType == null ? _value.mimeType : mimeType as String,
      filename: filename == null ? _value.filename : filename as String,
      disposition: disposition == null
          ? _value.disposition
          : disposition as String,
    );
  }
}

class DownloadRequestMockData {
  DownloadRequestMockData._();

  static DownloadRequest single({int seed = 0, int depth = 0}) {
    return DownloadRequest.fromTrusted(
      url: 'url-${seed}',
      mimeType: 'mimetype-${seed}',
      filename: 'filename-${seed}',
      disposition: 'disposition-${seed}',
    );
  }

  static DownloadRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<DownloadRequest> list({int count = 10}) {
    return List<DownloadRequest>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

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

/// Typed lenses over [DownloadRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `DownloadRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class DownloadRequestLenses {
  const DownloadRequestLenses();

  ZorphyLens<DownloadRequest, String> get url =>
      const ZorphyLens<DownloadRequest, String>(
        path: DownloadRequest.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static String _getUrl(DownloadRequest root) => root.url;

  static DownloadRequest _setUrl(DownloadRequest root, String value) =>
      root.copyWith(url: value);

  ZorphyLens<DownloadRequest, String> get mimeType =>
      const ZorphyLens<DownloadRequest, String>(
        path: DownloadRequest.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static String _getMimeType(DownloadRequest root) => root.mimeType;

  static DownloadRequest _setMimeType(DownloadRequest root, String value) =>
      root.copyWith(mimeType: value);

  ZorphyLens<DownloadRequest, String> get filename =>
      const ZorphyLens<DownloadRequest, String>(
        path: DownloadRequest.filenamePointer,
        get: _getFilename,
        set: _setFilename,
      );

  static String _getFilename(DownloadRequest root) => root.filename;

  static DownloadRequest _setFilename(DownloadRequest root, String value) =>
      root.copyWith(filename: value);

  ZorphyLens<DownloadRequest, String> get disposition =>
      const ZorphyLens<DownloadRequest, String>(
        path: DownloadRequest.dispositionPointer,
        get: _getDisposition,
        set: _setDisposition,
      );

  static String _getDisposition(DownloadRequest root) => root.disposition;

  static DownloadRequest _setDisposition(DownloadRequest root, String value) =>
      root.copyWith(disposition: value);
}

/// Typed field descriptors over [DownloadRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `DownloadRequestFields.all`.
abstract final class DownloadRequestFields {
  static const ZorphyField<DownloadRequest, String> url =
      ZorphyField<DownloadRequest, String>(
        name: 'url',
        jsonKey: 'url',
        pointer: DownloadRequest.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static const ZorphyField<DownloadRequest, String> mimeType =
      ZorphyField<DownloadRequest, String>(
        name: 'mimeType',
        jsonKey: 'mimeType',
        pointer: DownloadRequest.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static const ZorphyField<DownloadRequest, String> filename =
      ZorphyField<DownloadRequest, String>(
        name: 'filename',
        jsonKey: 'filename',
        pointer: DownloadRequest.filenamePointer,
        get: _getFilename,
        set: _setFilename,
      );

  static const ZorphyField<DownloadRequest, String> disposition =
      ZorphyField<DownloadRequest, String>(
        name: 'disposition',
        jsonKey: 'disposition',
        pointer: DownloadRequest.dispositionPointer,
        get: _getDisposition,
        set: _setDisposition,
      );

  static final List<ZorphyField<DownloadRequest, Object?>> all =
      List.unmodifiable([
        url.asObject,
        mimeType.asObject,
        filename.asObject,
        disposition.asObject,
      ]);

  static String _getUrl(DownloadRequest root) => root.url;

  static DownloadRequest _setUrl(DownloadRequest root, String value) =>
      root.copyWith(url: value);

  static String _getMimeType(DownloadRequest root) => root.mimeType;

  static DownloadRequest _setMimeType(DownloadRequest root, String value) =>
      root.copyWith(mimeType: value);

  static String _getFilename(DownloadRequest root) => root.filename;

  static DownloadRequest _setFilename(DownloadRequest root, String value) =>
      root.copyWith(filename: value);

  static String _getDisposition(DownloadRequest root) => root.disposition;

  static DownloadRequest _setDisposition(DownloadRequest root, String value) =>
      root.copyWith(disposition: value);
}

// dart format width=80
part of 'download_request.dart';

// ignore_for_file: type=lint
typedef DownloadRequestKey = ({String url, String filename});

final class DownloadRequest
    implements
        ZorphyEntityBase<DownloadRequestKey>,
        ZorphyBoundedWireEncodable {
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

  static const ZorphyCompositeKeyDescriptor<DownloadRequest, DownloadRequestKey>
  descriptor = _DownloadRequestDescriptor._();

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

  DownloadRequestKey get principalKey => (url: url, filename: filename);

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
    } else if (persistedVersion > 2) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 2',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 2) {
      rawMap = migrateDownloadRequestWire(rawMap, persistedVersion);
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
    map['schemaVersion'] = 2;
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

final class DownloadRequestPatch implements ZorphyPatch<DownloadRequest> {
  DownloadRequestPatch({
    PatchValue<String> url = const PatchValue.unchanged(),
    PatchValue<String> mimeType = const PatchValue.unchanged(),
    PatchValue<String> filename = const PatchValue.unchanged(),
    PatchValue<String> disposition = const PatchValue.unchanged(),
  }) : url = url,
       mimeType = mimeType,
       filename = filename,
       disposition = disposition;

  final PatchValue<String> url;

  final PatchValue<String> mimeType;

  final PatchValue<String> filename;

  final PatchValue<String> disposition;

  DownloadRequestPatch withUrl(String value) {
    return DownloadRequestPatch(
      url: PatchValue.set(value),
      mimeType: this.mimeType,
      filename: this.filename,
      disposition: this.disposition,
    );
  }

  DownloadRequestPatch withMimeType(String value) {
    return DownloadRequestPatch(
      url: this.url,
      mimeType: PatchValue.set(value),
      filename: this.filename,
      disposition: this.disposition,
    );
  }

  DownloadRequestPatch withFilename(String value) {
    return DownloadRequestPatch(
      url: this.url,
      mimeType: this.mimeType,
      filename: PatchValue.set(value),
      disposition: this.disposition,
    );
  }

  DownloadRequestPatch withDisposition(String value) {
    return DownloadRequestPatch(
      url: this.url,
      mimeType: this.mimeType,
      filename: this.filename,
      disposition: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return url.isUnchanged &&
        mimeType.isUnchanged &&
        filename.isUnchanged &&
        disposition.isUnchanged;
  }

  @override
  bool get isNotEmpty {
    return !isEmpty;
  }

  @override
  Set<String> get changedPaths {
    final paths = <String>{};
    for (final pointer in this.url.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? DownloadRequest.urlPointer
            : '${DownloadRequest.urlPointer}$pointer',
      );
    }
    for (final pointer in this.mimeType.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? DownloadRequest.mimeTypePointer
            : '${DownloadRequest.mimeTypePointer}$pointer',
      );
    }
    for (final pointer in this.filename.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? DownloadRequest.filenamePointer
            : '${DownloadRequest.filenamePointer}$pointer',
      );
    }
    for (final pointer in this.disposition.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? DownloadRequest.dispositionPointer
            : '${DownloadRequest.dispositionPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  DownloadRequest apply(covariant DownloadRequest target) {
    if (isEmpty) return target;
    return target.copyWith(
      url: this.url.isUnchanged ? target.url : this.url.valueOrNull,
      mimeType: this.mimeType.isUnchanged
          ? target.mimeType
          : this.mimeType.valueOrNull,
      filename: this.filename.isUnchanged
          ? target.filename
          : this.filename.valueOrNull,
      disposition: this.disposition.isUnchanged
          ? target.disposition
          : this.disposition.valueOrNull,
    );
  }

  @override
  DownloadRequestPatch compose(ZorphyPatch<DownloadRequest> next) {
    if (next.isEmpty) return this;
    if (next is! DownloadRequestPatch) {
      throw ArgumentError.value(
        next,
        'next',
        'DownloadRequestPatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return DownloadRequestPatch(
      url: next.url.isUnchanged ? this.url : next.url,
      mimeType: next.mimeType.isUnchanged ? this.mimeType : next.mimeType,
      filename: next.filename.isUnchanged ? this.filename : next.filename,
      disposition: next.disposition.isUnchanged
          ? this.disposition
          : next.disposition,
    );
  }

  @override
  DownloadRequestPatch invert(DownloadRequest before) {
    return DownloadRequestPatch(
      url: this.url.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.url),
      mimeType: this.mimeType.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.mimeType),
      filename: this.filename.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.filename),
      disposition: this.disposition.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.disposition),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.url.isSet) wire['url'] = this.url.valueOrNull;
    if (this.mimeType.isSet) wire['mimeType'] = this.mimeType.valueOrNull;
    if (this.filename.isSet) wire['filename'] = this.filename.valueOrNull;
    if (this.disposition.isSet)
      wire['disposition'] = this.disposition.valueOrNull;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'DownloadRequest',
      'patchKind': 'DownloadRequest',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static DownloadRequestPatch diff(
    DownloadRequest previous,
    DownloadRequest next,
  ) {
    if (identical(previous, next)) return DownloadRequestPatch();
    final patch_url = previous.url != next.url
        ? PatchValue<String>.set(next.url)
        : const PatchValue<String>.unchanged();
    final patch_mimeType = previous.mimeType != next.mimeType
        ? PatchValue<String>.set(next.mimeType)
        : const PatchValue<String>.unchanged();
    final patch_filename = previous.filename != next.filename
        ? PatchValue<String>.set(next.filename)
        : const PatchValue<String>.unchanged();
    final patch_disposition = previous.disposition != next.disposition
        ? PatchValue<String>.set(next.disposition)
        : const PatchValue<String>.unchanged();
    return DownloadRequestPatch(
      url: patch_url,
      mimeType: patch_mimeType,
      filename: patch_filename,
      disposition: patch_disposition,
    );
  }

  static ZorphyBoundaryResult<DownloadRequestPatch> fromWire(
    Map<String, Object?> raw,
  ) {
    final violations = <FieldViolation>[];
    final ops = ZorphyPatchWire.opsOf(raw, '', violations);
    final prefix = ZorphyPatchWire.opsPathOf(raw);
    PatchValue<String>? urlValue;
    if (ops != null && ops.containsKey('url')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['url'],
        '$prefix/url',
        violations,
      );
      urlValue = (() {
        final urlDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/url',
          violations,
        );
        return urlDecoded == null ? null : PatchValue<String>.set(urlDecoded);
      })();
    }
    PatchValue<String>? mimeTypeValue;
    if (ops != null && ops.containsKey('mimeType')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['mimeType'],
        '$prefix/mimeType',
        violations,
      );
      mimeTypeValue = (() {
        final mimeTypeDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/mimeType',
          violations,
        );
        return mimeTypeDecoded == null
            ? null
            : PatchValue<String>.set(mimeTypeDecoded);
      })();
    }
    PatchValue<String>? filenameValue;
    if (ops != null && ops.containsKey('filename')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['filename'],
        '$prefix/filename',
        violations,
      );
      filenameValue = (() {
        final filenameDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/filename',
          violations,
        );
        return filenameDecoded == null
            ? null
            : PatchValue<String>.set(filenameDecoded);
      })();
    }
    PatchValue<String>? dispositionValue;
    if (ops != null && ops.containsKey('disposition')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['disposition'],
        '$prefix/disposition',
        violations,
      );
      dispositionValue = (() {
        final dispositionDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/disposition',
          violations,
        );
        return dispositionDecoded == null
            ? null
            : PatchValue<String>.set(dispositionDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<DownloadRequestPatch>(
        targetType: 'DownloadRequestPatch',
        violations: violations,
      );
    }
    return BoundaryOk<DownloadRequestPatch>(
      DownloadRequestPatch(
        url: urlValue ?? const PatchValue<String>.unchanged(),
        mimeType: mimeTypeValue ?? const PatchValue<String>.unchanged(),
        filename: filenameValue ?? const PatchValue<String>.unchanged(),
        disposition: dispositionValue ?? const PatchValue<String>.unchanged(),
      ),
    );
  }
}

class DownloadRequestMockData {
  DownloadRequestMockData._();

  static DownloadRequest single({
    int seed = 0,
    int depth = 0,
    DownloadRequestKey? key,
  }) {
    return DownloadRequest.fromTrusted(
      url: key != null ? key.url : 'https://example.com/url',
      mimeType: 'mimetype-${seed}',
      filename: key != null ? key.filename : 'filename-${seed}',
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

  static DownloadRequestPatch samplePatch() {
    var patch = DownloadRequestPatch();
    patch = patch.withUrl('https://example.com/url');
    patch = patch.withMimeType('mimetype-${0}');
    patch = patch.withFilename('filename-${0}');
    patch = patch.withDisposition('disposition-${0}');
    return patch;
  }
}

class DownloadRequestWireFixtures {
  DownloadRequestWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return DownloadRequestMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('url'));
    maps.add(Map<String, Object?>.of(base)..['url'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('mimeType'));
    maps.add(Map<String, Object?>.of(base)..['mimeType'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('filename'));
    maps.add(Map<String, Object?>.of(base)..['filename'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('disposition'));
    maps.add(Map<String, Object?>.of(base)..['disposition'] = 12345);
    return maps;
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

  static const DownloadRequestKeyField key = DownloadRequestKeyField();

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

/// The composite principal-key field of [DownloadRequest]
/// (zorphy#997).
final class DownloadRequestKeyField {
  const DownloadRequestKeyField();

  ZorphyFilter<DownloadRequest> equals({
    required String url,
    required String filename,
  }) {
    return ZorphyAnd<DownloadRequest>(<ZorphyFilter<DownloadRequest>>[
      DownloadRequestFields.url.equals(url),
      DownloadRequestFields.filename.equals(filename),
    ]);
  }

  ZorphyFilter<DownloadRequest> isIn(Iterable<DownloadRequestKey> keys) {
    return ZorphyOr<DownloadRequest>([
      for (final key in keys) equals(url: key.url, filename: key.filename),
    ]);
  }

  ZorphyKeySort<DownloadRequest> asc({bool nullsFirst = false}) {
    return ZorphyKeySort<DownloadRequest>(
      components: [
        DownloadRequestFields.url.asObject,
        DownloadRequestFields.filename.asObject,
      ],
      nullsFirst: nullsFirst,
    );
  }

  ZorphyKeySort<DownloadRequest> desc({bool nullsFirst = false}) {
    return ZorphyKeySort<DownloadRequest>(
      components: [
        DownloadRequestFields.url.asObject,
        DownloadRequestFields.filename.asObject,
      ],
      descending: true,
      nullsFirst: nullsFirst,
    );
  }
}

/// The reflection-free descriptor for [DownloadRequest] (issue #251).
final class _DownloadRequestDescriptor
    implements
        ZorphyCompositeKeyDescriptor<DownloadRequest, DownloadRequestKey>,
        ZorphyPatchWireDecodable<DownloadRequest>,
        ZorphyKeyMapDigestible<DownloadRequest>,
        ZorphyCompositeKeyDigestible<DownloadRequest, DownloadRequestKey> {
  const _DownloadRequestDescriptor._();

  String get typeName {
    return 'DownloadRequest';
  }

  int get schemaVersion {
    return 2;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return migrateDownloadRequestWire;
  }

  List<Field<DownloadRequest, Object?>> get principalKeyFields {
    return [
      Field<DownloadRequest, Object?>(
        'url',
        (entity) => entity.url,
        (entity, value) => entity.copyWith(url: value as String),
      ),
      Field<DownloadRequest, Object?>(
        'filename',
        (entity) => entity.filename,
        (entity, value) => entity.copyWith(filename: value as String),
      ),
    ];
  }

  Map<String, Object?> encodeKey(DownloadRequest entity) {
    return <String, Object?>{'url': entity.url, 'filename': entity.filename};
  }

  ZorphyBoundaryResult<void> validateKey(DownloadRequest entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'DownloadRequest',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(DownloadRequest entity) {
    return _keySegment('url', entity.url) +
        _keySegment('filename', entity.filename);
  }

  static String _keySegment(String field, Object? value) {
    final text = value == null ? '' : value.toString();
    final tag = value == null ? '~' : '=';
    return '${field.length}:$field^@$tag${text.length}:$text|';
  }

  String keyDigestOf(DownloadRequestKey key) {
    return _keySegment('url', key.url) + _keySegment('filename', key.filename);
  }

  Object? keyComponent(DownloadRequest entity, String field) {
    switch (field) {
      case 'url':
        return entity.url;
      case 'filename':
        return entity.filename;
    }
    return null;
  }

  ZorphyBoundaryResult<DownloadRequestKey> decodeKey(Map<String, Object?> key) {
    final violations = <FieldViolation>[];
    final c0 = key['url'];
    if (c0 is! String) {
      violations.add(
        FieldViolation(
          path: DownloadRequest.urlPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    final c1 = key['filename'];
    if (c1 is! String) {
      violations.add(
        FieldViolation(
          path: DownloadRequest.filenamePointer,
          expected: 'String',
          actual: c1 == null ? 'null' : c1.runtimeType.toString(),
          code: c1 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'DownloadRequest',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk((url: c0 as String, filename: c1 as String));
  }

  List<Field<DownloadRequest, Object?>> get fields {
    return [
      Field<DownloadRequest, Object?>(
        'url',
        (entity) => entity.url,
        (entity, value) => entity.copyWith(url: value as String),
      ),
      Field<DownloadRequest, Object?>(
        'mimeType',
        (entity) => entity.mimeType,
        (entity, value) => entity.copyWith(mimeType: value as String),
      ),
      Field<DownloadRequest, Object?>(
        'filename',
        (entity) => entity.filename,
        (entity, value) => entity.copyWith(filename: value as String),
      ),
      Field<DownloadRequest, Object?>(
        'disposition',
        (entity) => entity.disposition,
        (entity, value) => entity.copyWith(disposition: value as String),
      ),
    ];
  }

  List<ZorphyIndex<DownloadRequest>> get indexes {
    return const <ZorphyIndex<DownloadRequest>>[];
  }

  ZorphyPatch<DownloadRequest> diff(
    DownloadRequest previous,
    DownloadRequest next,
  ) {
    return DownloadRequestPatch.diff(previous, next);
  }

  DownloadRequest applyPatch(
    DownloadRequest entity,
    ZorphyPatch<DownloadRequest> patch,
  ) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(DownloadRequest entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<DownloadRequest> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return DownloadRequest.fromWire(raw, mode: mode);
  }

  ZorphyBoundaryResult<ZorphyPatch<DownloadRequest>> patchFromWire(
    Map<String, Object?> raw,
  ) {
    return DownloadRequestPatch.fromWire(raw)
        .fold<ZorphyBoundaryResult<ZorphyPatch<DownloadRequest>>>(
          (value) => BoundaryOk<ZorphyPatch<DownloadRequest>>(value),
          (error) => BoundaryErr<ZorphyPatch<DownloadRequest>>(
            targetType: error.targetType,
            violations: error.violations,
          ),
        );
  }

  ZorphyBoundaryResult<String> keyDigestFromMap(Map<String, Object?> key) {
    final decoded = decodeKey(key);
    return decoded.fold<ZorphyBoundaryResult<String>>(
      (value) => BoundaryOk<String>(
        _keySegment('url', value.url) + _keySegment('filename', value.filename),
      ),
      (error) => BoundaryErr<String>(
        targetType: error.targetType,
        violations: error.violations,
      ),
    );
  }

  Field<DownloadRequest, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(
    ZorphyPatch<DownloadRequest> a,
    ZorphyPatch<DownloadRequest> b,
  ) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<DownloadRequest> composePatches(
    ZorphyPatch<DownloadRequest> base,
    ZorphyPatch<DownloadRequest> next,
  ) {
    return base.compose(next);
  }
}

// dart format width=80
part of 'download_progress.dart';

// ignore_for_file: type=lint
final class DownloadProgress
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const DownloadProgress.fromTrusted({
    required this.downloadId,
    required this.receivedBytes,
    required this.totalBytes,
    required this.done,
  });

  final String downloadId;

  final int receivedBytes;

  final int totalBytes;

  final bool done;

  static const DownloadProgressLenses lenses = DownloadProgressLenses();

  static const ZorphyValueDescriptor<DownloadProgress> descriptor =
      _DownloadProgressDescriptor._();

  static const String downloadIdPointer = '/downloadId';

  static const String receivedBytesPointer = '/receivedBytes';

  static const String totalBytesPointer = '/totalBytes';

  static const String donePointer = '/done';

  DownloadProgressCopyWith get copyWith => _DownloadProgressCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DownloadProgress &&
        this.downloadId == other.downloadId &&
        this.receivedBytes == other.receivedBytes &&
        this.totalBytes == other.totalBytes &&
        this.done == other.done;
  }

  @override
  int get hashCode =>
      Object.hashAll([downloadId, receivedBytes, totalBytes, done]);

  @override
  String toString() =>
      'DownloadProgress(downloadId: ${downloadId}, receivedBytes: ${receivedBytes}, totalBytes: ${totalBytes}, done: ${done})';

  static ZorphyBoundaryResult<DownloadProgress> fromWire(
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
      return BoundaryErr<DownloadProgress>(
        targetType: 'DownloadProgress',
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
          'downloadId',
          'receivedBytes',
          'totalBytes',
          'done',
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
    final Object? raw_downloadId = rawMap['downloadId'];
    final String? _downloadId = _boundaryAs<String>(
      raw_downloadId,
      downloadIdPointer,
      violations,
    );
    final Object? raw_receivedBytes = rawMap['receivedBytes'];
    final int? _receivedBytes = _boundaryAs<int>(
      raw_receivedBytes,
      receivedBytesPointer,
      violations,
    );
    final Object? raw_totalBytes = rawMap['totalBytes'];
    final int? _totalBytes = _boundaryAs<int>(
      raw_totalBytes,
      totalBytesPointer,
      violations,
    );
    final Object? raw_done = rawMap['done'];
    final bool? _done = _boundaryAs<bool>(raw_done, donePointer, violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<DownloadProgress>(
        targetType: 'DownloadProgress',
        violations: violations,
      );
    }
    return BoundaryOk<DownloadProgress>(
      DownloadProgress.fromTrusted(
        downloadId: _downloadId!,
        receivedBytes: _receivedBytes!,
        totalBytes: _totalBytes!,
        done: _done!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding DownloadProgress',
      );
    }
    final map = <String, Object?>{};
    map['downloadId'] = this.downloadId;
    map['receivedBytes'] = this.receivedBytes;
    map['totalBytes'] = this.totalBytes;
    map['done'] = this.done;
    return map;
  }

  static ZorphyBoundaryResult<DownloadProgress> fromJson(
    Map<String, dynamic> json,
  ) {
    return DownloadProgress.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [DownloadProgress].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<DownloadProgress, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      downloadIdPointer => ZorphyLens<DownloadProgress, Object?>(
        path: downloadIdPointer,
        get: (root) => root.downloadId,
        set: (root, value) => root.copyWith(downloadId: value as String),
      ),
      receivedBytesPointer => ZorphyLens<DownloadProgress, Object?>(
        path: receivedBytesPointer,
        get: (root) => root.receivedBytes,
        set: (root, value) => root.copyWith(receivedBytes: value as int),
      ),
      totalBytesPointer => ZorphyLens<DownloadProgress, Object?>(
        path: totalBytesPointer,
        get: (root) => root.totalBytes,
        set: (root, value) => root.copyWith(totalBytes: value as int),
      ),
      donePointer => ZorphyLens<DownloadProgress, Object?>(
        path: donePointer,
        get: (root) => root.done,
        set: (root, value) => root.copyWith(done: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class DownloadProgressCopyWith {
  DownloadProgress call({
    String? downloadId,
    int? receivedBytes,
    int? totalBytes,
    bool? done,
  });
}

final class _DownloadProgressCopyWith implements DownloadProgressCopyWith {
  const _DownloadProgressCopyWith(this._value);

  final DownloadProgress _value;

  @override
  DownloadProgress call({
    Object? downloadId,
    Object? receivedBytes,
    Object? totalBytes,
    Object? done,
  }) {
    _value;
    return DownloadProgress.fromTrusted(
      downloadId: downloadId == null ? _value.downloadId : downloadId as String,
      receivedBytes: receivedBytes == null
          ? _value.receivedBytes
          : receivedBytes as int,
      totalBytes: totalBytes == null ? _value.totalBytes : totalBytes as int,
      done: done == null ? _value.done : done as bool,
    );
  }
}

class DownloadProgressMockData {
  DownloadProgressMockData._();

  static DownloadProgress single({int seed = 0, int depth = 0}) {
    return DownloadProgress.fromTrusted(
      downloadId: '77772835-0d5e-4336-81e3-0d5e33697777',
      receivedBytes: seed % 97 + 858,
      totalBytes: seed % 97 + 847,
      done: seed.isEven,
    );
  }

  static DownloadProgress? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<DownloadProgress> list({int count = 10}) {
    return List<DownloadProgress>.generate(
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

/// Typed lenses over [DownloadProgress] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `DownloadProgress.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class DownloadProgressLenses {
  const DownloadProgressLenses();

  ZorphyLens<DownloadProgress, String> get downloadId =>
      const ZorphyLens<DownloadProgress, String>(
        path: DownloadProgress.downloadIdPointer,
        get: _getDownloadId,
        set: _setDownloadId,
      );

  static String _getDownloadId(DownloadProgress root) => root.downloadId;

  static DownloadProgress _setDownloadId(DownloadProgress root, String value) =>
      root.copyWith(downloadId: value);

  ZorphyLens<DownloadProgress, int> get receivedBytes =>
      const ZorphyLens<DownloadProgress, int>(
        path: DownloadProgress.receivedBytesPointer,
        get: _getReceivedBytes,
        set: _setReceivedBytes,
      );

  static int _getReceivedBytes(DownloadProgress root) => root.receivedBytes;

  static DownloadProgress _setReceivedBytes(DownloadProgress root, int value) =>
      root.copyWith(receivedBytes: value);

  ZorphyLens<DownloadProgress, int> get totalBytes =>
      const ZorphyLens<DownloadProgress, int>(
        path: DownloadProgress.totalBytesPointer,
        get: _getTotalBytes,
        set: _setTotalBytes,
      );

  static int _getTotalBytes(DownloadProgress root) => root.totalBytes;

  static DownloadProgress _setTotalBytes(DownloadProgress root, int value) =>
      root.copyWith(totalBytes: value);

  ZorphyLens<DownloadProgress, bool> get done =>
      const ZorphyLens<DownloadProgress, bool>(
        path: DownloadProgress.donePointer,
        get: _getDone,
        set: _setDone,
      );

  static bool _getDone(DownloadProgress root) => root.done;

  static DownloadProgress _setDone(DownloadProgress root, bool value) =>
      root.copyWith(done: value);
}

/// Typed field descriptors over [DownloadProgress] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `DownloadProgressFields.all`.
abstract final class DownloadProgressFields {
  static const ZorphyField<DownloadProgress, String> downloadId =
      ZorphyField<DownloadProgress, String>(
        name: 'downloadId',
        jsonKey: 'downloadId',
        pointer: DownloadProgress.downloadIdPointer,
        get: _getDownloadId,
        set: _setDownloadId,
      );

  static const ZorphyField<DownloadProgress, int> receivedBytes =
      ZorphyField<DownloadProgress, int>(
        name: 'receivedBytes',
        jsonKey: 'receivedBytes',
        pointer: DownloadProgress.receivedBytesPointer,
        get: _getReceivedBytes,
        set: _setReceivedBytes,
      );

  static const ZorphyField<DownloadProgress, int> totalBytes =
      ZorphyField<DownloadProgress, int>(
        name: 'totalBytes',
        jsonKey: 'totalBytes',
        pointer: DownloadProgress.totalBytesPointer,
        get: _getTotalBytes,
        set: _setTotalBytes,
      );

  static const ZorphyField<DownloadProgress, bool> done =
      ZorphyField<DownloadProgress, bool>(
        name: 'done',
        jsonKey: 'done',
        pointer: DownloadProgress.donePointer,
        get: _getDone,
        set: _setDone,
      );

  static final List<ZorphyField<DownloadProgress, Object?>> all =
      List.unmodifiable([
        downloadId.asObject,
        receivedBytes.asObject,
        totalBytes.asObject,
        done.asObject,
      ]);

  static String _getDownloadId(DownloadProgress root) => root.downloadId;

  static DownloadProgress _setDownloadId(DownloadProgress root, String value) =>
      root.copyWith(downloadId: value);

  static int _getReceivedBytes(DownloadProgress root) => root.receivedBytes;

  static DownloadProgress _setReceivedBytes(DownloadProgress root, int value) =>
      root.copyWith(receivedBytes: value);

  static int _getTotalBytes(DownloadProgress root) => root.totalBytes;

  static DownloadProgress _setTotalBytes(DownloadProgress root, int value) =>
      root.copyWith(totalBytes: value);

  static bool _getDone(DownloadProgress root) => root.done;

  static DownloadProgress _setDone(DownloadProgress root, bool value) =>
      root.copyWith(done: value);
}

/// The reflection-free value descriptor for [DownloadProgress] (arrrrny/zorphy#1167).
final class _DownloadProgressDescriptor
    implements ZorphyValueDescriptor<DownloadProgress> {
  const _DownloadProgressDescriptor._();

  String get typeName {
    return 'DownloadProgress';
  }

  List<Field<DownloadProgress, Object?>> get fields {
    return [
      Field<DownloadProgress, Object?>(
        'downloadId',
        (entity) => entity.downloadId,
        (entity, value) => entity.copyWith(downloadId: value as String),
      ),
      Field<DownloadProgress, Object?>(
        'receivedBytes',
        (entity) => entity.receivedBytes,
        (entity, value) => entity.copyWith(receivedBytes: value as int),
      ),
      Field<DownloadProgress, Object?>(
        'totalBytes',
        (entity) => entity.totalBytes,
        (entity, value) => entity.copyWith(totalBytes: value as int),
      ),
      Field<DownloadProgress, Object?>(
        'done',
        (entity) => entity.done,
        (entity, value) => entity.copyWith(done: value as bool),
      ),
    ];
  }

  Map<String, Object?> toWire(DownloadProgress entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<DownloadProgress> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return DownloadProgress.fromWire(raw, mode: mode);
  }

  Field<DownloadProgress, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

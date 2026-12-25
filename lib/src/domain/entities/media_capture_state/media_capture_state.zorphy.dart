// dart format width=80
part of 'media_capture_state.dart';

// ignore_for_file: type=lint
sealed class MediaCaptureState
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const MediaCaptureState();

  static const String cameraPointer = '/camera';

  static const String microphonePointer = '/microphone';

  static const String codePointer = '/code';

  static const String messagePointer = '/message';

  static ZorphyBoundaryResult<MediaCaptureState> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'media_capture_started':
          return MediaCaptureStarted.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<MediaCaptureState>>(
            (value) => BoundaryOk<MediaCaptureState>(value),
            (error) => BoundaryErr<MediaCaptureState>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'media_capture_stopped':
          return MediaCaptureStopped.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<MediaCaptureState>>(
            (value) => BoundaryOk<MediaCaptureState>(value),
            (error) => BoundaryErr<MediaCaptureState>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'media_capture_failed':
          return MediaCaptureFailed.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<MediaCaptureState>>(
            (value) => BoundaryOk<MediaCaptureState>(value),
            (error) => BoundaryErr<MediaCaptureState>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<MediaCaptureState>(
      targetType: 'MediaCaptureState',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: media_capture_started, media_capture_stopped, media_capture_failed)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<MediaCaptureState> fromJson(
    Map<String, dynamic> json,
  ) {
    return MediaCaptureState.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [MediaCaptureState].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<MediaCaptureState, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      cameraPointer => ZorphyLens<MediaCaptureState, Object?>(
        path: cameraPointer,
        get: (root) => switch (root) {
          MediaCaptureStarted _node => _node.camera,
          MediaCaptureStopped _node => _node.camera,
          _ => null,
        },
        set: (root, value) => switch (root) {
          MediaCaptureStarted _node => _node.copyWith(camera: value as bool),
          MediaCaptureStopped _node => _node.copyWith(camera: value as bool),
          _ => root,
        },
      ),
      microphonePointer => ZorphyLens<MediaCaptureState, Object?>(
        path: microphonePointer,
        get: (root) => switch (root) {
          MediaCaptureStarted _node => _node.microphone,
          MediaCaptureStopped _node => _node.microphone,
          _ => null,
        },
        set: (root, value) => switch (root) {
          MediaCaptureStarted _node => _node.copyWith(
            microphone: value as bool,
          ),
          MediaCaptureStopped _node => _node.copyWith(
            microphone: value as bool,
          ),
          _ => root,
        },
      ),
      codePointer => ZorphyLens<MediaCaptureState, Object?>(
        path: codePointer,
        get: (root) => switch (root) {
          MediaCaptureFailed _node => _node.code,
          _ => null,
        },
        set: (root, value) => switch (root) {
          MediaCaptureFailed _node => _node.copyWith(code: value as String),
          _ => root,
        },
      ),
      messagePointer => ZorphyLens<MediaCaptureState, Object?>(
        path: messagePointer,
        get: (root) => switch (root) {
          MediaCaptureFailed _node => _node.message,
          _ => null,
        },
        set: (root, value) => switch (root) {
          MediaCaptureFailed _node => _node.copyWith(message: value as String),
          _ => root,
        },
      ),
      _ => null,
    };
  }
}

final class MediaCaptureStarted extends MediaCaptureState
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const MediaCaptureStarted.fromTrusted({
    required this.camera,
    required this.microphone,
  });

  final bool camera;

  final bool microphone;

  static const MediaCaptureStartedLenses lenses = MediaCaptureStartedLenses();

  static const String cameraPointer = '/camera';

  static const String microphonePointer = '/microphone';

  MediaCaptureStartedCopyWith get copyWith =>
      _MediaCaptureStartedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MediaCaptureStarted &&
        this.camera == other.camera &&
        this.microphone == other.microphone;
  }

  @override
  int get hashCode => Object.hashAll([camera, microphone]);

  @override
  String toString() =>
      'MediaCaptureStarted(camera: ${camera}, microphone: ${microphone})';

  static ZorphyBoundaryResult<MediaCaptureStarted> fromWire(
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
      return BoundaryErr<MediaCaptureStarted>(
        targetType: 'MediaCaptureStarted',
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
        if (!<String>{'camera', 'microphone', 'kind'}.contains(key)) {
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
    final Object? raw_camera = rawMap['camera'];
    final bool? _camera = _boundaryAs<bool>(
      raw_camera,
      cameraPointer,
      violations,
    );
    final Object? raw_microphone = rawMap['microphone'];
    final bool? _microphone = _boundaryAs<bool>(
      raw_microphone,
      microphonePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<MediaCaptureStarted>(
        targetType: 'MediaCaptureStarted',
        violations: violations,
      );
    }
    return BoundaryOk<MediaCaptureStarted>(
      MediaCaptureStarted.fromTrusted(
        camera: _camera!,
        microphone: _microphone!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding MediaCaptureStarted',
      );
    }
    final map = <String, Object?>{'kind': 'media_capture_started'};
    map['camera'] = this.camera;
    map['microphone'] = this.microphone;
    return map;
  }

  static ZorphyBoundaryResult<MediaCaptureStarted> fromJson(
    Map<String, dynamic> json,
  ) {
    return MediaCaptureStarted.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [MediaCaptureStarted].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<MediaCaptureStarted, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      cameraPointer => ZorphyLens<MediaCaptureStarted, Object?>(
        path: cameraPointer,
        get: (root) => root.camera,
        set: (root, value) => root.copyWith(camera: value as bool),
      ),
      microphonePointer => ZorphyLens<MediaCaptureStarted, Object?>(
        path: microphonePointer,
        get: (root) => root.microphone,
        set: (root, value) => root.copyWith(microphone: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class MediaCaptureStartedCopyWith {
  MediaCaptureStarted call({bool? camera, bool? microphone});
}

final class _MediaCaptureStartedCopyWith
    implements MediaCaptureStartedCopyWith {
  const _MediaCaptureStartedCopyWith(this._value);

  final MediaCaptureStarted _value;

  @override
  MediaCaptureStarted call({Object? camera, Object? microphone}) {
    _value;
    return MediaCaptureStarted.fromTrusted(
      camera: camera == null ? _value.camera : camera as bool,
      microphone: microphone == null ? _value.microphone : microphone as bool,
    );
  }
}

final class MediaCaptureStopped extends MediaCaptureState
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const MediaCaptureStopped.fromTrusted({
    required this.camera,
    required this.microphone,
  });

  final bool camera;

  final bool microphone;

  static const MediaCaptureStoppedLenses lenses = MediaCaptureStoppedLenses();

  static const String cameraPointer = '/camera';

  static const String microphonePointer = '/microphone';

  MediaCaptureStoppedCopyWith get copyWith =>
      _MediaCaptureStoppedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MediaCaptureStopped &&
        this.camera == other.camera &&
        this.microphone == other.microphone;
  }

  @override
  int get hashCode => Object.hashAll([camera, microphone]);

  @override
  String toString() =>
      'MediaCaptureStopped(camera: ${camera}, microphone: ${microphone})';

  static ZorphyBoundaryResult<MediaCaptureStopped> fromWire(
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
      return BoundaryErr<MediaCaptureStopped>(
        targetType: 'MediaCaptureStopped',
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
        if (!<String>{'camera', 'microphone', 'kind'}.contains(key)) {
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
    final Object? raw_camera = rawMap['camera'];
    final bool? _camera = _boundaryAs<bool>(
      raw_camera,
      cameraPointer,
      violations,
    );
    final Object? raw_microphone = rawMap['microphone'];
    final bool? _microphone = _boundaryAs<bool>(
      raw_microphone,
      microphonePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<MediaCaptureStopped>(
        targetType: 'MediaCaptureStopped',
        violations: violations,
      );
    }
    return BoundaryOk<MediaCaptureStopped>(
      MediaCaptureStopped.fromTrusted(
        camera: _camera!,
        microphone: _microphone!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding MediaCaptureStopped',
      );
    }
    final map = <String, Object?>{'kind': 'media_capture_stopped'};
    map['camera'] = this.camera;
    map['microphone'] = this.microphone;
    return map;
  }

  static ZorphyBoundaryResult<MediaCaptureStopped> fromJson(
    Map<String, dynamic> json,
  ) {
    return MediaCaptureStopped.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [MediaCaptureStopped].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<MediaCaptureStopped, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      cameraPointer => ZorphyLens<MediaCaptureStopped, Object?>(
        path: cameraPointer,
        get: (root) => root.camera,
        set: (root, value) => root.copyWith(camera: value as bool),
      ),
      microphonePointer => ZorphyLens<MediaCaptureStopped, Object?>(
        path: microphonePointer,
        get: (root) => root.microphone,
        set: (root, value) => root.copyWith(microphone: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class MediaCaptureStoppedCopyWith {
  MediaCaptureStopped call({bool? camera, bool? microphone});
}

final class _MediaCaptureStoppedCopyWith
    implements MediaCaptureStoppedCopyWith {
  const _MediaCaptureStoppedCopyWith(this._value);

  final MediaCaptureStopped _value;

  @override
  MediaCaptureStopped call({Object? camera, Object? microphone}) {
    _value;
    return MediaCaptureStopped.fromTrusted(
      camera: camera == null ? _value.camera : camera as bool,
      microphone: microphone == null ? _value.microphone : microphone as bool,
    );
  }
}

final class MediaCaptureFailed extends MediaCaptureState
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const MediaCaptureFailed.fromTrusted({
    required this.code,
    required this.message,
  });

  final String code;

  final String message;

  static const MediaCaptureFailedLenses lenses = MediaCaptureFailedLenses();

  static const String codePointer = '/code';

  static const String messagePointer = '/message';

  MediaCaptureFailedCopyWith get copyWith => _MediaCaptureFailedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MediaCaptureFailed &&
        this.code == other.code &&
        this.message == other.message;
  }

  @override
  int get hashCode => Object.hashAll([code, message]);

  @override
  String toString() => 'MediaCaptureFailed(code: ${code}, message: ${message})';

  static ZorphyBoundaryResult<MediaCaptureFailed> fromWire(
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
      return BoundaryErr<MediaCaptureFailed>(
        targetType: 'MediaCaptureFailed',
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
        if (!<String>{'code', 'message', 'kind'}.contains(key)) {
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
    final Object? raw_code = rawMap['code'];
    final String? _code = _boundaryAs<String>(
      raw_code,
      codePointer,
      violations,
    );
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<MediaCaptureFailed>(
        targetType: 'MediaCaptureFailed',
        violations: violations,
      );
    }
    return BoundaryOk<MediaCaptureFailed>(
      MediaCaptureFailed.fromTrusted(code: _code!, message: _message!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding MediaCaptureFailed',
      );
    }
    final map = <String, Object?>{'kind': 'media_capture_failed'};
    map['code'] = this.code;
    map['message'] = this.message;
    return map;
  }

  static ZorphyBoundaryResult<MediaCaptureFailed> fromJson(
    Map<String, dynamic> json,
  ) {
    return MediaCaptureFailed.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [MediaCaptureFailed].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<MediaCaptureFailed, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      codePointer => ZorphyLens<MediaCaptureFailed, Object?>(
        path: codePointer,
        get: (root) => root.code,
        set: (root, value) => root.copyWith(code: value as String),
      ),
      messagePointer => ZorphyLens<MediaCaptureFailed, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class MediaCaptureFailedCopyWith {
  MediaCaptureFailed call({String? code, String? message});
}

final class _MediaCaptureFailedCopyWith implements MediaCaptureFailedCopyWith {
  const _MediaCaptureFailedCopyWith(this._value);

  final MediaCaptureFailed _value;

  @override
  MediaCaptureFailed call({Object? code, Object? message}) {
    _value;
    return MediaCaptureFailed.fromTrusted(
      code: code == null ? _value.code : code as String,
      message: message == null ? _value.message : message as String,
    );
  }
}

class MediaCaptureStateMockData {
  MediaCaptureStateMockData._();

  static MediaCaptureState single({int seed = 0, int depth = 0}) {
    return switch (seed % 3) {
      0 => MediaCaptureStartedMockData.single(seed: seed, depth: depth),
      1 => MediaCaptureStoppedMockData.single(seed: seed, depth: depth),
      2 => MediaCaptureFailedMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static MediaCaptureState? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<MediaCaptureState> list({int count = 10}) {
    return List<MediaCaptureState>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class MediaCaptureStartedMockData {
  MediaCaptureStartedMockData._();

  static MediaCaptureStarted single({int seed = 0, int depth = 0}) {
    return MediaCaptureStarted.fromTrusted(
      camera: (seed + 397) % 2 == 0,
      microphone: seed.isEven,
    );
  }

  static MediaCaptureStarted? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<MediaCaptureStarted> list({int count = 10}) {
    return List<MediaCaptureStarted>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class MediaCaptureStoppedMockData {
  MediaCaptureStoppedMockData._();

  static MediaCaptureStopped single({int seed = 0, int depth = 0}) {
    return MediaCaptureStopped.fromTrusted(
      camera: (seed + 397) % 2 == 0,
      microphone: seed.isEven,
    );
  }

  static MediaCaptureStopped? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<MediaCaptureStopped> list({int count = 10}) {
    return List<MediaCaptureStopped>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class MediaCaptureFailedMockData {
  MediaCaptureFailedMockData._();

  static MediaCaptureFailed single({int seed = 0, int depth = 0}) {
    return MediaCaptureFailed.fromTrusted(
      code: 'code-${seed}',
      message: 'message-${seed}',
    );
  }

  static MediaCaptureFailed? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<MediaCaptureFailed> list({int count = 10}) {
    return List<MediaCaptureFailed>.generate(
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

/// Typed lenses over [MediaCaptureStarted] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `MediaCaptureStarted.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class MediaCaptureStartedLenses {
  const MediaCaptureStartedLenses();

  ZorphyLens<MediaCaptureStarted, bool> get camera =>
      const ZorphyLens<MediaCaptureStarted, bool>(
        path: MediaCaptureStarted.cameraPointer,
        get: _getCamera,
        set: _setCamera,
      );

  static bool _getCamera(MediaCaptureStarted root) => root.camera;

  static MediaCaptureStarted _setCamera(MediaCaptureStarted root, bool value) =>
      root.copyWith(camera: value);

  ZorphyLens<MediaCaptureStarted, bool> get microphone =>
      const ZorphyLens<MediaCaptureStarted, bool>(
        path: MediaCaptureStarted.microphonePointer,
        get: _getMicrophone,
        set: _setMicrophone,
      );

  static bool _getMicrophone(MediaCaptureStarted root) => root.microphone;

  static MediaCaptureStarted _setMicrophone(
    MediaCaptureStarted root,
    bool value,
  ) => root.copyWith(microphone: value);
}

/// Typed lenses over [MediaCaptureStopped] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `MediaCaptureStopped.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class MediaCaptureStoppedLenses {
  const MediaCaptureStoppedLenses();

  ZorphyLens<MediaCaptureStopped, bool> get camera =>
      const ZorphyLens<MediaCaptureStopped, bool>(
        path: MediaCaptureStopped.cameraPointer,
        get: _getCamera,
        set: _setCamera,
      );

  static bool _getCamera(MediaCaptureStopped root) => root.camera;

  static MediaCaptureStopped _setCamera(MediaCaptureStopped root, bool value) =>
      root.copyWith(camera: value);

  ZorphyLens<MediaCaptureStopped, bool> get microphone =>
      const ZorphyLens<MediaCaptureStopped, bool>(
        path: MediaCaptureStopped.microphonePointer,
        get: _getMicrophone,
        set: _setMicrophone,
      );

  static bool _getMicrophone(MediaCaptureStopped root) => root.microphone;

  static MediaCaptureStopped _setMicrophone(
    MediaCaptureStopped root,
    bool value,
  ) => root.copyWith(microphone: value);
}

/// Typed lenses over [MediaCaptureFailed] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `MediaCaptureFailed.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class MediaCaptureFailedLenses {
  const MediaCaptureFailedLenses();

  ZorphyLens<MediaCaptureFailed, String> get code =>
      const ZorphyLens<MediaCaptureFailed, String>(
        path: MediaCaptureFailed.codePointer,
        get: _getCode,
        set: _setCode,
      );

  static String _getCode(MediaCaptureFailed root) => root.code;

  static MediaCaptureFailed _setCode(MediaCaptureFailed root, String value) =>
      root.copyWith(code: value);

  ZorphyLens<MediaCaptureFailed, String> get message =>
      const ZorphyLens<MediaCaptureFailed, String>(
        path: MediaCaptureFailed.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(MediaCaptureFailed root) => root.message;

  static MediaCaptureFailed _setMessage(
    MediaCaptureFailed root,
    String value,
  ) => root.copyWith(message: value);
}

/// Typed field descriptors over [MediaCaptureStarted] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `MediaCaptureStartedFields.all`.
abstract final class MediaCaptureStartedFields {
  static const ZorphyField<MediaCaptureStarted, bool> camera =
      ZorphyField<MediaCaptureStarted, bool>(
        name: 'camera',
        jsonKey: 'camera',
        pointer: MediaCaptureStarted.cameraPointer,
        get: _getCamera,
        set: _setCamera,
      );

  static const ZorphyField<MediaCaptureStarted, bool> microphone =
      ZorphyField<MediaCaptureStarted, bool>(
        name: 'microphone',
        jsonKey: 'microphone',
        pointer: MediaCaptureStarted.microphonePointer,
        get: _getMicrophone,
        set: _setMicrophone,
      );

  static final List<ZorphyField<MediaCaptureStarted, Object?>> all =
      List.unmodifiable([camera.asObject, microphone.asObject]);

  static bool _getCamera(MediaCaptureStarted root) => root.camera;

  static MediaCaptureStarted _setCamera(MediaCaptureStarted root, bool value) =>
      root.copyWith(camera: value);

  static bool _getMicrophone(MediaCaptureStarted root) => root.microphone;

  static MediaCaptureStarted _setMicrophone(
    MediaCaptureStarted root,
    bool value,
  ) => root.copyWith(microphone: value);
}

/// Typed field descriptors over [MediaCaptureStopped] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `MediaCaptureStoppedFields.all`.
abstract final class MediaCaptureStoppedFields {
  static const ZorphyField<MediaCaptureStopped, bool> camera =
      ZorphyField<MediaCaptureStopped, bool>(
        name: 'camera',
        jsonKey: 'camera',
        pointer: MediaCaptureStopped.cameraPointer,
        get: _getCamera,
        set: _setCamera,
      );

  static const ZorphyField<MediaCaptureStopped, bool> microphone =
      ZorphyField<MediaCaptureStopped, bool>(
        name: 'microphone',
        jsonKey: 'microphone',
        pointer: MediaCaptureStopped.microphonePointer,
        get: _getMicrophone,
        set: _setMicrophone,
      );

  static final List<ZorphyField<MediaCaptureStopped, Object?>> all =
      List.unmodifiable([camera.asObject, microphone.asObject]);

  static bool _getCamera(MediaCaptureStopped root) => root.camera;

  static MediaCaptureStopped _setCamera(MediaCaptureStopped root, bool value) =>
      root.copyWith(camera: value);

  static bool _getMicrophone(MediaCaptureStopped root) => root.microphone;

  static MediaCaptureStopped _setMicrophone(
    MediaCaptureStopped root,
    bool value,
  ) => root.copyWith(microphone: value);
}

/// Typed field descriptors over [MediaCaptureFailed] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `MediaCaptureFailedFields.all`.
abstract final class MediaCaptureFailedFields {
  static const ZorphyField<MediaCaptureFailed, String> code =
      ZorphyField<MediaCaptureFailed, String>(
        name: 'code',
        jsonKey: 'code',
        pointer: MediaCaptureFailed.codePointer,
        get: _getCode,
        set: _setCode,
      );

  static const ZorphyField<MediaCaptureFailed, String> message =
      ZorphyField<MediaCaptureFailed, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: MediaCaptureFailed.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static final List<ZorphyField<MediaCaptureFailed, Object?>> all =
      List.unmodifiable([code.asObject, message.asObject]);

  static String _getCode(MediaCaptureFailed root) => root.code;

  static MediaCaptureFailed _setCode(MediaCaptureFailed root, String value) =>
      root.copyWith(code: value);

  static String _getMessage(MediaCaptureFailed root) => root.message;

  static MediaCaptureFailed _setMessage(
    MediaCaptureFailed root,
    String value,
  ) => root.copyWith(message: value);
}

extension MediaCaptureStateWhenE on MediaCaptureState {
  T when<T>({
    required T Function(MediaCaptureStarted) mediaCaptureStarted,
    required T Function(MediaCaptureStopped) mediaCaptureStopped,
    required T Function(MediaCaptureFailed) mediaCaptureFailed,
  }) {
    return switch (this) {
      MediaCaptureStarted value => mediaCaptureStarted(value),
      MediaCaptureStopped value => mediaCaptureStopped(value),
      MediaCaptureFailed value => mediaCaptureFailed(value),
    };
  }

  T maybeWhen<T>({
    T Function(MediaCaptureStarted)? mediaCaptureStarted,
    T Function(MediaCaptureStopped)? mediaCaptureStopped,
    T Function(MediaCaptureFailed)? mediaCaptureFailed,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is MediaCaptureStarted) {
      final callback = mediaCaptureStarted;
      return callback == null ? orElse() : callback(self);
    }
    if (self is MediaCaptureStopped) {
      final callback = mediaCaptureStopped;
      return callback == null ? orElse() : callback(self);
    }
    if (self is MediaCaptureFailed) {
      final callback = mediaCaptureFailed;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension MediaCaptureStartedMorphing on MediaCaptureStarted {
  MediaCaptureStopped changeToMediaCaptureStopped() {
    return MediaCaptureStopped.fromTrusted(
      camera: camera,
      microphone: microphone,
    );
  }

  MediaCaptureFailed changeToMediaCaptureFailed({
    required String code,
    required String message,
  }) {
    return MediaCaptureFailed.fromTrusted(code: code, message: message);
  }
}

extension MediaCaptureStoppedMorphing on MediaCaptureStopped {
  MediaCaptureStarted changeToMediaCaptureStarted() {
    return MediaCaptureStarted.fromTrusted(
      camera: camera,
      microphone: microphone,
    );
  }

  MediaCaptureFailed changeToMediaCaptureFailed({
    required String code,
    required String message,
  }) {
    return MediaCaptureFailed.fromTrusted(code: code, message: message);
  }
}

extension MediaCaptureFailedMorphing on MediaCaptureFailed {
  MediaCaptureStarted changeToMediaCaptureStarted({
    required bool camera,
    required bool microphone,
  }) {
    return MediaCaptureStarted.fromTrusted(
      camera: camera,
      microphone: microphone,
    );
  }

  MediaCaptureStopped changeToMediaCaptureStopped({
    required bool camera,
    required bool microphone,
  }) {
    return MediaCaptureStopped.fromTrusted(
      camera: camera,
      microphone: microphone,
    );
  }
}

final class MediaCaptureStateWireCodecs {
  MediaCaptureStateWireCodecs._();

  static final ZorphyWireCodecTable<MediaCaptureState> table =
      ZorphyWireCodecTable<MediaCaptureState>(
        <ZorphyWireCodecEntry<MediaCaptureState>>[
          ZorphyWireCodecEntry<MediaCaptureState>(
            typeName: 'media_capture_started',
            matches: (Object? value) => value is MediaCaptureStarted,
            encode: (MediaCaptureState value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                MediaCaptureStarted.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<MediaCaptureState>(
            typeName: 'media_capture_stopped',
            matches: (Object? value) => value is MediaCaptureStopped,
            encode: (MediaCaptureState value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                MediaCaptureStopped.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<MediaCaptureState>(
            typeName: 'media_capture_failed',
            matches: (Object? value) => value is MediaCaptureFailed,
            encode: (MediaCaptureState value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                MediaCaptureFailed.fromWire(wire).valueOrNull,
          ),
        ],
      );
}

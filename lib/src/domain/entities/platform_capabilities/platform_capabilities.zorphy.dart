// dart format width=80
part of 'platform_capabilities.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class PlatformCapabilities
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  PlatformCapabilities.fromTrusted({
    required this.platform,
    required List<String> supportedOperations,
    required this.supportsEmbedded,
    required this.supportsHeadless,
    required this.supportsBrowser,
    required this.supportsBridge,
    required this.supportsCapture,
    required this.supportsInterception,
    required this.supportsFileAccess,
    this.notes,
  }) : supportedOperations = List<String>.unmodifiable(supportedOperations);

  final String platform;

  final List<String> supportedOperations;

  final bool supportsEmbedded;

  final bool supportsHeadless;

  final bool supportsBrowser;

  final bool supportsBridge;

  final bool supportsCapture;

  final bool supportsInterception;

  final bool supportsFileAccess;

  final String? notes;

  static const PlatformCapabilitiesLenses lenses = PlatformCapabilitiesLenses();

  static const ZorphyValueDescriptor<PlatformCapabilities> descriptor =
      _PlatformCapabilitiesDescriptor._();

  static const String platformPointer = '/platform';

  static const String supportedOperationsPointer = '/supportedOperations';

  static const String supportsEmbeddedPointer = '/supportsEmbedded';

  static const String supportsHeadlessPointer = '/supportsHeadless';

  static const String supportsBrowserPointer = '/supportsBrowser';

  static const String supportsBridgePointer = '/supportsBridge';

  static const String supportsCapturePointer = '/supportsCapture';

  static const String supportsInterceptionPointer = '/supportsInterception';

  static const String supportsFileAccessPointer = '/supportsFileAccess';

  static const String notesPointer = '/notes';

  PlatformCapabilitiesCopyWith get copyWith =>
      _PlatformCapabilitiesCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PlatformCapabilities &&
        this.platform == other.platform &&
        ZorphyCollections.equals(
          this.supportedOperations,
          other.supportedOperations,
        ) &&
        this.supportsEmbedded == other.supportsEmbedded &&
        this.supportsHeadless == other.supportsHeadless &&
        this.supportsBrowser == other.supportsBrowser &&
        this.supportsBridge == other.supportsBridge &&
        this.supportsCapture == other.supportsCapture &&
        this.supportsInterception == other.supportsInterception &&
        this.supportsFileAccess == other.supportsFileAccess &&
        this.notes == other.notes;
  }

  @override
  int get hashCode => Object.hashAll([
    platform,
    ZorphyCollections.hash(supportedOperations),
    supportsEmbedded,
    supportsHeadless,
    supportsBrowser,
    supportsBridge,
    supportsCapture,
    supportsInterception,
    supportsFileAccess,
    notes,
  ]);

  @override
  String toString() =>
      'PlatformCapabilities(platform: ${platform}, supportedOperations: ${supportedOperations}, supportsEmbedded: ${supportsEmbedded}, supportsHeadless: ${supportsHeadless}, supportsBrowser: ${supportsBrowser}, supportsBridge: ${supportsBridge}, supportsCapture: ${supportsCapture}, supportsInterception: ${supportsInterception}, supportsFileAccess: ${supportsFileAccess}, notes: ${notes})';

  static ZorphyBoundaryResult<PlatformCapabilities> fromWire(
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
      return BoundaryErr<PlatformCapabilities>(
        targetType: 'PlatformCapabilities',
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
          'platform',
          'supportedOperations',
          'supportsEmbedded',
          'supportsHeadless',
          'supportsBrowser',
          'supportsBridge',
          'supportsCapture',
          'supportsInterception',
          'supportsFileAccess',
          'notes',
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
    final Object? raw_platform = rawMap['platform'];
    final String? _platform = _boundaryAs<String>(
      raw_platform,
      platformPointer,
      violations,
    );
    final Object? raw_supportedOperations = rawMap['supportedOperations'];
    List<String>? _supportedOperations;
    final list_supportedOperations = _boundaryList(
      raw_supportedOperations,
      supportedOperationsPointer,
      violations,
    );
    if (list_supportedOperations != null) {
      final decoded_supportedOperations = <String>[];
      for (var i = 0; i < list_supportedOperations.length; i++) {
        final path_supportedOperations = supportedOperationsPointer + '[$i]';
        final element_supportedOperations = _boundaryAs<String>(
          list_supportedOperations[i],
          path_supportedOperations,
          violations,
        );
        if (element_supportedOperations != null) {
          decoded_supportedOperations.add(element_supportedOperations);
        }
      }
      _supportedOperations = decoded_supportedOperations;
    }
    final Object? raw_supportsEmbedded = rawMap['supportsEmbedded'];
    final bool? _supportsEmbedded = _boundaryAs<bool>(
      raw_supportsEmbedded,
      supportsEmbeddedPointer,
      violations,
    );
    final Object? raw_supportsHeadless = rawMap['supportsHeadless'];
    final bool? _supportsHeadless = _boundaryAs<bool>(
      raw_supportsHeadless,
      supportsHeadlessPointer,
      violations,
    );
    final Object? raw_supportsBrowser = rawMap['supportsBrowser'];
    final bool? _supportsBrowser = _boundaryAs<bool>(
      raw_supportsBrowser,
      supportsBrowserPointer,
      violations,
    );
    final Object? raw_supportsBridge = rawMap['supportsBridge'];
    final bool? _supportsBridge = _boundaryAs<bool>(
      raw_supportsBridge,
      supportsBridgePointer,
      violations,
    );
    final Object? raw_supportsCapture = rawMap['supportsCapture'];
    final bool? _supportsCapture = _boundaryAs<bool>(
      raw_supportsCapture,
      supportsCapturePointer,
      violations,
    );
    final Object? raw_supportsInterception = rawMap['supportsInterception'];
    final bool? _supportsInterception = _boundaryAs<bool>(
      raw_supportsInterception,
      supportsInterceptionPointer,
      violations,
    );
    final Object? raw_supportsFileAccess = rawMap['supportsFileAccess'];
    final bool? _supportsFileAccess = _boundaryAs<bool>(
      raw_supportsFileAccess,
      supportsFileAccessPointer,
      violations,
    );
    final Object? raw_notes = rawMap['notes'];
    String? _notes;
    if (raw_notes != null) {
      _notes = _boundaryAs<String>(raw_notes, notesPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PlatformCapabilities>(
        targetType: 'PlatformCapabilities',
        violations: violations,
      );
    }
    return BoundaryOk<PlatformCapabilities>(
      PlatformCapabilities.fromTrusted(
        platform: _platform!,
        supportedOperations: _supportedOperations!,
        supportsEmbedded: _supportsEmbedded!,
        supportsHeadless: _supportsHeadless!,
        supportsBrowser: _supportsBrowser!,
        supportsBridge: _supportsBridge!,
        supportsCapture: _supportsCapture!,
        supportsInterception: _supportsInterception!,
        supportsFileAccess: _supportsFileAccess!,
        notes: _notes,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PlatformCapabilities',
      );
    }
    final map = <String, Object?>{};
    map['platform'] = this.platform;
    map['supportedOperations'] = this.supportedOperations;
    map['supportsEmbedded'] = this.supportsEmbedded;
    map['supportsHeadless'] = this.supportsHeadless;
    map['supportsBrowser'] = this.supportsBrowser;
    map['supportsBridge'] = this.supportsBridge;
    map['supportsCapture'] = this.supportsCapture;
    map['supportsInterception'] = this.supportsInterception;
    map['supportsFileAccess'] = this.supportsFileAccess;
    final _notes = this.notes;
    if (_notes != null) {
      map['notes'] = _notes;
    }
    return map;
  }

  static ZorphyBoundaryResult<PlatformCapabilities> fromJson(
    Map<String, dynamic> json,
  ) {
    return PlatformCapabilities.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PlatformCapabilities].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PlatformCapabilities, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      platformPointer => ZorphyLens<PlatformCapabilities, Object?>(
        path: platformPointer,
        get: (root) => root.platform,
        set: (root, value) => root.copyWith(platform: value as String),
      ),
      supportedOperationsPointer => ZorphyLens<PlatformCapabilities, Object?>(
        path: supportedOperationsPointer,
        get: (root) => root.supportedOperations,
        set: (root, value) =>
            root.copyWith(supportedOperations: value as List<String>),
      ),
      supportsEmbeddedPointer => ZorphyLens<PlatformCapabilities, Object?>(
        path: supportsEmbeddedPointer,
        get: (root) => root.supportsEmbedded,
        set: (root, value) => root.copyWith(supportsEmbedded: value as bool),
      ),
      supportsHeadlessPointer => ZorphyLens<PlatformCapabilities, Object?>(
        path: supportsHeadlessPointer,
        get: (root) => root.supportsHeadless,
        set: (root, value) => root.copyWith(supportsHeadless: value as bool),
      ),
      supportsBrowserPointer => ZorphyLens<PlatformCapabilities, Object?>(
        path: supportsBrowserPointer,
        get: (root) => root.supportsBrowser,
        set: (root, value) => root.copyWith(supportsBrowser: value as bool),
      ),
      supportsBridgePointer => ZorphyLens<PlatformCapabilities, Object?>(
        path: supportsBridgePointer,
        get: (root) => root.supportsBridge,
        set: (root, value) => root.copyWith(supportsBridge: value as bool),
      ),
      supportsCapturePointer => ZorphyLens<PlatformCapabilities, Object?>(
        path: supportsCapturePointer,
        get: (root) => root.supportsCapture,
        set: (root, value) => root.copyWith(supportsCapture: value as bool),
      ),
      supportsInterceptionPointer => ZorphyLens<PlatformCapabilities, Object?>(
        path: supportsInterceptionPointer,
        get: (root) => root.supportsInterception,
        set: (root, value) =>
            root.copyWith(supportsInterception: value as bool),
      ),
      supportsFileAccessPointer => ZorphyLens<PlatformCapabilities, Object?>(
        path: supportsFileAccessPointer,
        get: (root) => root.supportsFileAccess,
        set: (root, value) => root.copyWith(supportsFileAccess: value as bool),
      ),
      notesPointer => ZorphyLens<PlatformCapabilities, Object?>(
        path: notesPointer,
        get: (root) => root.notes,
        set: (root, value) => root.copyWith(notes: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class PlatformCapabilitiesCopyWith {
  PlatformCapabilities call({
    String? platform,
    List<String>? supportedOperations,
    bool? supportsEmbedded,
    bool? supportsHeadless,
    bool? supportsBrowser,
    bool? supportsBridge,
    bool? supportsCapture,
    bool? supportsInterception,
    bool? supportsFileAccess,
    Object? notes = _sentinel,
  });
}

final class _PlatformCapabilitiesCopyWith
    implements PlatformCapabilitiesCopyWith {
  const _PlatformCapabilitiesCopyWith(this._value);

  final PlatformCapabilities _value;

  @override
  PlatformCapabilities call({
    Object? platform,
    Object? supportedOperations,
    Object? supportsEmbedded,
    Object? supportsHeadless,
    Object? supportsBrowser,
    Object? supportsBridge,
    Object? supportsCapture,
    Object? supportsInterception,
    Object? supportsFileAccess,
    Object? notes = _sentinel,
  }) {
    _value;
    return PlatformCapabilities.fromTrusted(
      platform: platform == null ? _value.platform : platform as String,
      supportedOperations: supportedOperations == null
          ? _value.supportedOperations
          : supportedOperations as List<String>,
      supportsEmbedded: supportsEmbedded == null
          ? _value.supportsEmbedded
          : supportsEmbedded as bool,
      supportsHeadless: supportsHeadless == null
          ? _value.supportsHeadless
          : supportsHeadless as bool,
      supportsBrowser: supportsBrowser == null
          ? _value.supportsBrowser
          : supportsBrowser as bool,
      supportsBridge: supportsBridge == null
          ? _value.supportsBridge
          : supportsBridge as bool,
      supportsCapture: supportsCapture == null
          ? _value.supportsCapture
          : supportsCapture as bool,
      supportsInterception: supportsInterception == null
          ? _value.supportsInterception
          : supportsInterception as bool,
      supportsFileAccess: supportsFileAccess == null
          ? _value.supportsFileAccess
          : supportsFileAccess as bool,
      notes: _zorphyCopyWithIdentical(notes, _sentinel)
          ? _value.notes
          : notes as String?,
    );
  }
}

class PlatformCapabilitiesMockData {
  PlatformCapabilitiesMockData._();

  static PlatformCapabilities single({int seed = 0, int depth = 0}) {
    return PlatformCapabilities.fromTrusted(
      platform: 'platform-${seed}',
      supportedOperations: ['supportedoperations-${seed}'],
      supportsEmbedded: seed.isEven,
      supportsHeadless: (seed + 141) % 2 == 0,
      supportsBrowser: seed.isEven,
      supportsBridge: (seed + 541) % 2 == 0,
      supportsCapture: seed.isEven,
      supportsInterception: seed.isEven,
      supportsFileAccess: seed.isEven,
      notes: 'notes-${seed}',
    );
  }

  static PlatformCapabilities? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PlatformCapabilities> list({int count = 10}) {
    return List<PlatformCapabilities>.generate(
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

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) {
    return value;
  }
  if (value is List) {
    return List<Object?>.of(value);
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [PlatformCapabilities] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PlatformCapabilities.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PlatformCapabilitiesLenses {
  const PlatformCapabilitiesLenses();

  ZorphyLens<PlatformCapabilities, String> get platform =>
      const ZorphyLens<PlatformCapabilities, String>(
        path: PlatformCapabilities.platformPointer,
        get: _getPlatform,
        set: _setPlatform,
      );

  static String _getPlatform(PlatformCapabilities root) => root.platform;

  static PlatformCapabilities _setPlatform(
    PlatformCapabilities root,
    String value,
  ) => root.copyWith(platform: value);

  ZorphyLens<PlatformCapabilities, List<String>> get supportedOperations =>
      const ZorphyLens<PlatformCapabilities, List<String>>(
        path: PlatformCapabilities.supportedOperationsPointer,
        get: _getSupportedOperations,
        set: _setSupportedOperations,
      );

  static List<String> _getSupportedOperations(PlatformCapabilities root) =>
      root.supportedOperations;

  static PlatformCapabilities _setSupportedOperations(
    PlatformCapabilities root,
    List<String> value,
  ) => root.copyWith(supportedOperations: value);

  ZorphyLens<PlatformCapabilities, bool> get supportsEmbedded =>
      const ZorphyLens<PlatformCapabilities, bool>(
        path: PlatformCapabilities.supportsEmbeddedPointer,
        get: _getSupportsEmbedded,
        set: _setSupportsEmbedded,
      );

  static bool _getSupportsEmbedded(PlatformCapabilities root) =>
      root.supportsEmbedded;

  static PlatformCapabilities _setSupportsEmbedded(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsEmbedded: value);

  ZorphyLens<PlatformCapabilities, bool> get supportsHeadless =>
      const ZorphyLens<PlatformCapabilities, bool>(
        path: PlatformCapabilities.supportsHeadlessPointer,
        get: _getSupportsHeadless,
        set: _setSupportsHeadless,
      );

  static bool _getSupportsHeadless(PlatformCapabilities root) =>
      root.supportsHeadless;

  static PlatformCapabilities _setSupportsHeadless(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsHeadless: value);

  ZorphyLens<PlatformCapabilities, bool> get supportsBrowser =>
      const ZorphyLens<PlatformCapabilities, bool>(
        path: PlatformCapabilities.supportsBrowserPointer,
        get: _getSupportsBrowser,
        set: _setSupportsBrowser,
      );

  static bool _getSupportsBrowser(PlatformCapabilities root) =>
      root.supportsBrowser;

  static PlatformCapabilities _setSupportsBrowser(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsBrowser: value);

  ZorphyLens<PlatformCapabilities, bool> get supportsBridge =>
      const ZorphyLens<PlatformCapabilities, bool>(
        path: PlatformCapabilities.supportsBridgePointer,
        get: _getSupportsBridge,
        set: _setSupportsBridge,
      );

  static bool _getSupportsBridge(PlatformCapabilities root) =>
      root.supportsBridge;

  static PlatformCapabilities _setSupportsBridge(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsBridge: value);

  ZorphyLens<PlatformCapabilities, bool> get supportsCapture =>
      const ZorphyLens<PlatformCapabilities, bool>(
        path: PlatformCapabilities.supportsCapturePointer,
        get: _getSupportsCapture,
        set: _setSupportsCapture,
      );

  static bool _getSupportsCapture(PlatformCapabilities root) =>
      root.supportsCapture;

  static PlatformCapabilities _setSupportsCapture(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsCapture: value);

  ZorphyLens<PlatformCapabilities, bool> get supportsInterception =>
      const ZorphyLens<PlatformCapabilities, bool>(
        path: PlatformCapabilities.supportsInterceptionPointer,
        get: _getSupportsInterception,
        set: _setSupportsInterception,
      );

  static bool _getSupportsInterception(PlatformCapabilities root) =>
      root.supportsInterception;

  static PlatformCapabilities _setSupportsInterception(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsInterception: value);

  ZorphyLens<PlatformCapabilities, bool> get supportsFileAccess =>
      const ZorphyLens<PlatformCapabilities, bool>(
        path: PlatformCapabilities.supportsFileAccessPointer,
        get: _getSupportsFileAccess,
        set: _setSupportsFileAccess,
      );

  static bool _getSupportsFileAccess(PlatformCapabilities root) =>
      root.supportsFileAccess;

  static PlatformCapabilities _setSupportsFileAccess(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsFileAccess: value);

  ZorphyLens<PlatformCapabilities, String?> get notes =>
      const ZorphyLens<PlatformCapabilities, String?>(
        path: PlatformCapabilities.notesPointer,
        get: _getNotes,
        set: _setNotes,
      );

  static String? _getNotes(PlatformCapabilities root) => root.notes;

  static PlatformCapabilities _setNotes(
    PlatformCapabilities root,
    String? value,
  ) => root.copyWith(notes: value);
}

/// Typed field descriptors over [PlatformCapabilities] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PlatformCapabilitiesFields.all`.
abstract final class PlatformCapabilitiesFields {
  static const ZorphyField<PlatformCapabilities, String> platform =
      ZorphyField<PlatformCapabilities, String>(
        name: 'platform',
        jsonKey: 'platform',
        pointer: PlatformCapabilities.platformPointer,
        get: _getPlatform,
        set: _setPlatform,
      );

  static const ZorphyField<PlatformCapabilities, List<String>>
  supportedOperations = ZorphyField<PlatformCapabilities, List<String>>(
    name: 'supportedOperations',
    jsonKey: 'supportedOperations',
    pointer: PlatformCapabilities.supportedOperationsPointer,
    get: _getSupportedOperations,
    set: _setSupportedOperations,
  );

  static const ZorphyField<PlatformCapabilities, bool> supportsEmbedded =
      ZorphyField<PlatformCapabilities, bool>(
        name: 'supportsEmbedded',
        jsonKey: 'supportsEmbedded',
        pointer: PlatformCapabilities.supportsEmbeddedPointer,
        get: _getSupportsEmbedded,
        set: _setSupportsEmbedded,
      );

  static const ZorphyField<PlatformCapabilities, bool> supportsHeadless =
      ZorphyField<PlatformCapabilities, bool>(
        name: 'supportsHeadless',
        jsonKey: 'supportsHeadless',
        pointer: PlatformCapabilities.supportsHeadlessPointer,
        get: _getSupportsHeadless,
        set: _setSupportsHeadless,
      );

  static const ZorphyField<PlatformCapabilities, bool> supportsBrowser =
      ZorphyField<PlatformCapabilities, bool>(
        name: 'supportsBrowser',
        jsonKey: 'supportsBrowser',
        pointer: PlatformCapabilities.supportsBrowserPointer,
        get: _getSupportsBrowser,
        set: _setSupportsBrowser,
      );

  static const ZorphyField<PlatformCapabilities, bool> supportsBridge =
      ZorphyField<PlatformCapabilities, bool>(
        name: 'supportsBridge',
        jsonKey: 'supportsBridge',
        pointer: PlatformCapabilities.supportsBridgePointer,
        get: _getSupportsBridge,
        set: _setSupportsBridge,
      );

  static const ZorphyField<PlatformCapabilities, bool> supportsCapture =
      ZorphyField<PlatformCapabilities, bool>(
        name: 'supportsCapture',
        jsonKey: 'supportsCapture',
        pointer: PlatformCapabilities.supportsCapturePointer,
        get: _getSupportsCapture,
        set: _setSupportsCapture,
      );

  static const ZorphyField<PlatformCapabilities, bool> supportsInterception =
      ZorphyField<PlatformCapabilities, bool>(
        name: 'supportsInterception',
        jsonKey: 'supportsInterception',
        pointer: PlatformCapabilities.supportsInterceptionPointer,
        get: _getSupportsInterception,
        set: _setSupportsInterception,
      );

  static const ZorphyField<PlatformCapabilities, bool> supportsFileAccess =
      ZorphyField<PlatformCapabilities, bool>(
        name: 'supportsFileAccess',
        jsonKey: 'supportsFileAccess',
        pointer: PlatformCapabilities.supportsFileAccessPointer,
        get: _getSupportsFileAccess,
        set: _setSupportsFileAccess,
      );

  static const ZorphyField<PlatformCapabilities, String?> notes =
      ZorphyField<PlatformCapabilities, String?>(
        name: 'notes',
        jsonKey: 'notes',
        pointer: PlatformCapabilities.notesPointer,
        get: _getNotes,
        set: _setNotes,
      );

  static final List<ZorphyField<PlatformCapabilities, Object?>> all =
      List.unmodifiable([
        platform.asObject,
        supportedOperations.asObject,
        supportsEmbedded.asObject,
        supportsHeadless.asObject,
        supportsBrowser.asObject,
        supportsBridge.asObject,
        supportsCapture.asObject,
        supportsInterception.asObject,
        supportsFileAccess.asObject,
        notes.asObject,
      ]);

  static String _getPlatform(PlatformCapabilities root) => root.platform;

  static PlatformCapabilities _setPlatform(
    PlatformCapabilities root,
    String value,
  ) => root.copyWith(platform: value);

  static List<String> _getSupportedOperations(PlatformCapabilities root) =>
      root.supportedOperations;

  static PlatformCapabilities _setSupportedOperations(
    PlatformCapabilities root,
    List<String> value,
  ) => root.copyWith(supportedOperations: value);

  static bool _getSupportsEmbedded(PlatformCapabilities root) =>
      root.supportsEmbedded;

  static PlatformCapabilities _setSupportsEmbedded(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsEmbedded: value);

  static bool _getSupportsHeadless(PlatformCapabilities root) =>
      root.supportsHeadless;

  static PlatformCapabilities _setSupportsHeadless(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsHeadless: value);

  static bool _getSupportsBrowser(PlatformCapabilities root) =>
      root.supportsBrowser;

  static PlatformCapabilities _setSupportsBrowser(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsBrowser: value);

  static bool _getSupportsBridge(PlatformCapabilities root) =>
      root.supportsBridge;

  static PlatformCapabilities _setSupportsBridge(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsBridge: value);

  static bool _getSupportsCapture(PlatformCapabilities root) =>
      root.supportsCapture;

  static PlatformCapabilities _setSupportsCapture(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsCapture: value);

  static bool _getSupportsInterception(PlatformCapabilities root) =>
      root.supportsInterception;

  static PlatformCapabilities _setSupportsInterception(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsInterception: value);

  static bool _getSupportsFileAccess(PlatformCapabilities root) =>
      root.supportsFileAccess;

  static PlatformCapabilities _setSupportsFileAccess(
    PlatformCapabilities root,
    bool value,
  ) => root.copyWith(supportsFileAccess: value);

  static String? _getNotes(PlatformCapabilities root) => root.notes;

  static PlatformCapabilities _setNotes(
    PlatformCapabilities root,
    String? value,
  ) => root.copyWith(notes: value);
}

/// The reflection-free value descriptor for [PlatformCapabilities] (arrrrny/zorphy#1167).
final class _PlatformCapabilitiesDescriptor
    implements ZorphyValueDescriptor<PlatformCapabilities> {
  const _PlatformCapabilitiesDescriptor._();

  String get typeName {
    return 'PlatformCapabilities';
  }

  List<Field<PlatformCapabilities, Object?>> get fields {
    return [
      Field<PlatformCapabilities, Object?>(
        'platform',
        (entity) => entity.platform,
        (entity, value) => entity.copyWith(platform: value as String),
      ),
      Field<PlatformCapabilities, Object?>(
        'supportedOperations',
        (entity) => entity.supportedOperations,
        (entity, value) =>
            entity.copyWith(supportedOperations: value as List<String>),
      ),
      Field<PlatformCapabilities, Object?>(
        'supportsEmbedded',
        (entity) => entity.supportsEmbedded,
        (entity, value) => entity.copyWith(supportsEmbedded: value as bool),
      ),
      Field<PlatformCapabilities, Object?>(
        'supportsHeadless',
        (entity) => entity.supportsHeadless,
        (entity, value) => entity.copyWith(supportsHeadless: value as bool),
      ),
      Field<PlatformCapabilities, Object?>(
        'supportsBrowser',
        (entity) => entity.supportsBrowser,
        (entity, value) => entity.copyWith(supportsBrowser: value as bool),
      ),
      Field<PlatformCapabilities, Object?>(
        'supportsBridge',
        (entity) => entity.supportsBridge,
        (entity, value) => entity.copyWith(supportsBridge: value as bool),
      ),
      Field<PlatformCapabilities, Object?>(
        'supportsCapture',
        (entity) => entity.supportsCapture,
        (entity, value) => entity.copyWith(supportsCapture: value as bool),
      ),
      Field<PlatformCapabilities, Object?>(
        'supportsInterception',
        (entity) => entity.supportsInterception,
        (entity, value) => entity.copyWith(supportsInterception: value as bool),
      ),
      Field<PlatformCapabilities, Object?>(
        'supportsFileAccess',
        (entity) => entity.supportsFileAccess,
        (entity, value) => entity.copyWith(supportsFileAccess: value as bool),
      ),
      Field<PlatformCapabilities, Object?>(
        'notes',
        (entity) => entity.notes,
        (entity, value) => entity.copyWith(notes: value as String?),
      ),
    ];
  }

  Map<String, Object?> toWire(PlatformCapabilities entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PlatformCapabilities> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PlatformCapabilities.fromWire(raw, mode: mode);
  }

  Field<PlatformCapabilities, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

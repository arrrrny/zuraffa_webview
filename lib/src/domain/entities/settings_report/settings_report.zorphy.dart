// dart format width=80
part of 'settings_report.dart';

// ignore_for_file: type=lint
final class SettingsReport
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  SettingsReport.fromTrusted({
    required this.platform,
    required List<String> applied,
    required List<String> unsupported,
    required List<String> ignored,
    required List<String> conflicts,
    required this.effectiveJson,
  }) : applied = List<String>.unmodifiable(applied),
       unsupported = List<String>.unmodifiable(unsupported),
       ignored = List<String>.unmodifiable(ignored),
       conflicts = List<String>.unmodifiable(conflicts);

  final String platform;

  final List<String> applied;

  final List<String> unsupported;

  final List<String> ignored;

  final List<String> conflicts;

  final String effectiveJson;

  static const SettingsReportLenses lenses = SettingsReportLenses();

  static const ZorphyValueDescriptor<SettingsReport> descriptor =
      _SettingsReportDescriptor._();

  static const String platformPointer = '/platform';

  static const String appliedPointer = '/applied';

  static const String unsupportedPointer = '/unsupported';

  static const String ignoredPointer = '/ignored';

  static const String conflictsPointer = '/conflicts';

  static const String effectiveJsonPointer = '/effectiveJson';

  SettingsReportCopyWith get copyWith => _SettingsReportCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SettingsReport &&
        this.platform == other.platform &&
        ZorphyCollections.equals(this.applied, other.applied) &&
        ZorphyCollections.equals(this.unsupported, other.unsupported) &&
        ZorphyCollections.equals(this.ignored, other.ignored) &&
        ZorphyCollections.equals(this.conflicts, other.conflicts) &&
        this.effectiveJson == other.effectiveJson;
  }

  @override
  int get hashCode => Object.hashAll([
    platform,
    ZorphyCollections.hash(applied),
    ZorphyCollections.hash(unsupported),
    ZorphyCollections.hash(ignored),
    ZorphyCollections.hash(conflicts),
    effectiveJson,
  ]);

  @override
  String toString() =>
      'SettingsReport(platform: ${platform}, applied: ${applied}, unsupported: ${unsupported}, ignored: ${ignored}, conflicts: ${conflicts}, effectiveJson: ${effectiveJson})';

  static ZorphyBoundaryResult<SettingsReport> fromWire(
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
      return BoundaryErr<SettingsReport>(
        targetType: 'SettingsReport',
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
          'applied',
          'unsupported',
          'ignored',
          'conflicts',
          'effectiveJson',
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
    final Object? raw_applied = rawMap['applied'];
    List<String>? _applied;
    final list_applied = _boundaryList(raw_applied, appliedPointer, violations);
    if (list_applied != null) {
      final decoded_applied = <String>[];
      for (var i = 0; i < list_applied.length; i++) {
        final path_applied = appliedPointer + '[$i]';
        final element_applied = _boundaryAs<String>(
          list_applied[i],
          path_applied,
          violations,
        );
        if (element_applied != null) {
          decoded_applied.add(element_applied);
        }
      }
      _applied = decoded_applied;
    }
    final Object? raw_unsupported = rawMap['unsupported'];
    List<String>? _unsupported;
    final list_unsupported = _boundaryList(
      raw_unsupported,
      unsupportedPointer,
      violations,
    );
    if (list_unsupported != null) {
      final decoded_unsupported = <String>[];
      for (var i = 0; i < list_unsupported.length; i++) {
        final path_unsupported = unsupportedPointer + '[$i]';
        final element_unsupported = _boundaryAs<String>(
          list_unsupported[i],
          path_unsupported,
          violations,
        );
        if (element_unsupported != null) {
          decoded_unsupported.add(element_unsupported);
        }
      }
      _unsupported = decoded_unsupported;
    }
    final Object? raw_ignored = rawMap['ignored'];
    List<String>? _ignored;
    final list_ignored = _boundaryList(raw_ignored, ignoredPointer, violations);
    if (list_ignored != null) {
      final decoded_ignored = <String>[];
      for (var i = 0; i < list_ignored.length; i++) {
        final path_ignored = ignoredPointer + '[$i]';
        final element_ignored = _boundaryAs<String>(
          list_ignored[i],
          path_ignored,
          violations,
        );
        if (element_ignored != null) {
          decoded_ignored.add(element_ignored);
        }
      }
      _ignored = decoded_ignored;
    }
    final Object? raw_conflicts = rawMap['conflicts'];
    List<String>? _conflicts;
    final list_conflicts = _boundaryList(
      raw_conflicts,
      conflictsPointer,
      violations,
    );
    if (list_conflicts != null) {
      final decoded_conflicts = <String>[];
      for (var i = 0; i < list_conflicts.length; i++) {
        final path_conflicts = conflictsPointer + '[$i]';
        final element_conflicts = _boundaryAs<String>(
          list_conflicts[i],
          path_conflicts,
          violations,
        );
        if (element_conflicts != null) {
          decoded_conflicts.add(element_conflicts);
        }
      }
      _conflicts = decoded_conflicts;
    }
    final Object? raw_effectiveJson = rawMap['effectiveJson'];
    final String? _effectiveJson = _boundaryAs<String>(
      raw_effectiveJson,
      effectiveJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<SettingsReport>(
        targetType: 'SettingsReport',
        violations: violations,
      );
    }
    return BoundaryOk<SettingsReport>(
      SettingsReport.fromTrusted(
        platform: _platform!,
        applied: _applied!,
        unsupported: _unsupported!,
        ignored: _ignored!,
        conflicts: _conflicts!,
        effectiveJson: _effectiveJson!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding SettingsReport',
      );
    }
    final map = <String, Object?>{};
    map['platform'] = this.platform;
    map['applied'] = this.applied;
    map['unsupported'] = this.unsupported;
    map['ignored'] = this.ignored;
    map['conflicts'] = this.conflicts;
    map['effectiveJson'] = this.effectiveJson;
    return map;
  }

  static ZorphyBoundaryResult<SettingsReport> fromJson(
    Map<String, dynamic> json,
  ) {
    return SettingsReport.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SettingsReport].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SettingsReport, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      platformPointer => ZorphyLens<SettingsReport, Object?>(
        path: platformPointer,
        get: (root) => root.platform,
        set: (root, value) => root.copyWith(platform: value as String),
      ),
      appliedPointer => ZorphyLens<SettingsReport, Object?>(
        path: appliedPointer,
        get: (root) => root.applied,
        set: (root, value) => root.copyWith(applied: value as List<String>),
      ),
      unsupportedPointer => ZorphyLens<SettingsReport, Object?>(
        path: unsupportedPointer,
        get: (root) => root.unsupported,
        set: (root, value) => root.copyWith(unsupported: value as List<String>),
      ),
      ignoredPointer => ZorphyLens<SettingsReport, Object?>(
        path: ignoredPointer,
        get: (root) => root.ignored,
        set: (root, value) => root.copyWith(ignored: value as List<String>),
      ),
      conflictsPointer => ZorphyLens<SettingsReport, Object?>(
        path: conflictsPointer,
        get: (root) => root.conflicts,
        set: (root, value) => root.copyWith(conflicts: value as List<String>),
      ),
      effectiveJsonPointer => ZorphyLens<SettingsReport, Object?>(
        path: effectiveJsonPointer,
        get: (root) => root.effectiveJson,
        set: (root, value) => root.copyWith(effectiveJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class SettingsReportCopyWith {
  SettingsReport call({
    String? platform,
    List<String>? applied,
    List<String>? unsupported,
    List<String>? ignored,
    List<String>? conflicts,
    String? effectiveJson,
  });
}

final class _SettingsReportCopyWith implements SettingsReportCopyWith {
  const _SettingsReportCopyWith(this._value);

  final SettingsReport _value;

  @override
  SettingsReport call({
    Object? platform,
    Object? applied,
    Object? unsupported,
    Object? ignored,
    Object? conflicts,
    Object? effectiveJson,
  }) {
    _value;
    return SettingsReport.fromTrusted(
      platform: platform == null ? _value.platform : platform as String,
      applied: applied == null ? _value.applied : applied as List<String>,
      unsupported: unsupported == null
          ? _value.unsupported
          : unsupported as List<String>,
      ignored: ignored == null ? _value.ignored : ignored as List<String>,
      conflicts: conflicts == null
          ? _value.conflicts
          : conflicts as List<String>,
      effectiveJson: effectiveJson == null
          ? _value.effectiveJson
          : effectiveJson as String,
    );
  }
}

class SettingsReportMockData {
  SettingsReportMockData._();

  static SettingsReport single({int seed = 0, int depth = 0}) {
    return SettingsReport.fromTrusted(
      platform: 'platform-${seed}',
      applied: ['applied-${seed}'],
      unsupported: ['unsupported-${seed}'],
      ignored: ['ignored-${seed}'],
      conflicts: ['conflicts-${seed}'],
      effectiveJson: 'effectivejson-${seed}',
    );
  }

  static SettingsReport? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SettingsReport> list({int count = 10}) {
    return List<SettingsReport>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [SettingsReport] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `SettingsReport.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class SettingsReportLenses {
  const SettingsReportLenses();

  ZorphyLens<SettingsReport, String> get platform =>
      const ZorphyLens<SettingsReport, String>(
        path: SettingsReport.platformPointer,
        get: _getPlatform,
        set: _setPlatform,
      );

  static String _getPlatform(SettingsReport root) => root.platform;

  static SettingsReport _setPlatform(SettingsReport root, String value) =>
      root.copyWith(platform: value);

  ZorphyLens<SettingsReport, List<String>> get applied =>
      const ZorphyLens<SettingsReport, List<String>>(
        path: SettingsReport.appliedPointer,
        get: _getApplied,
        set: _setApplied,
      );

  static List<String> _getApplied(SettingsReport root) => root.applied;

  static SettingsReport _setApplied(SettingsReport root, List<String> value) =>
      root.copyWith(applied: value);

  ZorphyLens<SettingsReport, List<String>> get unsupported =>
      const ZorphyLens<SettingsReport, List<String>>(
        path: SettingsReport.unsupportedPointer,
        get: _getUnsupported,
        set: _setUnsupported,
      );

  static List<String> _getUnsupported(SettingsReport root) => root.unsupported;

  static SettingsReport _setUnsupported(
    SettingsReport root,
    List<String> value,
  ) => root.copyWith(unsupported: value);

  ZorphyLens<SettingsReport, List<String>> get ignored =>
      const ZorphyLens<SettingsReport, List<String>>(
        path: SettingsReport.ignoredPointer,
        get: _getIgnored,
        set: _setIgnored,
      );

  static List<String> _getIgnored(SettingsReport root) => root.ignored;

  static SettingsReport _setIgnored(SettingsReport root, List<String> value) =>
      root.copyWith(ignored: value);

  ZorphyLens<SettingsReport, List<String>> get conflicts =>
      const ZorphyLens<SettingsReport, List<String>>(
        path: SettingsReport.conflictsPointer,
        get: _getConflicts,
        set: _setConflicts,
      );

  static List<String> _getConflicts(SettingsReport root) => root.conflicts;

  static SettingsReport _setConflicts(
    SettingsReport root,
    List<String> value,
  ) => root.copyWith(conflicts: value);

  ZorphyLens<SettingsReport, String> get effectiveJson =>
      const ZorphyLens<SettingsReport, String>(
        path: SettingsReport.effectiveJsonPointer,
        get: _getEffectiveJson,
        set: _setEffectiveJson,
      );

  static String _getEffectiveJson(SettingsReport root) => root.effectiveJson;

  static SettingsReport _setEffectiveJson(SettingsReport root, String value) =>
      root.copyWith(effectiveJson: value);
}

/// Typed field descriptors over [SettingsReport] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `SettingsReportFields.all`.
abstract final class SettingsReportFields {
  static const ZorphyField<SettingsReport, String> platform =
      ZorphyField<SettingsReport, String>(
        name: 'platform',
        jsonKey: 'platform',
        pointer: SettingsReport.platformPointer,
        get: _getPlatform,
        set: _setPlatform,
      );

  static const ZorphyField<SettingsReport, List<String>> applied =
      ZorphyField<SettingsReport, List<String>>(
        name: 'applied',
        jsonKey: 'applied',
        pointer: SettingsReport.appliedPointer,
        get: _getApplied,
        set: _setApplied,
      );

  static const ZorphyField<SettingsReport, List<String>> unsupported =
      ZorphyField<SettingsReport, List<String>>(
        name: 'unsupported',
        jsonKey: 'unsupported',
        pointer: SettingsReport.unsupportedPointer,
        get: _getUnsupported,
        set: _setUnsupported,
      );

  static const ZorphyField<SettingsReport, List<String>> ignored =
      ZorphyField<SettingsReport, List<String>>(
        name: 'ignored',
        jsonKey: 'ignored',
        pointer: SettingsReport.ignoredPointer,
        get: _getIgnored,
        set: _setIgnored,
      );

  static const ZorphyField<SettingsReport, List<String>> conflicts =
      ZorphyField<SettingsReport, List<String>>(
        name: 'conflicts',
        jsonKey: 'conflicts',
        pointer: SettingsReport.conflictsPointer,
        get: _getConflicts,
        set: _setConflicts,
      );

  static const ZorphyField<SettingsReport, String> effectiveJson =
      ZorphyField<SettingsReport, String>(
        name: 'effectiveJson',
        jsonKey: 'effectiveJson',
        pointer: SettingsReport.effectiveJsonPointer,
        get: _getEffectiveJson,
        set: _setEffectiveJson,
      );

  static final List<ZorphyField<SettingsReport, Object?>> all =
      List.unmodifiable([
        platform.asObject,
        applied.asObject,
        unsupported.asObject,
        ignored.asObject,
        conflicts.asObject,
        effectiveJson.asObject,
      ]);

  static String _getPlatform(SettingsReport root) => root.platform;

  static SettingsReport _setPlatform(SettingsReport root, String value) =>
      root.copyWith(platform: value);

  static List<String> _getApplied(SettingsReport root) => root.applied;

  static SettingsReport _setApplied(SettingsReport root, List<String> value) =>
      root.copyWith(applied: value);

  static List<String> _getUnsupported(SettingsReport root) => root.unsupported;

  static SettingsReport _setUnsupported(
    SettingsReport root,
    List<String> value,
  ) => root.copyWith(unsupported: value);

  static List<String> _getIgnored(SettingsReport root) => root.ignored;

  static SettingsReport _setIgnored(SettingsReport root, List<String> value) =>
      root.copyWith(ignored: value);

  static List<String> _getConflicts(SettingsReport root) => root.conflicts;

  static SettingsReport _setConflicts(
    SettingsReport root,
    List<String> value,
  ) => root.copyWith(conflicts: value);

  static String _getEffectiveJson(SettingsReport root) => root.effectiveJson;

  static SettingsReport _setEffectiveJson(SettingsReport root, String value) =>
      root.copyWith(effectiveJson: value);
}

/// The reflection-free value descriptor for [SettingsReport] (arrrrny/zorphy#1167).
final class _SettingsReportDescriptor
    implements ZorphyValueDescriptor<SettingsReport> {
  const _SettingsReportDescriptor._();

  String get typeName {
    return 'SettingsReport';
  }

  List<Field<SettingsReport, Object?>> get fields {
    return [
      Field<SettingsReport, Object?>(
        'platform',
        (entity) => entity.platform,
        (entity, value) => entity.copyWith(platform: value as String),
      ),
      Field<SettingsReport, Object?>(
        'applied',
        (entity) => entity.applied,
        (entity, value) => entity.copyWith(applied: value as List<String>),
      ),
      Field<SettingsReport, Object?>(
        'unsupported',
        (entity) => entity.unsupported,
        (entity, value) => entity.copyWith(unsupported: value as List<String>),
      ),
      Field<SettingsReport, Object?>(
        'ignored',
        (entity) => entity.ignored,
        (entity, value) => entity.copyWith(ignored: value as List<String>),
      ),
      Field<SettingsReport, Object?>(
        'conflicts',
        (entity) => entity.conflicts,
        (entity, value) => entity.copyWith(conflicts: value as List<String>),
      ),
      Field<SettingsReport, Object?>(
        'effectiveJson',
        (entity) => entity.effectiveJson,
        (entity, value) => entity.copyWith(effectiveJson: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(SettingsReport entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<SettingsReport> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return SettingsReport.fromWire(raw, mode: mode);
  }

  Field<SettingsReport, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

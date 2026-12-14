// dart format width=80
part of 'settings_report.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class SettingsReport
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  SettingsReport.fromTrusted({
    required List<String> applied,
    required List<String> immutable,
    required List<UnsupportedSetting> unsupported,
    required List<String> unchanged,
  }) : applied = List<String>.unmodifiable(applied),
       immutable = List<String>.unmodifiable(immutable),
       unsupported = List<UnsupportedSetting>.unmodifiable(unsupported),
       unchanged = List<String>.unmodifiable(unchanged);

  final List<String> applied;

  final List<String> immutable;

  final List<UnsupportedSetting> unsupported;

  final List<String> unchanged;

  static const SettingsReportLenses lenses = SettingsReportLenses();

  static const String appliedPointer = '/applied';

  static const String immutablePointer = '/immutable';

  static const String unsupportedPointer = '/unsupported';

  static const String unchangedPointer = '/unchanged';

  SettingsReportCopyWith get copyWith => _SettingsReportCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SettingsReport &&
        ZorphyCollections.equals(this.applied, other.applied) &&
        ZorphyCollections.equals(this.immutable, other.immutable) &&
        ZorphyCollections.equals(this.unsupported, other.unsupported) &&
        ZorphyCollections.equals(this.unchanged, other.unchanged);
  }

  @override
  int get hashCode => Object.hashAll([
    ZorphyCollections.hash(applied),
    ZorphyCollections.hash(immutable),
    ZorphyCollections.hash(unsupported),
    ZorphyCollections.hash(unchanged),
  ]);

  @override
  String toString() =>
      'SettingsReport(applied: ${applied}, immutable: ${immutable}, unsupported: ${unsupported}, unchanged: ${unchanged})';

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
          'applied',
          'immutable',
          'unsupported',
          'unchanged',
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
    final Object? raw_immutable = rawMap['immutable'];
    List<String>? _immutable;
    final list_immutable = _boundaryList(
      raw_immutable,
      immutablePointer,
      violations,
    );
    if (list_immutable != null) {
      final decoded_immutable = <String>[];
      for (var i = 0; i < list_immutable.length; i++) {
        final path_immutable = immutablePointer + '[$i]';
        final element_immutable = _boundaryAs<String>(
          list_immutable[i],
          path_immutable,
          violations,
        );
        if (element_immutable != null) {
          decoded_immutable.add(element_immutable);
        }
      }
      _immutable = decoded_immutable;
    }
    final Object? raw_unsupported = rawMap['unsupported'];
    List<UnsupportedSetting>? _unsupported;
    final list_unsupported = _boundaryList(
      raw_unsupported,
      unsupportedPointer,
      violations,
    );
    if (list_unsupported != null) {
      final decoded_unsupported = <UnsupportedSetting>[];
      for (var i = 0; i < list_unsupported.length; i++) {
        final path_unsupported = unsupportedPointer + '[$i]';
        final element_unsupported = _boundaryObject(
          list_unsupported[i],
          path_unsupported,
          violations,
        );
        if (element_unsupported != null) {
          UnsupportedSetting.fromWire(
            element_unsupported,
            mode: mode,
            depth: depth + 1,
            maxDepth: maxDepth,
          ).fold(
            (value) => decoded_unsupported.add(value),
            (error) => violations.addAll(
              _boundaryPrefix(error.violations, path_unsupported),
            ),
          );
        }
      }
      _unsupported = decoded_unsupported;
    }
    final Object? raw_unchanged = rawMap['unchanged'];
    List<String>? _unchanged;
    final list_unchanged = _boundaryList(
      raw_unchanged,
      unchangedPointer,
      violations,
    );
    if (list_unchanged != null) {
      final decoded_unchanged = <String>[];
      for (var i = 0; i < list_unchanged.length; i++) {
        final path_unchanged = unchangedPointer + '[$i]';
        final element_unchanged = _boundaryAs<String>(
          list_unchanged[i],
          path_unchanged,
          violations,
        );
        if (element_unchanged != null) {
          decoded_unchanged.add(element_unchanged);
        }
      }
      _unchanged = decoded_unchanged;
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<SettingsReport>(
        targetType: 'SettingsReport',
        violations: violations,
      );
    }
    return BoundaryOk<SettingsReport>(
      SettingsReport.fromTrusted(
        applied: _applied!,
        immutable: _immutable!,
        unsupported: _unsupported!,
        unchanged: _unchanged!,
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
    map['applied'] = this.applied;
    map['immutable'] = this.immutable;
    map['unsupported'] = this.unsupported
        .map((e) => e.toWire(depth: depth + 1, maxDepth: maxDepth))
        .toList();
    map['unchanged'] = this.unchanged;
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
      appliedPointer => ZorphyLens<SettingsReport, Object?>(
        path: appliedPointer,
        get: (root) => root.applied,
        set: (root, value) => root.copyWith(applied: value as List<String>),
      ),
      immutablePointer => ZorphyLens<SettingsReport, Object?>(
        path: immutablePointer,
        get: (root) => root.immutable,
        set: (root, value) => root.copyWith(immutable: value as List<String>),
      ),
      unsupportedPointer => ZorphyLens<SettingsReport, Object?>(
        path: unsupportedPointer,
        get: (root) => root.unsupported,
        set: (root, value) =>
            root.copyWith(unsupported: value as List<UnsupportedSetting>),
      ),
      unchangedPointer => ZorphyLens<SettingsReport, Object?>(
        path: unchangedPointer,
        get: (root) => root.unchanged,
        set: (root, value) => root.copyWith(unchanged: value as List<String>),
      ),
      _ => null,
    };
  }
}

abstract interface class SettingsReportCopyWith {
  SettingsReport call({
    List<String>? applied,
    List<String>? immutable,
    List<UnsupportedSetting>? unsupported,
    List<String>? unchanged,
  });
}

final class _SettingsReportCopyWith implements SettingsReportCopyWith {
  const _SettingsReportCopyWith(this._value);

  final SettingsReport _value;

  @override
  SettingsReport call({
    Object? applied,
    Object? immutable,
    Object? unsupported,
    Object? unchanged,
  }) {
    _value;
    return SettingsReport.fromTrusted(
      applied: applied == null ? _value.applied : applied as List<String>,
      immutable: immutable == null
          ? _value.immutable
          : immutable as List<String>,
      unsupported: unsupported == null
          ? _value.unsupported
          : unsupported as List<UnsupportedSetting>,
      unchanged: unchanged == null
          ? _value.unchanged
          : unchanged as List<String>,
    );
  }
}

class SettingsReportMockData {
  SettingsReportMockData._();

  static SettingsReport single({int seed = 0, int depth = 0}) {
    return SettingsReport.fromTrusted(
      applied: ['applied-${seed}'],
      immutable: ['immutable-${seed}'],
      unsupported: [],
      unchanged: ['unchanged-${seed}'],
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
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

List<FieldViolation> _boundaryPrefix(
  List<FieldViolation> violations,
  String path,
) {
  return violations
      .map(
        (violation) => FieldViolation(
          path: path + violation.path,
          expected: violation.expected,
          actual: violation.actual,
          code: violation.code,
        ),
      )
      .toList();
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

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Map<String, Object?>',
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
  if (value is List<Object?>) return value;
  if (value is List) return List<Object?>.of(value);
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

  ZorphyLens<SettingsReport, List<String>> get applied =>
      const ZorphyLens<SettingsReport, List<String>>(
        path: SettingsReport.appliedPointer,
        get: _getApplied,
        set: _setApplied,
      );

  static List<String> _getApplied(SettingsReport root) => root.applied;

  static SettingsReport _setApplied(SettingsReport root, List<String> value) =>
      root.copyWith(applied: value);

  ZorphyLens<SettingsReport, List<String>> get immutable =>
      const ZorphyLens<SettingsReport, List<String>>(
        path: SettingsReport.immutablePointer,
        get: _getImmutable,
        set: _setImmutable,
      );

  static List<String> _getImmutable(SettingsReport root) => root.immutable;

  static SettingsReport _setImmutable(
    SettingsReport root,
    List<String> value,
  ) => root.copyWith(immutable: value);

  ZorphyLens<SettingsReport, List<UnsupportedSetting>> get unsupported =>
      const ZorphyLens<SettingsReport, List<UnsupportedSetting>>(
        path: SettingsReport.unsupportedPointer,
        get: _getUnsupported,
        set: _setUnsupported,
      );

  static List<UnsupportedSetting> _getUnsupported(SettingsReport root) =>
      root.unsupported;

  static SettingsReport _setUnsupported(
    SettingsReport root,
    List<UnsupportedSetting> value,
  ) => root.copyWith(unsupported: value);

  ZorphyLens<SettingsReport, List<String>> get unchanged =>
      const ZorphyLens<SettingsReport, List<String>>(
        path: SettingsReport.unchangedPointer,
        get: _getUnchanged,
        set: _setUnchanged,
      );

  static List<String> _getUnchanged(SettingsReport root) => root.unchanged;

  static SettingsReport _setUnchanged(
    SettingsReport root,
    List<String> value,
  ) => root.copyWith(unchanged: value);
}

/// Typed field descriptors over [SettingsReport] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `SettingsReportFields.all`.
abstract final class SettingsReportFields {
  static const ZorphyField<SettingsReport, List<String>> applied =
      ZorphyField<SettingsReport, List<String>>(
        name: 'applied',
        jsonKey: 'applied',
        pointer: SettingsReport.appliedPointer,
        get: _getApplied,
        set: _setApplied,
      );

  static const ZorphyField<SettingsReport, List<String>> immutable =
      ZorphyField<SettingsReport, List<String>>(
        name: 'immutable',
        jsonKey: 'immutable',
        pointer: SettingsReport.immutablePointer,
        get: _getImmutable,
        set: _setImmutable,
      );

  static const ZorphyField<SettingsReport, List<UnsupportedSetting>>
  unsupported = ZorphyField<SettingsReport, List<UnsupportedSetting>>(
    name: 'unsupported',
    jsonKey: 'unsupported',
    pointer: SettingsReport.unsupportedPointer,
    get: _getUnsupported,
    set: _setUnsupported,
  );

  static const ZorphyField<SettingsReport, List<String>> unchanged =
      ZorphyField<SettingsReport, List<String>>(
        name: 'unchanged',
        jsonKey: 'unchanged',
        pointer: SettingsReport.unchangedPointer,
        get: _getUnchanged,
        set: _setUnchanged,
      );

  static final List<ZorphyField<SettingsReport, Object?>> all =
      List.unmodifiable([
        applied.asObject,
        immutable.asObject,
        unsupported.asObject,
        unchanged.asObject,
      ]);

  static List<String> _getApplied(SettingsReport root) => root.applied;

  static SettingsReport _setApplied(SettingsReport root, List<String> value) =>
      root.copyWith(applied: value);

  static List<String> _getImmutable(SettingsReport root) => root.immutable;

  static SettingsReport _setImmutable(
    SettingsReport root,
    List<String> value,
  ) => root.copyWith(immutable: value);

  static List<UnsupportedSetting> _getUnsupported(SettingsReport root) =>
      root.unsupported;

  static SettingsReport _setUnsupported(
    SettingsReport root,
    List<UnsupportedSetting> value,
  ) => root.copyWith(unsupported: value);

  static List<String> _getUnchanged(SettingsReport root) => root.unchanged;

  static SettingsReport _setUnchanged(
    SettingsReport root,
    List<String> value,
  ) => root.copyWith(unchanged: value);
}

// dart format width=80
part of 'effective_settings.dart';

// ignore_for_file: type=lint
final class EffectiveSettings
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const EffectiveSettings.fromTrusted({
    required this.settings,
    required this.report,
  });

  final WebViewSettings settings;

  final SettingsReport report;

  static const EffectiveSettingsLenses lenses = EffectiveSettingsLenses();

  static const ZorphyValueDescriptor<EffectiveSettings> descriptor =
      _EffectiveSettingsDescriptor._();

  static const String settingsPointer = '/settings';

  static const String reportPointer = '/report';

  EffectiveSettingsCopyWith get copyWith => _EffectiveSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EffectiveSettings &&
        this.settings == other.settings &&
        this.report == other.report;
  }

  @override
  int get hashCode => Object.hashAll([settings, report]);

  @override
  String toString() =>
      'EffectiveSettings(settings: ${settings}, report: ${report})';

  static ZorphyBoundaryResult<EffectiveSettings> fromWire(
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
      return BoundaryErr<EffectiveSettings>(
        targetType: 'EffectiveSettings',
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
        if (!<String>{'settings', 'report'}.contains(key)) {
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
    final Object? raw_settings = rawMap['settings'];
    WebViewSettings? _settings;
    final map_settings = _boundaryObject(
      raw_settings,
      settingsPointer,
      violations,
    );
    if (map_settings != null) {
      WebViewSettings.fromWire(
        map_settings,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _settings = value;
        },
        (error) => violations.addAll(
          _boundaryPrefix(error.violations, settingsPointer),
        ),
      );
    }
    final Object? raw_report = rawMap['report'];
    SettingsReport? _report;
    final map_report = _boundaryObject(raw_report, reportPointer, violations);
    if (map_report != null) {
      SettingsReport.fromWire(
        map_report,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _report = value;
        },
        (error) =>
            violations.addAll(_boundaryPrefix(error.violations, reportPointer)),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<EffectiveSettings>(
        targetType: 'EffectiveSettings',
        violations: violations,
      );
    }
    return BoundaryOk<EffectiveSettings>(
      EffectiveSettings.fromTrusted(settings: _settings!, report: _report!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding EffectiveSettings',
      );
    }
    final map = <String, Object?>{};
    map['settings'] = this.settings.toWire(
      depth: depth + 1,
      maxDepth: maxDepth,
    );
    map['report'] = this.report.toWire(depth: depth + 1, maxDepth: maxDepth);
    return map;
  }

  static ZorphyBoundaryResult<EffectiveSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return EffectiveSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [EffectiveSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<EffectiveSettings, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/settings/')) {
        final nested = WebViewSettings.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<EffectiveSettings, WebViewSettings>(
          path: settingsPointer,
          get: (root) => root.settings,
          set: (root, value) => root.copyWith(settings: value),
        ).then(nested);
      }
      if (pointer.startsWith('/report/')) {
        final nested = SettingsReport.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<EffectiveSettings, SettingsReport>(
          path: reportPointer,
          get: (root) => root.report,
          set: (root, value) => root.copyWith(report: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      settingsPointer => ZorphyLens<EffectiveSettings, Object?>(
        path: settingsPointer,
        get: (root) => root.settings,
        set: (root, value) => root.copyWith(settings: value as WebViewSettings),
      ),
      reportPointer => ZorphyLens<EffectiveSettings, Object?>(
        path: reportPointer,
        get: (root) => root.report,
        set: (root, value) => root.copyWith(report: value as SettingsReport),
      ),
      _ => null,
    };
  }
}

abstract interface class EffectiveSettingsCopyWith {
  EffectiveSettings call({WebViewSettings? settings, SettingsReport? report});
}

final class _EffectiveSettingsCopyWith implements EffectiveSettingsCopyWith {
  const _EffectiveSettingsCopyWith(this._value);

  final EffectiveSettings _value;

  @override
  EffectiveSettings call({Object? settings, Object? report}) {
    _value;
    return EffectiveSettings.fromTrusted(
      settings: settings == null
          ? _value.settings
          : settings as WebViewSettings,
      report: report == null ? _value.report : report as SettingsReport,
    );
  }
}

class EffectiveSettingsMockData {
  EffectiveSettingsMockData._();

  static EffectiveSettings single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'EffectiveSettingsMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return EffectiveSettings.fromTrusted(
      settings: WebViewSettingsMockData.single(seed: seed, depth: depth + 1),
      report: SettingsReportMockData.single(seed: seed, depth: depth + 1),
    );
  }

  static EffectiveSettings? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<EffectiveSettings> list({int count = 10}) {
    return List<EffectiveSettings>.generate(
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

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) {
    return value;
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Map<String, Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [EffectiveSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `EffectiveSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class EffectiveSettingsLenses {
  const EffectiveSettingsLenses();

  ZorphyLens<EffectiveSettings, WebViewSettings> get settings =>
      const ZorphyLens<EffectiveSettings, WebViewSettings>(
        path: EffectiveSettings.settingsPointer,
        get: _getSettings,
        set: _setSettings,
      );

  static WebViewSettings _getSettings(EffectiveSettings root) => root.settings;

  static EffectiveSettings _setSettings(
    EffectiveSettings root,
    WebViewSettings value,
  ) => root.copyWith(settings: value);

  ZorphyLens<EffectiveSettings, SettingsReport> get report =>
      const ZorphyLens<EffectiveSettings, SettingsReport>(
        path: EffectiveSettings.reportPointer,
        get: _getReport,
        set: _setReport,
      );

  static SettingsReport _getReport(EffectiveSettings root) => root.report;

  static EffectiveSettings _setReport(
    EffectiveSettings root,
    SettingsReport value,
  ) => root.copyWith(report: value);
}

/// Typed field descriptors over [EffectiveSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `EffectiveSettingsFields.all`.
abstract final class EffectiveSettingsFields {
  static const ZorphyField<EffectiveSettings, WebViewSettings> settings =
      ZorphyField<EffectiveSettings, WebViewSettings>(
        name: 'settings',
        jsonKey: 'settings',
        pointer: EffectiveSettings.settingsPointer,
        get: _getSettings,
        set: _setSettings,
      );

  static const ZorphyField<EffectiveSettings, SettingsReport> report =
      ZorphyField<EffectiveSettings, SettingsReport>(
        name: 'report',
        jsonKey: 'report',
        pointer: EffectiveSettings.reportPointer,
        get: _getReport,
        set: _setReport,
      );

  static final List<ZorphyField<EffectiveSettings, Object?>> all =
      List.unmodifiable([settings.asObject, report.asObject]);

  static WebViewSettings _getSettings(EffectiveSettings root) => root.settings;

  static EffectiveSettings _setSettings(
    EffectiveSettings root,
    WebViewSettings value,
  ) => root.copyWith(settings: value);

  static SettingsReport _getReport(EffectiveSettings root) => root.report;

  static EffectiveSettings _setReport(
    EffectiveSettings root,
    SettingsReport value,
  ) => root.copyWith(report: value);
}

/// The reflection-free value descriptor for [EffectiveSettings] (arrrrny/zorphy#1167).
final class _EffectiveSettingsDescriptor
    implements ZorphyValueDescriptor<EffectiveSettings> {
  const _EffectiveSettingsDescriptor._();

  String get typeName {
    return 'EffectiveSettings';
  }

  List<Field<EffectiveSettings, Object?>> get fields {
    return [
      Field<EffectiveSettings, Object?>(
        'settings',
        (entity) => entity.settings,
        (entity, value) => entity.copyWith(settings: value as WebViewSettings),
      ),
      Field<EffectiveSettings, Object?>(
        'report',
        (entity) => entity.report,
        (entity, value) => entity.copyWith(report: value as SettingsReport),
      ),
    ];
  }

  Map<String, Object?> toWire(EffectiveSettings entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<EffectiveSettings> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return EffectiveSettings.fromWire(raw, mode: mode);
  }

  Field<EffectiveSettings, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

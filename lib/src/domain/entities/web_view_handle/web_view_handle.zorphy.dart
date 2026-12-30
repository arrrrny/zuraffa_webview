// dart format width=80
part of 'web_view_handle.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebViewHandle
    implements ZorphyEntityBase<String>, ZorphyBoundedWireEncodable {
  const WebViewHandle.fromTrusted({required this.id, this.settingsReport});

  final String id;

  final SettingsReport? settingsReport;

  static const WebViewHandleLenses lenses = WebViewHandleLenses();

  static const ZorphySingleKeyDescriptor<WebViewHandle> descriptor =
      _WebViewHandleDescriptor._();

  static const String idPointer = '/id';

  static const String settingsReportPointer = '/settingsReport';

  WebViewHandleCopyWith get copyWith => _WebViewHandleCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebViewHandle &&
        this.id == other.id &&
        this.settingsReport == other.settingsReport;
  }

  @override
  int get hashCode => Object.hashAll([id, settingsReport]);

  @override
  String toString() =>
      'WebViewHandle(id: ${id}, settingsReport: ${settingsReport})';

  String get principalKey => id;

  static ZorphyBoundaryResult<WebViewHandle> fromWire(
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
      return BoundaryErr<WebViewHandle>(
        targetType: 'WebViewHandle',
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
        if (!<String>{'id', 'settingsReport'}.contains(key)) {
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
    final Object? raw_id = rawMap['id'];
    final String? _id = _boundaryAs<String>(raw_id, idPointer, violations);
    final Object? raw_settingsReport = rawMap['settingsReport'];
    SettingsReport? _settingsReport;
    if (raw_settingsReport != null) {
      final map_settingsReport = _boundaryObject(
        raw_settingsReport,
        settingsReportPointer,
        violations,
      );
      if (map_settingsReport != null) {
        SettingsReport.fromWire(
          map_settingsReport,
          mode: mode,
          depth: depth + 1,
          maxDepth: maxDepth,
        ).fold(
          (value) {
            _settingsReport = value;
          },
          (error) => violations.addAll(
            _boundaryPrefix(error.violations, settingsReportPointer),
          ),
        );
      }
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebViewHandle>(
        targetType: 'WebViewHandle',
        violations: violations,
      );
    }
    return BoundaryOk<WebViewHandle>(
      WebViewHandle.fromTrusted(id: _id!, settingsReport: _settingsReport),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebViewHandle',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    final _settingsReport = this.settingsReport;
    if (_settingsReport != null) {
      map['settingsReport'] = _settingsReport.toWire(
        depth: depth + 1,
        maxDepth: maxDepth,
      );
    }
    return map;
  }

  static ZorphyBoundaryResult<WebViewHandle> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebViewHandle.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebViewHandle].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebViewHandle, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<WebViewHandle, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      settingsReportPointer => ZorphyLens<WebViewHandle, Object?>(
        path: settingsReportPointer,
        get: (root) => root.settingsReport,
        set: (root, value) =>
            root.copyWith(settingsReport: value as SettingsReport?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebViewHandleCopyWith {
  WebViewHandle call({String? id, Object? settingsReport = _sentinel});
}

final class _WebViewHandleCopyWith implements WebViewHandleCopyWith {
  const _WebViewHandleCopyWith(this._value);

  final WebViewHandle _value;

  @override
  WebViewHandle call({Object? id, Object? settingsReport = _sentinel}) {
    _value;
    return WebViewHandle.fromTrusted(
      id: id == null ? _value.id : id as String,
      settingsReport: _zorphyCopyWithIdentical(settingsReport, _sentinel)
          ? _value.settingsReport
          : settingsReport as SettingsReport?,
    );
  }
}

final class WebViewHandlePatch implements ZorphyPatch<WebViewHandle> {
  WebViewHandlePatch({
    PatchValue<String> id = const PatchValue.unchanged(),
    PatchValue<SettingsReport?> settingsReport = const PatchValue.unchanged(),
  }) : id = id,
       settingsReport = settingsReport;

  final PatchValue<String> id;

  final PatchValue<SettingsReport?> settingsReport;

  WebViewHandlePatch withId(String value) {
    return WebViewHandlePatch(
      id: PatchValue.set(value),
      settingsReport: this.settingsReport,
    );
  }

  WebViewHandlePatch withSettingsReport(SettingsReport? value) {
    return WebViewHandlePatch(
      id: this.id,
      settingsReport: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return id.isUnchanged && settingsReport.isUnchanged;
  }

  @override
  bool get isNotEmpty {
    return !isEmpty;
  }

  @override
  Set<String> get changedPaths {
    final paths = <String>{};
    for (final pointer in this.id.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewHandle.idPointer
            : '${WebViewHandle.idPointer}$pointer',
      );
    }
    for (final pointer in this.settingsReport.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewHandle.settingsReportPointer
            : '${WebViewHandle.settingsReportPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  WebViewHandle apply(covariant WebViewHandle target) {
    if (isEmpty) return target;
    return target.copyWith(
      id: this.id.isUnchanged ? target.id : this.id.valueOrNull,
      settingsReport: this.settingsReport.isUnchanged
          ? target.settingsReport
          : this.settingsReport.valueOrNull,
    );
  }

  @override
  WebViewHandlePatch compose(ZorphyPatch<WebViewHandle> next) {
    if (next.isEmpty) return this;
    if (next is! WebViewHandlePatch) {
      throw ArgumentError.value(
        next,
        'next',
        'WebViewHandlePatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return WebViewHandlePatch(
      id: next.id.isUnchanged ? this.id : next.id,
      settingsReport: next.settingsReport.isUnchanged
          ? this.settingsReport
          : next.settingsReport,
    );
  }

  @override
  WebViewHandlePatch invert(WebViewHandle before) {
    return WebViewHandlePatch(
      id: this.id.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.id),
      settingsReport: this.settingsReport.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.settingsReport),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.id.isSet) wire['id'] = this.id.valueOrNull;
    if (this.settingsReport.isSet)
      wire['settingsReport'] = this.settingsReport.valueOrNull?.toWire();
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'WebViewHandle',
      'patchKind': 'WebViewHandle',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static WebViewHandlePatch diff(WebViewHandle previous, WebViewHandle next) {
    if (identical(previous, next)) return WebViewHandlePatch();
    final patch_id = previous.id != next.id
        ? PatchValue<String>.set(next.id)
        : const PatchValue<String>.unchanged();
    final patch_settingsReport = previous.settingsReport != next.settingsReport
        ? PatchValue<SettingsReport?>.set(next.settingsReport)
        : const PatchValue<SettingsReport?>.unchanged();
    return WebViewHandlePatch(
      id: patch_id,
      settingsReport: patch_settingsReport,
    );
  }

  static ZorphyBoundaryResult<WebViewHandlePatch> fromWire(
    Map<String, Object?> raw,
  ) {
    final violations = <FieldViolation>[];
    final ops = ZorphyPatchWire.opsOf(raw, '', violations);
    final prefix = ZorphyPatchWire.opsPathOf(raw);
    PatchValue<String>? idValue;
    if (ops != null && ops.containsKey('id')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['id'],
        '$prefix/id',
        violations,
      );
      idValue = (() {
        final idDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/id',
          violations,
        );
        return idDecoded == null ? null : PatchValue<String>.set(idDecoded);
      })();
    }
    PatchValue<SettingsReport?>? settingsReportValue;
    if (ops != null && ops.containsKey('settingsReport')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['settingsReport'],
        '$prefix/settingsReport',
        violations,
      );
      settingsReportValue = (() {
        if (rawValue == null) return PatchValue<SettingsReport?>.set(null);
        final settingsReportDecoded = (() {
          final map = ZorphyPatchWire.asObject(
            rawValue,
            '$prefix/settingsReport',
            violations,
          );
          return map == null
              ? null
              : SettingsReport.fromWire(map)
                    .fold<SettingsReport?>((decoded) => decoded, (error) {
                      violations.addAll(
                        ZorphyPatchWire.prefix(
                          error.violations,
                          '$prefix/settingsReport',
                        ),
                      );
                      return null;
                    });
        })();
        return settingsReportDecoded == null
            ? null
            : PatchValue<SettingsReport?>.set(settingsReportDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebViewHandlePatch>(
        targetType: 'WebViewHandlePatch',
        violations: violations,
      );
    }
    return BoundaryOk<WebViewHandlePatch>(
      WebViewHandlePatch(
        id: idValue ?? const PatchValue<String>.unchanged(),
        settingsReport:
            settingsReportValue ??
            const PatchValue<SettingsReport?>.unchanged(),
      ),
    );
  }
}

class WebViewHandleMockData {
  WebViewHandleMockData._();

  static WebViewHandle single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'WebViewHandleMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return WebViewHandle.fromTrusted(
      id: '1f77ddc5-49df-4456-81f4-49df45651f77',
      settingsReport: SettingsReportMockData.maybeSingle(
        seed: seed,
        depth: depth + 1,
      ),
    );
  }

  static WebViewHandle? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebViewHandle> list({int count = 10}) {
    return List<WebViewHandle>.generate(count, (index) => single(seed: index));
  }

  static WebViewHandlePatch samplePatch() {
    var patch = WebViewHandlePatch();
    patch = patch.withId('1f77ddc5-49df-4456-81f4-49df45651f77');
    patch = patch.withSettingsReport(
      SettingsReportMockData.maybeSingle(seed: 0, depth: 1),
    );
    return patch;
  }
}

class WebViewHandleWireFixtures {
  WebViewHandleWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return WebViewHandleMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('id'));
    maps.add(Map<String, Object?>.of(base)..['id'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['settingsReport'] = 'not-a-list');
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

/// Typed lenses over [WebViewHandle] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebViewHandle.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebViewHandleLenses {
  const WebViewHandleLenses();

  ZorphyLens<WebViewHandle, String> get id =>
      const ZorphyLens<WebViewHandle, String>(
        path: WebViewHandle.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(WebViewHandle root) => root.id;

  static WebViewHandle _setId(WebViewHandle root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<WebViewHandle, SettingsReport?> get settingsReport =>
      const ZorphyLens<WebViewHandle, SettingsReport?>(
        path: WebViewHandle.settingsReportPointer,
        get: _getSettingsReport,
        set: _setSettingsReport,
      );

  static SettingsReport? _getSettingsReport(WebViewHandle root) =>
      root.settingsReport;

  static WebViewHandle _setSettingsReport(
    WebViewHandle root,
    SettingsReport? value,
  ) => root.copyWith(settingsReport: value);
}

/// Typed field descriptors over [WebViewHandle] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebViewHandleFields.all`.
abstract final class WebViewHandleFields {
  static const ZorphyField<WebViewHandle, String> id =
      ZorphyField<WebViewHandle, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: WebViewHandle.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<WebViewHandle, SettingsReport?> settingsReport =
      ZorphyField<WebViewHandle, SettingsReport?>(
        name: 'settingsReport',
        jsonKey: 'settingsReport',
        pointer: WebViewHandle.settingsReportPointer,
        get: _getSettingsReport,
        set: _setSettingsReport,
      );

  static final List<ZorphyField<WebViewHandle, Object?>> all =
      List.unmodifiable([id.asObject, settingsReport.asObject]);

  static String _getId(WebViewHandle root) => root.id;

  static WebViewHandle _setId(WebViewHandle root, String value) =>
      root.copyWith(id: value);

  static SettingsReport? _getSettingsReport(WebViewHandle root) =>
      root.settingsReport;

  static WebViewHandle _setSettingsReport(
    WebViewHandle root,
    SettingsReport? value,
  ) => root.copyWith(settingsReport: value);
}

/// The reflection-free descriptor for [WebViewHandle] (issue #251).
final class _WebViewHandleDescriptor
    implements
        ZorphySingleKeyDescriptor<WebViewHandle>,
        ZorphyPatchWireDecodable<WebViewHandle>,
        ZorphyKeyMapDigestible<WebViewHandle>,
        ZorphySingleKeyDigestible<WebViewHandle> {
  const _WebViewHandleDescriptor._();

  String get typeName {
    return 'WebViewHandle';
  }

  int get schemaVersion {
    return 1;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return null;
  }

  List<Field<WebViewHandle, Object?>> get principalKeyFields {
    return [
      Field<WebViewHandle, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
    ];
  }

  Field<WebViewHandle, Object?> get principalKeyField {
    return principalKeyFields.single;
  }

  Map<String, Object?> encodeKey(WebViewHandle entity) {
    return <String, Object?>{'id': entity.id};
  }

  ZorphyBoundaryResult<void> validateKey(WebViewHandle entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'WebViewHandle',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(WebViewHandle entity) {
    return _keySegment('id', entity.id);
  }

  static String _keySegment(String field, Object? value) {
    final text = value == null ? '' : value.toString();
    final tag = value == null ? '~' : '=';
    return '${field.length}:$field^@$tag${text.length}:$text|';
  }

  String keyDigestOf(Object key) {
    if (key is! String) {
      throw ArgumentError.value(key, 'id', 'expected String');
    }
    return _keySegment('id', key);
  }

  Object? keyComponent(WebViewHandle entity, String field) {
    switch (field) {
      case 'id':
        return entity.id;
    }
    return null;
  }

  ZorphyBoundaryResult<String> decodeKey(Map<String, Object?> key) {
    final violations = <FieldViolation>[];
    final c0 = key['id'];
    if (c0 is! String) {
      violations.add(
        FieldViolation(
          path: WebViewHandle.idPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'WebViewHandle',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk(c0 as String);
  }

  List<Field<WebViewHandle, Object?>> get fields {
    return [
      Field<WebViewHandle, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<WebViewHandle, Object?>(
        'settingsReport',
        (entity) => entity.settingsReport,
        (entity, value) =>
            entity.copyWith(settingsReport: value as SettingsReport?),
      ),
    ];
  }

  List<ZorphyIndex<WebViewHandle>> get indexes {
    return const <ZorphyIndex<WebViewHandle>>[];
  }

  ZorphyPatch<WebViewHandle> diff(WebViewHandle previous, WebViewHandle next) {
    return WebViewHandlePatch.diff(previous, next);
  }

  WebViewHandle applyPatch(
    WebViewHandle entity,
    ZorphyPatch<WebViewHandle> patch,
  ) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(WebViewHandle entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<WebViewHandle> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return WebViewHandle.fromWire(raw, mode: mode);
  }

  ZorphyBoundaryResult<ZorphyPatch<WebViewHandle>> patchFromWire(
    Map<String, Object?> raw,
  ) {
    return WebViewHandlePatch.fromWire(raw)
        .fold<ZorphyBoundaryResult<ZorphyPatch<WebViewHandle>>>(
          (value) => BoundaryOk<ZorphyPatch<WebViewHandle>>(value),
          (error) => BoundaryErr<ZorphyPatch<WebViewHandle>>(
            targetType: error.targetType,
            violations: error.violations,
          ),
        );
  }

  ZorphyBoundaryResult<String> keyDigestFromMap(Map<String, Object?> key) {
    final decoded = decodeKey(key);
    return decoded.fold<ZorphyBoundaryResult<String>>(
      (value) => BoundaryOk<String>(_keySegment('id', value)),
      (error) => BoundaryErr<String>(
        targetType: error.targetType,
        violations: error.violations,
      ),
    );
  }

  Object principalKeyOf(WebViewHandle entity) {
    return entity.id;
  }

  Field<WebViewHandle, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(
    ZorphyPatch<WebViewHandle> a,
    ZorphyPatch<WebViewHandle> b,
  ) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<WebViewHandle> composePatches(
    ZorphyPatch<WebViewHandle> base,
    ZorphyPatch<WebViewHandle> next,
  ) {
    return base.compose(next);
  }
}

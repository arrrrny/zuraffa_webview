// dart format width=80
part of 'web_view_handle.dart';

// ignore_for_file: UNNECESSARY_CAST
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
  const WebViewHandle.fromTrusted({required this.id, this.settingsReportJson});

  final String id;

  final String? settingsReportJson;

  static const WebViewHandleLenses lenses = WebViewHandleLenses();

  static const ZorphySingleKeyDescriptor<WebViewHandle> descriptor =
      _WebViewHandleDescriptor._();

  static const String idPointer = '/id';

  static const String settingsReportJsonPointer = '/settingsReportJson';

  WebViewHandleCopyWith get copyWith => _WebViewHandleCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebViewHandle &&
        this.id == other.id &&
        this.settingsReportJson == other.settingsReportJson;
  }

  @override
  int get hashCode => Object.hashAll([id, settingsReportJson]);

  @override
  String toString() =>
      'WebViewHandle(id: ${id}, settingsReportJson: ${settingsReportJson})';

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
        if (!<String>{'id', 'settingsReportJson'}.contains(key)) {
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
    final Object? raw_settingsReportJson = rawMap['settingsReportJson'];
    String? _settingsReportJson;
    if (raw_settingsReportJson != null) {
      _settingsReportJson = _boundaryAs<String>(
        raw_settingsReportJson,
        settingsReportJsonPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebViewHandle>(
        targetType: 'WebViewHandle',
        violations: violations,
      );
    }
    return BoundaryOk<WebViewHandle>(
      WebViewHandle.fromTrusted(
        id: _id!,
        settingsReportJson: _settingsReportJson,
      ),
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
    final _settingsReportJson = this.settingsReportJson;
    if (_settingsReportJson != null) {
      map['settingsReportJson'] = _settingsReportJson;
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
      settingsReportJsonPointer => ZorphyLens<WebViewHandle, Object?>(
        path: settingsReportJsonPointer,
        get: (root) => root.settingsReportJson,
        set: (root, value) =>
            root.copyWith(settingsReportJson: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebViewHandleCopyWith {
  WebViewHandle call({String? id, String? settingsReportJson});
}

final class _WebViewHandleCopyWith implements WebViewHandleCopyWith {
  const _WebViewHandleCopyWith(this._value);

  final WebViewHandle _value;

  @override
  WebViewHandle call({Object? id, Object? settingsReportJson = _sentinel}) {
    _value;
    return WebViewHandle.fromTrusted(
      id: id == null ? _value.id : id as String,
      settingsReportJson:
          _zorphyCopyWithIdentical(settingsReportJson, _sentinel)
          ? _value.settingsReportJson
          : settingsReportJson as String?,
    );
  }
}

final class WebViewHandlePatch implements ZorphyPatch<WebViewHandle> {
  WebViewHandlePatch({
    PatchValue<String> id = const PatchValue.unchanged(),
    PatchValue<String?> settingsReportJson = const PatchValue.unchanged(),
  }) : id = id,
       settingsReportJson = settingsReportJson;

  final PatchValue<String> id;

  final PatchValue<String?> settingsReportJson;

  WebViewHandlePatch withId(String value) {
    return WebViewHandlePatch(
      id: PatchValue.set(value),
      settingsReportJson: this.settingsReportJson,
    );
  }

  WebViewHandlePatch withSettingsReportJson(String? value) {
    return WebViewHandlePatch(
      id: this.id,
      settingsReportJson: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return id.isUnchanged && settingsReportJson.isUnchanged;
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
    for (final pointer in this.settingsReportJson.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewHandle.settingsReportJsonPointer
            : '${WebViewHandle.settingsReportJsonPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  WebViewHandle apply(covariant WebViewHandle target) {
    if (isEmpty) return target;
    return target.copyWith(
      id: this.id.isUnchanged ? target.id : this.id.valueOrNull,
      settingsReportJson: this.settingsReportJson.isUnchanged
          ? target.settingsReportJson
          : this.settingsReportJson.valueOrNull,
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
      settingsReportJson: next.settingsReportJson.isUnchanged
          ? this.settingsReportJson
          : next.settingsReportJson,
    );
  }

  @override
  WebViewHandlePatch invert(WebViewHandle before) {
    return WebViewHandlePatch(
      id: this.id.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.id),
      settingsReportJson: this.settingsReportJson.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.settingsReportJson),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.id.isSet) wire['id'] = this.id.valueOrNull;
    if (this.settingsReportJson.isSet)
      wire['settingsReportJson'] = this.settingsReportJson.valueOrNull;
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
    final patch_settingsReportJson =
        previous.settingsReportJson != next.settingsReportJson
        ? PatchValue<String?>.set(next.settingsReportJson)
        : const PatchValue<String?>.unchanged();
    return WebViewHandlePatch(
      id: patch_id,
      settingsReportJson: patch_settingsReportJson,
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
    PatchValue<String?>? settingsReportJsonValue;
    if (ops != null && ops.containsKey('settingsReportJson')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['settingsReportJson'],
        '$prefix/settingsReportJson',
        violations,
      );
      settingsReportJsonValue = (() {
        if (rawValue == null) return PatchValue<String?>.set(null);
        final settingsReportJsonDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/settingsReportJson',
          violations,
        );
        return settingsReportJsonDecoded == null
            ? null
            : PatchValue<String?>.set(settingsReportJsonDecoded);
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
        settingsReportJson:
            settingsReportJsonValue ?? const PatchValue<String?>.unchanged(),
      ),
    );
  }
}

class WebViewHandleMockData {
  WebViewHandleMockData._();

  static WebViewHandle single({int seed = 0, int depth = 0}) {
    return WebViewHandle.fromTrusted(
      id: 'id-${seed}',
      settingsReportJson: 'settingsreportjson-${seed}',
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
    patch = patch.withId('id-${0}');
    patch = patch.withSettingsReportJson('settingsreportjson-${0}');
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
    maps.add(Map<String, Object?>.of(base)..['settingsReportJson'] = 12345);
    return maps;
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

  ZorphyLens<WebViewHandle, String?> get settingsReportJson =>
      const ZorphyLens<WebViewHandle, String?>(
        path: WebViewHandle.settingsReportJsonPointer,
        get: _getSettingsReportJson,
        set: _setSettingsReportJson,
      );

  static String? _getSettingsReportJson(WebViewHandle root) =>
      root.settingsReportJson;

  static WebViewHandle _setSettingsReportJson(
    WebViewHandle root,
    String? value,
  ) => root.copyWith(settingsReportJson: value);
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

  static const ZorphyField<WebViewHandle, String?> settingsReportJson =
      ZorphyField<WebViewHandle, String?>(
        name: 'settingsReportJson',
        jsonKey: 'settingsReportJson',
        pointer: WebViewHandle.settingsReportJsonPointer,
        get: _getSettingsReportJson,
        set: _setSettingsReportJson,
      );

  static final List<ZorphyField<WebViewHandle, Object?>> all =
      List.unmodifiable([id.asObject, settingsReportJson.asObject]);

  static String _getId(WebViewHandle root) => root.id;

  static WebViewHandle _setId(WebViewHandle root, String value) =>
      root.copyWith(id: value);

  static String? _getSettingsReportJson(WebViewHandle root) =>
      root.settingsReportJson;

  static WebViewHandle _setSettingsReportJson(
    WebViewHandle root,
    String? value,
  ) => root.copyWith(settingsReportJson: value);
}

/// The reflection-free descriptor for [WebViewHandle] (issue #251).
final class _WebViewHandleDescriptor
    implements ZorphySingleKeyDescriptor<WebViewHandle> {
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
        'settingsReportJson',
        (entity) => entity.settingsReportJson,
        (entity, value) =>
            entity.copyWith(settingsReportJson: value as String?),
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

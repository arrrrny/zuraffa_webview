// dart format width=80
part of 'service_worker_info.dart';

// ignore_for_file: type=lint
final class ServiceWorkerInfo
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const ServiceWorkerInfo.fromTrusted({
    required this.scope,
    required this.state,
    required this.origin,
  });

  final String scope;

  final String state;

  final String origin;

  static const ServiceWorkerInfoLenses lenses = ServiceWorkerInfoLenses();

  static const ZorphyValueDescriptor<ServiceWorkerInfo> descriptor =
      _ServiceWorkerInfoDescriptor._();

  static const String scopePointer = '/scope';

  static const String statePointer = '/state';

  static const String originPointer = '/origin';

  ServiceWorkerInfoCopyWith get copyWith => _ServiceWorkerInfoCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ServiceWorkerInfo &&
        this.scope == other.scope &&
        this.state == other.state &&
        this.origin == other.origin;
  }

  @override
  int get hashCode => Object.hashAll([scope, state, origin]);

  @override
  String toString() =>
      'ServiceWorkerInfo(scope: ${scope}, state: ${state}, origin: ${origin})';

  static ZorphyBoundaryResult<ServiceWorkerInfo> fromWire(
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
      return BoundaryErr<ServiceWorkerInfo>(
        targetType: 'ServiceWorkerInfo',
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
        if (!<String>{'scope', 'state', 'origin'}.contains(key)) {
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
    final Object? raw_scope = rawMap['scope'];
    final String? _scope = _boundaryAs<String>(
      raw_scope,
      scopePointer,
      violations,
    );
    final Object? raw_state = rawMap['state'];
    final String? _state = _boundaryAs<String>(
      raw_state,
      statePointer,
      violations,
    );
    final Object? raw_origin = rawMap['origin'];
    final String? _origin = _boundaryAs<String>(
      raw_origin,
      originPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ServiceWorkerInfo>(
        targetType: 'ServiceWorkerInfo',
        violations: violations,
      );
    }
    return BoundaryOk<ServiceWorkerInfo>(
      ServiceWorkerInfo.fromTrusted(
        scope: _scope!,
        state: _state!,
        origin: _origin!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ServiceWorkerInfo',
      );
    }
    final map = <String, Object?>{};
    map['scope'] = this.scope;
    map['state'] = this.state;
    map['origin'] = this.origin;
    return map;
  }

  static ZorphyBoundaryResult<ServiceWorkerInfo> fromJson(
    Map<String, dynamic> json,
  ) {
    return ServiceWorkerInfo.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ServiceWorkerInfo].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ServiceWorkerInfo, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      scopePointer => ZorphyLens<ServiceWorkerInfo, Object?>(
        path: scopePointer,
        get: (root) => root.scope,
        set: (root, value) => root.copyWith(scope: value as String),
      ),
      statePointer => ZorphyLens<ServiceWorkerInfo, Object?>(
        path: statePointer,
        get: (root) => root.state,
        set: (root, value) => root.copyWith(state: value as String),
      ),
      originPointer => ZorphyLens<ServiceWorkerInfo, Object?>(
        path: originPointer,
        get: (root) => root.origin,
        set: (root, value) => root.copyWith(origin: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ServiceWorkerInfoCopyWith {
  ServiceWorkerInfo call({String? scope, String? state, String? origin});
}

final class _ServiceWorkerInfoCopyWith implements ServiceWorkerInfoCopyWith {
  const _ServiceWorkerInfoCopyWith(this._value);

  final ServiceWorkerInfo _value;

  @override
  ServiceWorkerInfo call({Object? scope, Object? state, Object? origin}) {
    _value;
    return ServiceWorkerInfo.fromTrusted(
      scope: scope == null ? _value.scope : scope as String,
      state: state == null ? _value.state : state as String,
      origin: origin == null ? _value.origin : origin as String,
    );
  }
}

class ServiceWorkerInfoMockData {
  ServiceWorkerInfoMockData._();

  static ServiceWorkerInfo single({int seed = 0, int depth = 0}) {
    return ServiceWorkerInfo.fromTrusted(
      scope: 'scope-${seed}',
      state: 'state-${seed}',
      origin: 'origin-${seed}',
    );
  }

  static ServiceWorkerInfo? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ServiceWorkerInfo> list({int count = 10}) {
    return List<ServiceWorkerInfo>.generate(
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

/// Typed lenses over [ServiceWorkerInfo] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ServiceWorkerInfo.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ServiceWorkerInfoLenses {
  const ServiceWorkerInfoLenses();

  ZorphyLens<ServiceWorkerInfo, String> get scope =>
      const ZorphyLens<ServiceWorkerInfo, String>(
        path: ServiceWorkerInfo.scopePointer,
        get: _getScope,
        set: _setScope,
      );

  static String _getScope(ServiceWorkerInfo root) => root.scope;

  static ServiceWorkerInfo _setScope(ServiceWorkerInfo root, String value) =>
      root.copyWith(scope: value);

  ZorphyLens<ServiceWorkerInfo, String> get state =>
      const ZorphyLens<ServiceWorkerInfo, String>(
        path: ServiceWorkerInfo.statePointer,
        get: _getState,
        set: _setState,
      );

  static String _getState(ServiceWorkerInfo root) => root.state;

  static ServiceWorkerInfo _setState(ServiceWorkerInfo root, String value) =>
      root.copyWith(state: value);

  ZorphyLens<ServiceWorkerInfo, String> get origin =>
      const ZorphyLens<ServiceWorkerInfo, String>(
        path: ServiceWorkerInfo.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static String _getOrigin(ServiceWorkerInfo root) => root.origin;

  static ServiceWorkerInfo _setOrigin(ServiceWorkerInfo root, String value) =>
      root.copyWith(origin: value);
}

/// Typed field descriptors over [ServiceWorkerInfo] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ServiceWorkerInfoFields.all`.
abstract final class ServiceWorkerInfoFields {
  static const ZorphyField<ServiceWorkerInfo, String> scope =
      ZorphyField<ServiceWorkerInfo, String>(
        name: 'scope',
        jsonKey: 'scope',
        pointer: ServiceWorkerInfo.scopePointer,
        get: _getScope,
        set: _setScope,
      );

  static const ZorphyField<ServiceWorkerInfo, String> state =
      ZorphyField<ServiceWorkerInfo, String>(
        name: 'state',
        jsonKey: 'state',
        pointer: ServiceWorkerInfo.statePointer,
        get: _getState,
        set: _setState,
      );

  static const ZorphyField<ServiceWorkerInfo, String> origin =
      ZorphyField<ServiceWorkerInfo, String>(
        name: 'origin',
        jsonKey: 'origin',
        pointer: ServiceWorkerInfo.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static final List<ZorphyField<ServiceWorkerInfo, Object?>> all =
      List.unmodifiable([scope.asObject, state.asObject, origin.asObject]);

  static String _getScope(ServiceWorkerInfo root) => root.scope;

  static ServiceWorkerInfo _setScope(ServiceWorkerInfo root, String value) =>
      root.copyWith(scope: value);

  static String _getState(ServiceWorkerInfo root) => root.state;

  static ServiceWorkerInfo _setState(ServiceWorkerInfo root, String value) =>
      root.copyWith(state: value);

  static String _getOrigin(ServiceWorkerInfo root) => root.origin;

  static ServiceWorkerInfo _setOrigin(ServiceWorkerInfo root, String value) =>
      root.copyWith(origin: value);
}

/// The reflection-free value descriptor for [ServiceWorkerInfo] (arrrrny/zorphy#1167).
final class _ServiceWorkerInfoDescriptor
    implements ZorphyValueDescriptor<ServiceWorkerInfo> {
  const _ServiceWorkerInfoDescriptor._();

  String get typeName {
    return 'ServiceWorkerInfo';
  }

  List<Field<ServiceWorkerInfo, Object?>> get fields {
    return [
      Field<ServiceWorkerInfo, Object?>(
        'scope',
        (entity) => entity.scope,
        (entity, value) => entity.copyWith(scope: value as String),
      ),
      Field<ServiceWorkerInfo, Object?>(
        'state',
        (entity) => entity.state,
        (entity, value) => entity.copyWith(state: value as String),
      ),
      Field<ServiceWorkerInfo, Object?>(
        'origin',
        (entity) => entity.origin,
        (entity, value) => entity.copyWith(origin: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(ServiceWorkerInfo entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<ServiceWorkerInfo> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return ServiceWorkerInfo.fromWire(raw, mode: mode);
  }

  Field<ServiceWorkerInfo, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

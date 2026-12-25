// dart format width=80
part of 'permission_request.dart';

// ignore_for_file: type=lint
final class PermissionRequest
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const PermissionRequest.fromTrusted({
    required this.resource,
    required this.origin,
  });

  final String resource;

  final String origin;

  static const PermissionRequestLenses lenses = PermissionRequestLenses();

  static const ZorphyValueDescriptor<PermissionRequest> descriptor =
      _PermissionRequestDescriptor._();

  static const String resourcePointer = '/resource';

  static const String originPointer = '/origin';

  PermissionRequestCopyWith get copyWith => _PermissionRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PermissionRequest &&
        this.resource == other.resource &&
        this.origin == other.origin;
  }

  @override
  int get hashCode => Object.hashAll([resource, origin]);

  @override
  String toString() =>
      'PermissionRequest(resource: ${resource}, origin: ${origin})';

  static ZorphyBoundaryResult<PermissionRequest> fromWire(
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
      return BoundaryErr<PermissionRequest>(
        targetType: 'PermissionRequest',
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
        if (!<String>{'resource', 'origin'}.contains(key)) {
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
    final Object? raw_resource = rawMap['resource'];
    final String? _resource = _boundaryAs<String>(
      raw_resource,
      resourcePointer,
      violations,
    );
    final Object? raw_origin = rawMap['origin'];
    final String? _origin = _boundaryAs<String>(
      raw_origin,
      originPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PermissionRequest>(
        targetType: 'PermissionRequest',
        violations: violations,
      );
    }
    return BoundaryOk<PermissionRequest>(
      PermissionRequest.fromTrusted(resource: _resource!, origin: _origin!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PermissionRequest',
      );
    }
    final map = <String, Object?>{};
    map['resource'] = this.resource;
    map['origin'] = this.origin;
    return map;
  }

  static ZorphyBoundaryResult<PermissionRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return PermissionRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PermissionRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PermissionRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      resourcePointer => ZorphyLens<PermissionRequest, Object?>(
        path: resourcePointer,
        get: (root) => root.resource,
        set: (root, value) => root.copyWith(resource: value as String),
      ),
      originPointer => ZorphyLens<PermissionRequest, Object?>(
        path: originPointer,
        get: (root) => root.origin,
        set: (root, value) => root.copyWith(origin: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class PermissionRequestCopyWith {
  PermissionRequest call({String? resource, String? origin});
}

final class _PermissionRequestCopyWith implements PermissionRequestCopyWith {
  const _PermissionRequestCopyWith(this._value);

  final PermissionRequest _value;

  @override
  PermissionRequest call({Object? resource, Object? origin}) {
    _value;
    return PermissionRequest.fromTrusted(
      resource: resource == null ? _value.resource : resource as String,
      origin: origin == null ? _value.origin : origin as String,
    );
  }
}

class PermissionRequestMockData {
  PermissionRequestMockData._();

  static PermissionRequest single({int seed = 0, int depth = 0}) {
    return PermissionRequest.fromTrusted(
      resource: 'resource-${seed}',
      origin: 'origin-${seed}',
    );
  }

  static PermissionRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PermissionRequest> list({int count = 10}) {
    return List<PermissionRequest>.generate(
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

/// Typed lenses over [PermissionRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PermissionRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PermissionRequestLenses {
  const PermissionRequestLenses();

  ZorphyLens<PermissionRequest, String> get resource =>
      const ZorphyLens<PermissionRequest, String>(
        path: PermissionRequest.resourcePointer,
        get: _getResource,
        set: _setResource,
      );

  static String _getResource(PermissionRequest root) => root.resource;

  static PermissionRequest _setResource(PermissionRequest root, String value) =>
      root.copyWith(resource: value);

  ZorphyLens<PermissionRequest, String> get origin =>
      const ZorphyLens<PermissionRequest, String>(
        path: PermissionRequest.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static String _getOrigin(PermissionRequest root) => root.origin;

  static PermissionRequest _setOrigin(PermissionRequest root, String value) =>
      root.copyWith(origin: value);
}

/// Typed field descriptors over [PermissionRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PermissionRequestFields.all`.
abstract final class PermissionRequestFields {
  static const ZorphyField<PermissionRequest, String> resource =
      ZorphyField<PermissionRequest, String>(
        name: 'resource',
        jsonKey: 'resource',
        pointer: PermissionRequest.resourcePointer,
        get: _getResource,
        set: _setResource,
      );

  static const ZorphyField<PermissionRequest, String> origin =
      ZorphyField<PermissionRequest, String>(
        name: 'origin',
        jsonKey: 'origin',
        pointer: PermissionRequest.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static final List<ZorphyField<PermissionRequest, Object?>> all =
      List.unmodifiable([resource.asObject, origin.asObject]);

  static String _getResource(PermissionRequest root) => root.resource;

  static PermissionRequest _setResource(PermissionRequest root, String value) =>
      root.copyWith(resource: value);

  static String _getOrigin(PermissionRequest root) => root.origin;

  static PermissionRequest _setOrigin(PermissionRequest root, String value) =>
      root.copyWith(origin: value);
}

/// The reflection-free value descriptor for [PermissionRequest] (arrrrny/zorphy#1167).
final class _PermissionRequestDescriptor
    implements ZorphyValueDescriptor<PermissionRequest> {
  const _PermissionRequestDescriptor._();

  String get typeName {
    return 'PermissionRequest';
  }

  List<Field<PermissionRequest, Object?>> get fields {
    return [
      Field<PermissionRequest, Object?>(
        'resource',
        (entity) => entity.resource,
        (entity, value) => entity.copyWith(resource: value as String),
      ),
      Field<PermissionRequest, Object?>(
        'origin',
        (entity) => entity.origin,
        (entity, value) => entity.copyWith(origin: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(PermissionRequest entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PermissionRequest> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PermissionRequest.fromWire(raw, mode: mode);
  }

  Field<PermissionRequest, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

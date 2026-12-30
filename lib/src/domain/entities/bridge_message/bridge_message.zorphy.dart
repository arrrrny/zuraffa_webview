// dart format width=80
part of 'bridge_message.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class BridgeMessage
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const BridgeMessage.fromTrusted({
    required this.id,
    required this.handler,
    required this.origin,
    required this.payloadJson,
    required this.direction,
    this.replyTo,
    this.errorCode,
  });

  final String id;

  final String handler;

  final String origin;

  final String payloadJson;

  final BridgeDirection direction;

  final String? replyTo;

  final String? errorCode;

  static const BridgeMessageLenses lenses = BridgeMessageLenses();

  static const ZorphyValueDescriptor<BridgeMessage> descriptor =
      _BridgeMessageDescriptor._();

  static const String idPointer = '/id';

  static const String handlerPointer = '/handler';

  static const String originPointer = '/origin';

  static const String payloadJsonPointer = '/payloadJson';

  static const String directionPointer = '/direction';

  static const String replyToPointer = '/replyTo';

  static const String errorCodePointer = '/errorCode';

  BridgeMessageCopyWith get copyWith => _BridgeMessageCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BridgeMessage &&
        this.id == other.id &&
        this.handler == other.handler &&
        this.origin == other.origin &&
        this.payloadJson == other.payloadJson &&
        this.direction == other.direction &&
        this.replyTo == other.replyTo &&
        this.errorCode == other.errorCode;
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    handler,
    origin,
    payloadJson,
    direction,
    replyTo,
    errorCode,
  ]);

  @override
  String toString() =>
      'BridgeMessage(id: ${id}, handler: ${handler}, origin: ${origin}, payloadJson: ${payloadJson}, direction: ${direction}, replyTo: ${replyTo}, errorCode: ${errorCode})';

  static ZorphyBoundaryResult<BridgeMessage> fromWire(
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
      return BoundaryErr<BridgeMessage>(
        targetType: 'BridgeMessage',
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
          'id',
          'handler',
          'origin',
          'payloadJson',
          'direction',
          'replyTo',
          'errorCode',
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
    final Object? raw_id = rawMap['id'];
    final String? _id = _boundaryAs<String>(raw_id, idPointer, violations);
    final Object? raw_handler = rawMap['handler'];
    final String? _handler = _boundaryAs<String>(
      raw_handler,
      handlerPointer,
      violations,
    );
    final Object? raw_origin = rawMap['origin'];
    final String? _origin = _boundaryAs<String>(
      raw_origin,
      originPointer,
      violations,
    );
    final Object? raw_payloadJson = rawMap['payloadJson'];
    final String? _payloadJson = _boundaryAs<String>(
      raw_payloadJson,
      payloadJsonPointer,
      violations,
    );
    final Object? raw_direction = rawMap['direction'];
    BridgeDirection? _direction;
    final map_direction = _boundaryObject(
      raw_direction,
      directionPointer,
      violations,
    );
    if (map_direction != null) {
      BridgeDirection.fromWire(
        map_direction,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _direction = value;
        },
        (error) => violations.addAll(
          _boundaryPrefix(error.violations, directionPointer),
        ),
      );
    }
    final Object? raw_replyTo = rawMap['replyTo'];
    String? _replyTo;
    if (raw_replyTo != null) {
      _replyTo = _boundaryAs<String>(raw_replyTo, replyToPointer, violations);
    }
    final Object? raw_errorCode = rawMap['errorCode'];
    String? _errorCode;
    if (raw_errorCode != null) {
      _errorCode = _boundaryAs<String>(
        raw_errorCode,
        errorCodePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<BridgeMessage>(
        targetType: 'BridgeMessage',
        violations: violations,
      );
    }
    return BoundaryOk<BridgeMessage>(
      BridgeMessage.fromTrusted(
        id: _id!,
        handler: _handler!,
        origin: _origin!,
        payloadJson: _payloadJson!,
        direction: _direction!,
        replyTo: _replyTo,
        errorCode: _errorCode,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding BridgeMessage',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['handler'] = this.handler;
    map['origin'] = this.origin;
    map['payloadJson'] = this.payloadJson;
    map['direction'] = this.direction.toWire(
      depth: depth + 1,
      maxDepth: maxDepth,
    );
    final _replyTo = this.replyTo;
    if (_replyTo != null) {
      map['replyTo'] = _replyTo;
    }
    final _errorCode = this.errorCode;
    if (_errorCode != null) {
      map['errorCode'] = _errorCode;
    }
    return map;
  }

  static ZorphyBoundaryResult<BridgeMessage> fromJson(
    Map<String, dynamic> json,
  ) {
    return BridgeMessage.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [BridgeMessage].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<BridgeMessage, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/direction/')) {
        final nested = BridgeDirection.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<BridgeMessage, BridgeDirection>(
          path: directionPointer,
          get: (root) => root.direction,
          set: (root, value) => root.copyWith(direction: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      idPointer => ZorphyLens<BridgeMessage, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      handlerPointer => ZorphyLens<BridgeMessage, Object?>(
        path: handlerPointer,
        get: (root) => root.handler,
        set: (root, value) => root.copyWith(handler: value as String),
      ),
      originPointer => ZorphyLens<BridgeMessage, Object?>(
        path: originPointer,
        get: (root) => root.origin,
        set: (root, value) => root.copyWith(origin: value as String),
      ),
      payloadJsonPointer => ZorphyLens<BridgeMessage, Object?>(
        path: payloadJsonPointer,
        get: (root) => root.payloadJson,
        set: (root, value) => root.copyWith(payloadJson: value as String),
      ),
      directionPointer => ZorphyLens<BridgeMessage, Object?>(
        path: directionPointer,
        get: (root) => root.direction,
        set: (root, value) =>
            root.copyWith(direction: value as BridgeDirection),
      ),
      replyToPointer => ZorphyLens<BridgeMessage, Object?>(
        path: replyToPointer,
        get: (root) => root.replyTo,
        set: (root, value) => root.copyWith(replyTo: value as String?),
      ),
      errorCodePointer => ZorphyLens<BridgeMessage, Object?>(
        path: errorCodePointer,
        get: (root) => root.errorCode,
        set: (root, value) => root.copyWith(errorCode: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class BridgeMessageCopyWith {
  BridgeMessage call({
    String? id,
    String? handler,
    String? origin,
    String? payloadJson,
    BridgeDirection? direction,
    Object? replyTo = _sentinel,
    Object? errorCode = _sentinel,
  });
}

final class _BridgeMessageCopyWith implements BridgeMessageCopyWith {
  const _BridgeMessageCopyWith(this._value);

  final BridgeMessage _value;

  @override
  BridgeMessage call({
    Object? id,
    Object? handler,
    Object? origin,
    Object? payloadJson,
    Object? direction,
    Object? replyTo = _sentinel,
    Object? errorCode = _sentinel,
  }) {
    _value;
    return BridgeMessage.fromTrusted(
      id: id == null ? _value.id : id as String,
      handler: handler == null ? _value.handler : handler as String,
      origin: origin == null ? _value.origin : origin as String,
      payloadJson: payloadJson == null
          ? _value.payloadJson
          : payloadJson as String,
      direction: direction == null
          ? _value.direction
          : direction as BridgeDirection,
      replyTo: _zorphyCopyWithIdentical(replyTo, _sentinel)
          ? _value.replyTo
          : replyTo as String?,
      errorCode: _zorphyCopyWithIdentical(errorCode, _sentinel)
          ? _value.errorCode
          : errorCode as String?,
    );
  }
}

class BridgeMessageMockData {
  BridgeMessageMockData._();

  static BridgeMessage single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'BridgeMessageMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return BridgeMessage.fromTrusted(
      id: '1f77ddc5-49df-4456-81f4-49df45651f77',
      handler: 'handler-${seed}',
      origin: 'origin-${seed}',
      payloadJson: 'payloadjson-${seed}',
      direction: BridgeDirectionMockData.single(seed: seed, depth: depth + 1),
      replyTo: 'replyto-${seed}',
      errorCode: 'errorcode-${seed}',
    );
  }

  static BridgeMessage? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<BridgeMessage> list({int count = 10}) {
    return List<BridgeMessage>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [BridgeMessage] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `BridgeMessage.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class BridgeMessageLenses {
  const BridgeMessageLenses();

  ZorphyLens<BridgeMessage, String> get id =>
      const ZorphyLens<BridgeMessage, String>(
        path: BridgeMessage.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(BridgeMessage root) => root.id;

  static BridgeMessage _setId(BridgeMessage root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<BridgeMessage, String> get handler =>
      const ZorphyLens<BridgeMessage, String>(
        path: BridgeMessage.handlerPointer,
        get: _getHandler,
        set: _setHandler,
      );

  static String _getHandler(BridgeMessage root) => root.handler;

  static BridgeMessage _setHandler(BridgeMessage root, String value) =>
      root.copyWith(handler: value);

  ZorphyLens<BridgeMessage, String> get origin =>
      const ZorphyLens<BridgeMessage, String>(
        path: BridgeMessage.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static String _getOrigin(BridgeMessage root) => root.origin;

  static BridgeMessage _setOrigin(BridgeMessage root, String value) =>
      root.copyWith(origin: value);

  ZorphyLens<BridgeMessage, String> get payloadJson =>
      const ZorphyLens<BridgeMessage, String>(
        path: BridgeMessage.payloadJsonPointer,
        get: _getPayloadJson,
        set: _setPayloadJson,
      );

  static String _getPayloadJson(BridgeMessage root) => root.payloadJson;

  static BridgeMessage _setPayloadJson(BridgeMessage root, String value) =>
      root.copyWith(payloadJson: value);

  ZorphyLens<BridgeMessage, BridgeDirection> get direction =>
      const ZorphyLens<BridgeMessage, BridgeDirection>(
        path: BridgeMessage.directionPointer,
        get: _getDirection,
        set: _setDirection,
      );

  static BridgeDirection _getDirection(BridgeMessage root) => root.direction;

  static BridgeMessage _setDirection(
    BridgeMessage root,
    BridgeDirection value,
  ) => root.copyWith(direction: value);

  ZorphyLens<BridgeMessage, String?> get replyTo =>
      const ZorphyLens<BridgeMessage, String?>(
        path: BridgeMessage.replyToPointer,
        get: _getReplyTo,
        set: _setReplyTo,
      );

  static String? _getReplyTo(BridgeMessage root) => root.replyTo;

  static BridgeMessage _setReplyTo(BridgeMessage root, String? value) =>
      root.copyWith(replyTo: value);

  ZorphyLens<BridgeMessage, String?> get errorCode =>
      const ZorphyLens<BridgeMessage, String?>(
        path: BridgeMessage.errorCodePointer,
        get: _getErrorCode,
        set: _setErrorCode,
      );

  static String? _getErrorCode(BridgeMessage root) => root.errorCode;

  static BridgeMessage _setErrorCode(BridgeMessage root, String? value) =>
      root.copyWith(errorCode: value);
}

/// Typed field descriptors over [BridgeMessage] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `BridgeMessageFields.all`.
abstract final class BridgeMessageFields {
  static const ZorphyField<BridgeMessage, String> id =
      ZorphyField<BridgeMessage, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: BridgeMessage.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<BridgeMessage, String> handler =
      ZorphyField<BridgeMessage, String>(
        name: 'handler',
        jsonKey: 'handler',
        pointer: BridgeMessage.handlerPointer,
        get: _getHandler,
        set: _setHandler,
      );

  static const ZorphyField<BridgeMessage, String> origin =
      ZorphyField<BridgeMessage, String>(
        name: 'origin',
        jsonKey: 'origin',
        pointer: BridgeMessage.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static const ZorphyField<BridgeMessage, String> payloadJson =
      ZorphyField<BridgeMessage, String>(
        name: 'payloadJson',
        jsonKey: 'payloadJson',
        pointer: BridgeMessage.payloadJsonPointer,
        get: _getPayloadJson,
        set: _setPayloadJson,
      );

  static const ZorphyField<BridgeMessage, BridgeDirection> direction =
      ZorphyField<BridgeMessage, BridgeDirection>(
        name: 'direction',
        jsonKey: 'direction',
        pointer: BridgeMessage.directionPointer,
        get: _getDirection,
        set: _setDirection,
      );

  static const ZorphyField<BridgeMessage, String?> replyTo =
      ZorphyField<BridgeMessage, String?>(
        name: 'replyTo',
        jsonKey: 'replyTo',
        pointer: BridgeMessage.replyToPointer,
        get: _getReplyTo,
        set: _setReplyTo,
      );

  static const ZorphyField<BridgeMessage, String?> errorCode =
      ZorphyField<BridgeMessage, String?>(
        name: 'errorCode',
        jsonKey: 'errorCode',
        pointer: BridgeMessage.errorCodePointer,
        get: _getErrorCode,
        set: _setErrorCode,
      );

  static final List<ZorphyField<BridgeMessage, Object?>> all =
      List.unmodifiable([
        id.asObject,
        handler.asObject,
        origin.asObject,
        payloadJson.asObject,
        direction.asObject,
        replyTo.asObject,
        errorCode.asObject,
      ]);

  static String _getId(BridgeMessage root) => root.id;

  static BridgeMessage _setId(BridgeMessage root, String value) =>
      root.copyWith(id: value);

  static String _getHandler(BridgeMessage root) => root.handler;

  static BridgeMessage _setHandler(BridgeMessage root, String value) =>
      root.copyWith(handler: value);

  static String _getOrigin(BridgeMessage root) => root.origin;

  static BridgeMessage _setOrigin(BridgeMessage root, String value) =>
      root.copyWith(origin: value);

  static String _getPayloadJson(BridgeMessage root) => root.payloadJson;

  static BridgeMessage _setPayloadJson(BridgeMessage root, String value) =>
      root.copyWith(payloadJson: value);

  static BridgeDirection _getDirection(BridgeMessage root) => root.direction;

  static BridgeMessage _setDirection(
    BridgeMessage root,
    BridgeDirection value,
  ) => root.copyWith(direction: value);

  static String? _getReplyTo(BridgeMessage root) => root.replyTo;

  static BridgeMessage _setReplyTo(BridgeMessage root, String? value) =>
      root.copyWith(replyTo: value);

  static String? _getErrorCode(BridgeMessage root) => root.errorCode;

  static BridgeMessage _setErrorCode(BridgeMessage root, String? value) =>
      root.copyWith(errorCode: value);
}

/// The reflection-free value descriptor for [BridgeMessage] (arrrrny/zorphy#1167).
final class _BridgeMessageDescriptor
    implements ZorphyValueDescriptor<BridgeMessage> {
  const _BridgeMessageDescriptor._();

  String get typeName {
    return 'BridgeMessage';
  }

  List<Field<BridgeMessage, Object?>> get fields {
    return [
      Field<BridgeMessage, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<BridgeMessage, Object?>(
        'handler',
        (entity) => entity.handler,
        (entity, value) => entity.copyWith(handler: value as String),
      ),
      Field<BridgeMessage, Object?>(
        'origin',
        (entity) => entity.origin,
        (entity, value) => entity.copyWith(origin: value as String),
      ),
      Field<BridgeMessage, Object?>(
        'payloadJson',
        (entity) => entity.payloadJson,
        (entity, value) => entity.copyWith(payloadJson: value as String),
      ),
      Field<BridgeMessage, Object?>(
        'direction',
        (entity) => entity.direction,
        (entity, value) => entity.copyWith(direction: value as BridgeDirection),
      ),
      Field<BridgeMessage, Object?>(
        'replyTo',
        (entity) => entity.replyTo,
        (entity, value) => entity.copyWith(replyTo: value as String?),
      ),
      Field<BridgeMessage, Object?>(
        'errorCode',
        (entity) => entity.errorCode,
        (entity, value) => entity.copyWith(errorCode: value as String?),
      ),
    ];
  }

  Map<String, Object?> toWire(BridgeMessage entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<BridgeMessage> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return BridgeMessage.fromWire(raw, mode: mode);
  }

  Field<BridgeMessage, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

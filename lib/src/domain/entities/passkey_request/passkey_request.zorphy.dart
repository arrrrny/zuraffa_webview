// dart format width=80
part of 'passkey_request.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class PasskeyRequest
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const PasskeyRequest.fromTrusted({
    required this.requestId,
    required this.kind,
    required this.relyingParty,
    required this.challenge,
    this.userJson,
    required this.optionsJson,
  });

  final String requestId;

  final String kind;

  final String relyingParty;

  final String challenge;

  final String? userJson;

  final String optionsJson;

  static const PasskeyRequestLenses lenses = PasskeyRequestLenses();

  static const ZorphyValueDescriptor<PasskeyRequest> descriptor =
      _PasskeyRequestDescriptor._();

  static const String requestIdPointer = '/requestId';

  static const String kindPointer = '/kind';

  static const String relyingPartyPointer = '/relyingParty';

  static const String challengePointer = '/challenge';

  static const String userJsonPointer = '/userJson';

  static const String optionsJsonPointer = '/optionsJson';

  PasskeyRequestCopyWith get copyWith => _PasskeyRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PasskeyRequest &&
        this.requestId == other.requestId &&
        this.kind == other.kind &&
        this.relyingParty == other.relyingParty &&
        this.challenge == other.challenge &&
        this.userJson == other.userJson &&
        this.optionsJson == other.optionsJson;
  }

  @override
  int get hashCode => Object.hashAll([
    requestId,
    kind,
    relyingParty,
    challenge,
    userJson,
    optionsJson,
  ]);

  @override
  String toString() =>
      'PasskeyRequest(requestId: ${requestId}, kind: ${kind}, relyingParty: ${relyingParty}, challenge: <redacted>, userJson: <redacted>, optionsJson: <redacted>)';

  static ZorphyBoundaryResult<PasskeyRequest> fromWire(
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
      return BoundaryErr<PasskeyRequest>(
        targetType: 'PasskeyRequest',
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
          'requestId',
          'kind',
          'relyingParty',
          'challenge',
          'userJson',
          'optionsJson',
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
    final Object? raw_requestId = rawMap['requestId'];
    final String? _requestId = _boundaryAs<String>(
      raw_requestId,
      requestIdPointer,
      violations,
    );
    final Object? raw_kind = rawMap['kind'];
    final String? _kind = _boundaryAs<String>(
      raw_kind,
      kindPointer,
      violations,
    );
    final Object? raw_relyingParty = rawMap['relyingParty'];
    final String? _relyingParty = _boundaryAs<String>(
      raw_relyingParty,
      relyingPartyPointer,
      violations,
    );
    final Object? raw_challenge = rawMap['challenge'];
    final String? _challenge = _boundaryAs<String>(
      raw_challenge,
      challengePointer,
      violations,
    );
    final Object? raw_userJson = rawMap['userJson'];
    String? _userJson;
    if (raw_userJson != null) {
      _userJson = _boundaryAs<String>(
        raw_userJson,
        userJsonPointer,
        violations,
      );
    }
    final Object? raw_optionsJson = rawMap['optionsJson'];
    final String? _optionsJson = _boundaryAs<String>(
      raw_optionsJson,
      optionsJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PasskeyRequest>(
        targetType: 'PasskeyRequest',
        violations: violations,
      );
    }
    return BoundaryOk<PasskeyRequest>(
      PasskeyRequest.fromTrusted(
        requestId: _requestId!,
        kind: _kind!,
        relyingParty: _relyingParty!,
        challenge: _challenge!,
        userJson: _userJson,
        optionsJson: _optionsJson!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PasskeyRequest',
      );
    }
    final map = <String, Object?>{};
    map['requestId'] = this.requestId;
    map['kind'] = this.kind;
    map['relyingParty'] = this.relyingParty;
    map['challenge'] = this.challenge;
    final _userJson = this.userJson;
    if (_userJson != null) {
      map['userJson'] = _userJson;
    }
    map['optionsJson'] = this.optionsJson;
    return map;
  }

  static ZorphyBoundaryResult<PasskeyRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return PasskeyRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PasskeyRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PasskeyRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      requestIdPointer => ZorphyLens<PasskeyRequest, Object?>(
        path: requestIdPointer,
        get: (root) => root.requestId,
        set: (root, value) => root.copyWith(requestId: value as String),
      ),
      kindPointer => ZorphyLens<PasskeyRequest, Object?>(
        path: kindPointer,
        get: (root) => root.kind,
        set: (root, value) => root.copyWith(kind: value as String),
      ),
      relyingPartyPointer => ZorphyLens<PasskeyRequest, Object?>(
        path: relyingPartyPointer,
        get: (root) => root.relyingParty,
        set: (root, value) => root.copyWith(relyingParty: value as String),
      ),
      challengePointer => ZorphyLens<PasskeyRequest, Object?>(
        path: challengePointer,
        get: (root) => root.challenge,
        set: (root, value) => root.copyWith(challenge: value as String),
      ),
      userJsonPointer => ZorphyLens<PasskeyRequest, Object?>(
        path: userJsonPointer,
        get: (root) => root.userJson,
        set: (root, value) => root.copyWith(userJson: value as String?),
      ),
      optionsJsonPointer => ZorphyLens<PasskeyRequest, Object?>(
        path: optionsJsonPointer,
        get: (root) => root.optionsJson,
        set: (root, value) => root.copyWith(optionsJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class PasskeyRequestCopyWith {
  PasskeyRequest call({
    String? requestId,
    String? kind,
    String? relyingParty,
    String? challenge,
    Object? userJson = _sentinel,
    String? optionsJson,
  });
}

final class _PasskeyRequestCopyWith implements PasskeyRequestCopyWith {
  const _PasskeyRequestCopyWith(this._value);

  final PasskeyRequest _value;

  @override
  PasskeyRequest call({
    Object? requestId,
    Object? kind,
    Object? relyingParty,
    Object? challenge,
    Object? userJson = _sentinel,
    Object? optionsJson,
  }) {
    _value;
    return PasskeyRequest.fromTrusted(
      requestId: requestId == null ? _value.requestId : requestId as String,
      kind: kind == null ? _value.kind : kind as String,
      relyingParty: relyingParty == null
          ? _value.relyingParty
          : relyingParty as String,
      challenge: challenge == null ? _value.challenge : challenge as String,
      userJson: _zorphyCopyWithIdentical(userJson, _sentinel)
          ? _value.userJson
          : userJson as String?,
      optionsJson: optionsJson == null
          ? _value.optionsJson
          : optionsJson as String,
    );
  }
}

class PasskeyRequestMockData {
  PasskeyRequestMockData._();

  static PasskeyRequest single({int seed = 0, int depth = 0}) {
    return PasskeyRequest.fromTrusted(
      requestId: 'requestid-${seed}',
      kind: 'kind-${seed}',
      relyingParty: 'https://example.com/relyingparty',
      challenge: 'challenge-${seed}',
      userJson: 'userjson-${seed}',
      optionsJson: 'optionsjson-${seed}',
    );
  }

  static PasskeyRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PasskeyRequest> list({int count = 10}) {
    return List<PasskeyRequest>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [PasskeyRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PasskeyRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PasskeyRequestLenses {
  const PasskeyRequestLenses();

  ZorphyLens<PasskeyRequest, String> get requestId =>
      const ZorphyLens<PasskeyRequest, String>(
        path: PasskeyRequest.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static String _getRequestId(PasskeyRequest root) => root.requestId;

  static PasskeyRequest _setRequestId(PasskeyRequest root, String value) =>
      root.copyWith(requestId: value);

  ZorphyLens<PasskeyRequest, String> get kind =>
      const ZorphyLens<PasskeyRequest, String>(
        path: PasskeyRequest.kindPointer,
        get: _getKind,
        set: _setKind,
      );

  static String _getKind(PasskeyRequest root) => root.kind;

  static PasskeyRequest _setKind(PasskeyRequest root, String value) =>
      root.copyWith(kind: value);

  ZorphyLens<PasskeyRequest, String> get relyingParty =>
      const ZorphyLens<PasskeyRequest, String>(
        path: PasskeyRequest.relyingPartyPointer,
        get: _getRelyingParty,
        set: _setRelyingParty,
      );

  static String _getRelyingParty(PasskeyRequest root) => root.relyingParty;

  static PasskeyRequest _setRelyingParty(PasskeyRequest root, String value) =>
      root.copyWith(relyingParty: value);

  ZorphyLens<PasskeyRequest, String> get challenge =>
      const ZorphyLens<PasskeyRequest, String>(
        path: PasskeyRequest.challengePointer,
        get: _getChallenge,
        set: _setChallenge,
      );

  static String _getChallenge(PasskeyRequest root) => root.challenge;

  static PasskeyRequest _setChallenge(PasskeyRequest root, String value) =>
      root.copyWith(challenge: value);

  ZorphyLens<PasskeyRequest, String?> get userJson =>
      const ZorphyLens<PasskeyRequest, String?>(
        path: PasskeyRequest.userJsonPointer,
        get: _getUserJson,
        set: _setUserJson,
      );

  static String? _getUserJson(PasskeyRequest root) => root.userJson;

  static PasskeyRequest _setUserJson(PasskeyRequest root, String? value) =>
      root.copyWith(userJson: value);

  ZorphyLens<PasskeyRequest, String> get optionsJson =>
      const ZorphyLens<PasskeyRequest, String>(
        path: PasskeyRequest.optionsJsonPointer,
        get: _getOptionsJson,
        set: _setOptionsJson,
      );

  static String _getOptionsJson(PasskeyRequest root) => root.optionsJson;

  static PasskeyRequest _setOptionsJson(PasskeyRequest root, String value) =>
      root.copyWith(optionsJson: value);
}

/// Typed field descriptors over [PasskeyRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PasskeyRequestFields.all`.
abstract final class PasskeyRequestFields {
  static const ZorphyField<PasskeyRequest, String> requestId =
      ZorphyField<PasskeyRequest, String>(
        name: 'requestId',
        jsonKey: 'requestId',
        pointer: PasskeyRequest.requestIdPointer,
        get: _getRequestId,
        set: _setRequestId,
      );

  static const ZorphyField<PasskeyRequest, String> kind =
      ZorphyField<PasskeyRequest, String>(
        name: 'kind',
        jsonKey: 'kind',
        pointer: PasskeyRequest.kindPointer,
        get: _getKind,
        set: _setKind,
      );

  static const ZorphyField<PasskeyRequest, String> relyingParty =
      ZorphyField<PasskeyRequest, String>(
        name: 'relyingParty',
        jsonKey: 'relyingParty',
        pointer: PasskeyRequest.relyingPartyPointer,
        get: _getRelyingParty,
        set: _setRelyingParty,
      );

  static const ZorphyField<PasskeyRequest, String> challenge =
      ZorphyField<PasskeyRequest, String>(
        name: 'challenge',
        jsonKey: 'challenge',
        pointer: PasskeyRequest.challengePointer,
        get: _getChallenge,
        set: _setChallenge,
      );

  static const ZorphyField<PasskeyRequest, String?> userJson =
      ZorphyField<PasskeyRequest, String?>(
        name: 'userJson',
        jsonKey: 'userJson',
        pointer: PasskeyRequest.userJsonPointer,
        get: _getUserJson,
        set: _setUserJson,
      );

  static const ZorphyField<PasskeyRequest, String> optionsJson =
      ZorphyField<PasskeyRequest, String>(
        name: 'optionsJson',
        jsonKey: 'optionsJson',
        pointer: PasskeyRequest.optionsJsonPointer,
        get: _getOptionsJson,
        set: _setOptionsJson,
      );

  static final List<ZorphyField<PasskeyRequest, Object?>> all =
      List.unmodifiable([
        requestId.asObject,
        kind.asObject,
        relyingParty.asObject,
        challenge.asObject,
        userJson.asObject,
        optionsJson.asObject,
      ]);

  static String _getRequestId(PasskeyRequest root) => root.requestId;

  static PasskeyRequest _setRequestId(PasskeyRequest root, String value) =>
      root.copyWith(requestId: value);

  static String _getKind(PasskeyRequest root) => root.kind;

  static PasskeyRequest _setKind(PasskeyRequest root, String value) =>
      root.copyWith(kind: value);

  static String _getRelyingParty(PasskeyRequest root) => root.relyingParty;

  static PasskeyRequest _setRelyingParty(PasskeyRequest root, String value) =>
      root.copyWith(relyingParty: value);

  static String _getChallenge(PasskeyRequest root) => root.challenge;

  static PasskeyRequest _setChallenge(PasskeyRequest root, String value) =>
      root.copyWith(challenge: value);

  static String? _getUserJson(PasskeyRequest root) => root.userJson;

  static PasskeyRequest _setUserJson(PasskeyRequest root, String? value) =>
      root.copyWith(userJson: value);

  static String _getOptionsJson(PasskeyRequest root) => root.optionsJson;

  static PasskeyRequest _setOptionsJson(PasskeyRequest root, String value) =>
      root.copyWith(optionsJson: value);
}

/// The reflection-free value descriptor for [PasskeyRequest] (arrrrny/zorphy#1167).
final class _PasskeyRequestDescriptor
    implements ZorphyValueDescriptor<PasskeyRequest> {
  const _PasskeyRequestDescriptor._();

  String get typeName {
    return 'PasskeyRequest';
  }

  List<Field<PasskeyRequest, Object?>> get fields {
    return [
      Field<PasskeyRequest, Object?>(
        'requestId',
        (entity) => entity.requestId,
        (entity, value) => entity.copyWith(requestId: value as String),
      ),
      Field<PasskeyRequest, Object?>(
        'kind',
        (entity) => entity.kind,
        (entity, value) => entity.copyWith(kind: value as String),
      ),
      Field<PasskeyRequest, Object?>(
        'relyingParty',
        (entity) => entity.relyingParty,
        (entity, value) => entity.copyWith(relyingParty: value as String),
      ),
      Field<PasskeyRequest, Object?>(
        'challenge',
        (entity) => entity.challenge,
        (entity, value) => entity.copyWith(challenge: value as String),
      ),
      Field<PasskeyRequest, Object?>(
        'userJson',
        (entity) => entity.userJson,
        (entity, value) => entity.copyWith(userJson: value as String?),
      ),
      Field<PasskeyRequest, Object?>(
        'optionsJson',
        (entity) => entity.optionsJson,
        (entity, value) => entity.copyWith(optionsJson: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(PasskeyRequest entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PasskeyRequest> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PasskeyRequest.fromWire(raw, mode: mode);
  }

  Field<PasskeyRequest, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

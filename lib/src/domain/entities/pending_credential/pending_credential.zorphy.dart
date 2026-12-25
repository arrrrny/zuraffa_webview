// dart format width=80
part of 'pending_credential.dart';

// ignore_for_file: type=lint
typedef PendingCredentialKey = ({
  String webViewId,
  String family,
  String challengeId,
});

final class PendingCredential
    implements
        ZorphyEntityBase<PendingCredentialKey>,
        ZorphyBoundedWireEncodable {
  const PendingCredential.fromTrusted({
    required this.webViewId,
    required this.family,
    required this.challengeId,
    required this.kind,
  });

  final String webViewId;

  final String family;

  final String challengeId;

  final String kind;

  static const PendingCredentialLenses lenses = PendingCredentialLenses();

  static const ZorphyCompositeKeyDescriptor<
    PendingCredential,
    PendingCredentialKey
  >
  descriptor = _PendingCredentialDescriptor._();

  static const String webViewIdPointer = '/webViewId';

  static const String familyPointer = '/family';

  static const String challengeIdPointer = '/challengeId';

  static const String kindPointer = '/kind';

  PendingCredentialCopyWith get copyWith => _PendingCredentialCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PendingCredential &&
        this.webViewId == other.webViewId &&
        this.family == other.family &&
        this.challengeId == other.challengeId &&
        this.kind == other.kind;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, family, challengeId, kind]);

  @override
  String toString() =>
      'PendingCredential(webViewId: ${webViewId}, family: ${family}, challengeId: ${challengeId}, kind: ${kind})';

  PendingCredentialKey get principalKey =>
      (webViewId: webViewId, family: family, challengeId: challengeId);

  static ZorphyBoundaryResult<PendingCredential> fromWire(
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
      return BoundaryErr<PendingCredential>(
        targetType: 'PendingCredential',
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
          'webViewId',
          'family',
          'challengeId',
          'kind',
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
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_family = rawMap['family'];
    final String? _family = _boundaryAs<String>(
      raw_family,
      familyPointer,
      violations,
    );
    final Object? raw_challengeId = rawMap['challengeId'];
    final String? _challengeId = _boundaryAs<String>(
      raw_challengeId,
      challengeIdPointer,
      violations,
    );
    final Object? raw_kind = rawMap['kind'];
    final String? _kind = _boundaryAs<String>(
      raw_kind,
      kindPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PendingCredential>(
        targetType: 'PendingCredential',
        violations: violations,
      );
    }
    return BoundaryOk<PendingCredential>(
      PendingCredential.fromTrusted(
        webViewId: _webViewId!,
        family: _family!,
        challengeId: _challengeId!,
        kind: _kind!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PendingCredential',
      );
    }
    final map = <String, Object?>{};
    map['webViewId'] = this.webViewId;
    map['family'] = this.family;
    map['challengeId'] = this.challengeId;
    map['kind'] = this.kind;
    return map;
  }

  static ZorphyBoundaryResult<PendingCredential> fromJson(
    Map<String, dynamic> json,
  ) {
    return PendingCredential.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PendingCredential].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PendingCredential, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<PendingCredential, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      familyPointer => ZorphyLens<PendingCredential, Object?>(
        path: familyPointer,
        get: (root) => root.family,
        set: (root, value) => root.copyWith(family: value as String),
      ),
      challengeIdPointer => ZorphyLens<PendingCredential, Object?>(
        path: challengeIdPointer,
        get: (root) => root.challengeId,
        set: (root, value) => root.copyWith(challengeId: value as String),
      ),
      kindPointer => ZorphyLens<PendingCredential, Object?>(
        path: kindPointer,
        get: (root) => root.kind,
        set: (root, value) => root.copyWith(kind: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class PendingCredentialCopyWith {
  PendingCredential call({
    String? webViewId,
    String? family,
    String? challengeId,
    String? kind,
  });
}

final class _PendingCredentialCopyWith implements PendingCredentialCopyWith {
  const _PendingCredentialCopyWith(this._value);

  final PendingCredential _value;

  @override
  PendingCredential call({
    Object? webViewId,
    Object? family,
    Object? challengeId,
    Object? kind,
  }) {
    _value;
    return PendingCredential.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      family: family == null ? _value.family : family as String,
      challengeId: challengeId == null
          ? _value.challengeId
          : challengeId as String,
      kind: kind == null ? _value.kind : kind as String,
    );
  }
}

final class PendingCredentialPatch implements ZorphyPatch<PendingCredential> {
  PendingCredentialPatch({
    PatchValue<String> webViewId = const PatchValue.unchanged(),
    PatchValue<String> family = const PatchValue.unchanged(),
    PatchValue<String> challengeId = const PatchValue.unchanged(),
    PatchValue<String> kind = const PatchValue.unchanged(),
  }) : webViewId = webViewId,
       family = family,
       challengeId = challengeId,
       kind = kind;

  final PatchValue<String> webViewId;

  final PatchValue<String> family;

  final PatchValue<String> challengeId;

  final PatchValue<String> kind;

  PendingCredentialPatch withWebViewId(String value) {
    return PendingCredentialPatch(
      webViewId: PatchValue.set(value),
      family: this.family,
      challengeId: this.challengeId,
      kind: this.kind,
    );
  }

  PendingCredentialPatch withFamily(String value) {
    return PendingCredentialPatch(
      webViewId: this.webViewId,
      family: PatchValue.set(value),
      challengeId: this.challengeId,
      kind: this.kind,
    );
  }

  PendingCredentialPatch withChallengeId(String value) {
    return PendingCredentialPatch(
      webViewId: this.webViewId,
      family: this.family,
      challengeId: PatchValue.set(value),
      kind: this.kind,
    );
  }

  PendingCredentialPatch withKind(String value) {
    return PendingCredentialPatch(
      webViewId: this.webViewId,
      family: this.family,
      challengeId: this.challengeId,
      kind: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return webViewId.isUnchanged &&
        family.isUnchanged &&
        challengeId.isUnchanged &&
        kind.isUnchanged;
  }

  @override
  bool get isNotEmpty {
    return !isEmpty;
  }

  @override
  Set<String> get changedPaths {
    final paths = <String>{};
    for (final pointer in this.webViewId.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PendingCredential.webViewIdPointer
            : '${PendingCredential.webViewIdPointer}$pointer',
      );
    }
    for (final pointer in this.family.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PendingCredential.familyPointer
            : '${PendingCredential.familyPointer}$pointer',
      );
    }
    for (final pointer in this.challengeId.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PendingCredential.challengeIdPointer
            : '${PendingCredential.challengeIdPointer}$pointer',
      );
    }
    for (final pointer in this.kind.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PendingCredential.kindPointer
            : '${PendingCredential.kindPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  PendingCredential apply(covariant PendingCredential target) {
    if (isEmpty) return target;
    return target.copyWith(
      webViewId: this.webViewId.isUnchanged
          ? target.webViewId
          : this.webViewId.valueOrNull,
      family: this.family.isUnchanged ? target.family : this.family.valueOrNull,
      challengeId: this.challengeId.isUnchanged
          ? target.challengeId
          : this.challengeId.valueOrNull,
      kind: this.kind.isUnchanged ? target.kind : this.kind.valueOrNull,
    );
  }

  @override
  PendingCredentialPatch compose(ZorphyPatch<PendingCredential> next) {
    if (next.isEmpty) return this;
    if (next is! PendingCredentialPatch) {
      throw ArgumentError.value(
        next,
        'next',
        'PendingCredentialPatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return PendingCredentialPatch(
      webViewId: next.webViewId.isUnchanged ? this.webViewId : next.webViewId,
      family: next.family.isUnchanged ? this.family : next.family,
      challengeId: next.challengeId.isUnchanged
          ? this.challengeId
          : next.challengeId,
      kind: next.kind.isUnchanged ? this.kind : next.kind,
    );
  }

  @override
  PendingCredentialPatch invert(PendingCredential before) {
    return PendingCredentialPatch(
      webViewId: this.webViewId.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.webViewId),
      family: this.family.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.family),
      challengeId: this.challengeId.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.challengeId),
      kind: this.kind.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.kind),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.webViewId.isSet) wire['webViewId'] = this.webViewId.valueOrNull;
    if (this.family.isSet) wire['family'] = this.family.valueOrNull;
    if (this.challengeId.isSet)
      wire['challengeId'] = this.challengeId.valueOrNull;
    if (this.kind.isSet) wire['kind'] = this.kind.valueOrNull;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'PendingCredential',
      'patchKind': 'PendingCredential',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static PendingCredentialPatch diff(
    PendingCredential previous,
    PendingCredential next,
  ) {
    if (identical(previous, next)) return PendingCredentialPatch();
    final patch_webViewId = previous.webViewId != next.webViewId
        ? PatchValue<String>.set(next.webViewId)
        : const PatchValue<String>.unchanged();
    final patch_family = previous.family != next.family
        ? PatchValue<String>.set(next.family)
        : const PatchValue<String>.unchanged();
    final patch_challengeId = previous.challengeId != next.challengeId
        ? PatchValue<String>.set(next.challengeId)
        : const PatchValue<String>.unchanged();
    final patch_kind = previous.kind != next.kind
        ? PatchValue<String>.set(next.kind)
        : const PatchValue<String>.unchanged();
    return PendingCredentialPatch(
      webViewId: patch_webViewId,
      family: patch_family,
      challengeId: patch_challengeId,
      kind: patch_kind,
    );
  }

  static ZorphyBoundaryResult<PendingCredentialPatch> fromWire(
    Map<String, Object?> raw,
  ) {
    final violations = <FieldViolation>[];
    final ops = ZorphyPatchWire.opsOf(raw, '', violations);
    final prefix = ZorphyPatchWire.opsPathOf(raw);
    PatchValue<String>? webViewIdValue;
    if (ops != null && ops.containsKey('webViewId')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['webViewId'],
        '$prefix/webViewId',
        violations,
      );
      webViewIdValue = (() {
        final webViewIdDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/webViewId',
          violations,
        );
        return webViewIdDecoded == null
            ? null
            : PatchValue<String>.set(webViewIdDecoded);
      })();
    }
    PatchValue<String>? familyValue;
    if (ops != null && ops.containsKey('family')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['family'],
        '$prefix/family',
        violations,
      );
      familyValue = (() {
        final familyDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/family',
          violations,
        );
        return familyDecoded == null
            ? null
            : PatchValue<String>.set(familyDecoded);
      })();
    }
    PatchValue<String>? challengeIdValue;
    if (ops != null && ops.containsKey('challengeId')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['challengeId'],
        '$prefix/challengeId',
        violations,
      );
      challengeIdValue = (() {
        final challengeIdDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/challengeId',
          violations,
        );
        return challengeIdDecoded == null
            ? null
            : PatchValue<String>.set(challengeIdDecoded);
      })();
    }
    PatchValue<String>? kindValue;
    if (ops != null && ops.containsKey('kind')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['kind'],
        '$prefix/kind',
        violations,
      );
      kindValue = (() {
        final kindDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/kind',
          violations,
        );
        return kindDecoded == null ? null : PatchValue<String>.set(kindDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PendingCredentialPatch>(
        targetType: 'PendingCredentialPatch',
        violations: violations,
      );
    }
    return BoundaryOk<PendingCredentialPatch>(
      PendingCredentialPatch(
        webViewId: webViewIdValue ?? const PatchValue<String>.unchanged(),
        family: familyValue ?? const PatchValue<String>.unchanged(),
        challengeId: challengeIdValue ?? const PatchValue<String>.unchanged(),
        kind: kindValue ?? const PatchValue<String>.unchanged(),
      ),
    );
  }
}

class PendingCredentialMockData {
  PendingCredentialMockData._();

  static PendingCredential single({
    int seed = 0,
    int depth = 0,
    PendingCredentialKey? key,
  }) {
    return PendingCredential.fromTrusted(
      webViewId: key != null ? key.webViewId : 'webviewid-${seed}',
      family: key != null ? key.family : 'family-${seed}',
      challengeId: key != null ? key.challengeId : 'challengeid-${seed}',
      kind: 'kind-${seed}',
    );
  }

  static PendingCredential? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PendingCredential> list({int count = 10}) {
    return List<PendingCredential>.generate(
      count,
      (index) => single(seed: index),
    );
  }

  static PendingCredentialPatch samplePatch() {
    var patch = PendingCredentialPatch();
    patch = patch.withWebViewId('webviewid-${0}');
    patch = patch.withFamily('family-${0}');
    patch = patch.withChallengeId('challengeid-${0}');
    patch = patch.withKind('kind-${0}');
    return patch;
  }
}

class PendingCredentialWireFixtures {
  PendingCredentialWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return PendingCredentialMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('family'));
    maps.add(Map<String, Object?>.of(base)..['family'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('challengeId'));
    maps.add(Map<String, Object?>.of(base)..['challengeId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('kind'));
    maps.add(Map<String, Object?>.of(base)..['kind'] = 12345);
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

/// Typed lenses over [PendingCredential] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PendingCredential.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PendingCredentialLenses {
  const PendingCredentialLenses();

  ZorphyLens<PendingCredential, String> get webViewId =>
      const ZorphyLens<PendingCredential, String>(
        path: PendingCredential.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(PendingCredential root) => root.webViewId;

  static PendingCredential _setWebViewId(
    PendingCredential root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<PendingCredential, String> get family =>
      const ZorphyLens<PendingCredential, String>(
        path: PendingCredential.familyPointer,
        get: _getFamily,
        set: _setFamily,
      );

  static String _getFamily(PendingCredential root) => root.family;

  static PendingCredential _setFamily(PendingCredential root, String value) =>
      root.copyWith(family: value);

  ZorphyLens<PendingCredential, String> get challengeId =>
      const ZorphyLens<PendingCredential, String>(
        path: PendingCredential.challengeIdPointer,
        get: _getChallengeId,
        set: _setChallengeId,
      );

  static String _getChallengeId(PendingCredential root) => root.challengeId;

  static PendingCredential _setChallengeId(
    PendingCredential root,
    String value,
  ) => root.copyWith(challengeId: value);

  ZorphyLens<PendingCredential, String> get kind =>
      const ZorphyLens<PendingCredential, String>(
        path: PendingCredential.kindPointer,
        get: _getKind,
        set: _setKind,
      );

  static String _getKind(PendingCredential root) => root.kind;

  static PendingCredential _setKind(PendingCredential root, String value) =>
      root.copyWith(kind: value);
}

/// Typed field descriptors over [PendingCredential] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PendingCredentialFields.all`.
abstract final class PendingCredentialFields {
  static const ZorphyField<PendingCredential, String> webViewId =
      ZorphyField<PendingCredential, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: PendingCredential.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<PendingCredential, String> family =
      ZorphyField<PendingCredential, String>(
        name: 'family',
        jsonKey: 'family',
        pointer: PendingCredential.familyPointer,
        get: _getFamily,
        set: _setFamily,
      );

  static const ZorphyField<PendingCredential, String> challengeId =
      ZorphyField<PendingCredential, String>(
        name: 'challengeId',
        jsonKey: 'challengeId',
        pointer: PendingCredential.challengeIdPointer,
        get: _getChallengeId,
        set: _setChallengeId,
      );

  static const ZorphyField<PendingCredential, String> kind =
      ZorphyField<PendingCredential, String>(
        name: 'kind',
        jsonKey: 'kind',
        pointer: PendingCredential.kindPointer,
        get: _getKind,
        set: _setKind,
      );

  static final List<ZorphyField<PendingCredential, Object?>> all =
      List.unmodifiable([
        webViewId.asObject,
        family.asObject,
        challengeId.asObject,
        kind.asObject,
      ]);

  static const PendingCredentialKeyField key = PendingCredentialKeyField();

  static String _getWebViewId(PendingCredential root) => root.webViewId;

  static PendingCredential _setWebViewId(
    PendingCredential root,
    String value,
  ) => root.copyWith(webViewId: value);

  static String _getFamily(PendingCredential root) => root.family;

  static PendingCredential _setFamily(PendingCredential root, String value) =>
      root.copyWith(family: value);

  static String _getChallengeId(PendingCredential root) => root.challengeId;

  static PendingCredential _setChallengeId(
    PendingCredential root,
    String value,
  ) => root.copyWith(challengeId: value);

  static String _getKind(PendingCredential root) => root.kind;

  static PendingCredential _setKind(PendingCredential root, String value) =>
      root.copyWith(kind: value);
}

/// The composite principal-key field of [PendingCredential]
/// (zorphy#997).
final class PendingCredentialKeyField {
  const PendingCredentialKeyField();

  ZorphyFilter<PendingCredential> equals({
    required String webViewId,
    required String family,
    required String challengeId,
  }) {
    return ZorphyAnd<PendingCredential>(<ZorphyFilter<PendingCredential>>[
      PendingCredentialFields.webViewId.equals(webViewId),
      PendingCredentialFields.family.equals(family),
      PendingCredentialFields.challengeId.equals(challengeId),
    ]);
  }

  ZorphyFilter<PendingCredential> isIn(Iterable<PendingCredentialKey> keys) {
    return ZorphyOr<PendingCredential>([
      for (final key in keys)
        equals(
          webViewId: key.webViewId,
          family: key.family,
          challengeId: key.challengeId,
        ),
    ]);
  }

  ZorphyKeySort<PendingCredential> asc({bool nullsFirst = false}) {
    return ZorphyKeySort<PendingCredential>(
      components: [
        PendingCredentialFields.webViewId.asObject,
        PendingCredentialFields.family.asObject,
        PendingCredentialFields.challengeId.asObject,
      ],
      nullsFirst: nullsFirst,
    );
  }

  ZorphyKeySort<PendingCredential> desc({bool nullsFirst = false}) {
    return ZorphyKeySort<PendingCredential>(
      components: [
        PendingCredentialFields.webViewId.asObject,
        PendingCredentialFields.family.asObject,
        PendingCredentialFields.challengeId.asObject,
      ],
      descending: true,
      nullsFirst: nullsFirst,
    );
  }
}

/// The reflection-free descriptor for [PendingCredential] (issue #251).
final class _PendingCredentialDescriptor
    implements
        ZorphyCompositeKeyDescriptor<PendingCredential, PendingCredentialKey>,
        ZorphyPatchWireDecodable<PendingCredential>,
        ZorphyKeyMapDigestible<PendingCredential>,
        ZorphyCompositeKeyDigestible<PendingCredential, PendingCredentialKey> {
  const _PendingCredentialDescriptor._();

  String get typeName {
    return 'PendingCredential';
  }

  int get schemaVersion {
    return 1;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return null;
  }

  List<Field<PendingCredential, Object?>> get principalKeyFields {
    return [
      Field<PendingCredential, Object?>(
        'webViewId',
        (entity) => entity.webViewId,
        (entity, value) => entity.copyWith(webViewId: value as String),
      ),
      Field<PendingCredential, Object?>(
        'family',
        (entity) => entity.family,
        (entity, value) => entity.copyWith(family: value as String),
      ),
      Field<PendingCredential, Object?>(
        'challengeId',
        (entity) => entity.challengeId,
        (entity, value) => entity.copyWith(challengeId: value as String),
      ),
    ];
  }

  Map<String, Object?> encodeKey(PendingCredential entity) {
    return <String, Object?>{
      'webViewId': entity.webViewId,
      'family': entity.family,
      'challengeId': entity.challengeId,
    };
  }

  ZorphyBoundaryResult<void> validateKey(PendingCredential entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'PendingCredential',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(PendingCredential entity) {
    return _keySegment('webViewId', entity.webViewId) +
        _keySegment('family', entity.family) +
        _keySegment('challengeId', entity.challengeId);
  }

  static String _keySegment(String field, Object? value) {
    final text = value == null ? '' : value.toString();
    final tag = value == null ? '~' : '=';
    return '${field.length}:$field^@$tag${text.length}:$text|';
  }

  String keyDigestOf(PendingCredentialKey key) {
    return _keySegment('webViewId', key.webViewId) +
        _keySegment('family', key.family) +
        _keySegment('challengeId', key.challengeId);
  }

  Object? keyComponent(PendingCredential entity, String field) {
    switch (field) {
      case 'webViewId':
        return entity.webViewId;
      case 'family':
        return entity.family;
      case 'challengeId':
        return entity.challengeId;
    }
    return null;
  }

  ZorphyBoundaryResult<PendingCredentialKey> decodeKey(
    Map<String, Object?> key,
  ) {
    final violations = <FieldViolation>[];
    final c0 = key['webViewId'];
    if (c0 is! String) {
      violations.add(
        FieldViolation(
          path: PendingCredential.webViewIdPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    final c1 = key['family'];
    if (c1 is! String) {
      violations.add(
        FieldViolation(
          path: PendingCredential.familyPointer,
          expected: 'String',
          actual: c1 == null ? 'null' : c1.runtimeType.toString(),
          code: c1 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    final c2 = key['challengeId'];
    if (c2 is! String) {
      violations.add(
        FieldViolation(
          path: PendingCredential.challengeIdPointer,
          expected: 'String',
          actual: c2 == null ? 'null' : c2.runtimeType.toString(),
          code: c2 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'PendingCredential',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk((
      webViewId: c0 as String,
      family: c1 as String,
      challengeId: c2 as String,
    ));
  }

  List<Field<PendingCredential, Object?>> get fields {
    return [
      Field<PendingCredential, Object?>(
        'webViewId',
        (entity) => entity.webViewId,
        (entity, value) => entity.copyWith(webViewId: value as String),
      ),
      Field<PendingCredential, Object?>(
        'family',
        (entity) => entity.family,
        (entity, value) => entity.copyWith(family: value as String),
      ),
      Field<PendingCredential, Object?>(
        'challengeId',
        (entity) => entity.challengeId,
        (entity, value) => entity.copyWith(challengeId: value as String),
      ),
      Field<PendingCredential, Object?>(
        'kind',
        (entity) => entity.kind,
        (entity, value) => entity.copyWith(kind: value as String),
      ),
    ];
  }

  List<ZorphyIndex<PendingCredential>> get indexes {
    return PendingCredentialIndexes.all;
  }

  ZorphyPatch<PendingCredential> diff(
    PendingCredential previous,
    PendingCredential next,
  ) {
    return PendingCredentialPatch.diff(previous, next);
  }

  PendingCredential applyPatch(
    PendingCredential entity,
    ZorphyPatch<PendingCredential> patch,
  ) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(PendingCredential entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PendingCredential> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PendingCredential.fromWire(raw, mode: mode);
  }

  ZorphyBoundaryResult<ZorphyPatch<PendingCredential>> patchFromWire(
    Map<String, Object?> raw,
  ) {
    return PendingCredentialPatch.fromWire(raw)
        .fold<ZorphyBoundaryResult<ZorphyPatch<PendingCredential>>>(
          (value) => BoundaryOk<ZorphyPatch<PendingCredential>>(value),
          (error) => BoundaryErr<ZorphyPatch<PendingCredential>>(
            targetType: error.targetType,
            violations: error.violations,
          ),
        );
  }

  ZorphyBoundaryResult<String> keyDigestFromMap(Map<String, Object?> key) {
    final decoded = decodeKey(key);
    return decoded.fold<ZorphyBoundaryResult<String>>(
      (value) => BoundaryOk<String>(
        _keySegment('webViewId', value.webViewId) +
            _keySegment('family', value.family) +
            _keySegment('challengeId', value.challengeId),
      ),
      (error) => BoundaryErr<String>(
        targetType: error.targetType,
        violations: error.violations,
      ),
    );
  }

  Field<PendingCredential, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(
    ZorphyPatch<PendingCredential> a,
    ZorphyPatch<PendingCredential> b,
  ) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<PendingCredential> composePatches(
    ZorphyPatch<PendingCredential> base,
    ZorphyPatch<PendingCredential> next,
  ) {
    return base.compose(next);
  }
}

/// The declared indexes over [PendingCredential] (issue #996).
///
/// One `ZorphyIndex` constant per `@ZorphyIndex` on the
/// entity, in declaration order; the descriptor returns
/// [all].
abstract final class PendingCredentialIndexes {
  static const ZorphyField<PendingCredential, Object?> webViewId =
      ZorphyField<PendingCredential, Object?>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: '/webViewId',
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<PendingCredential, Object?> family =
      ZorphyField<PendingCredential, Object?>(
        name: 'family',
        jsonKey: 'family',
        pointer: '/family',
        get: _getFamily,
        set: _setFamily,
      );

  static const ZorphyIndex<PendingCredential> webViewIdFamily =
      ZorphyIndex<PendingCredential>.define(
        name: 'webViewIdFamily',
        fields: [webViewId, family],
      );

  static const List<ZorphyIndex<PendingCredential>> all = [webViewIdFamily];

  static String _getWebViewId(PendingCredential entity) => entity.webViewId;

  static PendingCredential _setWebViewId(
    PendingCredential entity,
    Object? value,
  ) => entity.copyWith(webViewId: value as String);

  static String _getFamily(PendingCredential entity) => entity.family;

  static PendingCredential _setFamily(
    PendingCredential entity,
    Object? value,
  ) => entity.copyWith(family: value as String);
}

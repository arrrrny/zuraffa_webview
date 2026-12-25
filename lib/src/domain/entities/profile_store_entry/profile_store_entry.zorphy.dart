// dart format width=80
part of 'profile_store_entry.dart';

// ignore_for_file: type=lint
final class ProfileStoreEntry
    implements ZorphyEntityBase<String>, ZorphyBoundedWireEncodable {
  const ProfileStoreEntry.fromTrusted({
    required this.profileId,
    required this.storeKey,
  });

  final String profileId;

  final String storeKey;

  static const ProfileStoreEntryLenses lenses = ProfileStoreEntryLenses();

  static const ZorphySingleKeyDescriptor<ProfileStoreEntry> descriptor =
      _ProfileStoreEntryDescriptor._();

  static const String profileIdPointer = '/profileId';

  static const String storeKeyPointer = '/storeKey';

  ProfileStoreEntryCopyWith get copyWith => _ProfileStoreEntryCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProfileStoreEntry &&
        this.profileId == other.profileId &&
        this.storeKey == other.storeKey;
  }

  @override
  int get hashCode => Object.hashAll([profileId, storeKey]);

  @override
  String toString() =>
      'ProfileStoreEntry(profileId: ${profileId}, storeKey: ${storeKey})';

  String get principalKey => profileId;

  static ZorphyBoundaryResult<ProfileStoreEntry> fromWire(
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
      return BoundaryErr<ProfileStoreEntry>(
        targetType: 'ProfileStoreEntry',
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
        if (!<String>{'profileId', 'storeKey'}.contains(key)) {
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
    final Object? raw_profileId = rawMap['profileId'];
    final String? _profileId = _boundaryAs<String>(
      raw_profileId,
      profileIdPointer,
      violations,
    );
    final Object? raw_storeKey = rawMap['storeKey'];
    final String? _storeKey = _boundaryAs<String>(
      raw_storeKey,
      storeKeyPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ProfileStoreEntry>(
        targetType: 'ProfileStoreEntry',
        violations: violations,
      );
    }
    return BoundaryOk<ProfileStoreEntry>(
      ProfileStoreEntry.fromTrusted(
        profileId: _profileId!,
        storeKey: _storeKey!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ProfileStoreEntry',
      );
    }
    final map = <String, Object?>{};
    map['profileId'] = this.profileId;
    map['storeKey'] = this.storeKey;
    return map;
  }

  static ZorphyBoundaryResult<ProfileStoreEntry> fromJson(
    Map<String, dynamic> json,
  ) {
    return ProfileStoreEntry.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ProfileStoreEntry].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ProfileStoreEntry, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      profileIdPointer => ZorphyLens<ProfileStoreEntry, Object?>(
        path: profileIdPointer,
        get: (root) => root.profileId,
        set: (root, value) => root.copyWith(profileId: value as String),
      ),
      storeKeyPointer => ZorphyLens<ProfileStoreEntry, Object?>(
        path: storeKeyPointer,
        get: (root) => root.storeKey,
        set: (root, value) => root.copyWith(storeKey: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ProfileStoreEntryCopyWith {
  ProfileStoreEntry call({String? profileId, String? storeKey});
}

final class _ProfileStoreEntryCopyWith implements ProfileStoreEntryCopyWith {
  const _ProfileStoreEntryCopyWith(this._value);

  final ProfileStoreEntry _value;

  @override
  ProfileStoreEntry call({Object? profileId, Object? storeKey}) {
    _value;
    return ProfileStoreEntry.fromTrusted(
      profileId: profileId == null ? _value.profileId : profileId as String,
      storeKey: storeKey == null ? _value.storeKey : storeKey as String,
    );
  }
}

final class ProfileStoreEntryPatch implements ZorphyPatch<ProfileStoreEntry> {
  ProfileStoreEntryPatch({
    PatchValue<String> profileId = const PatchValue.unchanged(),
    PatchValue<String> storeKey = const PatchValue.unchanged(),
  }) : profileId = profileId,
       storeKey = storeKey;

  final PatchValue<String> profileId;

  final PatchValue<String> storeKey;

  ProfileStoreEntryPatch withProfileId(String value) {
    return ProfileStoreEntryPatch(
      profileId: PatchValue.set(value),
      storeKey: this.storeKey,
    );
  }

  ProfileStoreEntryPatch withStoreKey(String value) {
    return ProfileStoreEntryPatch(
      profileId: this.profileId,
      storeKey: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return profileId.isUnchanged && storeKey.isUnchanged;
  }

  @override
  bool get isNotEmpty {
    return !isEmpty;
  }

  @override
  Set<String> get changedPaths {
    final paths = <String>{};
    for (final pointer in this.profileId.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? ProfileStoreEntry.profileIdPointer
            : '${ProfileStoreEntry.profileIdPointer}$pointer',
      );
    }
    for (final pointer in this.storeKey.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? ProfileStoreEntry.storeKeyPointer
            : '${ProfileStoreEntry.storeKeyPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  ProfileStoreEntry apply(covariant ProfileStoreEntry target) {
    if (isEmpty) return target;
    return target.copyWith(
      profileId: this.profileId.isUnchanged
          ? target.profileId
          : this.profileId.valueOrNull,
      storeKey: this.storeKey.isUnchanged
          ? target.storeKey
          : this.storeKey.valueOrNull,
    );
  }

  @override
  ProfileStoreEntryPatch compose(ZorphyPatch<ProfileStoreEntry> next) {
    if (next.isEmpty) return this;
    if (next is! ProfileStoreEntryPatch) {
      throw ArgumentError.value(
        next,
        'next',
        'ProfileStoreEntryPatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return ProfileStoreEntryPatch(
      profileId: next.profileId.isUnchanged ? this.profileId : next.profileId,
      storeKey: next.storeKey.isUnchanged ? this.storeKey : next.storeKey,
    );
  }

  @override
  ProfileStoreEntryPatch invert(ProfileStoreEntry before) {
    return ProfileStoreEntryPatch(
      profileId: this.profileId.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.profileId),
      storeKey: this.storeKey.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.storeKey),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.profileId.isSet) wire['profileId'] = this.profileId.valueOrNull;
    if (this.storeKey.isSet) wire['storeKey'] = this.storeKey.valueOrNull;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'ProfileStoreEntry',
      'patchKind': 'ProfileStoreEntry',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static ProfileStoreEntryPatch diff(
    ProfileStoreEntry previous,
    ProfileStoreEntry next,
  ) {
    if (identical(previous, next)) return ProfileStoreEntryPatch();
    final patch_profileId = previous.profileId != next.profileId
        ? PatchValue<String>.set(next.profileId)
        : const PatchValue<String>.unchanged();
    final patch_storeKey = previous.storeKey != next.storeKey
        ? PatchValue<String>.set(next.storeKey)
        : const PatchValue<String>.unchanged();
    return ProfileStoreEntryPatch(
      profileId: patch_profileId,
      storeKey: patch_storeKey,
    );
  }

  static ZorphyBoundaryResult<ProfileStoreEntryPatch> fromWire(
    Map<String, Object?> raw,
  ) {
    final violations = <FieldViolation>[];
    final ops = ZorphyPatchWire.opsOf(raw, '', violations);
    final prefix = ZorphyPatchWire.opsPathOf(raw);
    PatchValue<String>? profileIdValue;
    if (ops != null && ops.containsKey('profileId')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['profileId'],
        '$prefix/profileId',
        violations,
      );
      profileIdValue = (() {
        final profileIdDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/profileId',
          violations,
        );
        return profileIdDecoded == null
            ? null
            : PatchValue<String>.set(profileIdDecoded);
      })();
    }
    PatchValue<String>? storeKeyValue;
    if (ops != null && ops.containsKey('storeKey')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['storeKey'],
        '$prefix/storeKey',
        violations,
      );
      storeKeyValue = (() {
        final storeKeyDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/storeKey',
          violations,
        );
        return storeKeyDecoded == null
            ? null
            : PatchValue<String>.set(storeKeyDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ProfileStoreEntryPatch>(
        targetType: 'ProfileStoreEntryPatch',
        violations: violations,
      );
    }
    return BoundaryOk<ProfileStoreEntryPatch>(
      ProfileStoreEntryPatch(
        profileId: profileIdValue ?? const PatchValue<String>.unchanged(),
        storeKey: storeKeyValue ?? const PatchValue<String>.unchanged(),
      ),
    );
  }
}

class ProfileStoreEntryMockData {
  ProfileStoreEntryMockData._();

  static ProfileStoreEntry single({int seed = 0, int depth = 0}) {
    return ProfileStoreEntry.fromTrusted(
      profileId: 'profileid-${seed}',
      storeKey: 'storekey-${seed}',
    );
  }

  static ProfileStoreEntry? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ProfileStoreEntry> list({int count = 10}) {
    return List<ProfileStoreEntry>.generate(
      count,
      (index) => single(seed: index),
    );
  }

  static ProfileStoreEntryPatch samplePatch() {
    var patch = ProfileStoreEntryPatch();
    patch = patch.withProfileId('profileid-${0}');
    patch = patch.withStoreKey('storekey-${0}');
    return patch;
  }
}

class ProfileStoreEntryWireFixtures {
  ProfileStoreEntryWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ProfileStoreEntryMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('profileId'));
    maps.add(Map<String, Object?>.of(base)..['profileId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('storeKey'));
    maps.add(Map<String, Object?>.of(base)..['storeKey'] = 12345);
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

/// Typed lenses over [ProfileStoreEntry] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ProfileStoreEntry.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ProfileStoreEntryLenses {
  const ProfileStoreEntryLenses();

  ZorphyLens<ProfileStoreEntry, String> get profileId =>
      const ZorphyLens<ProfileStoreEntry, String>(
        path: ProfileStoreEntry.profileIdPointer,
        get: _getProfileId,
        set: _setProfileId,
      );

  static String _getProfileId(ProfileStoreEntry root) => root.profileId;

  static ProfileStoreEntry _setProfileId(
    ProfileStoreEntry root,
    String value,
  ) => root.copyWith(profileId: value);

  ZorphyLens<ProfileStoreEntry, String> get storeKey =>
      const ZorphyLens<ProfileStoreEntry, String>(
        path: ProfileStoreEntry.storeKeyPointer,
        get: _getStoreKey,
        set: _setStoreKey,
      );

  static String _getStoreKey(ProfileStoreEntry root) => root.storeKey;

  static ProfileStoreEntry _setStoreKey(ProfileStoreEntry root, String value) =>
      root.copyWith(storeKey: value);
}

/// Typed field descriptors over [ProfileStoreEntry] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ProfileStoreEntryFields.all`.
abstract final class ProfileStoreEntryFields {
  static const ZorphyField<ProfileStoreEntry, String> profileId =
      ZorphyField<ProfileStoreEntry, String>(
        name: 'profileId',
        jsonKey: 'profileId',
        pointer: ProfileStoreEntry.profileIdPointer,
        get: _getProfileId,
        set: _setProfileId,
      );

  static const ZorphyField<ProfileStoreEntry, String> storeKey =
      ZorphyField<ProfileStoreEntry, String>(
        name: 'storeKey',
        jsonKey: 'storeKey',
        pointer: ProfileStoreEntry.storeKeyPointer,
        get: _getStoreKey,
        set: _setStoreKey,
      );

  static final List<ZorphyField<ProfileStoreEntry, Object?>> all =
      List.unmodifiable([profileId.asObject, storeKey.asObject]);

  static String _getProfileId(ProfileStoreEntry root) => root.profileId;

  static ProfileStoreEntry _setProfileId(
    ProfileStoreEntry root,
    String value,
  ) => root.copyWith(profileId: value);

  static String _getStoreKey(ProfileStoreEntry root) => root.storeKey;

  static ProfileStoreEntry _setStoreKey(ProfileStoreEntry root, String value) =>
      root.copyWith(storeKey: value);
}

/// The reflection-free descriptor for [ProfileStoreEntry] (issue #251).
final class _ProfileStoreEntryDescriptor
    implements
        ZorphySingleKeyDescriptor<ProfileStoreEntry>,
        ZorphyPatchWireDecodable<ProfileStoreEntry>,
        ZorphyKeyMapDigestible<ProfileStoreEntry>,
        ZorphySingleKeyDigestible<ProfileStoreEntry> {
  const _ProfileStoreEntryDescriptor._();

  String get typeName {
    return 'ProfileStoreEntry';
  }

  int get schemaVersion {
    return 1;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return null;
  }

  List<Field<ProfileStoreEntry, Object?>> get principalKeyFields {
    return [
      Field<ProfileStoreEntry, Object?>(
        'profileId',
        (entity) => entity.profileId,
        (entity, value) => entity.copyWith(profileId: value as String),
      ),
    ];
  }

  Field<ProfileStoreEntry, Object?> get principalKeyField {
    return principalKeyFields.single;
  }

  Map<String, Object?> encodeKey(ProfileStoreEntry entity) {
    return <String, Object?>{'profileId': entity.profileId};
  }

  ZorphyBoundaryResult<void> validateKey(ProfileStoreEntry entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'ProfileStoreEntry',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(ProfileStoreEntry entity) {
    return _keySegment('profileId', entity.profileId);
  }

  static String _keySegment(String field, Object? value) {
    final text = value == null ? '' : value.toString();
    final tag = value == null ? '~' : '=';
    return '${field.length}:$field^@$tag${text.length}:$text|';
  }

  String keyDigestOf(Object key) {
    if (key is! String) {
      throw ArgumentError.value(key, 'profileId', 'expected String');
    }
    return _keySegment('profileId', key);
  }

  Object? keyComponent(ProfileStoreEntry entity, String field) {
    switch (field) {
      case 'profileId':
        return entity.profileId;
    }
    return null;
  }

  ZorphyBoundaryResult<String> decodeKey(Map<String, Object?> key) {
    final violations = <FieldViolation>[];
    final c0 = key['profileId'];
    if (c0 is! String) {
      violations.add(
        FieldViolation(
          path: ProfileStoreEntry.profileIdPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'ProfileStoreEntry',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk(c0 as String);
  }

  List<Field<ProfileStoreEntry, Object?>> get fields {
    return [
      Field<ProfileStoreEntry, Object?>(
        'profileId',
        (entity) => entity.profileId,
        (entity, value) => entity.copyWith(profileId: value as String),
      ),
      Field<ProfileStoreEntry, Object?>(
        'storeKey',
        (entity) => entity.storeKey,
        (entity, value) => entity.copyWith(storeKey: value as String),
      ),
    ];
  }

  List<ZorphyIndex<ProfileStoreEntry>> get indexes {
    return const <ZorphyIndex<ProfileStoreEntry>>[];
  }

  ZorphyPatch<ProfileStoreEntry> diff(
    ProfileStoreEntry previous,
    ProfileStoreEntry next,
  ) {
    return ProfileStoreEntryPatch.diff(previous, next);
  }

  ProfileStoreEntry applyPatch(
    ProfileStoreEntry entity,
    ZorphyPatch<ProfileStoreEntry> patch,
  ) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(ProfileStoreEntry entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<ProfileStoreEntry> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return ProfileStoreEntry.fromWire(raw, mode: mode);
  }

  ZorphyBoundaryResult<ZorphyPatch<ProfileStoreEntry>> patchFromWire(
    Map<String, Object?> raw,
  ) {
    return ProfileStoreEntryPatch.fromWire(raw)
        .fold<ZorphyBoundaryResult<ZorphyPatch<ProfileStoreEntry>>>(
          (value) => BoundaryOk<ZorphyPatch<ProfileStoreEntry>>(value),
          (error) => BoundaryErr<ZorphyPatch<ProfileStoreEntry>>(
            targetType: error.targetType,
            violations: error.violations,
          ),
        );
  }

  ZorphyBoundaryResult<String> keyDigestFromMap(Map<String, Object?> key) {
    final decoded = decodeKey(key);
    return decoded.fold<ZorphyBoundaryResult<String>>(
      (value) => BoundaryOk<String>(_keySegment('profileId', value)),
      (error) => BoundaryErr<String>(
        targetType: error.targetType,
        violations: error.violations,
      ),
    );
  }

  Object principalKeyOf(ProfileStoreEntry entity) {
    return entity.profileId;
  }

  Field<ProfileStoreEntry, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(
    ZorphyPatch<ProfileStoreEntry> a,
    ZorphyPatch<ProfileStoreEntry> b,
  ) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<ProfileStoreEntry> composePatches(
    ZorphyPatch<ProfileStoreEntry> base,
    ZorphyPatch<ProfileStoreEntry> next,
  ) {
    return base.compose(next);
  }
}

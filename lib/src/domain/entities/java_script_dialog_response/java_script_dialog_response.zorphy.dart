// dart format width=80
part of 'java_script_dialog_response.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class JavaScriptDialogResponse
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const JavaScriptDialogResponse.fromTrusted({
    required this.accepted,
    this.text,
  });

  final bool accepted;

  final String? text;

  static const JavaScriptDialogResponseLenses lenses =
      JavaScriptDialogResponseLenses();

  static const ZorphyValueDescriptor<JavaScriptDialogResponse> descriptor =
      _JavaScriptDialogResponseDescriptor._();

  static const String acceptedPointer = '/accepted';

  static const String textPointer = '/text';

  JavaScriptDialogResponseCopyWith get copyWith =>
      _JavaScriptDialogResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JavaScriptDialogResponse &&
        this.accepted == other.accepted &&
        this.text == other.text;
  }

  @override
  int get hashCode => Object.hashAll([accepted, text]);

  @override
  String toString() =>
      'JavaScriptDialogResponse(accepted: ${accepted}, text: ${text})';

  static ZorphyBoundaryResult<JavaScriptDialogResponse> fromWire(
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
      return BoundaryErr<JavaScriptDialogResponse>(
        targetType: 'JavaScriptDialogResponse',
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
        if (!<String>{'accepted', 'text'}.contains(key)) {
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
    final Object? raw_accepted = rawMap['accepted'];
    final bool? _accepted = _boundaryAs<bool>(
      raw_accepted,
      acceptedPointer,
      violations,
    );
    final Object? raw_text = rawMap['text'];
    String? _text;
    if (raw_text != null) {
      _text = _boundaryAs<String>(raw_text, textPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<JavaScriptDialogResponse>(
        targetType: 'JavaScriptDialogResponse',
        violations: violations,
      );
    }
    return BoundaryOk<JavaScriptDialogResponse>(
      JavaScriptDialogResponse.fromTrusted(accepted: _accepted!, text: _text),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JavaScriptDialogResponse',
      );
    }
    final map = <String, Object?>{};
    map['accepted'] = this.accepted;
    final _text = this.text;
    if (_text != null) {
      map['text'] = _text;
    }
    return map;
  }

  static ZorphyBoundaryResult<JavaScriptDialogResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return JavaScriptDialogResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JavaScriptDialogResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JavaScriptDialogResponse, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      acceptedPointer => ZorphyLens<JavaScriptDialogResponse, Object?>(
        path: acceptedPointer,
        get: (root) => root.accepted,
        set: (root, value) => root.copyWith(accepted: value as bool),
      ),
      textPointer => ZorphyLens<JavaScriptDialogResponse, Object?>(
        path: textPointer,
        get: (root) => root.text,
        set: (root, value) => root.copyWith(text: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class JavaScriptDialogResponseCopyWith {
  JavaScriptDialogResponse call({bool? accepted, Object? text = _sentinel});
}

final class _JavaScriptDialogResponseCopyWith
    implements JavaScriptDialogResponseCopyWith {
  const _JavaScriptDialogResponseCopyWith(this._value);

  final JavaScriptDialogResponse _value;

  @override
  JavaScriptDialogResponse call({Object? accepted, Object? text = _sentinel}) {
    _value;
    return JavaScriptDialogResponse.fromTrusted(
      accepted: accepted == null ? _value.accepted : accepted as bool,
      text: _zorphyCopyWithIdentical(text, _sentinel)
          ? _value.text
          : text as String?,
    );
  }
}

class JavaScriptDialogResponseMockData {
  JavaScriptDialogResponseMockData._();

  static JavaScriptDialogResponse single({int seed = 0, int depth = 0}) {
    return JavaScriptDialogResponse.fromTrusted(
      accepted: (seed + 55) % 2 == 0,
      text: 'text-${seed}',
    );
  }

  static JavaScriptDialogResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JavaScriptDialogResponse> list({int count = 10}) {
    return List<JavaScriptDialogResponse>.generate(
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

/// Typed lenses over [JavaScriptDialogResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JavaScriptDialogResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JavaScriptDialogResponseLenses {
  const JavaScriptDialogResponseLenses();

  ZorphyLens<JavaScriptDialogResponse, bool> get accepted =>
      const ZorphyLens<JavaScriptDialogResponse, bool>(
        path: JavaScriptDialogResponse.acceptedPointer,
        get: _getAccepted,
        set: _setAccepted,
      );

  static bool _getAccepted(JavaScriptDialogResponse root) => root.accepted;

  static JavaScriptDialogResponse _setAccepted(
    JavaScriptDialogResponse root,
    bool value,
  ) => root.copyWith(accepted: value);

  ZorphyLens<JavaScriptDialogResponse, String?> get text =>
      const ZorphyLens<JavaScriptDialogResponse, String?>(
        path: JavaScriptDialogResponse.textPointer,
        get: _getText,
        set: _setText,
      );

  static String? _getText(JavaScriptDialogResponse root) => root.text;

  static JavaScriptDialogResponse _setText(
    JavaScriptDialogResponse root,
    String? value,
  ) => root.copyWith(text: value);
}

/// Typed field descriptors over [JavaScriptDialogResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JavaScriptDialogResponseFields.all`.
abstract final class JavaScriptDialogResponseFields {
  static const ZorphyField<JavaScriptDialogResponse, bool> accepted =
      ZorphyField<JavaScriptDialogResponse, bool>(
        name: 'accepted',
        jsonKey: 'accepted',
        pointer: JavaScriptDialogResponse.acceptedPointer,
        get: _getAccepted,
        set: _setAccepted,
      );

  static const ZorphyField<JavaScriptDialogResponse, String?> text =
      ZorphyField<JavaScriptDialogResponse, String?>(
        name: 'text',
        jsonKey: 'text',
        pointer: JavaScriptDialogResponse.textPointer,
        get: _getText,
        set: _setText,
      );

  static final List<ZorphyField<JavaScriptDialogResponse, Object?>> all =
      List.unmodifiable([accepted.asObject, text.asObject]);

  static bool _getAccepted(JavaScriptDialogResponse root) => root.accepted;

  static JavaScriptDialogResponse _setAccepted(
    JavaScriptDialogResponse root,
    bool value,
  ) => root.copyWith(accepted: value);

  static String? _getText(JavaScriptDialogResponse root) => root.text;

  static JavaScriptDialogResponse _setText(
    JavaScriptDialogResponse root,
    String? value,
  ) => root.copyWith(text: value);
}

/// The reflection-free value descriptor for [JavaScriptDialogResponse] (arrrrny/zorphy#1167).
final class _JavaScriptDialogResponseDescriptor
    implements ZorphyValueDescriptor<JavaScriptDialogResponse> {
  const _JavaScriptDialogResponseDescriptor._();

  String get typeName {
    return 'JavaScriptDialogResponse';
  }

  List<Field<JavaScriptDialogResponse, Object?>> get fields {
    return [
      Field<JavaScriptDialogResponse, Object?>(
        'accepted',
        (entity) => entity.accepted,
        (entity, value) => entity.copyWith(accepted: value as bool),
      ),
      Field<JavaScriptDialogResponse, Object?>(
        'text',
        (entity) => entity.text,
        (entity, value) => entity.copyWith(text: value as String?),
      ),
    ];
  }

  Map<String, Object?> toWire(JavaScriptDialogResponse entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<JavaScriptDialogResponse> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return JavaScriptDialogResponse.fromWire(raw, mode: mode);
  }

  Field<JavaScriptDialogResponse, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

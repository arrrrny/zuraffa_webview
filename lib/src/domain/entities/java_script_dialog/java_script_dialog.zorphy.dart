// dart format width=80
part of 'java_script_dialog.dart';

// ignore_for_file: type=lint
final class JavaScriptDialog
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const JavaScriptDialog.fromTrusted({
    required this.kind,
    required this.message,
    required this.defaultText,
  });

  final String kind;

  final String message;

  final String defaultText;

  static const JavaScriptDialogLenses lenses = JavaScriptDialogLenses();

  static const ZorphyValueDescriptor<JavaScriptDialog> descriptor =
      _JavaScriptDialogDescriptor._();

  static const String kindPointer = '/kind';

  static const String messagePointer = '/message';

  static const String defaultTextPointer = '/defaultText';

  JavaScriptDialogCopyWith get copyWith => _JavaScriptDialogCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JavaScriptDialog &&
        this.kind == other.kind &&
        this.message == other.message &&
        this.defaultText == other.defaultText;
  }

  @override
  int get hashCode => Object.hashAll([kind, message, defaultText]);

  @override
  String toString() =>
      'JavaScriptDialog(kind: ${kind}, message: ${message}, defaultText: ${defaultText})';

  static ZorphyBoundaryResult<JavaScriptDialog> fromWire(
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
      return BoundaryErr<JavaScriptDialog>(
        targetType: 'JavaScriptDialog',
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
        if (!<String>{'kind', 'message', 'defaultText'}.contains(key)) {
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
    final Object? raw_kind = rawMap['kind'];
    final String? _kind = _boundaryAs<String>(
      raw_kind,
      kindPointer,
      violations,
    );
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    final Object? raw_defaultText = rawMap['defaultText'];
    final String? _defaultText = _boundaryAs<String>(
      raw_defaultText,
      defaultTextPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<JavaScriptDialog>(
        targetType: 'JavaScriptDialog',
        violations: violations,
      );
    }
    return BoundaryOk<JavaScriptDialog>(
      JavaScriptDialog.fromTrusted(
        kind: _kind!,
        message: _message!,
        defaultText: _defaultText!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JavaScriptDialog',
      );
    }
    final map = <String, Object?>{};
    map['kind'] = this.kind;
    map['message'] = this.message;
    map['defaultText'] = this.defaultText;
    return map;
  }

  static ZorphyBoundaryResult<JavaScriptDialog> fromJson(
    Map<String, dynamic> json,
  ) {
    return JavaScriptDialog.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JavaScriptDialog].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JavaScriptDialog, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      kindPointer => ZorphyLens<JavaScriptDialog, Object?>(
        path: kindPointer,
        get: (root) => root.kind,
        set: (root, value) => root.copyWith(kind: value as String),
      ),
      messagePointer => ZorphyLens<JavaScriptDialog, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      defaultTextPointer => ZorphyLens<JavaScriptDialog, Object?>(
        path: defaultTextPointer,
        get: (root) => root.defaultText,
        set: (root, value) => root.copyWith(defaultText: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class JavaScriptDialogCopyWith {
  JavaScriptDialog call({String? kind, String? message, String? defaultText});
}

final class _JavaScriptDialogCopyWith implements JavaScriptDialogCopyWith {
  const _JavaScriptDialogCopyWith(this._value);

  final JavaScriptDialog _value;

  @override
  JavaScriptDialog call({Object? kind, Object? message, Object? defaultText}) {
    _value;
    return JavaScriptDialog.fromTrusted(
      kind: kind == null ? _value.kind : kind as String,
      message: message == null ? _value.message : message as String,
      defaultText: defaultText == null
          ? _value.defaultText
          : defaultText as String,
    );
  }
}

class JavaScriptDialogMockData {
  JavaScriptDialogMockData._();

  static JavaScriptDialog single({int seed = 0, int depth = 0}) {
    return JavaScriptDialog.fromTrusted(
      kind: 'kind-${seed}',
      message: 'message-${seed}',
      defaultText: 'defaulttext-${seed}',
    );
  }

  static JavaScriptDialog? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JavaScriptDialog> list({int count = 10}) {
    return List<JavaScriptDialog>.generate(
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

/// Typed lenses over [JavaScriptDialog] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JavaScriptDialog.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JavaScriptDialogLenses {
  const JavaScriptDialogLenses();

  ZorphyLens<JavaScriptDialog, String> get kind =>
      const ZorphyLens<JavaScriptDialog, String>(
        path: JavaScriptDialog.kindPointer,
        get: _getKind,
        set: _setKind,
      );

  static String _getKind(JavaScriptDialog root) => root.kind;

  static JavaScriptDialog _setKind(JavaScriptDialog root, String value) =>
      root.copyWith(kind: value);

  ZorphyLens<JavaScriptDialog, String> get message =>
      const ZorphyLens<JavaScriptDialog, String>(
        path: JavaScriptDialog.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(JavaScriptDialog root) => root.message;

  static JavaScriptDialog _setMessage(JavaScriptDialog root, String value) =>
      root.copyWith(message: value);

  ZorphyLens<JavaScriptDialog, String> get defaultText =>
      const ZorphyLens<JavaScriptDialog, String>(
        path: JavaScriptDialog.defaultTextPointer,
        get: _getDefaultText,
        set: _setDefaultText,
      );

  static String _getDefaultText(JavaScriptDialog root) => root.defaultText;

  static JavaScriptDialog _setDefaultText(
    JavaScriptDialog root,
    String value,
  ) => root.copyWith(defaultText: value);
}

/// Typed field descriptors over [JavaScriptDialog] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JavaScriptDialogFields.all`.
abstract final class JavaScriptDialogFields {
  static const ZorphyField<JavaScriptDialog, String> kind =
      ZorphyField<JavaScriptDialog, String>(
        name: 'kind',
        jsonKey: 'kind',
        pointer: JavaScriptDialog.kindPointer,
        get: _getKind,
        set: _setKind,
      );

  static const ZorphyField<JavaScriptDialog, String> message =
      ZorphyField<JavaScriptDialog, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: JavaScriptDialog.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<JavaScriptDialog, String> defaultText =
      ZorphyField<JavaScriptDialog, String>(
        name: 'defaultText',
        jsonKey: 'defaultText',
        pointer: JavaScriptDialog.defaultTextPointer,
        get: _getDefaultText,
        set: _setDefaultText,
      );

  static final List<ZorphyField<JavaScriptDialog, Object?>> all =
      List.unmodifiable([
        kind.asObject,
        message.asObject,
        defaultText.asObject,
      ]);

  static String _getKind(JavaScriptDialog root) => root.kind;

  static JavaScriptDialog _setKind(JavaScriptDialog root, String value) =>
      root.copyWith(kind: value);

  static String _getMessage(JavaScriptDialog root) => root.message;

  static JavaScriptDialog _setMessage(JavaScriptDialog root, String value) =>
      root.copyWith(message: value);

  static String _getDefaultText(JavaScriptDialog root) => root.defaultText;

  static JavaScriptDialog _setDefaultText(
    JavaScriptDialog root,
    String value,
  ) => root.copyWith(defaultText: value);
}

/// The reflection-free value descriptor for [JavaScriptDialog] (arrrrny/zorphy#1167).
final class _JavaScriptDialogDescriptor
    implements ZorphyValueDescriptor<JavaScriptDialog> {
  const _JavaScriptDialogDescriptor._();

  String get typeName {
    return 'JavaScriptDialog';
  }

  List<Field<JavaScriptDialog, Object?>> get fields {
    return [
      Field<JavaScriptDialog, Object?>(
        'kind',
        (entity) => entity.kind,
        (entity, value) => entity.copyWith(kind: value as String),
      ),
      Field<JavaScriptDialog, Object?>(
        'message',
        (entity) => entity.message,
        (entity, value) => entity.copyWith(message: value as String),
      ),
      Field<JavaScriptDialog, Object?>(
        'defaultText',
        (entity) => entity.defaultText,
        (entity, value) => entity.copyWith(defaultText: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(JavaScriptDialog entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<JavaScriptDialog> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return JavaScriptDialog.fromWire(raw, mode: mode);
  }

  Field<JavaScriptDialog, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

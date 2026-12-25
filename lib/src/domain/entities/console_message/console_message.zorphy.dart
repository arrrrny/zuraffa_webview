// dart format width=80
part of 'console_message.dart';

// ignore_for_file: type=lint
final class ConsoleMessage
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const ConsoleMessage.fromTrusted({
    required this.level,
    required this.text,
    required this.source,
  });

  final String level;

  final String text;

  final String source;

  static const ConsoleMessageLenses lenses = ConsoleMessageLenses();

  static const ZorphyValueDescriptor<ConsoleMessage> descriptor =
      _ConsoleMessageDescriptor._();

  static const String levelPointer = '/level';

  static const String textPointer = '/text';

  static const String sourcePointer = '/source';

  ConsoleMessageCopyWith get copyWith => _ConsoleMessageCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ConsoleMessage &&
        this.level == other.level &&
        this.text == other.text &&
        this.source == other.source;
  }

  @override
  int get hashCode => Object.hashAll([level, text, source]);

  @override
  String toString() =>
      'ConsoleMessage(level: ${level}, text: ${text}, source: ${source})';

  static ZorphyBoundaryResult<ConsoleMessage> fromWire(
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
      return BoundaryErr<ConsoleMessage>(
        targetType: 'ConsoleMessage',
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
        if (!<String>{'level', 'text', 'source'}.contains(key)) {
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
    final Object? raw_level = rawMap['level'];
    final String? _level = _boundaryAs<String>(
      raw_level,
      levelPointer,
      violations,
    );
    final Object? raw_text = rawMap['text'];
    final String? _text = _boundaryAs<String>(
      raw_text,
      textPointer,
      violations,
    );
    final Object? raw_source = rawMap['source'];
    final String? _source = _boundaryAs<String>(
      raw_source,
      sourcePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ConsoleMessage>(
        targetType: 'ConsoleMessage',
        violations: violations,
      );
    }
    return BoundaryOk<ConsoleMessage>(
      ConsoleMessage.fromTrusted(
        level: _level!,
        text: _text!,
        source: _source!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ConsoleMessage',
      );
    }
    final map = <String, Object?>{};
    map['level'] = this.level;
    map['text'] = this.text;
    map['source'] = this.source;
    return map;
  }

  static ZorphyBoundaryResult<ConsoleMessage> fromJson(
    Map<String, dynamic> json,
  ) {
    return ConsoleMessage.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ConsoleMessage].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ConsoleMessage, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      levelPointer => ZorphyLens<ConsoleMessage, Object?>(
        path: levelPointer,
        get: (root) => root.level,
        set: (root, value) => root.copyWith(level: value as String),
      ),
      textPointer => ZorphyLens<ConsoleMessage, Object?>(
        path: textPointer,
        get: (root) => root.text,
        set: (root, value) => root.copyWith(text: value as String),
      ),
      sourcePointer => ZorphyLens<ConsoleMessage, Object?>(
        path: sourcePointer,
        get: (root) => root.source,
        set: (root, value) => root.copyWith(source: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ConsoleMessageCopyWith {
  ConsoleMessage call({String? level, String? text, String? source});
}

final class _ConsoleMessageCopyWith implements ConsoleMessageCopyWith {
  const _ConsoleMessageCopyWith(this._value);

  final ConsoleMessage _value;

  @override
  ConsoleMessage call({Object? level, Object? text, Object? source}) {
    _value;
    return ConsoleMessage.fromTrusted(
      level: level == null ? _value.level : level as String,
      text: text == null ? _value.text : text as String,
      source: source == null ? _value.source : source as String,
    );
  }
}

class ConsoleMessageMockData {
  ConsoleMessageMockData._();

  static ConsoleMessage single({int seed = 0, int depth = 0}) {
    return ConsoleMessage.fromTrusted(
      level: 'level-${seed}',
      text: 'text-${seed}',
      source: 'source-${seed}',
    );
  }

  static ConsoleMessage? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ConsoleMessage> list({int count = 10}) {
    return List<ConsoleMessage>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [ConsoleMessage] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ConsoleMessage.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ConsoleMessageLenses {
  const ConsoleMessageLenses();

  ZorphyLens<ConsoleMessage, String> get level =>
      const ZorphyLens<ConsoleMessage, String>(
        path: ConsoleMessage.levelPointer,
        get: _getLevel,
        set: _setLevel,
      );

  static String _getLevel(ConsoleMessage root) => root.level;

  static ConsoleMessage _setLevel(ConsoleMessage root, String value) =>
      root.copyWith(level: value);

  ZorphyLens<ConsoleMessage, String> get text =>
      const ZorphyLens<ConsoleMessage, String>(
        path: ConsoleMessage.textPointer,
        get: _getText,
        set: _setText,
      );

  static String _getText(ConsoleMessage root) => root.text;

  static ConsoleMessage _setText(ConsoleMessage root, String value) =>
      root.copyWith(text: value);

  ZorphyLens<ConsoleMessage, String> get source =>
      const ZorphyLens<ConsoleMessage, String>(
        path: ConsoleMessage.sourcePointer,
        get: _getSource,
        set: _setSource,
      );

  static String _getSource(ConsoleMessage root) => root.source;

  static ConsoleMessage _setSource(ConsoleMessage root, String value) =>
      root.copyWith(source: value);
}

/// Typed field descriptors over [ConsoleMessage] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ConsoleMessageFields.all`.
abstract final class ConsoleMessageFields {
  static const ZorphyField<ConsoleMessage, String> level =
      ZorphyField<ConsoleMessage, String>(
        name: 'level',
        jsonKey: 'level',
        pointer: ConsoleMessage.levelPointer,
        get: _getLevel,
        set: _setLevel,
      );

  static const ZorphyField<ConsoleMessage, String> text =
      ZorphyField<ConsoleMessage, String>(
        name: 'text',
        jsonKey: 'text',
        pointer: ConsoleMessage.textPointer,
        get: _getText,
        set: _setText,
      );

  static const ZorphyField<ConsoleMessage, String> source =
      ZorphyField<ConsoleMessage, String>(
        name: 'source',
        jsonKey: 'source',
        pointer: ConsoleMessage.sourcePointer,
        get: _getSource,
        set: _setSource,
      );

  static final List<ZorphyField<ConsoleMessage, Object?>> all =
      List.unmodifiable([level.asObject, text.asObject, source.asObject]);

  static String _getLevel(ConsoleMessage root) => root.level;

  static ConsoleMessage _setLevel(ConsoleMessage root, String value) =>
      root.copyWith(level: value);

  static String _getText(ConsoleMessage root) => root.text;

  static ConsoleMessage _setText(ConsoleMessage root, String value) =>
      root.copyWith(text: value);

  static String _getSource(ConsoleMessage root) => root.source;

  static ConsoleMessage _setSource(ConsoleMessage root, String value) =>
      root.copyWith(source: value);
}

/// The reflection-free value descriptor for [ConsoleMessage] (arrrrny/zorphy#1167).
final class _ConsoleMessageDescriptor
    implements ZorphyValueDescriptor<ConsoleMessage> {
  const _ConsoleMessageDescriptor._();

  String get typeName {
    return 'ConsoleMessage';
  }

  List<Field<ConsoleMessage, Object?>> get fields {
    return [
      Field<ConsoleMessage, Object?>(
        'level',
        (entity) => entity.level,
        (entity, value) => entity.copyWith(level: value as String),
      ),
      Field<ConsoleMessage, Object?>(
        'text',
        (entity) => entity.text,
        (entity, value) => entity.copyWith(text: value as String),
      ),
      Field<ConsoleMessage, Object?>(
        'source',
        (entity) => entity.source,
        (entity, value) => entity.copyWith(source: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(ConsoleMessage entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<ConsoleMessage> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return ConsoleMessage.fromWire(raw, mode: mode);
  }

  Field<ConsoleMessage, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

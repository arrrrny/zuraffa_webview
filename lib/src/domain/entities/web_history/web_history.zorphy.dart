// dart format width=80
part of 'web_history.dart';

// ignore_for_file: type=lint
final class WebHistory implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  WebHistory.fromTrusted({
    required this.currentIndex,
    required List<WebHistoryEntry> entries,
  }) : entries = List<WebHistoryEntry>.unmodifiable(entries);

  final int currentIndex;

  final List<WebHistoryEntry> entries;

  static const WebHistoryLenses lenses = WebHistoryLenses();

  static const ZorphyValueDescriptor<WebHistory> descriptor =
      _WebHistoryDescriptor._();

  static const String currentIndexPointer = '/currentIndex';

  static const String entriesPointer = '/entries';

  WebHistoryCopyWith get copyWith => _WebHistoryCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebHistory &&
        this.currentIndex == other.currentIndex &&
        ZorphyCollections.equals(this.entries, other.entries);
  }

  @override
  int get hashCode =>
      Object.hashAll([currentIndex, ZorphyCollections.hash(entries)]);

  @override
  String toString() =>
      'WebHistory(currentIndex: ${currentIndex}, entries: ${entries})';

  static ZorphyBoundaryResult<WebHistory> fromWire(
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
      return BoundaryErr<WebHistory>(
        targetType: 'WebHistory',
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
        if (!<String>{'currentIndex', 'entries'}.contains(key)) {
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
    final Object? raw_currentIndex = rawMap['currentIndex'];
    final int? _currentIndex = _boundaryAs<int>(
      raw_currentIndex,
      currentIndexPointer,
      violations,
    );
    final Object? raw_entries = rawMap['entries'];
    List<WebHistoryEntry>? _entries;
    final list_entries = _boundaryList(raw_entries, entriesPointer, violations);
    if (list_entries != null) {
      final decoded_entries = <WebHistoryEntry>[];
      for (var i = 0; i < list_entries.length; i++) {
        final path_entries = entriesPointer + '[$i]';
        final element_entries = _boundaryObject(
          list_entries[i],
          path_entries,
          violations,
        );
        if (element_entries != null) {
          WebHistoryEntry.fromWire(
            element_entries,
            mode: mode,
            depth: depth + 1,
            maxDepth: maxDepth,
          ).fold(
            (value) => decoded_entries.add(value),
            (error) => violations.addAll(
              _boundaryPrefix(error.violations, path_entries),
            ),
          );
        }
      }
      _entries = decoded_entries;
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebHistory>(
        targetType: 'WebHistory',
        violations: violations,
      );
    }
    return BoundaryOk<WebHistory>(
      WebHistory.fromTrusted(currentIndex: _currentIndex!, entries: _entries!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebHistory',
      );
    }
    final map = <String, Object?>{};
    map['currentIndex'] = this.currentIndex;
    map['entries'] = this.entries
        .map((e) => e.toWire(depth: depth + 1, maxDepth: maxDepth))
        .toList();
    return map;
  }

  static ZorphyBoundaryResult<WebHistory> fromJson(Map<String, dynamic> json) {
    return WebHistory.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebHistory].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebHistory, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      currentIndexPointer => ZorphyLens<WebHistory, Object?>(
        path: currentIndexPointer,
        get: (root) => root.currentIndex,
        set: (root, value) => root.copyWith(currentIndex: value as int),
      ),
      entriesPointer => ZorphyLens<WebHistory, Object?>(
        path: entriesPointer,
        get: (root) => root.entries,
        set: (root, value) =>
            root.copyWith(entries: value as List<WebHistoryEntry>),
      ),
      _ => null,
    };
  }
}

abstract interface class WebHistoryCopyWith {
  WebHistory call({int? currentIndex, List<WebHistoryEntry>? entries});
}

final class _WebHistoryCopyWith implements WebHistoryCopyWith {
  const _WebHistoryCopyWith(this._value);

  final WebHistory _value;

  @override
  WebHistory call({Object? currentIndex, Object? entries}) {
    _value;
    return WebHistory.fromTrusted(
      currentIndex: currentIndex == null
          ? _value.currentIndex
          : currentIndex as int,
      entries: entries == null
          ? _value.entries
          : entries as List<WebHistoryEntry>,
    );
  }
}

class WebHistoryMockData {
  WebHistoryMockData._();

  static WebHistory single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'WebHistoryMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return WebHistory.fromTrusted(
      currentIndex: seed % 97 + 785,
      entries: [
        ?WebHistoryEntryMockData.maybeSingle(seed: seed, depth: depth + 1),
      ],
    );
  }

  static WebHistory? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebHistory> list({int count = 10}) {
    return List<WebHistory>.generate(count, (index) => single(seed: index));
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

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) {
    return value;
  }
  if (value is List) {
    return List<Object?>.of(value);
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [WebHistory] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebHistory.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebHistoryLenses {
  const WebHistoryLenses();

  ZorphyLens<WebHistory, int> get currentIndex =>
      const ZorphyLens<WebHistory, int>(
        path: WebHistory.currentIndexPointer,
        get: _getCurrentIndex,
        set: _setCurrentIndex,
      );

  static int _getCurrentIndex(WebHistory root) => root.currentIndex;

  static WebHistory _setCurrentIndex(WebHistory root, int value) =>
      root.copyWith(currentIndex: value);

  ZorphyLens<WebHistory, List<WebHistoryEntry>> get entries =>
      const ZorphyLens<WebHistory, List<WebHistoryEntry>>(
        path: WebHistory.entriesPointer,
        get: _getEntries,
        set: _setEntries,
      );

  static List<WebHistoryEntry> _getEntries(WebHistory root) => root.entries;

  static WebHistory _setEntries(WebHistory root, List<WebHistoryEntry> value) =>
      root.copyWith(entries: value);
}

/// Typed field descriptors over [WebHistory] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebHistoryFields.all`.
abstract final class WebHistoryFields {
  static const ZorphyField<WebHistory, int> currentIndex =
      ZorphyField<WebHistory, int>(
        name: 'currentIndex',
        jsonKey: 'currentIndex',
        pointer: WebHistory.currentIndexPointer,
        get: _getCurrentIndex,
        set: _setCurrentIndex,
      );

  static const ZorphyField<WebHistory, List<WebHistoryEntry>> entries =
      ZorphyField<WebHistory, List<WebHistoryEntry>>(
        name: 'entries',
        jsonKey: 'entries',
        pointer: WebHistory.entriesPointer,
        get: _getEntries,
        set: _setEntries,
      );

  static final List<ZorphyField<WebHistory, Object?>> all = List.unmodifiable([
    currentIndex.asObject,
    entries.asObject,
  ]);

  static int _getCurrentIndex(WebHistory root) => root.currentIndex;

  static WebHistory _setCurrentIndex(WebHistory root, int value) =>
      root.copyWith(currentIndex: value);

  static List<WebHistoryEntry> _getEntries(WebHistory root) => root.entries;

  static WebHistory _setEntries(WebHistory root, List<WebHistoryEntry> value) =>
      root.copyWith(entries: value);
}

/// The reflection-free value descriptor for [WebHistory] (arrrrny/zorphy#1167).
final class _WebHistoryDescriptor implements ZorphyValueDescriptor<WebHistory> {
  const _WebHistoryDescriptor._();

  String get typeName {
    return 'WebHistory';
  }

  List<Field<WebHistory, Object?>> get fields {
    return [
      Field<WebHistory, Object?>(
        'currentIndex',
        (entity) => entity.currentIndex,
        (entity, value) => entity.copyWith(currentIndex: value as int),
      ),
      Field<WebHistory, Object?>(
        'entries',
        (entity) => entity.entries,
        (entity, value) =>
            entity.copyWith(entries: value as List<WebHistoryEntry>),
      ),
    ];
  }

  Map<String, Object?> toWire(WebHistory entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<WebHistory> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return WebHistory.fromWire(raw, mode: mode);
  }

  Field<WebHistory, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

// dart format width=80
part of 'print_settings.dart';

// ignore_for_file: type=lint
final class PrintSettings
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const PrintSettings.fromTrusted({
    required this.options,
    required this.copies,
  });

  final PdfOptions options;

  final int copies;

  static const PrintSettingsLenses lenses = PrintSettingsLenses();

  static const ZorphyValueDescriptor<PrintSettings> descriptor =
      _PrintSettingsDescriptor._();

  static const String optionsPointer = '/options';

  static const String copiesPointer = '/copies';

  PrintSettingsCopyWith get copyWith => _PrintSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintSettings &&
        this.options == other.options &&
        this.copies == other.copies;
  }

  @override
  int get hashCode => Object.hashAll([options, copies]);

  @override
  String toString() => 'PrintSettings(options: ${options}, copies: ${copies})';

  static ZorphyBoundaryResult<PrintSettings> fromWire(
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
      return BoundaryErr<PrintSettings>(
        targetType: 'PrintSettings',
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
        if (!<String>{'options', 'copies'}.contains(key)) {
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
    final Object? raw_options = rawMap['options'];
    PdfOptions? _options;
    final map_options = _boundaryObject(
      raw_options,
      optionsPointer,
      violations,
    );
    if (map_options != null) {
      PdfOptions.fromWire(
        map_options,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _options = value;
        },
        (error) => violations.addAll(
          _boundaryPrefix(error.violations, optionsPointer),
        ),
      );
    }
    final Object? raw_copies = rawMap['copies'];
    final int? _copies = _boundaryAs<int>(
      raw_copies,
      copiesPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintSettings>(
        targetType: 'PrintSettings',
        violations: violations,
      );
    }
    return BoundaryOk<PrintSettings>(
      PrintSettings.fromTrusted(options: _options!, copies: _copies!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintSettings',
      );
    }
    final map = <String, Object?>{};
    map['options'] = this.options.toWire(depth: depth + 1, maxDepth: maxDepth);
    map['copies'] = this.copies;
    return map;
  }

  static ZorphyBoundaryResult<PrintSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintSettings, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/options/')) {
        final nested = PdfOptions.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<PrintSettings, PdfOptions>(
          path: optionsPointer,
          get: (root) => root.options,
          set: (root, value) => root.copyWith(options: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      optionsPointer => ZorphyLens<PrintSettings, Object?>(
        path: optionsPointer,
        get: (root) => root.options,
        set: (root, value) => root.copyWith(options: value as PdfOptions),
      ),
      copiesPointer => ZorphyLens<PrintSettings, Object?>(
        path: copiesPointer,
        get: (root) => root.copies,
        set: (root, value) => root.copyWith(copies: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class PrintSettingsCopyWith {
  PrintSettings call({PdfOptions? options, int? copies});
}

final class _PrintSettingsCopyWith implements PrintSettingsCopyWith {
  const _PrintSettingsCopyWith(this._value);

  final PrintSettings _value;

  @override
  PrintSettings call({Object? options, Object? copies}) {
    _value;
    return PrintSettings.fromTrusted(
      options: options == null ? _value.options : options as PdfOptions,
      copies: copies == null ? _value.copies : copies as int,
    );
  }
}

class PrintSettingsMockData {
  PrintSettingsMockData._();

  static PrintSettings single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'PrintSettingsMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return PrintSettings.fromTrusted(
      options: PdfOptionsMockData.single(seed: seed, depth: depth + 1),
      copies: seed % 97 + 523,
    );
  }

  static PrintSettings? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintSettings> list({int count = 10}) {
    return List<PrintSettings>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [PrintSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrintSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrintSettingsLenses {
  const PrintSettingsLenses();

  ZorphyLens<PrintSettings, PdfOptions> get options =>
      const ZorphyLens<PrintSettings, PdfOptions>(
        path: PrintSettings.optionsPointer,
        get: _getOptions,
        set: _setOptions,
      );

  static PdfOptions _getOptions(PrintSettings root) => root.options;

  static PrintSettings _setOptions(PrintSettings root, PdfOptions value) =>
      root.copyWith(options: value);

  ZorphyLens<PrintSettings, int> get copies =>
      const ZorphyLens<PrintSettings, int>(
        path: PrintSettings.copiesPointer,
        get: _getCopies,
        set: _setCopies,
      );

  static int _getCopies(PrintSettings root) => root.copies;

  static PrintSettings _setCopies(PrintSettings root, int value) =>
      root.copyWith(copies: value);
}

/// Typed field descriptors over [PrintSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PrintSettingsFields.all`.
abstract final class PrintSettingsFields {
  static const ZorphyField<PrintSettings, PdfOptions> options =
      ZorphyField<PrintSettings, PdfOptions>(
        name: 'options',
        jsonKey: 'options',
        pointer: PrintSettings.optionsPointer,
        get: _getOptions,
        set: _setOptions,
      );

  static const ZorphyField<PrintSettings, int> copies =
      ZorphyField<PrintSettings, int>(
        name: 'copies',
        jsonKey: 'copies',
        pointer: PrintSettings.copiesPointer,
        get: _getCopies,
        set: _setCopies,
      );

  static final List<ZorphyField<PrintSettings, Object?>> all =
      List.unmodifiable([options.asObject, copies.asObject]);

  static PdfOptions _getOptions(PrintSettings root) => root.options;

  static PrintSettings _setOptions(PrintSettings root, PdfOptions value) =>
      root.copyWith(options: value);

  static int _getCopies(PrintSettings root) => root.copies;

  static PrintSettings _setCopies(PrintSettings root, int value) =>
      root.copyWith(copies: value);
}

/// The reflection-free value descriptor for [PrintSettings] (arrrrny/zorphy#1167).
final class _PrintSettingsDescriptor
    implements ZorphyValueDescriptor<PrintSettings> {
  const _PrintSettingsDescriptor._();

  String get typeName {
    return 'PrintSettings';
  }

  List<Field<PrintSettings, Object?>> get fields {
    return [
      Field<PrintSettings, Object?>(
        'options',
        (entity) => entity.options,
        (entity, value) => entity.copyWith(options: value as PdfOptions),
      ),
      Field<PrintSettings, Object?>(
        'copies',
        (entity) => entity.copies,
        (entity, value) => entity.copyWith(copies: value as int),
      ),
    ];
  }

  Map<String, Object?> toWire(PrintSettings entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PrintSettings> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PrintSettings.fromWire(raw, mode: mode);
  }

  Field<PrintSettings, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

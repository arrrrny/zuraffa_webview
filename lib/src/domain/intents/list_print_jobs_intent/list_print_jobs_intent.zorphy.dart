// dart format width=80
part of 'list_print_jobs_intent.dart';

// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

final class ListPrintJobsIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ListPrintJobsIntent();

  static const ZorphyIntentDescriptor<ListPrintJobsIntent> descriptor =
      _ListPrintJobsIntentDescriptor._();

  static ZorphyBoundaryResult<ListPrintJobsIntent> fromWire(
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
      return BoundaryErr<ListPrintJobsIntent>(
        targetType: 'ListPrintJobsIntent',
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
    final Object? tag = rawMap['kind'];
    if (tag != 'list_print_jobs_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'list_print_jobs_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<ListPrintJobsIntent>(
        targetType: 'ListPrintJobsIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ListPrintJobsIntent>(ListPrintJobsIntent());
  }

  String get intentName => r'ListPrintJobsIntent';

  bool get replaySafe => true;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{'kind': 'list_print_jobs_intent'};
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {});

  ListPrintJobsIntentCopyWith get copyWith =>
      _ListPrintJobsIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ListPrintJobsIntent;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ListPrintJobsIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ListPrintJobsIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class ListPrintJobsIntentCopyWith {
  ListPrintJobsIntent call();
}

final class _ListPrintJobsIntentCopyWith
    implements ListPrintJobsIntentCopyWith {
  const _ListPrintJobsIntentCopyWith(this._value);

  final ListPrintJobsIntent _value;

  @override
  ListPrintJobsIntent call() {
    _value;
    return ListPrintJobsIntent();
  }
}

class _ListPrintJobsIntentDescriptor
    implements ZorphyIntentDescriptor<ListPrintJobsIntent> {
  const _ListPrintJobsIntentDescriptor._();

  String get intentName => r'ListPrintJobsIntent';

  bool get replaySafe => true;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ListPrintJobsIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ListPrintJobsIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ListPrintJobsIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ListPrintJobsIntentMockData {
  ListPrintJobsIntentMockData._();

  static ListPrintJobsIntent single({int seed = 0, int depth = 0}) {
    return ListPrintJobsIntent();
  }

  static ListPrintJobsIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ListPrintJobsIntent> list({int count = 10}) {
    return List<ListPrintJobsIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ListPrintJobsIntentWireFixtures {
  ListPrintJobsIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ListPrintJobsIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final maps = <Map<String, Object?>>[];
    return maps;
  }
}

final class ListPrintJobsIntentWireCodecs {
  ListPrintJobsIntentWireCodecs._();

  static final ZorphyWireCodecTable<ListPrintJobsIntent> table =
      ZorphyWireCodecTable<ListPrintJobsIntent>(
        <ZorphyWireCodecEntry<ListPrintJobsIntent>>[
          ZorphyWireCodecEntry<ListPrintJobsIntent>(
            typeName: 'list_print_jobs_intent',
            matches: (Object? value) => value is ListPrintJobsIntent,
            encode: (ListPrintJobsIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ListPrintJobsIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}

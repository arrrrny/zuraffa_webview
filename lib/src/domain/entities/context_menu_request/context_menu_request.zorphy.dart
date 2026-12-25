// dart format width=80
part of 'context_menu_request.dart';

// ignore_for_file: type=lint
final class ContextMenuRequest
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const ContextMenuRequest.fromTrusted({
    required this.linkUrl,
    required this.imageUrl,
    required this.selectionText,
    required this.isEditable,
    required this.pageUrl,
  });

  final String linkUrl;

  final String imageUrl;

  final String selectionText;

  final bool isEditable;

  final String pageUrl;

  static const ContextMenuRequestLenses lenses = ContextMenuRequestLenses();

  static const ZorphyValueDescriptor<ContextMenuRequest> descriptor =
      _ContextMenuRequestDescriptor._();

  static const String linkUrlPointer = '/linkUrl';

  static const String imageUrlPointer = '/imageUrl';

  static const String selectionTextPointer = '/selectionText';

  static const String isEditablePointer = '/isEditable';

  static const String pageUrlPointer = '/pageUrl';

  ContextMenuRequestCopyWith get copyWith => _ContextMenuRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ContextMenuRequest &&
        this.linkUrl == other.linkUrl &&
        this.imageUrl == other.imageUrl &&
        this.selectionText == other.selectionText &&
        this.isEditable == other.isEditable &&
        this.pageUrl == other.pageUrl;
  }

  @override
  int get hashCode =>
      Object.hashAll([linkUrl, imageUrl, selectionText, isEditable, pageUrl]);

  @override
  String toString() =>
      'ContextMenuRequest(linkUrl: ${linkUrl}, imageUrl: ${imageUrl}, selectionText: ${selectionText}, isEditable: ${isEditable}, pageUrl: ${pageUrl})';

  static ZorphyBoundaryResult<ContextMenuRequest> fromWire(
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
      return BoundaryErr<ContextMenuRequest>(
        targetType: 'ContextMenuRequest',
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
          'linkUrl',
          'imageUrl',
          'selectionText',
          'isEditable',
          'pageUrl',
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
    final Object? raw_linkUrl = rawMap['linkUrl'];
    final String? _linkUrl = _boundaryAs<String>(
      raw_linkUrl,
      linkUrlPointer,
      violations,
    );
    final Object? raw_imageUrl = rawMap['imageUrl'];
    final String? _imageUrl = _boundaryAs<String>(
      raw_imageUrl,
      imageUrlPointer,
      violations,
    );
    final Object? raw_selectionText = rawMap['selectionText'];
    final String? _selectionText = _boundaryAs<String>(
      raw_selectionText,
      selectionTextPointer,
      violations,
    );
    final Object? raw_isEditable = rawMap['isEditable'];
    final bool? _isEditable = _boundaryAs<bool>(
      raw_isEditable,
      isEditablePointer,
      violations,
    );
    final Object? raw_pageUrl = rawMap['pageUrl'];
    final String? _pageUrl = _boundaryAs<String>(
      raw_pageUrl,
      pageUrlPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ContextMenuRequest>(
        targetType: 'ContextMenuRequest',
        violations: violations,
      );
    }
    return BoundaryOk<ContextMenuRequest>(
      ContextMenuRequest.fromTrusted(
        linkUrl: _linkUrl!,
        imageUrl: _imageUrl!,
        selectionText: _selectionText!,
        isEditable: _isEditable!,
        pageUrl: _pageUrl!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ContextMenuRequest',
      );
    }
    final map = <String, Object?>{};
    map['linkUrl'] = this.linkUrl;
    map['imageUrl'] = this.imageUrl;
    map['selectionText'] = this.selectionText;
    map['isEditable'] = this.isEditable;
    map['pageUrl'] = this.pageUrl;
    return map;
  }

  static ZorphyBoundaryResult<ContextMenuRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return ContextMenuRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ContextMenuRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ContextMenuRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      linkUrlPointer => ZorphyLens<ContextMenuRequest, Object?>(
        path: linkUrlPointer,
        get: (root) => root.linkUrl,
        set: (root, value) => root.copyWith(linkUrl: value as String),
      ),
      imageUrlPointer => ZorphyLens<ContextMenuRequest, Object?>(
        path: imageUrlPointer,
        get: (root) => root.imageUrl,
        set: (root, value) => root.copyWith(imageUrl: value as String),
      ),
      selectionTextPointer => ZorphyLens<ContextMenuRequest, Object?>(
        path: selectionTextPointer,
        get: (root) => root.selectionText,
        set: (root, value) => root.copyWith(selectionText: value as String),
      ),
      isEditablePointer => ZorphyLens<ContextMenuRequest, Object?>(
        path: isEditablePointer,
        get: (root) => root.isEditable,
        set: (root, value) => root.copyWith(isEditable: value as bool),
      ),
      pageUrlPointer => ZorphyLens<ContextMenuRequest, Object?>(
        path: pageUrlPointer,
        get: (root) => root.pageUrl,
        set: (root, value) => root.copyWith(pageUrl: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ContextMenuRequestCopyWith {
  ContextMenuRequest call({
    String? linkUrl,
    String? imageUrl,
    String? selectionText,
    bool? isEditable,
    String? pageUrl,
  });
}

final class _ContextMenuRequestCopyWith implements ContextMenuRequestCopyWith {
  const _ContextMenuRequestCopyWith(this._value);

  final ContextMenuRequest _value;

  @override
  ContextMenuRequest call({
    Object? linkUrl,
    Object? imageUrl,
    Object? selectionText,
    Object? isEditable,
    Object? pageUrl,
  }) {
    _value;
    return ContextMenuRequest.fromTrusted(
      linkUrl: linkUrl == null ? _value.linkUrl : linkUrl as String,
      imageUrl: imageUrl == null ? _value.imageUrl : imageUrl as String,
      selectionText: selectionText == null
          ? _value.selectionText
          : selectionText as String,
      isEditable: isEditable == null ? _value.isEditable : isEditable as bool,
      pageUrl: pageUrl == null ? _value.pageUrl : pageUrl as String,
    );
  }
}

class ContextMenuRequestMockData {
  ContextMenuRequestMockData._();

  static ContextMenuRequest single({int seed = 0, int depth = 0}) {
    return ContextMenuRequest.fromTrusted(
      linkUrl: 'https://example.com/linkurl',
      imageUrl: 'imageurl-${seed}',
      selectionText: 'selectiontext-${seed}',
      isEditable: seed.isEven,
      pageUrl: 'https://example.com/pageurl',
    );
  }

  static ContextMenuRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ContextMenuRequest> list({int count = 10}) {
    return List<ContextMenuRequest>.generate(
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

/// Typed lenses over [ContextMenuRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ContextMenuRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ContextMenuRequestLenses {
  const ContextMenuRequestLenses();

  ZorphyLens<ContextMenuRequest, String> get linkUrl =>
      const ZorphyLens<ContextMenuRequest, String>(
        path: ContextMenuRequest.linkUrlPointer,
        get: _getLinkUrl,
        set: _setLinkUrl,
      );

  static String _getLinkUrl(ContextMenuRequest root) => root.linkUrl;

  static ContextMenuRequest _setLinkUrl(
    ContextMenuRequest root,
    String value,
  ) => root.copyWith(linkUrl: value);

  ZorphyLens<ContextMenuRequest, String> get imageUrl =>
      const ZorphyLens<ContextMenuRequest, String>(
        path: ContextMenuRequest.imageUrlPointer,
        get: _getImageUrl,
        set: _setImageUrl,
      );

  static String _getImageUrl(ContextMenuRequest root) => root.imageUrl;

  static ContextMenuRequest _setImageUrl(
    ContextMenuRequest root,
    String value,
  ) => root.copyWith(imageUrl: value);

  ZorphyLens<ContextMenuRequest, String> get selectionText =>
      const ZorphyLens<ContextMenuRequest, String>(
        path: ContextMenuRequest.selectionTextPointer,
        get: _getSelectionText,
        set: _setSelectionText,
      );

  static String _getSelectionText(ContextMenuRequest root) =>
      root.selectionText;

  static ContextMenuRequest _setSelectionText(
    ContextMenuRequest root,
    String value,
  ) => root.copyWith(selectionText: value);

  ZorphyLens<ContextMenuRequest, bool> get isEditable =>
      const ZorphyLens<ContextMenuRequest, bool>(
        path: ContextMenuRequest.isEditablePointer,
        get: _getIsEditable,
        set: _setIsEditable,
      );

  static bool _getIsEditable(ContextMenuRequest root) => root.isEditable;

  static ContextMenuRequest _setIsEditable(
    ContextMenuRequest root,
    bool value,
  ) => root.copyWith(isEditable: value);

  ZorphyLens<ContextMenuRequest, String> get pageUrl =>
      const ZorphyLens<ContextMenuRequest, String>(
        path: ContextMenuRequest.pageUrlPointer,
        get: _getPageUrl,
        set: _setPageUrl,
      );

  static String _getPageUrl(ContextMenuRequest root) => root.pageUrl;

  static ContextMenuRequest _setPageUrl(
    ContextMenuRequest root,
    String value,
  ) => root.copyWith(pageUrl: value);
}

/// Typed field descriptors over [ContextMenuRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ContextMenuRequestFields.all`.
abstract final class ContextMenuRequestFields {
  static const ZorphyField<ContextMenuRequest, String> linkUrl =
      ZorphyField<ContextMenuRequest, String>(
        name: 'linkUrl',
        jsonKey: 'linkUrl',
        pointer: ContextMenuRequest.linkUrlPointer,
        get: _getLinkUrl,
        set: _setLinkUrl,
      );

  static const ZorphyField<ContextMenuRequest, String> imageUrl =
      ZorphyField<ContextMenuRequest, String>(
        name: 'imageUrl',
        jsonKey: 'imageUrl',
        pointer: ContextMenuRequest.imageUrlPointer,
        get: _getImageUrl,
        set: _setImageUrl,
      );

  static const ZorphyField<ContextMenuRequest, String> selectionText =
      ZorphyField<ContextMenuRequest, String>(
        name: 'selectionText',
        jsonKey: 'selectionText',
        pointer: ContextMenuRequest.selectionTextPointer,
        get: _getSelectionText,
        set: _setSelectionText,
      );

  static const ZorphyField<ContextMenuRequest, bool> isEditable =
      ZorphyField<ContextMenuRequest, bool>(
        name: 'isEditable',
        jsonKey: 'isEditable',
        pointer: ContextMenuRequest.isEditablePointer,
        get: _getIsEditable,
        set: _setIsEditable,
      );

  static const ZorphyField<ContextMenuRequest, String> pageUrl =
      ZorphyField<ContextMenuRequest, String>(
        name: 'pageUrl',
        jsonKey: 'pageUrl',
        pointer: ContextMenuRequest.pageUrlPointer,
        get: _getPageUrl,
        set: _setPageUrl,
      );

  static final List<ZorphyField<ContextMenuRequest, Object?>> all =
      List.unmodifiable([
        linkUrl.asObject,
        imageUrl.asObject,
        selectionText.asObject,
        isEditable.asObject,
        pageUrl.asObject,
      ]);

  static String _getLinkUrl(ContextMenuRequest root) => root.linkUrl;

  static ContextMenuRequest _setLinkUrl(
    ContextMenuRequest root,
    String value,
  ) => root.copyWith(linkUrl: value);

  static String _getImageUrl(ContextMenuRequest root) => root.imageUrl;

  static ContextMenuRequest _setImageUrl(
    ContextMenuRequest root,
    String value,
  ) => root.copyWith(imageUrl: value);

  static String _getSelectionText(ContextMenuRequest root) =>
      root.selectionText;

  static ContextMenuRequest _setSelectionText(
    ContextMenuRequest root,
    String value,
  ) => root.copyWith(selectionText: value);

  static bool _getIsEditable(ContextMenuRequest root) => root.isEditable;

  static ContextMenuRequest _setIsEditable(
    ContextMenuRequest root,
    bool value,
  ) => root.copyWith(isEditable: value);

  static String _getPageUrl(ContextMenuRequest root) => root.pageUrl;

  static ContextMenuRequest _setPageUrl(
    ContextMenuRequest root,
    String value,
  ) => root.copyWith(pageUrl: value);
}

/// The reflection-free value descriptor for [ContextMenuRequest] (arrrrny/zorphy#1167).
final class _ContextMenuRequestDescriptor
    implements ZorphyValueDescriptor<ContextMenuRequest> {
  const _ContextMenuRequestDescriptor._();

  String get typeName {
    return 'ContextMenuRequest';
  }

  List<Field<ContextMenuRequest, Object?>> get fields {
    return [
      Field<ContextMenuRequest, Object?>(
        'linkUrl',
        (entity) => entity.linkUrl,
        (entity, value) => entity.copyWith(linkUrl: value as String),
      ),
      Field<ContextMenuRequest, Object?>(
        'imageUrl',
        (entity) => entity.imageUrl,
        (entity, value) => entity.copyWith(imageUrl: value as String),
      ),
      Field<ContextMenuRequest, Object?>(
        'selectionText',
        (entity) => entity.selectionText,
        (entity, value) => entity.copyWith(selectionText: value as String),
      ),
      Field<ContextMenuRequest, Object?>(
        'isEditable',
        (entity) => entity.isEditable,
        (entity, value) => entity.copyWith(isEditable: value as bool),
      ),
      Field<ContextMenuRequest, Object?>(
        'pageUrl',
        (entity) => entity.pageUrl,
        (entity, value) => entity.copyWith(pageUrl: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(ContextMenuRequest entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<ContextMenuRequest> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return ContextMenuRequest.fromWire(raw, mode: mode);
  }

  Field<ContextMenuRequest, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}

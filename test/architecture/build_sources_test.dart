import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Regression for arrrrny/zuraffa_webview#101: `build.yaml` scopes the
/// build_runner asset graph to a few source roots, so any file under those
/// roots that imports a tracked file OUTSIDE them fails `zorphy build` with an
/// `AssetNotFoundException` (the hooksman sources under `hooks/` were the
/// first such gap).
void main() {
  test('build sources close over every relative directive', () {
    final sources = _sourceRoots(File('build.yaml').readAsLinesSync());
    expect(sources.roots, isNotEmpty, reason: 'build.yaml declares no sources');
    for (final root in sources.roots) {
      expect(
        Directory(root).existsSync(),
        isTrue,
        reason:
            'build.yaml source root "$root" is not a directory, so the '
            'guard cannot scan it: a glob shape it does not understand must '
            'fail here instead of silently dropping a subtree',
      );
    }

    final violations = <String>[];
    for (final root in sources.roots) {
      for (final file in Directory(
        root,
      ).listSync(recursive: true).whereType<File>()) {
        if (!file.path.endsWith('.dart')) continue;
        for (final directive in _relativeDirectives(file.readAsStringSync())) {
          final resolved = file.absolute.uri
              .resolve(directive.uri)
              .toFilePath();
          if (!_isCovered(resolved, sources)) {
            violations.add('${file.path}:${directive.line}: ${directive.uri}');
          }
        }
      }
    }

    expect(
      violations,
      isEmpty,
      reason:
          'these relative directives point outside the build.yaml source '
          'roots, so zorphy build cannot resolve them:\n'
          '${violations.join('\n')}',
    );
  });

  group('the guard itself', () {
    test('reads quoted globs and only the \$default target', () {
      final sources = _sourceRoots([
        'targets:',
        '  \$default:',
        '    sources:',
        '      - lib/**',
        "      - 'test/**'",
        '      - "!lib/generated/**"',
        '    builders:',
        '      zorphy:zorphy:',
        '        enabled: true',
        '  \$other:',
        '    sources:',
        '      - web/**',
      ]);
      expect(sources.roots, ['lib', 'test']);
      expect(sources.excludes, ['lib/generated']);
    });

    test('reads every URI of a directive and no string literal', () {
      final directives = _relativeDirectives('''
import 'dart:io';
import 'package:flutter/material.dart';
export 'a.dart';
part 'b.dart';
part of 'c.dart';
import 'd.dart' if (dart.library.io) 'e.dart';
import
    'f.dart';
// import 'commented.dart';
/* import 'block.dart'; */
final part = 'not-a-directive.dart';
const raw = r"import 'raw-inside.dart';";
const s = """
import 'inside-a-string.dart';
""";
''');
      expect(directives.map((directive) => directive.uri), [
        'a.dart',
        'b.dart',
        'c.dart',
        'd.dart',
        'e.dart',
        'f.dart',
      ]);
      expect(
        directives.singleWhere((directive) => directive.uri == 'f.dart').line,
        7,
      );
    });
  });
}

/// The `sources:` globs of build.yaml's `$default` target: the roots to scan
/// and the exclusions build_runner removes from the asset graph again.
///
/// Only `$default` is read, so a second target's roots never widen this one's
/// coverage, and quoted globs are unquoted before use.
({List<String> roots, List<String> excludes}) _sourceRoots(List<String> lines) {
  final roots = <String>[];
  final excludes = <String>[];
  var inDefaultTarget = false;
  var inSources = false;
  var targetIndent = 0;
  var sourcesIndent = 0;
  for (final line in lines) {
    final trimmed = line.trim();
    if (trimmed.isEmpty || trimmed.startsWith('#')) continue;
    final indent = line.length - line.trimLeft().length;
    if (inSources) {
      if (trimmed.startsWith('- ') && indent > sourcesIndent) {
        var glob = trimmed.substring(2).trim();
        if (glob.length >= 2 &&
            ((glob.startsWith("'") && glob.endsWith("'")) ||
                (glob.startsWith('"') && glob.endsWith('"')))) {
          glob = glob.substring(1, glob.length - 1);
        }
        if (glob.startsWith('!')) {
          excludes.add(_rootOf(glob.substring(1)));
        } else {
          roots.add(_rootOf(glob));
        }
        continue;
      }
      inSources = false;
    }
    if (inDefaultTarget && indent <= targetIndent) inDefaultTarget = false;
    if (trimmed == r'$default:') {
      inDefaultTarget = true;
      targetIndent = indent;
    } else if (inDefaultTarget && trimmed == 'sources:') {
      inSources = true;
      sourcesIndent = indent;
    }
  }
  return (roots: roots, excludes: excludes);
}

/// [glob] as the directory it names: a trailing `/**` is stripped.
///
/// A shape this does not understand keeps its glob text, so the caller's
/// directory assertion fails loudly instead of scanning the wrong path.
String _rootOf(String glob) =>
    glob.endsWith('/**') ? glob.substring(0, glob.length - 3) : glob;

/// Whether [path] is in the asset graph described by [sources].
bool _isCovered(
  String path,
  ({List<String> roots, List<String> excludes}) sources,
) =>
    sources.roots.any((root) => _isWithin(path, root)) &&
    !sources.excludes.any((exclude) => _isWithin(path, exclude));

bool _isWithin(String path, String root) =>
    path.startsWith('${Directory(root).absolute.path}/');

/// Every relative URI named by an `import`/`export`/`part` directive in
/// [source], with the 1-based line the directive starts on.
///
/// A directive can name several URIs (`if (cond) 'x.dart'`) and can span
/// lines, so the file is lexed instead of matched line by line: comments and
/// string literals are consumed as units, which also keeps a directive-shaped
/// line inside a multi-line string from being reported.
List<({int line, String uri})> _relativeDirectives(String source) {
  final directives = <({int line, String uri})>[];
  var index = 0;
  var line = 1;
  int? directiveLine;
  while (index < source.length) {
    final char = source[index];
    if (char == '\n') {
      line++;
      index++;
    } else if (source.startsWith('//', index)) {
      final end = source.indexOf('\n', index);
      index = end == -1 ? source.length : end;
    } else if (source.startsWith('/*', index)) {
      var depth = 1;
      index += 2;
      while (index < source.length && depth > 0) {
        if (source.startsWith('/*', index)) {
          depth++;
          index += 2;
        } else if (source.startsWith('*/', index)) {
          depth--;
          index += 2;
        } else {
          if (source[index] == '\n') line++;
          index++;
        }
      }
    } else if (char == "'" ||
        char == '"' ||
        (char == 'r' &&
            index + 1 < source.length &&
            (source[index + 1] == "'" || source[index + 1] == '"'))) {
      final raw = char == 'r';
      final literal = _readString(source, raw ? index + 1 : index, raw: raw);
      if (directiveLine != null &&
          !literal.content.startsWith('dart:') &&
          !literal.content.startsWith('package:')) {
        directives.add((line: directiveLine, uri: literal.content));
      }
      index = literal.end;
      line += literal.newlines;
    } else {
      final keyword = directiveLine == null
          ? _directiveKeyword(source, index)
          : '';
      if (keyword.isNotEmpty) {
        directiveLine = line;
        index += keyword.length;
      } else if (directiveLine != null && char == ';') {
        directiveLine = null;
        index++;
      } else {
        index++;
      }
    }
  }
  return directives;
}

/// The `import`/`export`/`part` keyword starting at [index], or ''.
///
/// A keyword only counts when a URI can follow it, so an identifier that
/// merely spells `part` (`final part = 'x';`) does not open a directive.
String _directiveKeyword(String source, int index) {
  if (index > 0 && _isIdentifier(source.codeUnitAt(index - 1))) return '';
  for (final keyword in const ['import', 'export', 'part']) {
    if (!source.startsWith(keyword, index)) continue;
    var after = index + keyword.length;
    if (after < source.length && _isIdentifier(source.codeUnitAt(after))) {
      continue;
    }
    while (after < source.length && source[after].trim().isEmpty) {
      after++;
    }
    if (after >= source.length) continue;
    if (source[after] == "'" || source[after] == '"') return keyword;
    if (source.startsWith('of', after) &&
        (after + 2 >= source.length ||
            !_isIdentifier(source.codeUnitAt(after + 2)))) {
      return keyword;
    }
  }
  return '';
}

bool _isIdentifier(int codeUnit) =>
    codeUnit == 0x24 || // $
    codeUnit == 0x5F || // _
    (codeUnit >= 0x30 && codeUnit <= 0x39) ||
    (codeUnit >= 0x41 && codeUnit <= 0x5A) ||
    (codeUnit >= 0x61 && codeUnit <= 0x7A);

/// The contents of the string literal starting at [start] (its opening
/// quote), where it ends, and how many newlines it spans.
({String content, int end, int newlines}) _readString(
  String source,
  int start, {
  bool raw = false,
}) {
  final quote = source[start];
  final delimiter = source.startsWith(quote * 3, start) ? quote * 3 : quote;
  final content = StringBuffer();
  var index = start + delimiter.length;
  var newlines = 0;
  while (index < source.length) {
    if (source.startsWith(delimiter, index)) {
      index += delimiter.length;
      break;
    }
    final char = source[index];
    if (!raw && char == r'\' && index + 1 < source.length) {
      if (source[index + 1] == '\n') newlines++;
      content.write(source[index + 1]);
      index += 2;
      continue;
    }
    if (char == '\n') newlines++;
    content.write(char);
    index++;
  }
  return (content: content.toString(), end: index, newlines: newlines);
}

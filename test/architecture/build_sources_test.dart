import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Regression for arrrrny/zuraffa_webview#101: `build.yaml` scopes the
/// build_runner asset graph to a few source roots, so any file under those
/// roots that imports a tracked file OUTSIDE them fails `zorphy build` with an
/// `AssetNotFoundException` (the hooksman sources under `hooks/` were the
/// first such gap).
void main() {
  test('build sources close over every relative directive', () {
    final roots = _sourceRoots(File('build.yaml').readAsLinesSync());
    expect(roots, isNotEmpty, reason: 'build.yaml declares no sources');

    final violations = <String>[];
    for (final root in roots) {
      final directory = Directory(root);
      if (!directory.existsSync()) continue;
      for (final file
          in directory.listSync(recursive: true).whereType<File>()) {
        if (!file.path.endsWith('.dart')) continue;
        final lines = file.readAsLinesSync();
        for (var i = 0; i < lines.length; i++) {
          final directive = _relativeDirective(lines[i]);
          if (directive == null) continue;
          final resolved = file.absolute.uri.resolve(directive).toFilePath();
          final inRoots = roots.any(
            (r) => resolved.startsWith('${Directory(r).absolute.path}/'),
          );
          if (!inRoots) {
            violations.add('${file.path}:${i + 1}: $directive');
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
}

/// The `sources:` globs of the default target, with a trailing `/**` stripped
/// so each entry names a directory.
List<String> _sourceRoots(List<String> lines) {
  final roots = <String>[];
  var inSources = false;
  for (final line in lines) {
    final trimmed = line.trim();
    if (trimmed == 'sources:') {
      inSources = true;
      continue;
    }
    if (!inSources) continue;
    if (trimmed.startsWith('#')) continue;
    if (trimmed.startsWith('- ')) {
      final glob = trimmed.substring(2).trim();
      roots.add(
        glob.endsWith('/**') ? glob.substring(0, glob.length - 3) : glob,
      );
      continue;
    }
    if (trimmed.isEmpty) continue;
    inSources = false;
  }
  return roots;
}

/// The target of a relative `import`/`export`/`part` directive, or null.
String? _relativeDirective(String line) {
  final match = RegExp(r'''^\s*(?:import|export|part)\s+['"]([^'"]+)['"]''')
      .firstMatch(line);
  if (match == null) return null;
  final uri = match.group(1)!;
  if (uri.startsWith('dart:') || uri.startsWith('package:')) return null;
  return uri;
}

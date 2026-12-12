import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Enforces constitution principle III: dependencies point inward.
///
/// The domain and application layers may depend on the Dart SDK, Zorphy and
/// Zuraffa runtime types, and on each other (application -> domain). They may
/// never reach outward into Flutter widgets, data/presentation/DI code, or a
/// platform channel package.
void main() {
  const innerLayers = ['lib/src/domain', 'lib/src/application'];
  const forbiddenPackages = [
    'package:flutter/',
    'dart:ui',
    'package:plugin_platform_interface/',
    'package:zuraffa_webview/src/data/',
    'package:zuraffa_webview/src/presentation/',
    'package:zuraffa_webview/src/di/',
  ];
  const forbiddenRelativeSegments = [
    '/data/',
    '/presentation/',
    '/di/',
  ];

  test('domain and application depend only on inner layers', () {
    final violations = <String>[];

    for (final layer in innerLayers) {
      final directory = Directory(layer);
      if (!directory.existsSync()) continue;

      for (final file in directory.listSync(recursive: true).whereType<File>()) {
        if (!file.path.endsWith('.dart')) continue;
        final lines = file.readAsLinesSync();
        for (var i = 0; i < lines.length; i++) {
          final line = lines[i].trim();
          final isDirective =
              line.startsWith('import ') || line.startsWith('export ');
          if (!isDirective) continue;

          for (final package in forbiddenPackages) {
            if (line.contains("'$package") || line.contains('"$package')) {
              violations.add('${file.path}:${i + 1}: $line');
            }
          }
          if (line.contains("'") && !line.contains("'package:")) {
            for (final segment in forbiddenRelativeSegments) {
              if (line.contains(segment)) {
                violations.add('${file.path}:${i + 1}: $line');
              }
            }
          }
        }
      }
    }

    expect(
      violations,
      isEmpty,
      reason:
          'Clean Architecture boundary violations '
          '(principle III):\n${violations.join('\n')}',
    );
  });
}

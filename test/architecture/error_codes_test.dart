import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/webview_error_codes.dart';

void main() {
  test('every webview error code literal in lib is catalogued', () {
    final codes = <String>{};
    final pattern = RegExp(r"'webview\.[a-zA-Z]+'");
    for (final entity in Directory('lib').listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      if (entity.path.endsWith('.zorphy.dart') ||
          entity.path.endsWith('.g.dart')) {
        continue;
      }
      for (final match in pattern.allMatches(entity.readAsStringSync())) {
        codes.add(match.group(0)!.replaceAll("'", ''));
      }
    }

    expect(
      codes.difference(WebViewErrorCodes.all),
      isEmpty,
      reason: 'document a new code in WebViewErrorCodes',
    );
  });

  test('the port documents every operation', () {
    final lines = File('lib/src/domain/ports/webview_platform_port.dart')
        .readAsLinesSync();
    final declaration = RegExp(
      r'^  (Future|Stream)<.*> [a-zA-Z]+\(|^  Stream<.*> [a-zA-Z]+\(',
    );
    final undocumented = <String>[];
    for (var index = 0; index < lines.length; index++) {
      if (!declaration.hasMatch(lines[index])) continue;
      final previous = index == 0 ? '' : lines[index - 1].trim();
      if (!previous.startsWith('///')) undocumented.add(lines[index].trim());
    }

    expect(undocumented, isEmpty);
  });
}

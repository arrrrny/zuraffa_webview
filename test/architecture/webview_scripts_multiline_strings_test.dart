import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The macOS Swift host that embeds its page scripts as `#"""…"""#` raw
/// multi-line string literals.
const String _scriptsSource =
    'macos/zuraffa_webview/Sources/zuraffa_webview/WebViewScripts.swift';

/// Every line inside a multi-line string literal of [source] (plain `"""` or
/// raw `#"""`), as its 1-based line number and content.
Iterable<MapEntry<int, String>> _multilineStringLines(String source) sync* {
  final lines = source.split('\n');
  var delimiter = '';
  for (var index = 0; index < lines.length; index++) {
    final line = lines[index];
    if (delimiter.isEmpty) {
      if (line.contains('#"""')) {
        delimiter = '#"""';
      } else if (line.contains('"""')) {
        delimiter = '"""';
      }
      continue;
    }
    final closes = delimiter == '#"""'
        ? line.contains('"""#')
        : line.contains('"""');
    if (closes) {
      delimiter = '';
      continue;
    }
    yield MapEntry(index + 1, line);
  }
}

void main() {
  test('no whitespace-only line remains inside a multi-line string literal', () {
    final source = File(_scriptsSource).readAsStringSync();
    final lines = _multilineStringLines(source).toList();
    expect(
      lines,
      isNotEmpty,
      reason: '$_scriptsSource embeds no multi-line string literal',
    );
    final offenders = [
      for (final entry in lines)
        if (entry.value.isNotEmpty && entry.value.trim().isEmpty)
          '$_scriptsSource:${entry.key}',
    ];
    expect(
      offenders,
      isEmpty,
      reason:
          'Swift requires every line of a multi-line string literal to be '
          'indented at least as much as the closing delimiter; whitespace-only '
          'lines break that rule (zuraffa_webview#224)',
    );
  });
}

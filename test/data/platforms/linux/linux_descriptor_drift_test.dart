import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/linux/linux_webview_adapter.dart';

/// Reads the native operation registry out of `linux/webview_host.cc`.
Set<String> _nativeOperations() {
  final source = File('linux/webview_host.cc').readAsStringSync();
  final start = source.indexOf(
    'std::vector<std::string> WebViewHostOperations()',
  );
  expect(start, isNonNegative, reason: 'the native registry is missing');
  final body = source.substring(start);
  final end = body.indexOf('};');
  expect(end, isNonNegative);
  return RegExp(r'"([a-zA-Z]+)"')
      .allMatches(body.substring(0, end))
      .map((match) => match.group(1)!)
      .toSet();
}

void main() {
  test('the Dart descriptor matches the native operation registry', () {
    final declared = linuxWebViewCapabilities().supportedOperations.toSet();

    expect(
      declared,
      _nativeOperations(),
      reason:
          'linux_webview_adapter.dart and linux/webview_host.cc disagree: '
          'update both in the same change',
    );
  });

  test('the native registry answers every operation once', () {
    final operations = _nativeOperations();

    expect(operations, hasLength(25));
    expect(operations, contains('createView'));
    expect(operations, contains('readPageInfo'));
  });
}

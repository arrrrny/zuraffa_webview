import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The page-side bridge shims, one per native host that injects one.
///
/// Windows has no `window.zuraffaWebview` shim yet, so it has no settlement to
/// compare; every host that does inject one must agree with the others.
const Map<String, String> _shimSources = {
  'macOS': 'macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift',
  'iOS':
      'ios/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift',
  'Android': 'android/src/main/kotlin/dev/zuraffa/zuraffa_webview/ZuraffaWebviewPlugin.kt',
};

/// The reply settlement of [source], whitespace-normalized for comparison.
///
/// A page that runs the same `callHandler` code must see the same resolved
/// value on every platform, so the listener body is compared as one block.
String _replySettlement(String source, String platform) {
  const marker = "window.addEventListener('zuraffaWebview.reply'";
  final start = source.indexOf(marker);
  if (start == -1) throw StateError('$platform injects no reply listener');
  final end = source.indexOf('});', start);
  if (end == -1) throw StateError('$platform reply listener is unterminated');
  return source
      .substring(start, end + 3)
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .join('\n');
}

void main() {
  Map<String, String> settlements() => {
    for (final entry in _shimSources.entries)
      entry.key: _replySettlement(
        File(entry.value).readAsStringSync(),
        entry.key,
      ),
  };

  test('every bridge shim settles a reply the same way', () {
    final all = settlements();
    final reference = all['macOS']!;
    for (final entry in all.entries) {
      expect(
        entry.value,
        reference,
        reason: '${entry.key} settles a page bridge call differently',
      );
    }
  });

  test('a JSON reply resolves parsed and a plain reply resolves as text', () {
    for (final entry in settlements().entries) {
      expect(
        entry.value,
        contains('entry.resolve(parse(reply.payloadJson, reply.payloadJson));'),
        reason: '${entry.key} does not parse a JSON reply',
      );
    }
  });

  test('an error reply rejects the page promise', () {
    for (final entry in settlements().entries) {
      expect(
        entry.value,
        contains(
          "entry.reject(new Error(reply.error.code || 'webview.bridgeError'));",
        ),
        reason: '${entry.key} resolves an error reply instead of rejecting it',
      );
    }
  });
}

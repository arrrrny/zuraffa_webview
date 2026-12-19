import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The page-side bridge shims, one per native host that injects one.
///
/// Windows has no `window.zuraffaWebview` shim yet, so it has no settlement to
/// compare; every host that does inject one must agree with the others.
const Map<String, String> _shimSources = {
  'macOS': 'macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift',
  'iOS':
      'ios/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+BridgeAndChannels.swift',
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
  // Bound at the listener that follows: the first `});` after the marker is
  // this listener's close only while it has no nested `});`, and a nested one
  // would silently truncate the compared block.
  final end = source.indexOf('window.addEventListener', start + marker.length);
  if (end == -1) throw StateError('$platform reply listener is unterminated');
  return source
      .substring(start, end)
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .join('\n');
}

/// The pending-entry store of [source], whitespace-normalized.
///
/// The reply listener settles whatever `callHandler` stored, so the store
/// shape is pinned too: a host that keeps the listener but stores the bare
/// resolver still passes every listener test, yet the page promise throws
/// `entry.resolve is not a function` when the reply arrives.
String _pendingStore(String source, String platform) {
  final handler = source.indexOf('callHandler:');
  if (handler == -1) throw StateError('$platform exposes no callHandler');
  final onMessage = source.indexOf('onMessage:', handler);
  final block = source.substring(
    handler,
    onMessage == -1 ? source.length : onMessage,
  );
  final store = RegExp(r'pending\[id\] = [^;]+;').firstMatch(block);
  if (store == null) throw StateError('$platform stores no pending entry');
  return store.group(0)!.replaceAll(RegExp(r'\s+'), ' ');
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

  test('every bridge shim stores a resolvable and rejectable entry', () {
    final stores = {
      for (final entry in _shimSources.entries)
        entry.key: _pendingStore(
          File(entry.value).readAsStringSync(),
          entry.key,
        ),
    };
    final reference = stores['macOS']!;
    for (final entry in stores.entries) {
      expect(
        entry.value,
        reference,
        reason: '${entry.key} stores a different pending entry',
      );
    }
    expect(reference, contains('resolve: resolve'));
    expect(reference, contains('reject: reject'));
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

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Regression for arrrrny/zuraffa_webview#180: both Darwin file-chooser hooks
/// hard-coded `acceptTypes` to an empty list, so the page input's `accept`
/// types never reached the app.
///
/// The Swift hosts need an Apple SDK and cannot run on this host, so the
/// behavior is pinned at the source level, the same way the page-bridge shims
/// (`bridge_shim_parity_test.dart`) and the loopback servers
/// (`localhost_server_hardening_test.dart`) are pinned.
const Map<String, String> _sources = {
  'macOS': 'macos/zuraffa_webview/Sources/zuraffa_webview/DropWebView.swift',
  'iOS': 'ios/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+NavigationAndDelegates.swift',
};

/// The balanced-brace body of the construct starting at [marker] in [source].
String _bracedBody(String source, String marker) {
  final start = source.indexOf(marker);
  if (start == -1) throw StateError('no "$marker"');
  final open = source.indexOf('{', start);
  if (open == -1) throw StateError('$marker has no body');
  var depth = 0;
  for (var index = open; index < source.length; index++) {
    final char = source[index];
    if (char == '{') depth++;
    if (char == '}') {
      depth--;
      if (depth == 0) return source.substring(start, index + 1);
    }
  }
  throw StateError('$marker is unterminated');
}

/// The `runOpenPanelWith` hook of [source], whitespace-normalized.
String _runOpenPanel(String source, String platform) {
  const marker = 'runOpenPanelWith parameters: WKOpenPanelParameters';
  try {
    return _bracedBody(source, marker).replaceAll(RegExp(r'\s+'), ' ');
  } on StateError {
    throw StateError('$platform declares no runOpenPanelWith hook');
  }
}

void main() {
  late Map<String, String> hooks;

  setUpAll(() {
    hooks = {
      for (final entry in _sources.entries)
        entry.key: _runOpenPanel(
          File(entry.value).readAsStringSync(),
          entry.key,
        ),
    };
  });

  test('no Darwin hook discards the page accept types', () {
    for (final entry in hooks.entries) {
      expect(
        entry.value,
        isNot(contains('let acceptTypes: [String] = []')),
        reason: '${entry.key} still hard-codes an empty accept list',
      );
    }
  });

  test('macOS reports the platform limitation instead of a dead member', () {
    expect(
      hooks['macOS'],
      contains('let acceptTypesJson = "null"'),
      reason: 'the macOS WKOpenPanelParameters exposes no accept-type API',
    );
    expect(
      hooks['macOS'],
      isNot(contains('allowedContentTypes')),
      reason: 'WKOpenPanelParameters has no allowedContentTypes on macOS',
    );
  });

  test('iOS reports the platform limitation instead of an empty list', () {
    expect(
      hooks['iOS'],
      contains('let acceptTypesJson = "null"'),
      reason: 'JSON null is the contract for "accept types unavailable"',
    );
    expect(
      hooks['iOS'],
      contains('allowsDirectories'),
      reason: 'the limitation must be documented at the hook',
    );
  });
}

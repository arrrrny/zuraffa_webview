import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Regression for arrrrny/zuraffa_webview#299: the four Darwin host
/// correctness fixes across the macOS and iOS Swift hosts.
///
/// The Swift hosts need an Apple SDK and cannot run on the VM test host, so
/// the fixes are pinned at the source level, the same way the file-chooser
/// hooks (`darwin_file_chooser_accept_types_test.dart`) and the page shims
/// (`bridge_shim_parity_test.dart`) are pinned.
const Map<String, String> _sources = {
  'macOS host':
      'macos/zuraffa_webview/Sources/zuraffa_webview/WebViewHost.swift',
  'macOS bridge': 'macos/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+BridgeAndChannels.swift',
  'macOS navigation': 'macos/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+NavigationOps.swift',
  'iOS host': 'ios/zuraffa_webview/Sources/zuraffa_webview/WebViewHost.swift',
  'iOS bridge': 'ios/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+BridgeAndChannels.swift',
};

/// The balanced-brace body of the construct starting at [marker].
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

/// One `case "<name>":` arm of the iOS bridge switch up to the next arm.
String _caseBlock(String source, String marker) {
  final start = source.indexOf(marker);
  if (start == -1) throw StateError('no "$marker"');
  final next = source.indexOf('\n    case "', start + marker.length);
  return source.substring(start, next == -1 ? source.length : next);
}

/// [text] with every whitespace run collapsed to one space.
String _normalized(String text) => text.replaceAll(RegExp(r'\s+'), ' ').trim();

/// The host shims every `reinstallUserScripts` helper must re-add.
void _expectShimPreservation(String helperBody, String platform) {
  expect(
    helperBody,
    contains('controller.removeAllUserScripts()'),
    reason: '$platform reinstall helper does not reset the controller',
  );
  expect(helperBody, contains('messageHandlerViews.contains(viewId)'));
  expect(helperBody, contains('bridgeShim'));
  expect(helperBody, contains('mediaCaptureShim'));
  expect(helperBody, contains('passkeyViews.contains(viewId)'));
  expect(helperBody, contains('passkeyShim'));
  expect(helperBody, contains('pullToRefreshShim'));
  expect(helperBody, contains('userScriptOrder[viewId]'));
  expect(helperBody, contains('userScripts[viewId]?[scriptId]'));
}

void main() {
  late String macHost;
  late String macBridge;
  late String macNavigation;
  late String iosHost;
  late String iosBridge;

  setUpAll(() {
    macHost = File(_sources['macOS host']!).readAsStringSync();
    macBridge = File(_sources['macOS bridge']!).readAsStringSync();
    macNavigation = File(_sources['macOS navigation']!).readAsStringSync();
    iosHost = File(_sources['iOS host']!).readAsStringSync();
    iosBridge = File(_sources['iOS bridge']!).readAsStringSync();
  });

  test('macOS createView registers the view before applyLive', () {
    final createView = _bracedBody(macHost, 'private func createView');
    final register = createView.indexOf('webViews[id] = webView');
    final apply = createView.indexOf('applyLive(');
    expect(register, isNonNegative, reason: 'createView registers no view');
    expect(apply, isNonNegative, reason: 'createView never calls applyLive');
    expect(
      register,
      lessThan(apply),
      reason:
          'webViews[id] must be registered before applyLive so applyLive '
          'resolves id(of:) and honors useShouldOverrideUrlLoading',
    );
    final profile = createView.indexOf('viewProfiles[id] = profileId');
    expect(profile, isNonNegative, reason: 'createView records no profile');
    expect(profile, lessThan(apply));
  });

  test('both Darwin bridge hosts interpolate the origin port', () {
    for (final entry in {'macOS': macBridge, 'iOS': iosBridge}.entries) {
      expect(
        entry.value,
        isNot(contains(r':\\(port)')),
        reason: '${entry.key} still emits the double-backslash port',
      );
      expect(
        entry.value,
        contains(r':\(port)'),
        reason: '${entry.key} does not interpolate the origin port',
      );
    }
  });

  test('macOS removeUserScript reinstalls every host shim in order', () {
    expect(macHost, contains('var userScriptOrder: [String: [String]] = [:]'));
    final remove = _normalized(
      _bracedBody(macNavigation, 'func opRemoveUserScript'),
    );
    expect(remove, contains('reinstallUserScripts('));
    expect(remove, contains('userScriptOrder'));
    expect(
      macNavigation,
      isNot(contains('(userScripts[viewId] ?? [:]).values')),
      reason: 'the unordered script replay must be gone',
    );
    final helper = _normalized(
      _bracedBody(macHost, 'func reinstallUserScripts'),
    );
    _expectShimPreservation(helper, 'macOS');
    expect(helper, contains('uiEventsShim'));
    final add = _normalized(_bracedBody(macNavigation, 'func opAddUserScript'));
    expect(add, contains('userScriptOrder'));
    final dispose = _normalized(
      _bracedBody(macHost, 'private func disposeView'),
    );
    expect(dispose, contains('userScriptOrder.removeValue(forKey: id)'));
  });

  test('iOS removeUserScript reinstalls every host shim in order', () {
    expect(iosHost, contains('var userScriptOrder: [String: [String]] = [:]'));
    final remove = _normalized(
      _caseBlock(iosBridge, 'case "removeUserScript":'),
    );
    expect(remove, contains('reinstallUserScripts('));
    expect(remove, contains('userScriptOrder'));
    expect(
      iosBridge,
      isNot(contains('(userScripts[viewId] ?? [:]).values')),
      reason: 'the unordered script replay must be gone',
    );
    final helper = _normalized(
      _bracedBody(iosHost, 'func reinstallUserScripts'),
    );
    _expectShimPreservation(helper, 'iOS');
    final add = _normalized(_caseBlock(iosBridge, 'case "addUserScript":'));
    expect(add, contains('userScriptOrder'));
    final dispose = _normalized(
      _bracedBody(iosHost, 'private func disposeView'),
    );
    expect(dispose, contains('userScriptOrder.removeValue(forKey: id)'));
  });

  test('inheritPopupRecords copies viewProfiles and macOS popup wiring', () {
    final macPopup = _normalized(
      _bracedBody(macHost, 'func inheritPopupRecords'),
    );
    expect(macPopup, contains('viewProfiles[id] = viewProfiles[openerId]'));
    expect(macPopup, contains('pageObservers[id] ='));
    expect(macPopup, contains(r'observe(\.title'));
    expect(macPopup, contains(r'observe(\.url'));
    expect(macPopup, contains('as? DropWebView'));
    expect(macPopup, contains('onFilesDropped'));
    expect(macPopup, contains('onContextMenuEntrySelected'));
    final iosPopup = _normalized(
      _bracedBody(iosHost, 'func inheritPopupRecords'),
    );
    expect(iosPopup, contains('viewProfiles[id] = viewProfiles[openerId]'));
  });
}

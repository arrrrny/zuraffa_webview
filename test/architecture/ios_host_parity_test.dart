import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Contract for arrrrny/zuraffa_webview#304: the iOS Swift host reaches
/// functional parity with macOS on core lifecycle operations.
///
/// The Swift hosts need a macOS/iOS SDK and cannot run on the VM test host, so
/// the four fixes are pinned at the source level, the same way the Darwin
/// cookie parity (`darwin_cookie_parity_test.dart`) and host correctness
/// (`darwin_host_correctness_test.dart`) contracts are pinned.
const String _iosDir = 'ios/zuraffa_webview/Sources/zuraffa_webview';
const String _hostSource = '$_iosDir/WebViewHost.swift';
const String _profilesSource = '$_iosDir/WebViewHost+ProfilesAndStorage.swift';
const String _navigationSource =
    '$_iosDir/WebViewHost+NavigationAndDelegates.swift';
const String _bridgeSource = '$_iosDir/WebViewHost+BridgeAndChannels.swift';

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

/// [text] with every whitespace run collapsed to one space.
String _normalized(String text) => text.replaceAll(RegExp(r'\s+'), ' ').trim();

/// The normalized balanced-brace body starting at [marker].
String _body(String source, String marker) =>
    _bracedBody(_normalized(source), _normalized(marker));

void main() {
  late String host;
  late String profiles;
  late String navigation;
  late String bridge;

  setUpAll(() {
    host = File(_hostSource).readAsStringSync();
    profiles = File(_profilesSource).readAsStringSync();
    navigation = File(_navigationSource).readAsStringSync();
    bridge = File(_bridgeSource).readAsStringSync();
  });

  test('iOS handle dispatches applySettings to the settings applier', () {
    final handle = _body(host, 'func handle( op: String, payload:');
    expect(handle, contains('case "applySettings":'));
    expect(
      handle,
      contains(
        'case "applySettings": applySettings(payload: payload, result: result)',
      ),
      reason: 'iOS applySettings must be wired in handle(op:)',
    );
  });

  test('iOS ProfilesAndStorage defines the settings pipeline', () {
    final normalized = _normalized(profiles);
    for (final signature in <String>[
      'func settingsMap(_ payload: [String: Any]) -> [String: Any]',
      'func configure( _ configuration: WKWebViewConfiguration, '
          '_ s: [String: Any], applied: inout [String] )',
      'func applyLive( _ webView: WKWebView, _ s: [String: Any], '
          'applied: inout [String] )',
      'func recordSettings( id: String, requested: [String: Any], '
          'applied: [String], ignored: [String], merge: Bool )',
      'func applySettings( payload: [String: Any], '
          'result: @escaping FlutterResult )',
    ]) {
      expect(
        normalized,
        contains(_normalized(signature)),
        reason: 'iOS host is missing $signature',
      );
    }
  });

  test('iOS configure honors every creation setting', () {
    expect(
      profiles,
      contains('func configure('),
      reason: 'iOS host has no configure helper',
    );
    final configure = _body(profiles, 'func configure(');
    const creationSettings = <String>[
      'javaScriptEnabled',
      'javaScriptCanOpenWindowsAutomatically',
      'mediaPlaybackRequiresUserGesture',
      'allowsAirPlayForMediaPlayback',
      'allowsInlineMediaPlayback',
      'allowsPictureInPictureMediaPlayback',
      'suppressesIncrementalRendering',
      'minimumFontSize',
      'applicationNameForUserAgent',
      'incognito',
      'limitsNavigationsToAppBoundDomains',
      'isTextInteractionEnabled',
      'upgradeKnownHostsToHTTPS',
      'isElementFullscreenEnabled',
      'shouldPrintBackgrounds',
    ];
    for (final key in creationSettings) {
      expect(
        configure,
        contains('s["$key"]'),
        reason: 'iOS configure does not read $key',
      );
      expect(
        configure,
        contains('applied.append("$key")'),
        reason: 'iOS configure does not report $key applied',
      );
    }
    expect(
      configure,
      contains(
        'configuration.defaultWebpagePreferences.allowsContentJavaScript = v',
      ),
    );
    expect(
      configure,
      contains(
        'configuration.preferences.javaScriptCanOpenWindowsAutomatically = v',
      ),
    );
    expect(
      configure,
      contains(
        'configuration.mediaTypesRequiringUserActionForPlayback = v ? .all : []',
      ),
    );
    expect(
      configure,
      contains('configuration.allowsAirPlayForMediaPlayback = v'),
    );
    expect(configure, contains('configuration.allowsInlineMediaPlayback = v'));
    expect(
      configure,
      contains('configuration.allowsPictureInPictureMediaPlayback = v'),
    );
    expect(
      configure,
      contains('configuration.suppressesIncrementalRendering = v'),
    );
    expect(
      configure,
      contains('configuration.preferences.minimumFontSize = CGFloat(v)'),
    );
    expect(
      configure,
      contains('configuration.applicationNameForUserAgent = v'),
    );
    expect(
      configure,
      contains('configuration.websiteDataStore = .nonPersistent()'),
    );
    expect(
      configure,
      contains('configuration.limitsNavigationsToAppBoundDomains = v'),
    );
    expect(
      configure,
      contains('configuration.preferences.isTextInteractionEnabled = v'),
    );
    expect(configure, contains('configuration.upgradeKnownHostsToHTTPS = v'));
    expect(
      configure,
      contains('configuration.preferences.isElementFullscreenEnabled = v'),
    );
    expect(
      configure,
      contains('configuration.preferences.shouldPrintBackgrounds = v'),
    );
    expect(
      configure,
      contains('#available(iOS 15.4, *)'),
      reason: 'isElementFullscreenEnabled needs its iOS 15.4 SDK floor',
    );
    expect(
      configure,
      contains('#available(iOS 16.4, *)'),
      reason: 'shouldPrintBackgrounds needs its iOS 16.4 SDK floor',
    );
  });

  test('iOS applyLive honors every runtime and UIScrollView setting', () {
    expect(
      profiles,
      contains('func applyLive('),
      reason: 'iOS host has no applyLive helper',
    );
    final applyLive = _body(profiles, 'func applyLive(');
    const liveSettings = <String>[
      'useShouldOverrideUrlLoading',
      'userAgent',
      'allowsBackForwardNavigationGestures',
      'allowsLinkPreview',
      'transparentBackground',
      'underPageBackgroundColor',
      'pageZoom',
      'mediaType',
      'isInspectable',
      'decelerationRate',
      'contentInsetAdjustmentBehavior',
      'scrollsToTop',
      'alwaysBounceVertical',
      'alwaysBounceHorizontal',
    ];
    for (final key in liveSettings) {
      expect(
        applyLive,
        contains('s["$key"]'),
        reason: 'iOS applyLive does not read $key',
      );
      expect(
        applyLive,
        contains('applied.append("$key")'),
        reason: 'iOS applyLive does not report $key applied',
      );
    }
    expect(applyLive, contains('navigationPolicyViews.insert(id)'));
    expect(applyLive, contains('navigationPolicyViews.remove(id)'));
    expect(applyLive, contains('webView.customUserAgent = v'));
    expect(
      applyLive,
      contains('webView.allowsBackForwardNavigationGestures = v'),
    );
    expect(applyLive, contains('webView.allowsLinkPreview = v'));
    expect(applyLive, contains('webView.isOpaque = !v'));
    expect(
      applyLive,
      contains('webView.backgroundColor = v ? UIColor.clear : nil'),
    );
    expect(
      applyLive,
      contains('webView.underPageBackgroundColor = Self.color(argb: v)'),
    );
    expect(applyLive, contains('webView.pageZoom = CGFloat(v)'));
    expect(applyLive, contains('webView.mediaType = v'));
    expect(applyLive, contains('webView.isInspectable = v'));
    expect(
      applyLive,
      contains(
        'webView.scrollView.decelerationRate = v == "FAST" ? .fast : .normal',
      ),
    );
    expect(
      applyLive,
      contains('webView.scrollView.contentInsetAdjustmentBehavior'),
    );
    expect(applyLive, contains('.scrollableAxes'));
    expect(applyLive, contains('webView.scrollView.scrollsToTop = v'));
    expect(applyLive, contains('webView.scrollView.alwaysBounceVertical = v'));
    expect(
      applyLive,
      contains('webView.scrollView.alwaysBounceHorizontal = v'),
    );
    expect(
      applyLive,
      contains('#available(iOS 16.4, *)'),
      reason: 'isInspectable needs its iOS 16.4 SDK floor',
    );
  });

  test('iOS applySettings reports creation-only keys as ignored', () {
    expect(
      profiles,
      contains('func applySettings('),
      reason: 'iOS host has no applySettings helper',
    );
    final apply = _body(profiles, 'func applySettings(');
    expect(apply, contains('let settings = settingsMap(payload)'));
    expect(apply, contains('applyLive(webView, settings, applied: &applied)'));
    expect(apply, contains('let creationOnly = creationSettings[id] ?? []'));
    expect(
      apply,
      contains(r'!applied.contains($0) && creationOnly.contains($0)'),
    );
    expect(
      apply,
      contains(
        'recordSettings( id: id, requested: settings, applied: applied, '
        'ignored: ignored, merge: true)',
      ),
    );
    expect(apply, contains('result(Self.ok(NSNull()))'));

    final record = _body(profiles, 'func recordSettings(');
    expect(record, contains('"platform": "ios"'));
    expect(record, contains('"applied": Array(Set(applied)).sorted()'));
    expect(record, contains('"unsupported": unsupported'));
    expect(record, contains('"ignored": ignored.sorted()'));
    expect(
      record,
      contains('"effectiveJson": String(data: data, encoding: .utf8)'),
    );
  });

  test('iOS createView configures, registers, then applies live settings', () {
    final createView = _body(host, 'private func createView(');
    expect(
      createView,
      contains('configure(configuration, settings, applied: &creationApplied)'),
    );
    expect(createView, contains('webViews[id] = webView'));
    expect(createView, contains('viewProfiles[id] = profileId'));
    expect(
      createView,
      contains('applyLive(webView, settings, applied: &liveApplied)'),
    );
    expect(
      createView,
      contains('creationSettings[id] = Set(creationApplied + liveApplied)'),
    );
    expect(
      createView,
      contains(
        'recordSettings( id: id, requested: settings, '
        'applied: creationApplied + liveApplied, ignored: [], merge: false)',
      ),
    );
    final configure = createView.indexOf('configure(configuration, settings');
    final register = createView.indexOf('webViews[id] = webView');
    final profile = createView.indexOf('viewProfiles[id] = profileId');
    final apply = createView.indexOf('applyLive(webView, settings');
    expect(configure, isNonNegative);
    expect(register, isNonNegative);
    expect(profile, isNonNegative);
    expect(apply, isNonNegative);
    expect(configure, lessThan(register));
    expect(register, lessThan(apply));
    expect(
      profile,
      lessThan(apply),
      reason:
          'viewProfiles[id] must be registered before applyLive so the view '
          'resolves its id',
    );
    expect(
      createView,
      isNot(contains('effectiveSettings[id] = effective')),
      reason: 'createView must record settings through recordSettings',
    );
  });

  test('iOS attaches title and url KVO observers on create and popup', () {
    expect(
      host,
      contains('var pageObservers: [String: [NSKeyValueObservation]] = [:]'),
    );
    final createView = _body(host, 'private func createView(');
    final popup = _body(host, 'func inheritPopupRecords(');
    for (final entry in {
      'createView': createView,
      'inheritPopupRecords': popup,
    }.entries) {
      final body = entry.value;
      expect(
        body,
        contains('pageObservers[id] = ['),
        reason: '${entry.key} does not store page observers',
      );
      expect(
        body,
        contains(r'observe(\.title, options: [.new])'),
        reason: '${entry.key} does not observe title',
      );
      expect(
        body,
        contains(r'observe(\.url, options: [.new])'),
        reason: '${entry.key} does not observe url',
      );
      expect(
        body,
        contains('type: "pageTitleChanged"'),
        reason: '${entry.key} does not emit pageTitleChanged',
      );
      expect(body, contains(r'payload: ["title": view.title ?? ""]'));
      expect(
        body,
        contains('type: "pageUrlChanged"'),
        reason: '${entry.key} does not emit pageUrlChanged',
      );
      expect(body, contains(r'payload: ["url": url.absoluteString]'));
    }
    expect(
      popup,
      contains(
        'if let creation = creationSettings[openerId] { '
        'creationSettings[id] = creation }',
      ),
      reason: 'a popup inherits its opener creation settings',
    );
  });

  test('iOS disposeView invokes every pending WebKit completion handler', () {
    final dispose = _body(host, 'private func disposeView(');
    expect(
      dispose,
      contains(
        r'pageObservers.removeValue(forKey: id)?.forEach { $0.invalidate() }',
      ),
    );
    expect(dispose, contains('originalUrls.removeValue(forKey: id)'));
    expect(dispose, contains('creationSettings.removeValue(forKey: id)'));
    expect(
      dispose,
      contains('pendingDialogs.removeValue(forKey: requestId)?(false, nil)'),
      reason: 'disposeView drops pending dialogs without answering WebKit',
    );
    expect(
      dispose,
      contains(
        'pendingPermissionDecisions.removeValue(forKey: requestId)?(.deny)',
      ),
      reason: 'disposeView drops pending permissions without answering WebKit',
    );
    expect(
      dispose,
      contains('pendingFileChoosers.removeValue(forKey: requestId)?(nil)'),
      reason:
          'disposeView drops pending file choosers without answering WebKit',
    );
    expect(
      dispose,
      contains(
        'pendingAuthChallenges.removeValue(forKey: challengeId)? '
        '.completion(.cancelAuthenticationChallenge, nil)',
      ),
      reason: 'disposeView drops pending auth challenges without answering',
    );
  });

  test('iOS emits historyChanged and processTerminated', () {
    expect(
      navigation,
      contains('func webView(_ webView: WKWebView, didCommit: WKNavigation!)'),
      reason: 'iOS host implements no didCommit delegate',
    );
    final didCommit = _body(
      navigation,
      'func webView(_ webView: WKWebView, didCommit: WKNavigation!)',
    );
    expect(didCommit, contains('type: "historyChanged"'));
    expect(didCommit, contains('"canGoBack": webView.canGoBack'));
    expect(didCommit, contains('"canGoForward": webView.canGoForward'));

    expect(
      navigation,
      contains(
        'func webViewWebContentProcessDidTerminate(_ webView: WKWebView)',
      ),
      reason: 'iOS host implements no content-process termination delegate',
    );
    final terminated = _body(
      navigation,
      'func webViewWebContentProcessDidTerminate(_ webView: WKWebView)',
    );
    expect(terminated, contains('type: "processTerminated"'));
    expect(terminated, contains('"reason": "crash"'));
  });

  test('iOS tracks the navigation origin URL and reports it in pageInfo', () {
    expect(host, contains('var originalUrls: [String: URL] = [:]'));
    final didStart = _body(
      navigation,
      'func webView(_ webView: WKWebView, didStartProvisionalNavigation: WKNavigation!)',
    );
    expect(didStart, contains('originalUrls[id] = url'));
    expect(
      navigation,
      contains('func pageInfo(_ webView: WKWebView) -> [String: Any]'),
      reason: 'iOS pageInfo must resolve the view id to read originalUrls',
    );
    final pageInfo = _body(navigation, 'func pageInfo(_ webView: WKWebView)');
    expect(pageInfo, contains('let id = self.id(of: webView)'));
    expect(
      pageInfo,
      contains(
        r'"originalUrl": (id.flatMap { originalUrls[$0] } ?? webView.url)? '
        '.absoluteString ?? NSNull(),',
      ),
    );
    final handle = _body(host, 'func handle( op: String, payload:');
    expect(handle, contains('result(Self.ok(pageInfo(webView)))'));
  });

  test('iOS rejects bridge calls on bridge-disabled views', () {
    expect(bridge, contains('func userContentController('));
    final controller = _body(
      bridge,
      'func userContentController( _ userContentController: '
      'WKUserContentController, didReceive message: WKScriptMessage )',
    );
    expect(
      controller,
      contains('guard bridgeEnabledViews.contains(id) else {'),
      reason: 'iOS bridge host lacks the bridgeEnabledViews guard',
    );
    expect(controller, contains('Self.literal(messageId)'));
    expect(controller, contains("code: 'webview.bridgeDisabled'"));
    expect(controller, contains("message: 'The page bridge is disabled'"));
    final guardIndex = controller.indexOf(
      'guard bridgeEnabledViews.contains(id)',
    );
    final emitIndex = controller.indexOf('type: "bridgeMessage"');
    expect(guardIndex, isNonNegative);
    expect(emitIndex, isNonNegative);
    expect(
      guardIndex,
      lessThan(emitIndex),
      reason: 'the guard must run before emitting bridgeMessage',
    );
  });
}

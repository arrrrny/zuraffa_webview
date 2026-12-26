import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/datasources/capture_feed.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/ios/ios_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/macos/macos_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_captured_exchanges_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_capture_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final ZfaContext context = ZfaContext.root(traceId: 'darwin-parity-254');

/// The two settings the Dart layer owns/enforces but the macOS catalog and
/// host historically reported `unsupported` while iOS reported them applied.
const Map<String, Object?> paritySettings = <String, Object?>{
  'bridgeEnabled': true,
  'bridgeAllowedOrigins': <String>['https://example.com'],
  'captureEnabled': true,
};

final List<(String, PlatformCapabilities)> darwinHosts =
    <(String, PlatformCapabilities)>[
      ('macos', macosWebViewCapabilities()),
      ('ios', iosWebViewCapabilities()),
    ];

Future<HostWebViewAdapter> live(
  FakeWebViewContentHost host,
  String settingsJson,
) async {
  final adapter = HostWebViewAdapter(host);
  final created = await adapter.createView(
    CreateWebViewIntent(
      profileId: 'default',
      initialUrl: 'about:blank',
      settingsJson: settingsJson,
    ),
    requestId: 'create',
    context: context,
  );
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return adapter;
}

void main() {
  group('Darwin settings-report parity for bridgeAllowedOrigins/captureEnabled '
      '(issue 254)', () {
    test('macOS and iOS report both Dart-enforced settings as applied, identically', () async {
      final reports =
          <String, ({List<String> applied, List<String> unsupported})>{};
      for (final (platform, capabilities) in darwinHosts) {
        final host = FakeWebViewContentHost(capabilities: capabilities);
        final adapter = await live(host, jsonEncode(paritySettings));
        final handle = await adapter.createView(
          CreateWebViewIntent(
            profileId: 'default',
            initialUrl: 'about:blank',
            settingsJson: jsonEncode(paritySettings),
          ),
          requestId: 'create',
          context: context,
        );
        expect(handle.isOk, isTrue, reason: '${handle.errorOrNull}');
        final report = handle.valueOrNull!.settingsReport!;
        reports[platform] = (
          applied: report.applied,
          unsupported: report.unsupported,
        );
      }

      final macos = reports['macos']!;
      final ios = reports['ios']!;

      // Both Darwin hosts must report the two Dart-enforced settings as
      // applied, not unsupported — the reported macOS/iOS mismatch.
      expect(macos.applied, contains('bridgeAllowedOrigins'));
      expect(macos.applied, contains('captureEnabled'));
      expect(macos.unsupported, isNot(contains('bridgeAllowedOrigins')));
      expect(macos.unsupported, isNot(contains('captureEnabled')));
      expect(ios.applied, contains('bridgeAllowedOrigins'));
      expect(ios.applied, contains('captureEnabled'));

      // Parity: identical applied/unsupported semantics across both hosts.
      expect(macos.applied, ios.applied);
      expect(macos.unsupported, ios.unsupported);
    });

    test(
      'startCapture returns webview.bridgeDisabled when bridgeEnabled is false',
      () async {
        final host = FakeWebViewContentHost(
          capabilities: macosWebViewCapabilities(),
        );
        final adapter = await live(
          host,
          jsonEncode(<String, Object?>{
            'bridgeEnabled': false,
            'captureEnabled': true,
          }),
        );

        final started = await adapter.startCapture(
          StartCaptureIntent(webViewId: 'w1'),
          requestId: 'capture',
          context: context,
        );

        expect(started.isErr, isTrue);
        expect(started.errorOrNull!.code, 'webview.bridgeDisabled');
      },
    );

    test('startCapture records exchanges when bridgeEnabled and captureEnabled are true', () async {
      final host = FakeWebViewContentHost(
        capabilities: macosWebViewCapabilities(),
      );
      final adapter = await live(
        host,
        jsonEncode(<String, Object?>{
          'bridgeEnabled': true,
          'bridgeAllowedOrigins': <String>['*'],
          'captureEnabled': true,
        }),
      );

      final started = await adapter.startCapture(
        StartCaptureIntent(webViewId: 'w1'),
        requestId: 'capture',
        context: context,
      );
      expect(started.isOk, isTrue, reason: '${started.errorOrNull}');

      // Emit one well-formed capture exchange over the page bridge.
      host.emit(
        BridgeMessageReceived.fromTrusted(
          webViewId: 'w1',
          messageId: 'm1',
          handler: captureHandlerName,
          payloadJson: jsonEncode(<String, Object?>{
            'id': 'x1',
            'url': 'https://a.test/api/orders',
            'method': 'GET',
            'startedAt': '2026-01-02T03:04:05.000Z',
            'durationMs': 1,
          }),
          origin: 'https://a.test',
        ),
      );
      await Future<void>.delayed(Duration.zero);

      final read = await adapter.readCapturedExchanges(
        ReadCapturedExchangesIntent(webViewId: 'w1'),
        requestId: 'read',
        context: context,
      );
      expect(read.isOk, isTrue, reason: '${read.errorOrNull}');
      expect(read.valueOrNull!.exchanges, isNotEmpty);
    });
  });
}

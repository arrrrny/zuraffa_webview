import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/ios/ios_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/macos/macos_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/intents/apply_settings_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

void main() {
  final context = ZfaContext.root(traceId: 'darwin-settings');

  final darwinHosts = <(String, PlatformCapabilities)>[
    ('macos', macosWebViewCapabilities()),
    ('ios', iosWebViewCapabilities()),
  ];

  Future<Result<Object?, AppFailure>> create(
    FakeWebViewContentHost host,
    String settingsJson,
  ) async {
    final adapter = HostWebViewAdapter(host);
    final result = await adapter.createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: 'about:blank',
        settingsJson: settingsJson,
      ),
      requestId: 'create',
      context: context,
    );
    return result.fold<Result<Object?, AppFailure>>(
      (handle) => Result.ok(handle),
      Result.err,
    );
  }

  Future<Result<Object?, AppFailure>> apply(
    FakeWebViewContentHost host,
    String settingsJson,
  ) async {
    final adapter = HostWebViewAdapter(host);
    final created = await adapter.createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: 'about:blank',
        settingsJson: '{}',
      ),
      requestId: 'create',
      context: context,
    );
    final handle = created.valueOrNull;
    if (handle == null) return Result.err(created.errorOrNull!);
    final result = await adapter.applySettings(
      ApplySettingsIntent(webViewId: handle.id, settingsJson: settingsJson),
      requestId: 'apply',
      context: context,
    );
    return result.fold<Result<Object?, AppFailure>>(
      (handle) => Result.ok(handle),
      Result.err,
    );
  }

  group('Darwin create refuses settings no Darwin host reads (issue 172)', () {
    for (final (platform, capabilities) in darwinHosts) {
      test('$platform refuses contentBlockers with webview.unsupported and no '
          'platform call', () async {
        final host = FakeWebViewContentHost(capabilities: capabilities);

        final result = await create(
          host,
          '{"contentBlockers":["https://refused.test/rules.json"]}',
        );

        expect(
          result.isErr,
          isTrue,
          reason: 'a silently ignored contentBlockers is the reported bug',
        );
        expect(result.errorOrNull!.code, 'webview.unsupported');
        expect(result.errorOrNull!.message, contains('contentBlockers'));
        expect(host.calls, isEmpty);
      });

      test('$platform refuses a non-default consoleLogEnabled', () async {
        final host = FakeWebViewContentHost(capabilities: capabilities);

        final result = await create(host, '{"consoleLogEnabled":false}');

        expect(result.isErr, isTrue);
        expect(result.errorOrNull!.code, 'webview.unsupported');
        expect(result.errorOrNull!.message, contains('consoleLogEnabled'));
        expect(host.calls, isEmpty);
      });

      test('$platform names every refused setting once, sorted', () async {
        final host = FakeWebViewContentHost(capabilities: capabilities);

        final result = await create(
          host,
          '{"consoleLogEnabled":false,"contentBlockers":["rules"]}',
        );

        final message = result.errorOrNull!.message;
        expect(message, contains('consoleLogEnabled, contentBlockers'));
        expect(
          message.indexOf('consoleLogEnabled'),
          lessThan(message.indexOf('contentBlockers')),
        );
        expect(host.calls, isEmpty);
      });

      test('$platform keeps honoring the settings its host reads', () async {
        final host = FakeWebViewContentHost(capabilities: capabilities);

        final result = await create(host, '{"bridgeEnabled":false}');

        expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
        expect(host.calls.single, startsWith('create('));
      });

      test(
        '$platform accepts a refused setting at its documented default',
        () async {
          final host = FakeWebViewContentHost(capabilities: capabilities);

          final result = await create(host, '{"contentBlockers":[]}');

          expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
          expect(host.calls.single, startsWith('create('));
        },
      );
    }

    test('a non-Darwin host still receives contentBlockers', () async {
      final host = FakeWebViewContentHost();

      final result = await create(
        host,
        '{"contentBlockers":["https://refused.test/rules.json"]}',
      );

      expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
      expect(host.calls.single, contains('contentBlockers'));
    });
  });

  group('Darwin apply refuses settings no Darwin host reads (issue 172)', () {
    for (final (platform, capabilities) in darwinHosts) {
      test('$platform refuses contentBlockers with webview.unsupported and no '
          'platform call', () async {
        final host = FakeWebViewContentHost(capabilities: capabilities);

        final result = await apply(
          host,
          '{"contentBlockers":["https://refused.test/rules.json"]}',
        );

        expect(
          result.isErr,
          isTrue,
          reason: 'a silently ignored contentBlockers is the reported bug',
        );
        expect(result.errorOrNull!.code, 'webview.unsupported');
        expect(result.errorOrNull!.message, contains('contentBlockers'));
        expect(host.calls.single, startsWith('create('));
        expect(host.appliedSettings, isEmpty);
      });

      test('$platform applies a setting its host reads', () async {
        final host = FakeWebViewContentHost(capabilities: capabilities);

        final result = await apply(host, '{"pageZoom":2.0}');

        expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
        expect(host.appliedSettings.single.$2, contains('pageZoom'));
      });

      test(
        '$platform accepts a refused setting at its documented default',
        () async {
          final host = FakeWebViewContentHost(capabilities: capabilities);

          final result = await apply(host, '{"contentBlockers":[]}');

          expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
        },
      );
    }
  });
}

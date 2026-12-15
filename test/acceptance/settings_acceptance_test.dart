import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../helpers/fake_webview_content_host.dart';
import '../helpers/recording_webview_port.dart';

void main() {
  group('Settings acceptance (spec 003)', () {
    late FakeWebViewContentHost host;
    late WebViewController controller;

    tearDown(() async {
      await controller.dispose();
      await host.close();
    });

    test(
      'A1 a created view with a custom user agent sends it to the host',
      () async {
        host = FakeWebViewContentHost();
        controller = (await WebViewController.create(
          port: HostWebViewAdapter(host),
          runner: testTaskRunner(),
          settingsJson: '{"userAgent":"ZuraffaTest/1.0"}',
        )).valueOrNull!;

        final create = host.calls.singleWhere(
          (call) => call.startsWith('create('),
        );
        expect(create, contains('ZuraffaTest/1.0'));
      },
    );

    test(
      'A2 a created view with JavaScript disabled sends it to the host',
      () async {
        host = FakeWebViewContentHost();
        controller = (await WebViewController.create(
          port: HostWebViewAdapter(host),
          runner: testTaskRunner(),
          settingsJson: '{"javaScriptEnabled":false}',
        )).valueOrNull!;

        final create = host.calls.singleWhere(
          (call) => call.startsWith('create('),
        );
        expect(create, contains('"javaScriptEnabled":false'));
      },
    );

    test('A3 creating with a platform-unsupported setting succeeds and reports it by name', () async {
      host = FakeWebViewContentHost()
        ..effectiveSettingsResult = Result.ok(<String, Object?>{
          'settings': <String, Object?>{},
          'report': <String, Object?>{
            'applied': <String>[],
            'immutable': <String>[],
            'unsupported': <Object?>[
              <String, Object?>{'name': 'forceDark', 'reason': 'Android-only'},
            ],
            'unchanged': <String>[],
          },
        });
      controller = (await WebViewController.create(
        port: HostWebViewAdapter(host),
        runner: testTaskRunner(),
        settingsJson: '{"forceDark":"auto"}',
      )).valueOrNull!;

      final effective = await controller.readEffectiveSettings();

      expect(effective.isOk, isTrue, reason: '${effective.errorOrNull}');
      expect(
        effective.valueOrNull!.report.unsupported.map((entry) => entry.name),
        contains('forceDark'),
      );
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../helpers/fake_webview_content_host.dart';
import '../helpers/settings_wire_fixtures.dart';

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
          'settings': <String, Object?>{
            ...requiredSettingsWire(),
            'forceDark': 'AUTO',
          },
          'report': settingsReportWire(unsupported: <String>['forceDark']),
        });
      final created = await WebViewController.create(
        port: HostWebViewAdapter(host),
        settingsJson: '{"forceDark":"AUTO"}',
      );
      expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
      controller = created.valueOrNull!;

      final effective = await controller.readEffectiveSettings();

      expect(effective.isOk, isTrue, reason: '${effective.errorOrNull}');
      // The readback reached the host for this view, and the reply it
      // produced decodes back into the effective profile and report.
      expect(host.effectiveSettingsReads, [controller.handle.id]);
      expect(effective.valueOrNull!.settings.forceDark, 'AUTO');
      expect(effective.valueOrNull!.report.unsupported, contains('forceDark'));
    });
  });
}

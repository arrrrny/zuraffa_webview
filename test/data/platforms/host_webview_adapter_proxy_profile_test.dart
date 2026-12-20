import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/ios/ios_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/macos/macos_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/intents/clear_proxy_intent/clear_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_proxy_intent/read_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/set_proxy_intent/set_proxy_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

void main() {
  final context = ZfaContext.root(traceId: 'proxy-profile');

  final darwinHosts = <(String, PlatformCapabilities)>[
    ('macos', macosWebViewCapabilities()),
    ('ios', iosWebViewCapabilities()),
  ];

  group('proxy routing carries profile identity (issue 187)', () {
    test('setProxy sends the profile id to the host', () async {
      final host = FakeWebViewContentHost();
      final adapter = HostWebViewAdapter(host);

      await adapter.setProxy(
        SetProxyIntent(
          host: 'proxy.test',
          port: 3128,
          bypassList: const [],
          profileId: 'work',
        ),
        requestId: 'r',
        context: context,
      );

      expect(host.appliedProxy['profileId'], 'work');
    });

    test('two profiles keep their own route instead of overwriting', () async {
      final host = FakeWebViewContentHost();
      final adapter = HostWebViewAdapter(host);

      await adapter.setProxy(
        SetProxyIntent(
          host: 'work.proxy',
          port: 3128,
          bypassList: const [],
          profileId: 'work',
        ),
        requestId: 'r',
        context: context,
      );
      await adapter.setProxy(
        SetProxyIntent(
          host: 'home.proxy',
          port: 8080,
          bypassList: const [],
          profileId: 'home',
        ),
        requestId: 'r',
        context: context,
      );

      expect(host.appliedProxyByProfile['work']?['host'], 'work.proxy');
      expect(host.appliedProxyByProfile['home']?['host'], 'home.proxy');
    });

    test(
      'readProxy reads the named profile, not the process default',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = HostWebViewAdapter(host);

        await adapter.readProxy(
          ReadProxyIntent(profileId: 'work'),
          requestId: 'r',
          context: context,
        );

        expect(host.proxyReadProfileIds, ['work']);
      },
    );

    test('clearProxy clears the named profile only', () async {
      final host = FakeWebViewContentHost();
      final adapter = HostWebViewAdapter(host);

      await adapter.clearProxy(
        ClearProxyIntent(profileId: 'home'),
        requestId: 'r',
        context: context,
      );

      expect(host.proxyClearedProfileIds, ['home']);
    });

    for (final (platform, capabilities) in darwinHosts) {
      test('$platform still refuses an unhonorable route before any native '
          'mutation when a profile is named', () async {
        final host = FakeWebViewContentHost(capabilities: capabilities);
        final adapter = HostWebViewAdapter(host);

        final result = await adapter.setProxy(
          SetProxyIntent(
            host: 'proxy.test',
            port: 3128,
            username: 'user',
            password: 'secret',
            bypassList: const [],
            profileId: 'work',
          ),
          requestId: 'r',
          context: context,
        );

        expect(result.isErr, isTrue);
        expect(result.errorOrNull!.code, 'webview.unsupported');
        expect(host.calls, isEmpty);
        expect(host.appliedProxyByProfile, isEmpty);
      });
    }
  });
}

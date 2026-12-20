import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/ios/ios_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/macos/macos_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/intents/set_proxy_intent/set_proxy_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

void main() {
  final context = ZfaContext.root(traceId: 'darwin-proxy');

  final darwinHosts = <(String, PlatformCapabilities)>[
    ('macos', macosWebViewCapabilities()),
    ('ios', iosWebViewCapabilities()),
  ];

  Future<Result<Object?, AppFailure>> setProxy(
    FakeWebViewContentHost host,
    SetProxyIntent intent,
  ) async {
    final adapter = HostWebViewAdapter(host);
    final result = await adapter.setProxy(
      intent,
      requestId: 'set-proxy',
      context: context,
    );
    return result.fold<Result<Object?, AppFailure>>(
      (settings) => Result.ok(settings),
      Result.err,
    );
  }

  group('Darwin setProxy refuses configurations WebKit cannot honor '
      '(issue 181)', () {
    for (final (platform, capabilities) in darwinHosts) {
      test('$platform refuses proxy credentials with webview.unsupported and '
          'no platform call', () async {
        final host = FakeWebViewContentHost(capabilities: capabilities);

        final result = await setProxy(
          host,
          SetProxyIntent(
            host: 'proxy.test',
            port: 3128,
            username: 'user',
            password: 'secret',
            bypassList: const [],
          ),
        );

        expect(
          result.isErr,
          isTrue,
          reason: 'credentials silently dropped is the reported bug',
        );
        expect(result.errorOrNull!.code, 'webview.unsupported');
        expect(result.errorOrNull!.message, contains('credentials'));
        expect(host.calls, isEmpty);
        expect(host.appliedProxy, isEmpty);
      });

      test('$platform refuses a bypass list with webview.unsupported and no '
          'platform call', () async {
        final host = FakeWebViewContentHost(capabilities: capabilities);

        final result = await setProxy(
          host,
          SetProxyIntent(
            host: 'proxy.test',
            port: 3128,
            bypassList: const ['a.test'],
          ),
        );

        expect(result.isErr, isTrue);
        expect(result.errorOrNull!.code, 'webview.unsupported');
        expect(result.errorOrNull!.message, contains('bypassList'));
        expect(host.calls, isEmpty);
        expect(host.appliedProxy, isEmpty);
      });

      test('$platform refuses an https proxy URL instead of applying a '
          'plaintext route', () async {
        final host = FakeWebViewContentHost(capabilities: capabilities);

        final result = await setProxy(
          host,
          SetProxyIntent(
            host: 'https://proxy.test',
            port: 443,
            bypassList: const [],
          ),
        );

        expect(result.isErr, isTrue);
        expect(result.errorOrNull!.code, 'webview.unsupported');
        expect(result.errorOrNull!.message, contains('tls'));
        expect(host.calls, isEmpty);
      });

      test('$platform refuses URL userinfo as proxy credentials', () async {
        final host = FakeWebViewContentHost(capabilities: capabilities);

        final result = await setProxy(
          host,
          SetProxyIntent(
            host: 'user:secret@proxy.test',
            port: 3128,
            bypassList: const [],
          ),
        );

        expect(result.isErr, isTrue);
        expect(result.errorOrNull!.code, 'webview.unsupported');
        expect(result.errorOrNull!.message, contains('credentials'));
        expect(host.calls, isEmpty);
      });

      test('$platform names every refused feature once, sorted', () async {
        final host = FakeWebViewContentHost(capabilities: capabilities);

        final result = await setProxy(
          host,
          SetProxyIntent(
            host: 'https://proxy.test',
            port: 443,
            username: 'user',
            password: 'secret',
            bypassList: const ['a.test'],
          ),
        );

        final message = result.errorOrNull!.message;
        expect(message, contains('bypassList, credentials, tls'));
        expect(host.calls, isEmpty);
      });

      test('$platform still applies a plain CONNECT endpoint', () async {
        final host = FakeWebViewContentHost(capabilities: capabilities);

        final result = await setProxy(
          host,
          SetProxyIntent(host: 'proxy.test', port: 3128, bypassList: const []),
        );

        expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
        expect(host.appliedProxy['host'], 'proxy.test');
        expect(host.appliedProxy['port'], 3128);
        expect(host.appliedProxy['bypassList'], isEmpty);
      });
    }

    test(
      'a non-Darwin host still receives credentials and a bypass list',
      () async {
        final host = FakeWebViewContentHost();

        final result = await setProxy(
          host,
          SetProxyIntent(
            host: 'proxy.test',
            port: 3128,
            username: 'user',
            password: 'secret',
            bypassList: const ['a.test'],
          ),
        );

        expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
        expect(host.appliedProxy['username'], 'user');
        expect(host.appliedProxy['bypassList'], ['a.test']);
      },
    );
  });
}

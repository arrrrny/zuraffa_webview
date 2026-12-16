import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/datasources/injection_content_resolver.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/injection_content/injection_content.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script_group/user_script_group.dart';
import 'package:zuraffa_webview/src/domain/entities/web_message/web_message.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 't');

final class _FakeAssets extends AssetBundle {
  _FakeAssets(this.contents);

  final Map<String, String> contents;

  @override
  Future<ByteData> load(String key) async {
    final value = contents[key];
    if (value == null) throw StateError('missing asset $key');
    return ByteData.sublistView(Uint8List.fromList(utf8.encode(value)));
  }
}

Future<HostWebViewAdapter> live({
  FakeWebViewContentHost? host,
  InjectionContentResolver? resolver,
}) async {
  final adapter = HostWebViewAdapter(
    host ?? FakeWebViewContentHost(),
    injectionResolver:
        resolver ??
        InjectionContentResolver(assets: _FakeAssets(const <String, String>{})),
  );
  final created = await adapter.createView(
    CreateWebViewIntent(
      profileId: 'default',
      initialUrl: 'about:blank',
      settingsJson: '{}',
    ),
    requestId: 'create',
    context: context,
  );
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return adapter;
}

void main() {
  group('HostWebViewAdapter injection (FR-008..FR-011)', () {
    test('injects CSS as one document-end user script', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);

      final result = await adapter.injectStyle(
        'w1',
        StringInjection.fromTrusted(content: 'p { color: red; }'),
        injectionTime: const DocumentEnd(),
      );

      expect(result.isOk, isTrue);
      final script = host.addedUserScripts.single;
      expect(script.id, 'style-0');
      expect(script.source, contains('p { color: red; }'));
      expect(script.source, contains("createElement('style')"));
      expect(script.injectionTime, isA<DocumentEnd>());
      expect(script.forMainFrameOnly, isTrue);
    });

    test('injects JavaScript verbatim at document start', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);

      final result = await adapter.injectJavaScript(
        'w1',
        StringInjection.fromTrusted(content: 'window.early = true;'),
        injectionTime: const DocumentStart(),
      );

      expect(result.isOk, isTrue);
      final script = host.addedUserScripts.single;
      expect(script.id, 'script-0');
      expect(script.source, 'window.early = true;');
      expect(script.injectionTime, isA<DocumentStart>());
    });

    test('resolves an asset before injecting it', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(
        host: host,
        resolver: InjectionContentResolver(
          assets: _FakeAssets(const {'assets/a.js': 'window.asset = 1;'}),
        ),
      );

      final result = await adapter.injectJavaScript(
        'w1',
        AssetInjection.fromTrusted(assetPath: 'assets/a.js'),
        injectionTime: const DocumentStart(),
      );

      expect(result.isOk, isTrue);
      expect(host.addedUserScripts.single.source, 'window.asset = 1;');
    });

    test('a resolution failure injects nothing', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);

      final result = await adapter.injectStyle(
        'w1',
        AssetInjection.fromTrusted(assetPath: 'assets/missing.css'),
        injectionTime: const DocumentEnd(),
      );

      expect(result.errorOrNull?.code, 'webview.injectionAssetMissing');
      expect(host.addedUserScripts, isEmpty);
    });

    test('a disposed view refuses every injection operation', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await adapter.disposeView(
        DisposeWebViewIntent(webViewId: 'w1'),
        requestId: 'd',
        context: context,
      );

      final results = <Result<Object?, AppFailure>>[
        await adapter.injectStyle(
          'w1',
          StringInjection.fromTrusted(content: 'a'),
          injectionTime: const DocumentEnd(),
        ),
        await adapter.injectJavaScript(
          'w1',
          StringInjection.fromTrusted(content: 'a'),
          injectionTime: const DocumentEnd(),
        ),
        await adapter.addUserScriptGroup(
          'w1',
          UserScriptGroup.fromTrusted(
            id: 'g',
            injectionTime: const DocumentStart(),
            forMainFrameOnly: true,
            scripts: const <InjectionContent>[],
            styles: const <InjectionContent>[],
          ),
        ),
        await adapter.removeUserScriptGroup('w1', 'g'),
        await adapter.createWebMessageChannel('w1'),
        await adapter.postWebMessage('w1', 'c', '1'),
        await adapter.closeWebMessageChannel('w1', 'c'),
      ];

      for (final result in results) {
        expect(result.errorOrNull?.code, 'webview.disposed');
      }
    });

    test('adds a group as one unit and removes all of it', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final group = UserScriptGroup.fromTrusted(
        id: 'g1',
        injectionTime: const DocumentStart(),
        forMainFrameOnly: false,
        scripts: <InjectionContent>[
          StringInjection.fromTrusted(content: 'window.a = 1;'),
          StringInjection.fromTrusted(content: 'window.b = 2;'),
        ],
        styles: <InjectionContent>[
          StringInjection.fromTrusted(content: 'p { margin: 0; }'),
        ],
      );

      final added = await adapter.addUserScriptGroup('w1', group);

      expect(added.isOk, isTrue);
      expect(host.addedUserScripts.map((script) => script.id), [
        'g1:js:0',
        'g1:js:1',
        'g1:css:0',
      ]);
      expect(
        host.addedUserScripts.map((script) => script.injectionTime),
        everyElement(isA<DocumentStart>()),
      );
      expect(host.addedUserScripts.first.forMainFrameOnly, isFalse);

      final removed = await adapter.removeUserScriptGroup('w1', 'g1');

      expect(removed.isOk, isTrue);
      expect(host.removedUserScripts.map((entry) => entry.$2), [
        'g1:js:0',
        'g1:js:1',
        'g1:css:0',
      ]);
    });

    test('a duplicate group id is a conflict and adds nothing', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      UserScriptGroup group() => UserScriptGroup.fromTrusted(
        id: 'g1',
        injectionTime: const DocumentStart(),
        forMainFrameOnly: true,
        scripts: <InjectionContent>[
          StringInjection.fromTrusted(content: 'window.a = 1;'),
        ],
        styles: const <InjectionContent>[],
      );
      await adapter.addUserScriptGroup('w1', group());

      final second = await adapter.addUserScriptGroup('w1', group());

      expect(second.errorOrNull?.code, 'webview.conflict');
      expect(host.addedUserScripts, hasLength(1));
    });

    test('a failed member rolls the group back', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final group = UserScriptGroup.fromTrusted(
        id: 'g1',
        injectionTime: const DocumentStart(),
        forMainFrameOnly: true,
        scripts: <InjectionContent>[
          StringInjection.fromTrusted(content: 'window.a = 1;'),
          AssetInjection.fromTrusted(assetPath: 'assets/missing.js'),
        ],
        styles: const <InjectionContent>[],
      );

      final added = await adapter.addUserScriptGroup('w1', group);

      expect(added.errorOrNull?.code, 'webview.injectionAssetMissing');
      expect(host.removedUserScripts.map((entry) => entry.$2), ['g1:js:0']);
    });

    test('a failed style rolls the group back too', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final group = UserScriptGroup.fromTrusted(
        id: 'g1',
        injectionTime: const DocumentEnd(),
        forMainFrameOnly: true,
        scripts: <InjectionContent>[
          StringInjection.fromTrusted(content: 'window.a = 1;'),
        ],
        styles: <InjectionContent>[
          AssetInjection.fromTrusted(assetPath: 'assets/missing.css'),
        ],
      );

      final added = await adapter.addUserScriptGroup('w1', group);

      expect(added.errorOrNull?.code, 'webview.injectionAssetMissing');
      expect(host.removedUserScripts.map((entry) => entry.$2), ['g1:js:0']);
    });

    test('removing an unknown group is a typed not-found', () async {
      final adapter = await live();

      final removed = await adapter.removeUserScriptGroup('w1', 'missing');

      expect(removed.errorOrNull?.code, 'webview.notFound');
    });

    test('a failed removal surfaces typed and keeps the group', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final group = UserScriptGroup.fromTrusted(
        id: 'g1',
        injectionTime: const DocumentStart(),
        forMainFrameOnly: true,
        scripts: <InjectionContent>[
          StringInjection.fromTrusted(content: 'window.a = 1;'),
          StringInjection.fromTrusted(content: 'window.b = 2;'),
        ],
        styles: const <InjectionContent>[],
      );
      await adapter.addUserScriptGroup('w1', group);
      host.voidResult = Result.err(
        AppFailure.unexpected(message: 'gone', code: 'webview.noFrame'),
      );

      final removed = await adapter.removeUserScriptGroup('w1', 'g1');

      expect(removed.errorOrNull?.code, 'webview.noFrame');
      // The group still tracks its injected members, so a retry removes them.
      host.voidResult = Result.ok(null);
      final retried = await adapter.removeUserScriptGroup('w1', 'g1');
      expect(retried.isOk, isTrue);
      expect(host.removedUserScripts.map((entry) => entry.$2), [
        'g1:js:0',
        'g1:js:1',
        'g1:js:0',
        'g1:js:1',
      ]);
    });

    test('a failed rollback keeps the leftover members tracked', () async {
      final host = FakeWebViewContentHost()
        ..removeUserScriptResult = Result.err(
          AppFailure.unexpected(message: 'gone', code: 'webview.noFrame'),
        );
      final adapter = await live(host: host);
      final group = UserScriptGroup.fromTrusted(
        id: 'g1',
        injectionTime: const DocumentStart(),
        forMainFrameOnly: true,
        scripts: <InjectionContent>[
          StringInjection.fromTrusted(content: 'window.a = 1;'),
          AssetInjection.fromTrusted(assetPath: 'assets/missing.js'),
        ],
        styles: const <InjectionContent>[],
      );

      final added = await adapter.addUserScriptGroup('w1', group);

      expect(added.errorOrNull?.code, 'webview.injectionAssetMissing');
      host.removeUserScriptResult = null;
      final removed = await adapter.removeUserScriptGroup('w1', 'g1');
      expect(removed.isOk, isTrue);
      expect(host.removedUserScripts.map((entry) => entry.$2), [
        'g1:js:0',
        'g1:js:0',
      ]);
    });
  });

  group('HostWebViewAdapter messaging (FR-012..FR-014)', () {
    test(
      'a created channel accepts posts and delivers page messages',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = await live(host: host);

        final created = await adapter.createWebMessageChannel('w1');

        expect(created.valueOrNull?.id, 'channel-1');
        expect(created.valueOrNull?.webViewId, 'w1');
        expect(host.createdChannels, ['w1']);

        final delivered = <WebMessage>[];
        adapter.webMessagesOf('w1').listen(delivered.add);
        host.emit(
          WebMessageReceived.fromTrusted(
            webViewId: 'w1',
            message: WebMessage.fromTrusted(
              channelId: 'channel-1',
              dataJson: '{"a":1}',
              sourceOrigin: 'https://a.test',
              sourceFrameId: 'main',
            ),
          ),
        );
        host.emit(Created.fromTrusted(webViewId: 'w1'));
        await Future<void>.delayed(Duration.zero);

        expect(delivered.single.channelId, 'channel-1');
        expect(delivered.single.dataJson, '{"a":1}');
        expect(delivered.single.sourceOrigin, 'https://a.test');
        expect(delivered.single.sourceFrameId, 'main');

        final posted = await adapter.postWebMessage(
          'w1',
          'channel-1',
          '{"b":2}',
        );

        expect(posted.isOk, isTrue);
        expect(host.postedWebMessages.single, ('w1', 'channel-1', '{"b":2}'));
      },
    );

    test('a host without the capability refuses channel creation', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.capabilities = PlatformCapabilities.fromTrusted(
        platform: 'web',
        supportedOperations: const <String>[],
        supportsEmbedded: true,
        supportsHeadless: false,
        supportsBrowser: true,
        supportsBridge: false,
        supportsCapture: false,
        supportsInterception: false,
        supportsFileAccess: false,
        notes: null,
      );

      final created = await adapter.createWebMessageChannel('w1');

      expect(created.errorOrNull?.code, 'webview.unsupported');
    });

    test('a host failure creating a channel surfaces typed', () async {
      final host = FakeWebViewContentHost()
        ..messageChannelResult = Result.err(
          AppFailure.unexpected(
            message: 'no channel',
            code: 'webview.noChannel',
          ),
        );
      final adapter = await live(host: host);

      final created = await adapter.createWebMessageChannel('w1');

      expect(created.errorOrNull?.code, 'webview.noChannel');
    });

    test('posting on an unopened channel delivers nothing', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);

      final posted = await adapter.postWebMessage('w1', 'channel-1', '1');

      expect(posted.errorOrNull?.code, 'webview.channelClosed');
      expect(host.postedWebMessages, isEmpty);
    });

    test('posting malformed JSON is refused before the host', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await adapter.createWebMessageChannel('w1');

      final posted = await adapter.postWebMessage(
        'w1',
        'channel-1',
        'not json',
      );

      expect(posted.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.postedWebMessages, isEmpty);
    });

    test('a host failure posting surfaces typed', () async {
      final host = FakeWebViewContentHost()
        ..voidResult = Result.err(
          AppFailure.unexpected(message: 'gone', code: 'webview.noFrame'),
        );
      final adapter = await live(host: host);
      await adapter.createWebMessageChannel('w1');

      final posted = await adapter.postWebMessage('w1', 'channel-1', '1');

      expect(posted.errorOrNull?.code, 'webview.noFrame');
    });

    test('closing a channel stops both directions', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await adapter.createWebMessageChannel('w1');

      final closed = await adapter.closeWebMessageChannel('w1', 'channel-1');
      final posted = await adapter.postWebMessage('w1', 'channel-1', '1');
      final again = await adapter.closeWebMessageChannel('w1', 'channel-1');

      expect(closed.isOk, isTrue);
      expect(host.closedChannels.single, ('w1', 'channel-1'));
      expect(posted.errorOrNull?.code, 'webview.channelClosed');
      expect(again.errorOrNull?.code, 'webview.channelClosed');
    });

    test('closing an unknown channel is refused typed', () async {
      final adapter = await live();

      final closed = await adapter.closeWebMessageChannel('w1', 'missing');

      expect(closed.errorOrNull?.code, 'webview.channelClosed');
    });

    test('a host failure closing surfaces typed', () async {
      final host = FakeWebViewContentHost()
        ..voidResult = Result.err(
          AppFailure.unexpected(message: 'gone', code: 'webview.noFrame'),
        );
      final adapter = await live(host: host);
      await adapter.createWebMessageChannel('w1');

      final closed = await adapter.closeWebMessageChannel('w1', 'channel-1');

      expect(closed.errorOrNull?.code, 'webview.noFrame');
      // The failed native close leaves the channel open: posting still reaches
      // the host instead of being refused as closed.
      host.voidResult = Result.ok(null);
      final posted = await adapter.postWebMessage('w1', 'channel-1', '1');
      expect(posted.isOk, isTrue);
      expect(host.postedWebMessages, hasLength(1));
    });
  });
}

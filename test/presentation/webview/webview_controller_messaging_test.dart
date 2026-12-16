import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/injection_content/injection_content.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script_group/user_script_group.dart';
import 'package:zuraffa_webview/src/domain/entities/web_message/web_message.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/recording_webview_port.dart';

Future<WebViewController> liveController(RecordingWebViewPort port) async {
  final created = await WebViewController.create(port: port);
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return created.valueOrNull!;
}

WebMessageReceived pageMessage(String channelId) =>
    WebMessageReceived.fromTrusted(
      webViewId: 'w1',
      message: WebMessage.fromTrusted(
        channelId: channelId,
        dataJson: '{"a":1}',
        sourceOrigin: 'https://a.test',
        sourceFrameId: 'main',
      ),
    );

void main() {
  group('WebViewController JavaScript handlers (FR-004..FR-006)', () {
    test('a handler decodes the payload and encodes the reply', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      Object? received;

      final registered = await controller.registerJavaScriptHandler(
        name: 'ping',
        onMessage: (payload) async {
          received = payload;
          return {'ok': true};
        },
      );

      expect(registered.isOk, isTrue);
      expect(port.registeredBridgeHandler, 'ping');
      expect(await port.bridgeCallback!('{"a":1}'), '{"ok":true}');
      expect(received, {'a': 1});
      await controller.dispose();
    });

    test('an empty payload decodes to null', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      var called = false;
      await controller.registerJavaScriptHandler(
        name: 'ping',
        onMessage: (payload) async {
          called = true;
          expect(payload, isNull);
          return null;
        },
      );

      expect(await port.bridgeCallback!(''), 'null');
      expect(called, isTrue);
      await controller.dispose();
    });

    test('a malformed payload fails the callback typed', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      await controller.registerJavaScriptHandler(
        name: 'ping',
        onMessage: (payload) async => payload,
      );

      await expectLater(
        port.bridgeCallback!('not json'),
        throwsFormatException,
      );
      await controller.dispose();
    });

    test('unregistering forwards the name', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);

      final removed = await controller.unregisterJavaScriptHandler(
        name: 'ping',
      );

      expect(removed.isOk, isTrue);
      expect(port.unregisteredBridgeHandler, 'ping');
      await controller.dispose();
    });
  });

  group('WebViewController injection (FR-008..FR-011)', () {
    test('injectStyleSheet forwards its content and timing', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final content = StringInjection.fromTrusted(content: 'p { color: red; }');

      final injected = await controller.injectStyleSheet(content: content);
      final early = await controller.injectStyleSheet(
        content: content,
        injectionTime: const DocumentStart(),
      );

      expect(injected.isOk, isTrue);
      expect(early.isOk, isTrue);
      expect(port.injectStyleCalls, 2);
      expect(port.injectedStyle?.$2, equals(content));
      expect(port.injectedStyle?.$3, isA<DocumentStart>());
      await controller.dispose();
    });

    test('injectJavaScript defaults to document end', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);

      await controller.injectJavaScript(
        content: UrlInjection.fromTrusted(url: 'https://a.test/a.js'),
      );

      expect(port.injectJavaScriptCalls, 1);
      expect(port.injectedJavaScript?.$2, isA<UrlInjection>());
      expect(port.injectedJavaScript?.$3, isA<DocumentEnd>());
      await controller.dispose();
    });

    test('a group is added and removed as one unit', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final group = UserScriptGroup.fromTrusted(
        id: 'g1',
        injectionTime: const DocumentStart(),
        forMainFrameOnly: true,
        scripts: const <InjectionContent>[],
        styles: const <InjectionContent>[],
      );

      final added = await controller.addUserScriptGroup(group);
      final removed = await controller.removeUserScriptGroup('g1');

      expect(added.isOk, isTrue);
      expect(removed.isOk, isTrue);
      expect(port.addedUserScriptGroup, equals(group));
      expect(port.removedUserScriptGroup, 'g1');
      await controller.dispose();
    });
  });

  group('WebViewController messaging (FR-012..FR-014)', () {
    test('a channel delivers page messages with their source', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final delivered = <WebMessage>[];
      controller.webMessages.listen(delivered.add);

      final created = await controller.createWebMessageChannel();
      port.emit(pageMessage('channel-1'));
      await Future<void>.delayed(Duration.zero);

      expect(created.valueOrNull?.id, 'channel-1');
      expect(delivered.single.dataJson, '{"a":1}');
      expect(delivered.single.sourceOrigin, 'https://a.test');
      expect(delivered.single.sourceFrameId, 'main');
      await controller.dispose();
    });

    test('a channel that failed to open delivers nothing', () async {
      final port = RecordingWebViewPort()
        ..createWebMessageChannelResult = Result.err(
          AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
        );
      final controller = await liveController(port);
      final delivered = <WebMessage>[];
      controller.webMessages.listen(delivered.add);

      final created = await controller.createWebMessageChannel();
      port.emit(pageMessage('channel-1'));
      await Future<void>.delayed(Duration.zero);

      expect(created.isErr, isTrue);
      expect(delivered, isEmpty);
      await controller.dispose();
    });

    test('posting encodes the data and forwards the channel', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);

      final posted = await controller.postWebMessage(
        channelId: 'channel-1',
        data: {'a': 1},
      );

      expect(posted.isOk, isTrue);
      expect(port.postedWebMessage, ('w1', 'channel-1', '{"a":1}'));
      await controller.dispose();
    });

    test('posting non-JSON data is refused before the port', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);

      final posted = await controller.postWebMessage(
        channelId: 'channel-1',
        data: Object(),
      );

      expect(posted.errorOrNull?.code, 'webview.invalidRequest');
      expect(port.postWebMessageCalls, 0);
      await controller.dispose();
    });

    test('closing a channel stops delivery on it', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final delivered = <WebMessage>[];
      controller.webMessages.listen(delivered.add);
      await controller.createWebMessageChannel();

      final closed = await controller.closeWebMessageChannel(
        channelId: 'channel-1',
      );
      port.emit(pageMessage('channel-1'));
      await Future<void>.delayed(Duration.zero);

      expect(closed.isOk, isTrue);
      expect(port.closedWebMessageChannel, ('w1', 'channel-1'));
      expect(delivered, isEmpty);
      await controller.dispose();
    });

    test('the message stream closes on dispose', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final done = Completer<void>();
      controller.webMessages.listen((_) {}, onDone: done.complete);

      await controller.dispose();

      await done.future;
    });

    test('every messaging operation refuses after dispose', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      await controller.dispose();

      final results = <Result<Object?, AppFailure>>[
        await controller.createWebMessageChannel(),
        await controller.postWebMessage(channelId: 'c', data: 1),
        await controller.closeWebMessageChannel(channelId: 'c'),
        await controller.registerJavaScriptHandler(
          name: 'h',
          onMessage: (payload) async => payload,
        ),
        await controller.unregisterJavaScriptHandler(name: 'h'),
        await controller.injectStyleSheet(
          content: StringInjection.fromTrusted(content: 'a'),
        ),
        await controller.injectJavaScript(
          content: StringInjection.fromTrusted(content: 'a'),
        ),
        await controller.addUserScriptGroup(
          UserScriptGroup.fromTrusted(
            id: 'g',
            injectionTime: const DocumentStart(),
            forMainFrameOnly: true,
            scripts: const <InjectionContent>[],
            styles: const <InjectionContent>[],
          ),
        ),
        await controller.removeUserScriptGroup('g'),
      ];

      for (final result in results) {
        expect(result.errorOrNull?.code, 'webview.disposed');
      }
      expect(port.createWebMessageChannelCalls, 0);
      expect(port.postWebMessageCalls, 0);
      expect(port.closeWebMessageChannelCalls, 0);
      expect(port.injectStyleCalls, 0);
      expect(port.injectJavaScriptCalls, 0);
      expect(port.addUserScriptGroupCalls, 0);
      expect(port.removeUserScriptGroupCalls, 0);
      expect(port.registerBridgeHandlerCalls, 0);
      expect(port.unregisterBridgeHandlerCalls, 0);
    });

    test('an unsuccessfully closed channel keeps delivering', () async {
      final port = RecordingWebViewPort()
        ..closeWebMessageChannelResult = Result.err(
          AppFailure.unexpected(message: 'no', code: 'webview.noFrame'),
        );
      final controller = await liveController(port);
      final delivered = <WebMessage>[];
      controller.webMessages.listen(delivered.add);
      await controller.createWebMessageChannel();

      await controller.closeWebMessageChannel(channelId: 'channel-1');
      port.emit(pageMessage('channel-1'));
      await Future<void>.delayed(Duration.zero);

      expect(delivered, hasLength(1));
      await controller.dispose();
    });
  });
}

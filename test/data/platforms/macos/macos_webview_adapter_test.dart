import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/macos/macos_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/intents/apply_settings_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_to_history_entry_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_page_info_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_web_history_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_from_origin_intent.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(macosWebViewChannelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('the macOS adapter answers on the macOS channel', () async {
    MethodCall? received;
    messenger.setMockMethodCallHandler(channel, (call) async {
      received = call;
      return {'ok': true, 'value': 'w1'};
    });

    final adapter = createMacosWebViewAdapter();
    final created = await adapter.createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: 'about:blank',
        settingsJson: '{}',
      ),
      requestId: 'r1',
      context: ZfaContext.root(traceId: 'macos-test'),
    );

    expect(created.valueOrNull?.id, 'w1');
    expect(received!.method, 'invoke');
    expect((received!.arguments as Map)['op'], 'createView');
  });

  test('the descriptor names macOS and its operations', () {
    final capabilities = createMacosWebViewAdapter().capabilities;

    expect(capabilities.platform, 'macos');
    expect(capabilities.supportedOperations, contains('createView'));
    expect(capabilities.supportsEmbedded, isTrue);
  });

  test('the descriptor lists the media, print and capture operations', () {
    final operations =
        createMacosWebViewAdapter().capabilities.supportedOperations;
    for (final operation in <String>[
      'printPage',
      'createPdf',
      'captureScreenshot',
      'saveWebArchive',
      'openWebArchive',
      'findInPage',
      'findNext',
      'findPrevious',
      'clearFind',
      'stopMediaCapture',
    ]) {
      expect(operations, contains(operation), reason: operation);
    }
  });

  test('the descriptor lists applySettings', () {
    expect(
      createMacosWebViewAdapter().capabilities.supportedOperations,
      contains('applySettings'),
    );
  });

  test('applySettings reaches the macOS channel', () async {
    final ops = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      final args = (call.arguments as Map).cast<Object?, Object?>();
      final op = args['op'] as String;
      ops.add(op);
      return op == 'createView'
          ? {'ok': true, 'value': 'w1'}
          : {'ok': true, 'value': null};
    });
    final adapter = createMacosWebViewAdapter();
    await adapter.createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: 'about:blank',
        settingsJson: '{}',
      ),
      requestId: 'create',
      context: ZfaContext.root(traceId: 'macos-test'),
    );

    final applied = await adapter.applySettings(
      ApplySettingsIntent(
        webViewId: 'w1',
        settingsJson: '{"pageZoom":2.0}',
        requestNonce: 'n',
      ),
      requestId: 'apply',
      context: ZfaContext.root(traceId: 'macos-test'),
    );

    expect(applied.isOk, isTrue, reason: '${applied.errorOrNull}');
    expect(ops, contains('applySettings'));
  });

  test(
    'a creation-only change stays unapplied in the tracked profile',
    () async {
      messenger.setMockMethodCallHandler(channel, (call) async {
        final args = (call.arguments as Map).cast<Object?, Object?>();
        return args['op'] == 'createView'
            ? {'ok': true, 'value': 'w1'}
            : {'ok': true, 'value': null};
      });
      final adapter = createMacosWebViewAdapter();
      await adapter.createView(
        CreateWebViewIntent(
          profileId: 'default',
          initialUrl: 'about:blank',
          settingsJson: '{}',
        ),
        requestId: 'create',
        context: ZfaContext.root(traceId: 'macos-test'),
      );

      Future<List<String>> ignoredByApplying() async {
        final applied = await adapter.applySettings(
          ApplySettingsIntent(
            webViewId: 'w1',
            settingsJson: '{"javaScriptEnabled":false}',
            requestNonce: 'n',
          ),
          requestId: 'apply',
          context: ZfaContext.root(traceId: 'macos-test'),
        );
        final report =
            jsonDecode(applied.valueOrNull!.settingsReportJson!) as Map;
        return (report['ignored'] as List).cast<String>();
      }

      // The host never receives a creation-only change, so the tracked profile
      // must not record it: the same request is reported ignored again.
      expect(await ignoredByApplying(), contains('javaScriptEnabled'));
      expect(await ignoredByApplying(), contains('javaScriptEnabled'));
    },
  );

  test('the descriptor lists the history and page-info operations [U42]', () {
    final capabilities = createMacosWebViewAdapter().capabilities;

    for (final operation in [
      'goToHistoryEntry',
      'readWebHistory',
      'reloadFromOrigin',
      'readPageInfo',
    ]) {
      expect(capabilities.supportedOperations, contains(operation));
    }
  });

  test('the descriptor lists the storage manager operations [A17]', () {
    final capabilities = createMacosWebViewAdapter().capabilities;

    for (final operation in [
      'listStorageOrigins',
      'readOriginStorage',
      'deleteOriginStorage',
      'deleteAllStorage',
    ]) {
      expect(capabilities.supportedOperations, contains(operation));
    }
  });

  test('the descriptor lists the auth challenge operation (spec 007)', () {
    expect(
      createMacosWebViewAdapter().capabilities.supportedOperations,
      contains('respondToAuthChallenge'),
    );
  });

  test('the descriptor lists the passkey and notification operations'
      ' (spec 011)', () {
    final capabilities = createMacosWebViewAdapter().capabilities;

    for (final operation in [
      'respondToPasskey',
      'respondToNotificationPermission',
      'showNotification',
    ]) {
      expect(capabilities.supportedOperations, contains(operation));
    }
  });

  test(
    'the four operations reach the macOS channel and decode [U43]',
    () async {
      final ops = <String>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        final args = (call.arguments as Map).cast<Object?, Object?>();
        final op = args['op'] as String;
        ops.add(op);
        return switch (op) {
          'createView' => {'ok': true, 'value': 'w1'},
          'readNavigationState' => {
            'ok': true,
            'value': {
              'url': 'https://a.test/',
              'title': 'A',
              'isLoading': false,
              'progress': 1.0,
              'canGoBack': false,
              'canGoForward': false,
            },
          },
          'readWebHistory' => {
            'ok': true,
            'value': {
              'currentIndex': 0,
              'entries': [
                {
                  'index': 0,
                  'url': 'https://a.test/',
                  'title': 'A',
                  'isCurrent': true,
                },
              ],
            },
          },
          'readPageInfo' => {
            'ok': true,
            'value': {
              'url': 'https://a.test/',
              'originalUrl': 'https://a.test/',
              'title': 'A',
              'progress': 1.0,
              'isLoading': false,
              'hasOnlySecureContent': true,
            },
          },
          _ => {'ok': true, 'value': null},
        };
      });
      final adapter = createMacosWebViewAdapter();
      await adapter.createView(
        CreateWebViewIntent(
          profileId: 'default',
          initialUrl: 'about:blank',
          settingsJson: '{}',
        ),
        requestId: 'create',
        context: ZfaContext.root(traceId: 'macos-test'),
      );

      final context = ZfaContext.root(traceId: 'macos-test');
      expect(
        (await adapter.goToHistoryEntry(
          GoToHistoryEntryIntent(webViewId: 'w1', index: 0),
          requestId: 'g',
          context: context,
        )).isOk,
        isTrue,
      );
      final history = await adapter.readWebHistory(
        ReadWebHistoryIntent(webViewId: 'w1'),
        requestId: 'h',
        context: context,
      );
      expect(
        history.valueOrNull!.entries.single.url,
        Uri.parse('https://a.test/'),
      );
      expect(
        (await adapter.reloadFromOrigin(
          ReloadFromOriginIntent(webViewId: 'w1'),
          requestId: 'o',
          context: context,
        )).isOk,
        isTrue,
      );
      final page = await adapter.readPageInfo(
        ReadPageInfoIntent(webViewId: 'w1'),
        requestId: 'p',
        context: context,
      );
      expect(page.valueOrNull!.hasOnlySecureContent, isTrue);
      expect(
        ops,
        containsAll([
          'goToHistoryEntry',
          'readWebHistory',
          'reloadFromOrigin',
          'readPageInfo',
        ]),
      );
    },
  );
}

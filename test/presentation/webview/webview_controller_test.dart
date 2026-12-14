import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';
import 'package:zuraffa_webview/src/domain/entities/page_info/page_info.dart';
import 'package:zuraffa_webview/src/domain/entities/web_history/web_history.dart';
import 'package:zuraffa_webview/src/domain/entities/web_history_entry/web_history_entry.dart';
import 'package:zuraffa_webview/src/domain/entities/settings_report/settings_report.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script/user_script.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/presentation/webview/javascript_evaluation.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('WebViewController (FR-001..FR-009)', () {
    test(
      'create forwards the configuration once and carries the handle',
      () async {
        final port = RecordingWebViewPort();

        final created = await WebViewController.create(
          port: port,
          runner: testTaskRunner(),
          initialUrl: 'https://a.test/',
          settingsJson: '{"javaScriptEnabled":true}',
        );

        final controller = created.valueOrNull!;
        expect(controller.handle.id, 'w1');
        expect(port.createCalls, 1);
        expect(port.createIntent?.initialUrl, 'https://a.test/');
        expect(port.createIntent?.profileId, 'default');
      },
    );

    test('evaluateJavaScript reaches the port once with the script', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      final result = await controller.evaluateJavaScript(script: '1+1');

      expect(result.isOk, isTrue);
      expect(port.evaluateCalls, 1);
      expect(port.evaluateIntent?.script, contains('1+1'));
      expect(port.evaluateIntent?.script, contains('await'));
      await controller.dispose();
    });

    test('evaluateJavaScript embeds the JSON arguments in the call', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      await controller.evaluateJavaScript(
        script: 'async (a, b) => a + b',
        arguments: const <Object?>[1, 'two'],
      );

      expect(port.evaluateIntent?.script, contains('[1,"two"]'));
      await controller.dispose();
    });

    test('evaluateJavaScript refuses non-JSON arguments typed', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      final result = await controller.evaluateJavaScript(
        script: '1',
        arguments: <Object?>[Object()],
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(port.evaluateCalls, 0);
      await controller.dispose();
    });

    test('evaluateJavaScript refuses oversized arguments typed', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      final result = await controller.evaluateJavaScript(
        script: '1',
        arguments: <Object?>['x' * (maxEvaluationArgumentBytes + 1)],
      );

      expect(result.errorOrNull?.code, 'webview.argumentsTooLarge');
      expect(port.evaluateCalls, 0);
      await controller.dispose();
    });

    test(
      'a cancelled context refuses every operation before the port',
      () async {
        final port = RecordingWebViewPort();
        final cancelled = ZfaContext.root(
          traceId: 'cancelled',
          cancellation: CancellationToken()..cancel(),
        );
        final created = await WebViewController.create(
          port: port,
          runner: testTaskRunner(),
          context: cancelled,
        );
        expect(created.isErr, isTrue, reason: 'create');
        final headless = await WebViewController.createHeadless(
          port: port,
          runner: testTaskRunner(),
          context: cancelled,
        );
        expect(headless.isErr, isTrue, reason: 'createHeadless');
        final browser = await WebViewController.openBrowser(
          port: port,
          runner: testTaskRunner(),
          url: 'https://a.test/',
          context: cancelled,
        );
        expect(browser.isErr, isTrue, reason: 'openBrowser');
        final controller = WebViewController(
          handle: WebViewHandle.fromTrusted(id: 'w1'),
          port: port,
          runner: testTaskRunner(),
          context: cancelled,
        );

        final results = <String, Result<Object?, AppFailure>>{
          'load': await controller.loadRequest(uri: 'https://a.test/'),
          'readState': await controller.readNavigationState(),
          'reload': await controller.reload(),
          'stop': await controller.stopLoading(),
          'back': await controller.goBack(),
          'forward': await controller.goForward(),
          'evaluate': await controller.evaluateJavaScript(script: '1'),
          'setCookie': await controller.setCookie(
            name: 'n',
            value: 'v',
            domain: 'a.test',
            path: '/',
          ),
          'readCookies': await controller.readCookies(
            url: Uri.parse('https://a.test/'),
          ),
          'deleteCookie': await controller.deleteCookie(name: 'n'),
          'writeStorage': await controller.writeStorage(
            area: 'local',
            entries: const {},
          ),
          'readStorage': await controller.readStorage(area: 'local'),
          'clearStorage': await controller.clearStorage(area: 'local'),
          'startCapture': await controller.startCapture(),
          'stopCapture': await controller.stopCapture(),
          'readCapture': await controller.readCapturedExchanges(),
          'closeBrowser': await controller.closeBrowser(),
          'applySettings': await controller.applySettings(settingsJson: '{}'),
          'clearCookies': await controller.clearCookies(),
          'addScript': await controller.addUserScript(
            UserScript.fromTrusted(
              id: 's1',
              source: 'x',
              injectionTime: const DocumentStart(),
              allowList: const [],
              blockList: const [],
            ),
          ),
          'removeScript': await controller.removeUserScript('s1'),
          'scripts': await controller.userScripts(),
          'sendBridge': await controller.sendBridgeMessage(
            handler: 'h',
            payloadJson: '{}',
          ),
          'registerBridge': await controller.registerBridgeHandler(
            handler: 'h',
            onCall: (payload) async => payload,
          ),
          'unregisterBridge': await controller.unregisterBridgeHandler(
            handler: 'h',
          ),
        };

        for (final entry in results.entries) {
          expect(entry.value.isErr, isTrue, reason: entry.key);
        }
        expect(<int>[
          port.createCalls,
          port.createHeadlessCalls,
          port.openBrowserCalls,
          port.loadCalls,
          port.readCalls,
          port.reloadCalls,
          port.stopCalls,
          port.goBackCalls,
          port.goForwardCalls,
          port.evaluateCalls,
          port.setCookieCalls,
          port.readCookiesCalls,
          port.deleteCookieCalls,
          port.writeStorageCalls,
          port.readStorageCalls,
          port.clearStorageCalls,
          port.startCaptureCalls,
          port.stopCaptureCalls,
          port.readCapturedExchangesCalls,
          port.closeBrowserCalls,
          port.clearCookiesCalls,
          port.addUserScriptCalls,
          port.removeUserScriptCalls,
          port.sendBridgeMessageCalls,
          port.registerBridgeHandlerCalls,
          port.unregisterBridgeHandlerCalls,
        ], everyElement(0));
      },
    );

    test(
      'two creates with the same configuration reach the port twice',
      () async {
        final port = RecordingWebViewPort();
        final runner = ZfaTaskRunner(
          storage: InMemoryTaskStorage(),
          ownerId: 'identity-create',
        );

        await WebViewController.create(port: port, runner: runner);
        await WebViewController.create(port: port, runner: runner);

        expect(port.createCalls, 2);
      },
    );

    test('two navigation-state reads reach the port twice', () async {
      final port = RecordingWebViewPort();
      final runner = ZfaTaskRunner(
        storage: InMemoryTaskStorage(),
        ownerId: 'identity-read',
      );
      final controller = (await WebViewController.create(
        port: port,
        runner: runner,
      )).valueOrNull!;

      await controller.readNavigationState();
      await controller.readNavigationState();

      expect(port.readCalls, 2);
    });

    test('two identical cookie writes reach the port twice', () async {
      final port = RecordingWebViewPort();
      final runner = ZfaTaskRunner(
        storage: InMemoryTaskStorage(),
        ownerId: 'identity-set',
      );
      final controller = (await WebViewController.create(
        port: port,
        runner: runner,
      )).valueOrNull!;

      for (var i = 0; i < 2; i++) {
        await controller.setCookie(
          name: 'sid',
          value: '1',
          domain: 'a.test',
          path: '/',
        );
      }

      expect(port.setCookieCalls, 2);
    });

    test('two identical storage writes reach the port twice', () async {
      final port = RecordingWebViewPort();
      final runner = ZfaTaskRunner(
        storage: InMemoryTaskStorage(),
        ownerId: 'identity-storage',
      );
      final controller = (await WebViewController.create(
        port: port,
        runner: runner,
      )).valueOrNull!;

      for (var i = 0; i < 2; i++) {
        await controller.writeStorage(area: 'local', entries: {'k': 'v'});
      }

      expect(port.writeStorageCalls, 2);
    });

    test('two identical capture starts reach the port twice', () async {
      final port = RecordingWebViewPort();
      final runner = ZfaTaskRunner(
        storage: InMemoryTaskStorage(),
        ownerId: 'identity-capture',
      );
      final controller = (await WebViewController.create(
        port: port,
        runner: runner,
      )).valueOrNull!;

      for (var i = 0; i < 2; i++) {
        await controller.startCapture();
      }

      expect(port.startCaptureCalls, 2);
    });

    test('two identical reloads reach the port twice', () async {
      final port = RecordingWebViewPort();
      final runner = ZfaTaskRunner(
        storage: InMemoryTaskStorage(),
        ownerId: 'identity-navigation',
      );
      final controller = (await WebViewController.create(
        port: port,
        runner: runner,
      )).valueOrNull!;

      await controller.reload();
      await controller.reload();

      expect(port.reloadCalls, 2);
    });

    test('two cookie reads reach the port twice', () async {
      final port = RecordingWebViewPort();
      final runner = ZfaTaskRunner(
        storage: InMemoryTaskStorage(),
        ownerId: 'identity-cookies',
      );
      final controller = (await WebViewController.create(
        port: port,
        runner: runner,
      )).valueOrNull!;

      await controller.readCookies(url: Uri.parse('https://a.test/'));
      await controller.readCookies(url: Uri.parse('https://a.test/'));

      expect(port.readCookiesCalls, 2);
    });

    test('two loads of the same URL reach the port twice', () async {
      final port = RecordingWebViewPort();
      final runner = ZfaTaskRunner(
        storage: InMemoryTaskStorage(),
        ownerId: 'identity-load',
      );
      final controller = (await WebViewController.create(
        port: port,
        runner: runner,
      )).valueOrNull!;

      await controller.loadRequest(uri: 'https://a.test/');
      await controller.loadRequest(uri: 'https://a.test/');

      expect(port.loadCalls, 2);
    });

    test('two different scripts on one view both reach the port', () async {
      final port = RecordingWebViewPort();
      final runner = ZfaTaskRunner(
        storage: InMemoryTaskStorage(),
        ownerId: 'identity',
      );
      final created = await WebViewController.create(
        port: port,
        runner: runner,
      );
      final controller = created.valueOrNull!;

      await controller.evaluateJavaScript(script: '1+1');
      await controller.evaluateJavaScript(script: '2+2');

      expect(port.evaluateCalls, 2);
    });

    test('evaluateJavaScript is refused after dispose', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;
      await controller.dispose();

      final result = await controller.evaluateJavaScript(script: '1');

      expect(result.errorOrNull?.code, 'webview.disposed');
      expect(port.evaluateCalls, 0);
    });

    test('cookie operations reach the port once each', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      final read = await controller.readCookies(
        url: Uri.parse('https://a.test/'),
      );
      final set = await controller.setCookie(
        name: 'sid',
        value: 'v1',
        domain: 'a.test',
        path: '/',
        expiresAt: DateTime.utc(2027),
      );
      final deleted = await controller.deleteCookie(
        name: 'sid',
        domain: 'a.test',
        path: '/',
      );
      final cleared = await controller.clearCookies();

      expect(read.isOk, isTrue);
      expect(set.isOk, isTrue);
      expect(deleted.isOk, isTrue);
      expect(cleared.isOk, isTrue);
      expect(port.clearCookiesCalls, 1);
      expect(port.readCookiesCalls, 1);
      expect(port.setCookieCalls, 1);
      expect(port.deleteCookieCalls, 1);
      expect(port.readCookiesIntent?.url, 'https://a.test/');
      expect(port.setCookieIntent?.name, 'sid');
      expect(port.setCookieIntent?.sameSite, 'unspecified');
      expect(port.deleteCookieIntent?.name, 'sid');
      await controller.dispose();
    });

    test('storage operations reach the port once each', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      final wrote = await controller.writeStorage(
        area: 'local',
        entries: {'k': 'v'},
      );
      final read = await controller.readStorage(area: 'local');
      final cleared = await controller.clearStorage(area: 'local');

      expect(wrote.isOk, isTrue);
      expect(read.isOk, isTrue);
      expect(cleared.isOk, isTrue);
      expect(port.writeStorageCalls, 1);
      expect(port.readStorageCalls, 1);
      expect(port.clearStorageCalls, 1);
      expect(port.writeStorageIntent?.entriesJson, '{"k":"v"}');
      expect(port.readStorageIntent?.area, 'local');
      expect(port.clearStorageIntent?.area, 'local');
      await controller.dispose();
    });

    test('bridge handler registration reaches the port once each', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      final registered = await controller.registerBridgeHandler(
        handler: 'echo',
        onCall: (payloadJson) async => payloadJson,
      );
      final unregistered = await controller.unregisterBridgeHandler(
        handler: 'echo',
      );

      expect(registered.isOk, isTrue);
      expect(unregistered.isOk, isTrue);
      expect(port.registerBridgeHandlerCalls, 1);
      expect(port.registeredBridgeHandler, 'echo');
      expect(port.unregisterBridgeHandlerCalls, 1);
      expect(port.unregisteredBridgeHandler, 'echo');
      await controller.dispose();
    });

    test(
      'openBrowser resolves a controller and closeBrowser closes it',
      () async {
        final port = RecordingWebViewPort();

        final opened = await WebViewController.openBrowser(
          port: port,
          runner: testTaskRunner(),
          url: 'https://a.test/',
        );

        expect(opened.isOk, isTrue, reason: '${opened.errorOrNull}');
        expect(port.openBrowserCalls, 1);
        expect(port.openBrowserIntent?.url, 'https://a.test/');
        final closed = await opened.valueOrNull!.closeBrowser();
        expect(closed.isOk, isTrue, reason: '${closed.errorOrNull}');
        expect(port.closeBrowserCalls, 1);
      },
    );

    test(
      'createHeadless resolves a controller over the headless use case',
      () async {
        final port = RecordingWebViewPort();

        final created = await WebViewController.createHeadless(
          port: port,
          runner: testTaskRunner(),
          maxLiveInstances: 2,
        );

        expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
        expect(port.createHeadlessCalls, 1);
        expect(port.createHeadlessIntent?.maxLiveInstances, 2);
        expect(port.createHeadlessIntent?.profileId, 'default');
        await created.valueOrNull!.dispose();
      },
    );

    test('user script operations reach the port once each', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;
      final script = UserScript.fromTrusted(
        id: 's1',
        source: 'window.x = 1;',
        injectionTime: const DocumentStart(),
        allowList: const [],
        blockList: const [],
      );

      final added = await controller.addUserScript(script);
      final listed = await controller.userScripts();
      final removed = await controller.removeUserScript('s1');

      expect(added.isOk, isTrue);
      expect(listed.isOk, isTrue);
      expect(removed.isOk, isTrue);
      expect(port.addUserScriptCalls, 1);
      expect(port.addedUserScript?.id, 's1');
      expect(port.removeUserScriptCalls, 1);
      expect(port.removedUserScript, ('w1', 's1'));
      await controller.dispose();
    });

    test('two identical headless creates reach the port twice', () async {
      final port = RecordingWebViewPort();
      final runner = ZfaTaskRunner(
        storage: InMemoryTaskStorage(),
        ownerId: 'identity-headless',
      );

      await WebViewController.createHeadless(
        port: port,
        runner: runner,
        maxLiveInstances: 2,
      );
      await WebViewController.createHeadless(
        port: port,
        runner: runner,
        maxLiveInstances: 2,
      );

      expect(port.createHeadlessCalls, 2);
    });

    test('sendBridgeMessage reaches the port once', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      final sent = await controller.sendBridgeMessage(
        handler: 'session.changed',
        payloadJson: '{"a":1}',
      );

      expect(sent.isOk, isTrue);
      expect(port.sendBridgeMessageCalls, 1);
      expect(port.sentBridgeMessage, ('w1', 'session.changed', '{"a":1}'));
      await controller.dispose();
    });

    test('settingsReport decodes the handle report', () async {
      final port = RecordingWebViewPort();
      final report = SettingsReport.fromTrusted(
        platform: 'macos',
        applied: const ['userAgent'],
        unsupported: const ['builtInZoomControls'],
        ignored: const [],
        conflicts: const [],
        effectiveJson: '{}',
      );
      final controller = WebViewController(
        handle: WebViewHandle.fromTrusted(
          id: 'w1',
          settingsReportJson: jsonEncode(report.toWire()),
        ),
        port: port,
        runner: testTaskRunner(),
        context: ZfaContext.root(traceId: 'report'),
      );

      expect(controller.settingsReport, report);

      final bare = WebViewController(
        handle: WebViewHandle.fromTrusted(id: 'w2'),
        port: port,
        runner: testTaskRunner(),
        context: ZfaContext.root(traceId: 'report'),
      );
      expect(bare.settingsReport, isNull);

      final malformed = WebViewController(
        handle: WebViewHandle.fromTrusted(id: 'w3', settingsReportJson: '[]'),
        port: port,
        runner: testTaskRunner(),
        context: ZfaContext.root(traceId: 'report'),
      );
      expect(malformed.settingsReport, isNull);

      final notJson = WebViewController(
        handle: WebViewHandle.fromTrusted(
          id: 'w4',
          settingsReportJson: 'not json',
        ),
        port: port,
        runner: testTaskRunner(),
        context: ZfaContext.root(traceId: 'report'),
      );
      expect(notJson.settingsReport, isNull);

      final rejectedMap = WebViewController(
        handle: WebViewHandle.fromTrusted(
          id: 'w5',
          settingsReportJson: '{"platform":"macos"}',
        ),
        port: port,
        runner: testTaskRunner(),
        context: ZfaContext.root(traceId: 'report'),
      );
      expect(rejectedMap.settingsReport, isNull);
    });

    test('applySettings reaches the port once', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      final applied = await controller.applySettings(
        settingsJson: '{"javaScriptEnabled":false}',
      );

      expect(applied.isOk, isTrue, reason: '${applied.errorOrNull}');
      expect(port.applySettingsCalls, 1);
      expect(
        port.applySettingsIntent?.settingsJson,
        '{"javaScriptEnabled":false}',
      );
      await controller.dispose();
    });

    test('capture operations reach the port once each', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      final started = await controller.startCapture(capacity: 10);
      final read = await controller.readCapturedExchanges();
      final stopped = await controller.stopCapture();

      expect(started.isOk, isTrue);
      expect(read.isOk, isTrue);
      expect(stopped.isOk, isTrue);
      expect(port.startCaptureCalls, 1);
      expect(port.startCaptureIntent?.capacity, 10);
      expect(port.readCapturedExchangesCalls, 1);
      expect(port.stopCaptureCalls, 1);
      await controller.dispose();
    });

    test('dispose cancels the event subscription', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;
      await controller.dispose();

      port.emit(ProgressChanged.fromTrusted(webViewId: 'w1', progress: 0.5));
      await Future<void>.delayed(Duration.zero);

      expect(controller.navigationState.value.progress, 0);
    });

    test('every operation is refused after dispose', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;
      await controller.dispose();
      final script = UserScript.fromTrusted(
        id: 's1',
        source: 'x',
        injectionTime: const DocumentStart(),
        allowList: const [],
        blockList: const [],
      );

      final results = <String, Result<Object?, AppFailure>>{
        'load': await controller.loadRequest(uri: 'https://a.test/'),
        'evaluate': await controller.evaluateJavaScript(script: '1'),
        'setCookie': await controller.setCookie(
          name: 'n',
          value: 'v',
          domain: 'a.test',
          path: '/',
        ),
        'readCookies': await controller.readCookies(
          url: Uri.parse('https://a.test/'),
        ),
        'deleteCookie': await controller.deleteCookie(name: 'n'),
        'writeStorage': await controller.writeStorage(
          area: 'local',
          entries: const {},
        ),
        'readStorage': await controller.readStorage(area: 'local'),
        'clearStorage': await controller.clearStorage(area: 'local'),
        'startCapture': await controller.startCapture(),
        'stopCapture': await controller.stopCapture(),
        'readCapture': await controller.readCapturedExchanges(),
        'addScript': await controller.addUserScript(script),
        'removeScript': await controller.removeUserScript('s1'),
        'scripts': await controller.userScripts(),
        'sendBridge': await controller.sendBridgeMessage(
          handler: 'h',
          payloadJson: '{}',
        ),
        'registerBridge': await controller.registerBridgeHandler(
          handler: 'h',
          onCall: (payload) async => payload,
        ),
        'unregisterBridge': await controller.unregisterBridgeHandler(
          handler: 'h',
        ),
        'readState': await controller.readNavigationState(),
        'reload': await controller.reload(),
        'stop': await controller.stopLoading(),
        'back': await controller.goBack(),
        'forward': await controller.goForward(),
        'closeBrowser': await controller.closeBrowser(),
        'applySettings': await controller.applySettings(settingsJson: '{}'),
        'clearCookies': await controller.clearCookies(),
      };

      for (final entry in results.entries) {
        expect(
          entry.value.errorOrNull?.code,
          'webview.disposed',
          reason: entry.key,
        );
      }
    });

    test('cookie operations are refused after dispose', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;
      await controller.dispose();

      final read = await controller.readCookies(
        url: Uri.parse('https://a.test/'),
      );

      expect(read.errorOrNull?.code, 'webview.disposed');
      expect(port.readCookiesCalls, 0);
    });

    test('an html request carries html and no uri', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      final result = await controller.loadRequest(
        uri: null,
        loadType: 'html',
        html: '<h1>x</h1>',
      );

      expect(result.isOk, isTrue);
      expect(port.loadIntent?.html, '<h1>x</h1>');
      expect(port.loadIntent?.uri, isNull);
      await controller.dispose();
    });

    test('create preserves a supplied profile id', () async {
      final port = RecordingWebViewPort();

      await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
        profileId: 'work',
      );

      expect(port.createIntent?.profileId, 'work');
    });

    test(
      'create propagates a typed failure and returns no controller',
      () async {
        final port = RecordingWebViewPort(
          createResult: Result.err(
            AppFailure.conflict(
              message: 'cap',
              code: 'webview.capacityExceeded',
            ),
          ),
        );

        final created = await WebViewController.create(
          port: port,
          runner: testTaskRunner(),
        );

        expect(created.isErr, isTrue);
        expect(created.errorOrNull?.code, 'webview.capacityExceeded');
      },
    );

    test('back and forward dispatch only when history allows', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      await controller.goBack();
      await controller.goForward();
      expect(port.goBackCalls, 0);
      expect(port.goForwardCalls, 0);

      port.emit(
        NavigationStateChanged.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://a.test/'),
          title: null,
          progress: 1,
          canGoBack: true,
          canGoForward: true,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      await controller.goBack();
      await controller.goForward();

      expect(port.goBackCalls, 1);
      expect(port.goForwardCalls, 1);
      await controller.dispose();
    });

    test('navigation methods reach the port once each', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      port.emit(
        NavigationStateChanged.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://a.test/'),
          title: null,
          progress: 1,
          canGoBack: true,
          canGoForward: true,
        ),
      );
      await Future<void>.delayed(Duration.zero);

      await controller.loadRequest(uri: 'https://b.test/');
      await controller.reload();
      await controller.stopLoading();
      await controller.goBack();
      await controller.goForward();
      final read = await controller.readNavigationState();

      expect(port.loadCalls, 1);
      expect(port.loadIntent?.uri, 'https://b.test/');
      expect(port.reloadCalls, 1);
      expect(port.stopCalls, 1);
      expect(port.goBackCalls, 1);
      expect(port.goForwardCalls, 1);
      expect(port.readCalls, 1);
      expect(read.isOk, isTrue);
    });

    test(
      'dispose forwards once, is idempotent, and later calls are typed',
      () async {
        final port = RecordingWebViewPort();
        final controller = (await WebViewController.create(
          port: port,
          runner: testTaskRunner(),
        )).valueOrNull!;

        final first = await controller.dispose();
        final second = await controller.dispose();
        final read = await controller.readNavigationState();

        expect(first.isOk, isTrue);
        expect(second.isOk, isTrue);
        expect(port.disposeCalls, 1);
        expect(port.readCalls, 0);
        expect(read.isErr, isTrue);
        expect(read.errorOrNull?.code, 'webview.disposed');
      },
    );
  });

  group('WebViewController history and page info (FR-001..FR-006)', () {
    Future<WebViewController> live(RecordingWebViewPort port) async =>
        (await WebViewController.create(
          port: port,
          runner: testTaskRunner(),
        )).valueOrNull!;

    WebHistory threeEntries() => WebHistory.fromTrusted(
      currentIndex: 0,
      entries: [
        WebHistoryEntry.fromTrusted(
          index: 0,
          url: Uri.parse('https://a.test/'),
          title: 'A',
          isCurrent: true,
        ),
        WebHistoryEntry.fromTrusted(
          index: 1,
          url: Uri.parse('https://b.test/'),
          title: 'B',
          isCurrent: false,
        ),
        WebHistoryEntry.fromTrusted(
          index: 2,
          url: Uri.parse('https://c.test/'),
          title: 'C',
          isCurrent: false,
        ),
      ],
    );

    test(
      'goToHistoryEntry reads history then sends the index once [A1] [U35]',
      () async {
        final port = RecordingWebViewPort()
          ..readWebHistoryResult = Result.ok(threeEntries());
        final controller = await live(port);

        final result = await controller.goToHistoryEntry(1);

        expect(result.isOk, isTrue);
        expect(port.readWebHistoryCalls, 1);
        expect(port.goToHistoryEntryCalls, 1);
        expect(port.goToHistoryEntryIntent?.index, 1);
        await controller.dispose();
      },
    );

    test('goToHistoryEntry refuses an out-of-range or negative index before the port [A4] [U36]', () async {
      final port = RecordingWebViewPort()
        ..readWebHistoryResult = Result.ok(threeEntries());
      final controller = await live(port);

      for (final index in [7, -1]) {
        final result = await controller.goToHistoryEntry(index);
        expect(result.errorOrNull?.code, 'webview.invalidRequest');
      }

      expect(port.goToHistoryEntryCalls, 0);
      await controller.dispose();
    });

    test('goToHistoryEntry on an empty history is refused [U37]', () async {
      final port = RecordingWebViewPort();
      final controller = await live(port);

      final result = await controller.goToHistoryEntry(0);

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(port.goToHistoryEntryCalls, 0);
      await controller.dispose();
    });

    test('readWebHistory returns the list and caches it [A2] [U38]', () async {
      final port = RecordingWebViewPort()
        ..readWebHistoryResult = Result.ok(threeEntries());
      final controller = await live(port);

      final read = await controller.readWebHistory();

      expect(read.valueOrNull, equals(threeEntries()));
      await controller.goToHistoryEntry(2);
      expect(port.readWebHistoryCalls, 1);
      await controller.dispose();
    });

    test('HistoryChanged invalidates the cached history [A2] [U41]', () async {
      final port = RecordingWebViewPort()
        ..readWebHistoryResult = Result.ok(threeEntries());
      final controller = await live(port);

      await controller.readWebHistory();
      port.emit(
        HistoryChanged.fromTrusted(
          webViewId: 'w1',
          canGoBack: true,
          canGoForward: false,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      await controller.goToHistoryEntry(1);

      expect(port.readWebHistoryCalls, 2);
      await controller.dispose();
    });

    test(
      'a successful goToHistoryEntry invalidates the cache [A2] [U42]',
      () async {
        final port = RecordingWebViewPort()
          ..readWebHistoryResult = Result.ok(threeEntries());
        final controller = await live(port);

        await controller.readWebHistory();
        await controller.goToHistoryEntry(1);
        await controller.goToHistoryEntry(1);

        expect(port.readWebHistoryCalls, 2);
        await controller.dispose();
      },
    );

    test('reloadFromOrigin dispatches once [A3] [U39]', () async {
      final port = RecordingWebViewPort();
      final controller = await live(port);

      final result = await controller.reloadFromOrigin();

      expect(result.isOk, isTrue);
      expect(port.reloadFromOriginCalls, 1);
      expect(port.reloadCalls, 0);
      await controller.dispose();
    });

    test(
      'readPageInfo reports the atomic snapshot [A6] [A7] [A8] [U40]',
      () async {
        final port = RecordingWebViewPort()
          ..readPageInfoResult = Result.ok(
            PageInfo.fromTrusted(
              url: Uri.parse('https://a.test/after'),
              originalUrl: Uri.parse('https://a.test/before'),
              title: 'After',
              progress: 0.5,
              isLoading: true,
              hasOnlySecureContent: false,
            ),
          );
        final controller = await live(port);

        final page = (await controller.readPageInfo()).valueOrNull!;

        expect(page.url, Uri.parse('https://a.test/after'));
        expect(page.originalUrl, Uri.parse('https://a.test/before'));
        expect(page.url, isNot(equals(page.originalUrl)));
        expect(page.title, 'After');
        expect(page.progress, 0.5);
        expect(page.isLoading, isTrue);
        expect(page.hasOnlySecureContent, isFalse);
        await controller.dispose();
      },
    );

    test('readPageInfo defaults for a page that never loaded [A9]', () async {
      final port = RecordingWebViewPort();
      final controller = await live(port);

      final page = (await controller.readPageInfo()).valueOrNull!;

      expect(page.url, isNull);
      expect(page.title, isNull);
      expect(page.progress, 0);
      expect(page.hasOnlySecureContent, isFalse);
      await controller.dispose();
    });

    test(
      'all four operations refuse after disposal [A5] [A10] [U41]',
      () async {
        final port = RecordingWebViewPort();
        final controller = await live(port);
        await controller.dispose();

        for (final result in <Result<Object?, AppFailure>>[
          await controller.goToHistoryEntry(0),
          await controller.readWebHistory(),
          await controller.reloadFromOrigin(),
          await controller.readPageInfo(),
        ]) {
          expect(result.errorOrNull?.code, 'webview.disposed');
        }
        expect(port.goToHistoryEntryCalls, 0);
        expect(port.reloadFromOriginCalls, 0);
      },
    );
  });
}

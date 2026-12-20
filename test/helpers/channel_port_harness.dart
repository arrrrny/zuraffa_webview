import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';

import 'platform_port_contract.dart';
import 'settings_wire_fixtures.dart';

/// A [PortHarness] for an adapter that talks over one [MethodChannel].
///
/// The mock native side answers the envelope operations the shared contract
/// exercises, and [emit] pushes an engine event back over the same channel so
/// the contract can observe event forwarding and post-dispose silence.
final class ChannelPortHarness implements PortHarness {
  ChannelPortHarness({
    required String channelName,
    required WebViewPlatformPort Function() create,
    this.viewId = 'w1',
  }) : _channel = MethodChannel(channelName) {
    TestWidgetsFlutterBinding.ensureInitialized();
    _messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    _messenger.setMockMethodCallHandler(_channel, _answer);
    _port = create();
  }

  final String viewId;
  final MethodChannel _channel;
  late final TestDefaultBinaryMessenger _messenger;
  late final WebViewPlatformPort _port;
  int _platformCalls = 0;

  @override
  int? get platformCalls => _platformCalls;

  Future<Object?> _answer(MethodCall call) async {
    _platformCalls++;
    final args = (call.arguments as Map).cast<String, Object?>();
    return switch (args['op']) {
      'createView' => {'ok': true, 'value': viewId},
      'readNavigationState' => {
        'ok': true,
        'value': {
          'url': 'https://a.test/',
          'title': 'A',
          'progress': 1.0,
          'isLoading': false,
          'canGoBack': false,
          'canGoForward': false,
        },
      },
      'startWebAuthSession' => {
        'ok': true,
        'value': {'cancelled': false, 'callbackUrl': 'app://callback?code=abc'},
      },
      'printPage' => {
        'ok': true,
        'value': {'id': 'print-1', 'name': 'job', 'state': 'completed'},
      },
      'createPdf' => {
        'ok': true,
        'value': {
          'bytes': base64Encode(utf8.encode('%PDF-1.4 zuraffa')),
          'pageCount': 2,
        },
      },
      'findInPage' || 'findNext' || 'findPrevious' || 'clearFind' => {
        'ok': true,
        'value': {'query': 'needle', 'matchCount': 3, 'activeIndex': 1},
      },
      'createMessageChannel' => {'ok': true, 'value': 'channel-1'},
      'takeDroppedFiles' => {
        'ok': true,
        'value': [
          {'path': '/tmp/a.txt', 'mimeType': 'text/plain'},
          {'path': '/tmp/b.pdf', 'mimeType': 'application/pdf'},
          {'path': '', 'mimeType': 'application/octet-stream'},
          'not-a-map',
        ],
      },
      'setProxy' || 'readProxy' => {
        'ok': true,
        'value': {
          'host': 'proxy.test',
          'port': 3128,
          'bypassList': ['a.test'],
        },
      },
      'clearProxy' => {
        'ok': true,
        'value': {'bypassList': <String>[]},
      },
      'sweepOrphanedStores' => {
        'ok': true,
        'value': {
          'sweptCount': 1,
          'removedIdentifiers': ['store-orphan'],
        },
      },
      'storeCredentials' || 'readCredentials' || 'deleteCredentials' => {
        'ok': true,
        'value': {
          'host': 'a.test',
          'realm': 'realm',
          'username': 'user',
          'password': 'secret',
        },
      },
      'startLocalhostServer' => {
        'ok': true,
        'value': {'root': '/tmp', 'port': 8080, 'running': true},
      },
      'stopLocalhostServer' => {
        'ok': true,
        'value': {'root': '/tmp', 'port': 0, 'running': false},
      },
      'listServiceWorkers' => {
        'ok': true,
        'value': [
          {
            'scope': 'https://a.test/',
            'state': 'registered',
            'origin': 'https://a.test',
          },
        ],
      },
      'unregisterServiceWorker' => {'ok': true, 'value': <Object?>[]},
      'configureTracing' || 'startTracing' || 'stopTracing' => {
        'ok': true,
        'value': {
          'categories': ['webview'],
          'destination': null,
        },
      },
      'listPrintJobs' => {
        'ok': true,
        'value': [
          {'id': 'print-1', 'name': 'Job', 'state': 'pending'},
        ],
      },
      'cancelPrintJob' => {'ok': true, 'value': <Object?>[]},
      'saveWebArchive' => {
        'ok': true,
        'value': {
          'bytes': base64Encode(utf8.encode('%WebArchive')),
          'mimeType': 'application/x-webarchive',
        },
      },
      'openWebArchive' => {'ok': true, 'value': null},
      'readEffectiveSettings' => {
        'ok': true,
        'value': {
          'settings': requiredSettingsWire(),
          'report': settingsReportWire(applied: ['javaScriptEnabled']),
        },
      },
      'stopMediaCapture' => {
        'ok': true,
        'value': {'camera': true, 'microphone': false},
      },
      _ => {'ok': true, 'value': null},
    };
  }

  @override
  WebViewPlatformPort get port => _port;

  @override
  void emit(WebViewEvent event) {
    final (type, webViewId, payload) = switch (event) {
      Created(:final webViewId) => (
        'created',
        webViewId,
        const <String, Object?>{},
      ),
      ProgressChanged(:final webViewId, :final progress) => (
        'progressChanged',
        webViewId,
        <String, Object?>{'progress': progress},
      ),
      Disposed(:final webViewId) => (
        'disposed',
        webViewId,
        const <String, Object?>{},
      ),
      PasskeyRequested(:final webViewId, :final request) => (
        'passkeyRequested',
        webViewId,
        <String, Object?>{
          'requestId': request.requestId,
          'kind': request.kind,
          'relyingParty': request.relyingParty,
          'challenge': request.challenge,
          'userJson': request.userJson,
          'optionsJson': request.optionsJson,
        },
      ),
      NotificationPermissionRequested(:final webViewId, :final requestId) => (
        'notificationPermissionRequested',
        webViewId,
        <String, Object?>{'requestId': requestId},
      ),
      _ => throw ArgumentError.value(
        event,
        'event',
        'not emitted by this harness',
      ),
    };
    unawaited(
      _messenger.handlePlatformMessage(
        _channel.name,
        const StandardMethodCodec().encodeMethodCall(
          MethodCall('event', {
            'webViewId': webViewId,
            'type': type,
            'payload': payload,
          }),
        ),
        (_) {},
      ),
    );
  }

  @override
  Future<void> close() async {
    _messenger.setMockMethodCallHandler(_channel, null);
  }
}

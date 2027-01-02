// ignore_for_file: avoid_print

import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa/zuraffa.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

import 'support/fake_host.dart';
import 'support/fake_port.dart';

const int _totalRequirements = 20;
int _passedRequirements = 0;

void _pass(String id, String title) {
  _passedRequirements++;
  print('[PASS] $id: $title');
}

/// A deterministic in-memory [SessionService] for the portable-session probe.
final class _MapSessionService implements SessionService {
  _MapSessionService([Map<String, Object?>? entries])
    : entries = entries ?? <String, Object?>{};

  final Map<String, Object?> entries;

  @override
  Object? read(String key) => entries[key];

  @override
  void write(String key, Object? value) => entries[key] = value;

  @override
  void clear() => entries.clear();
}

/// A deterministic [AssetBundle] so `AssetInjection` resolves offline.
final class _MemoryAssetBundle extends CachingAssetBundle {
  final Map<String, String> assets = <String, String>{
    'packages/zuraffa_webview/asset.js': 'asset-content',
  };

  @override
  Future<ByteData> load(String key) async {
    final value = assets[key];
    if (value == null) throw FlutterError('Unable to load asset: $key');
    return ByteData.sublistView(Uint8List.fromList(utf8.encode(value)));
  }
}

CapturedExchange _exchange(
  String id, {
  String? body,
  String? contentType = 'text/plain',
}) => CapturedExchange.fromTrusted(
  id: id,
  webViewId: 'w1',
  requestUri: Uri.parse('https://example.test/$id'),
  method: 'GET',
  requestHeaders: const <String, String>{},
  statusCode: 200,
  responseHeaders: const <String, String>{},
  contentType: contentType,
  sizeBytes: body == null ? 0 : utf8.encode(body).length,
  startedAt: DateTime.utc(2026),
  durationMs: 1,
  body: body,
  redactedFields: const <String>[],
);

Cookie _cookie(
  String name, {
  String value = 'v1',
  String domain = 'example.com',
  String path = '/',
  DateTime? expiresAt,
}) => Cookie.fromTrusted(
  name: name,
  value: value,
  domain: domain,
  path: path,
  expiresAt: expiresAt,
  secure: false,
  httpOnly: false,
  sameSite: const UnspecifiedPolicy(),
);

void _unionRoundTrip<T extends Object>({
  required String family,
  required List<T> leaves,
  required String? Function(Object?) typeNameOf,
  required Map<String, Object?>? Function(Object?) encodeWire,
  required T? Function(String, Map<String, Object?>) decodeWire,
  required String Function(T) switchAll,
  required Object Function(T) morphAll,
}) {
  final seen = <Type>{};
  for (final leaf in leaves) {
    seen.add(leaf.runtimeType);
    final name = typeNameOf(leaf);
    expect(
      name,
      isNotNull,
      reason: '$family has no wire type name for ${leaf.runtimeType}',
    );
    final wire = encodeWire(leaf);
    expect(
      wire,
      isNotNull,
      reason: '$family has no wire encoding for ${leaf.runtimeType}',
    );
    expect(
      jsonDecode(jsonEncode(wire)),
      wire,
      reason: '$family wire is not JSON-encodable for ${leaf.runtimeType}',
    );
    final decoded = decodeWire(name!, wire!);
    expect(
      decoded.runtimeType,
      leaf.runtimeType,
      reason: '$family wire lost the discriminator for ${leaf.runtimeType}',
    );
    expect(
      decoded,
      leaf,
      reason: '$family wire round-trip changed ${leaf.runtimeType}',
    );
    expect(
      switchAll(leaf),
      leaf.runtimeType.toString(),
      reason: '$family WhenE hit the wrong branch for ${leaf.runtimeType}',
    );
    final morphed = morphAll(leaf);
    expect(
      morphed,
      isA<T>(),
      reason: '$family morphing left the union for ${leaf.runtimeType}',
    );
  }
  expect(seen, hasLength(leaves.length), reason: '$family duplicate leaves');
}

void _expectEntityRoundTrip<T extends Object>(
  String label,
  T value,
  Map<String, Object?> wire,
  Object? Function(Map<String, Object?>) decode,
) {
  final jsonWire = jsonDecode(jsonEncode(wire)) as Map<String, Object?>;
  expect(jsonWire, wire, reason: '$label: wire is not JSON-encodable');
  expect(decode(jsonWire), value, reason: '$label: wire round-trip drifted');
}

void _expectCodecRoundTrip<T extends Object>({
  required String label,
  required T value,
  required String? Function(Object?) typeNameOf,
  required Map<String, Object?>? Function(Object?) encodeWire,
  required T? Function(String, Map<String, Object?>) decodeWire,
}) {
  final name = typeNameOf(value);
  expect(name, isNotNull, reason: '$label: missing wire type name');
  final wire = encodeWire(value);
  expect(wire, isNotNull, reason: '$label: missing wire encoding');
  expect(
    jsonDecode(jsonEncode(wire)),
    wire,
    reason: '$label: wire is not JSON-encodable',
  );
  final decoded = decodeWire(name!, wire!);
  expect(
    decoded.runtimeType,
    value.runtimeType,
    reason: '$label: wire lost the discriminator',
  );
  expect(decoded, value, reason: '$label: wire round-trip drifted');
}

Widget _app(Widget home) => MaterialApp(home: home);

Future<void> _pumpFrames(WidgetTester tester, {int frames = 8}) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 10));
  }
}

KeyDownEvent _downKey(
  LogicalKeyboardKey key, {
  PhysicalKeyboardKey? physical,
  String? character,
}) => KeyDownEvent(
  physicalKey: physical ?? PhysicalKeyboardKey.keyA,
  logicalKey: key,
  character: character,
  timeStamp: Duration.zero,
);

KeyUpEvent _upKey(LogicalKeyboardKey key) => KeyUpEvent(
  physicalKey: PhysicalKeyboardKey.keyA,
  logicalKey: key,
  timeStamp: Duration.zero,
);

final class _NavigationProbe extends StatefulWidget {
  const _NavigationProbe(this.controller);

  final WebViewController controller;

  @override
  State<_NavigationProbe> createState() => _NavigationProbeState();
}

final class _NavigationProbeState extends State<_NavigationProbe> {
  ZfaEffect? _effect;
  bool _ready = false;
  String _title = '';
  String _url = '';
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _bind();
    _ready = true;
  }

  void _bind() {
    _effect = ZfaEffect(this, _onState);
  }

  void _onState() {
    final state = widget.controller.navigationState.value;
    _title = state.title ?? '-';
    _url = state.url?.toString() ?? '-';
    _loading = state.isLoading;
    if (_ready && mounted) setState(() {});
  }

  @override
  void didUpdateWidget(_NavigationProbe oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.controller, widget.controller)) {
      _effect?.dispose();
      _bind();
    }
  }

  @override
  void dispose() {
    _effect?.dispose();
    _effect = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Text('probe:$_title|$_url|$_loading');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDownAll(() {
    print(
      '[WORKAROUND arrrrny/zuraffa_webview#287] offline fakes import '
      'non-exported src/ types — .workarounds/zuraffa-webview-287/workaround.md',
    );
    if (_passedRequirements == _totalRequirements) {
      print('ALL CHECKS PASSED');
    }
  });

  test('REQ-01: WebViewModule registers cleanly offline', () async {
    final port = FakeWebViewPlatform();
    final module = WebViewModule(port: port);

    expect(module, isA<ZfaModule>());
    expect(module.id, 'zuraffa_webview');
    expect(module.dependsOn, isEmpty);
    expect(module.isStarted, isFalse);

    final result = await ZuraffaBootstrap.run(
      descriptors: const [],
      modules: <ZfaModule>[module],
      persistence: const InMemoryPersistenceDescriptor(),
    );
    expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
    final bootstrap = result.valueOrNull!;
    expect(module.isStarted, isTrue);
    module.register(bootstrap);
    expect(bootstrap.failureClassifier, isNotNull);
    expect(bootstrap.container.registry.typeNames, contains('WebViewHandle'));
    expect(
      bootstrap.container.reactionBus.reactions.map(
        (reaction) => reaction.reactionId,
      ),
      contains('webview.dispose.cleanup'),
    );

    expect((await module.start(ZfaContext.root())).isOk, isTrue);
    final startedAgain = await module.start(ZfaContext.root());
    expect(startedAgain.isOk, isTrue);
    expect(module.registeredIntentNames, isNotEmpty);
    expect(module.registeredIntentNames, contains('CreateWebViewIntent'));

    await module.stop();
    expect(module.isStarted, isFalse);
    await port.close();

    _pass('REQ-01', 'DI module registration');
  });

  test('REQ-02: platform adapter factories and channel constants', () async {
    final channelNames = <String>[
      androidWebViewChannelName,
      iosWebViewChannelName,
      linuxWebViewChannelName,
      macosWebViewChannelName,
    ];
    expect(channelNames, everyElement(isNotEmpty));
    expect(channelNames.toSet().length, channelNames.length);
    expect(androidWebViewChannelName, 'dev.zuraffa.webview/android');

    final capabilities = <PlatformCapabilities>[
      androidWebViewCapabilities(),
      iosWebViewCapabilities(),
      linuxWebViewCapabilities(),
      windowsWebViewCapabilities(),
      macosWebViewCapabilities(),
    ];
    expect(capabilities.map((entry) => entry.platform).toList(), <String>[
      'android',
      'ios',
      'linux',
      'windows',
      'macos',
    ]);
    for (final entry in capabilities) {
      expect(entry.supportedOperations, isNotEmpty);
      expect(entry.supportsBrowser, isTrue);
    }
    expect(androidWebViewCapabilities().supportsHeadless, isTrue);
    expect(windowsWebViewCapabilities().supportsHeadless, isFalse);
    expect(linuxWebViewCapabilities().supportsEmbedded, isFalse);

    final adapters = <WebViewPlatformPort>[
      createAndroidWebViewAdapter(),
      createIosWebViewAdapter(),
      createLinuxWebViewAdapter(),
      createWindowsWebViewAdapter(),
      createMacosWebViewAdapter(),
    ];
    for (final adapter in adapters) {
      expect(adapter, isA<WebViewPlatformPort>());
      expect(adapter, isA<HostWebViewAdapter>());
      expect(adapter.capabilities.supportedOperations, isNotEmpty);
    }

    final original = debugDefaultTargetPlatformOverride;
    addTearDown(() => debugDefaultTargetPlatformOverride = original);

    final expectedPlatforms = <TargetPlatform, String>{
      TargetPlatform.android: 'android',
      TargetPlatform.iOS: 'ios',
      TargetPlatform.linux: 'linux',
      TargetPlatform.windows: 'windows',
      TargetPlatform.macOS: 'macos',
    };
    for (final entry in expectedPlatforms.entries) {
      debugDefaultTargetPlatformOverride = entry.key;
      final resolved = resolveWebViewAdapterForPlatform();
      expect(
        resolved.isOk,
        isTrue,
        reason: '${entry.key}: ${resolved.errorOrNull}',
      );
      expect(resolved.valueOrNull!.platform, entry.value);
      expect(createWebViewAdapterForPlatform(), isNotNull);
    }

    debugDefaultTargetPlatformOverride = TargetPlatform.fuchsia;
    expect(createWebViewAdapterForPlatform(), isNull);
    final unsupported = resolveWebViewAdapterForPlatform();
    expect(unsupported.isErr, isTrue);
    expect(unsupported.errorOrNull!.code, 'webview.unsupported');

    debugDefaultTargetPlatformOverride = original;
    _pass('REQ-02', 'Platform adapter factories and channel constants');
  });

  test(
    'REQ-03: events, bridge, capture, result mapping and redaction',
    () async {
      final source = StreamController<WebViewEvent>();
      final events = WebViewEventStream(source.stream);
      final seen = <WebViewEvent>[];
      final subscription = events.stream.listen(seen.add);
      events.inject(Created.fromTrusted(webViewId: 'w1'));
      events.inject(
        LoadStarted.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://example.test/'),
        ),
      );
      events.inject(
        LoadStopped.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://example.test/'),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(seen.map((event) => event.runtimeType.toString()).toList(), [
        'Created',
        'LoadStarted',
        'LoadStopped',
      ]);
      expect(
        WebViewEventStream.rankOf(Created.fromTrusted(webViewId: 'w1')),
        0,
      );
      expect(
        WebViewEventStream.rankOf(Disposed.fromTrusted(webViewId: 'w1')),
        2,
      );
      expect(
        WebViewEventStream.rankOf(
          LoadStarted.fromTrusted(webViewId: 'w1', url: Uri()),
        ),
        1,
      );
      events.inject(Disposed.fromTrusted(webViewId: 'w1'));
      await Future<void>.delayed(Duration.zero);
      expect(seen.length, 4);
      await subscription.cancel();
      await events.dispose();
      expect(events.isDisposed, isTrue);
      await source.close();

      final protocol = BridgeProtocol(
        allowedOrigins: const ['https://a.test', 'https://*.sub.test'],
        maxPayloadBytes: 1024,
        replyTimeout: const Duration(seconds: 1),
      );
      expect(protocol.isEnabled, isTrue);
      expect(
        protocol
            .registerHandler('geo.lookup', (message) async => '{"found":true}')
            .isOk,
        isTrue,
      );
      final request = BridgeMessage.fromTrusted(
        id: 'm1',
        handler: 'geo.lookup',
        origin: 'https://a.test',
        payloadJson: '{"city":"Izmir"}',
        direction: const PageToApp(),
        replyTo: null,
        errorCode: null,
      );
      final reply = await protocol.handlePageRequest(request);
      expect(reply.valueOrNull, '{"found":true}');
      expect(
        (await protocol.handlePageRequest(
          request.copyWith(origin: 'https://evil.test'),
        )).errorOrNull!.code,
        'webview.bridgeOriginDenied',
      );
      expect(
        (await protocol.handlePageRequest(
          request.copyWith(payloadJson: 'not-json'),
        )).errorOrNull!.code,
        'webview.invalidRequest',
      );
      expect(
        protocol
            .registerHandler('geo.lookup', (message) async => '{}')
            .errorOrNull!
            .code,
        'webview.bridgeHandlerExists',
      );
      expect(
        (await protocol.handlePageRequest(request.copyWith(handler: 'missing')))
            .errorOrNull!
            .code,
        'webview.bridgeHandlerGone',
      );
      final wildcard = await protocol.handlePageRequest(
        request.copyWith(origin: 'https://x.sub.test', id: 'm2'),
      );
      expect(wildcard.isOk, isTrue);

      final pending = protocol.sendToPage(
        handler: 'page.event',
        payloadJson: '{"a":1}',
      );
      protocol.completePageReply(
        replyTo: pending.id,
        payloadJson: '{"ack":true}',
      );
      expect((await pending.reply).valueOrNull, '{"ack":true}');
      final expired = protocol.sendToPage(
        handler: 'page.event',
        payloadJson: '{"a":1}',
      );
      protocol.expire(expired.id);
      expect((await expired.reply).errorOrNull!.code, 'webview.timeout');
      expect(protocol.unregisterHandler('geo.lookup').isOk, isTrue);
      protocol.dispose();
      expect(protocol.isEnabled, isFalse);

      final tiny = BridgeProtocol(
        allowedOrigins: const ['*'],
        maxPayloadBytes: 4,
      );
      final oversized = await tiny.handlePageRequest(request);
      expect(oversized.errorOrNull!.code, 'webview.resultTooLarge');
      tiny.dispose();

      final host = FakeContentHost();
      final runtimeProtocol = BridgeProtocol(
        allowedOrigins: const ['https://a.test'],
      );
      runtimeProtocol.registerHandler(
        'geo.lookup',
        (message) async => '{"found":true}',
      );
      final runtime = BridgeRuntime(
        host: host,
        webViewId: 'w1',
        protocol: runtimeProtocol,
      )..attach();
      host.emit(
        BridgeMessageReceived.fromTrusted(
          webViewId: 'w1',
          messageId: 'm1',
          handler: 'geo.lookup',
          payloadJson: '{"city":"Izmir"}',
          origin: 'https://a.test',
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(host.bridgeMessages, hasLength(1));
      expect(host.bridgeMessages.single.$2, 'geo.lookup');
      expect(host.bridgeMessages.single.$3, contains('"replyTo":"m1"'));
      await runtime.dispose();
      await host.close();

      final buffer = CaptureBuffer(capacity: 2, bodyByteLimit: 8);
      buffer.add(_exchange('e1', body: 'small'));
      buffer.add(_exchange('e2', body: '0123456789'));
      expect(buffer.length, 2);
      expect(buffer.body('e2').valueOrNull, isNull);
      buffer.add(_exchange('e3'));
      expect(buffer.read().map((exchange) => exchange.id).toList(), [
        'e3',
        'e2',
      ]);
      expect(
        buffer.body('e1').errorOrNull!.code,
        'webview.captureEntryNotFound',
      );
      buffer.clear();
      expect(buffer.length, 0);

      final recorder = CaptureRecorder(buffer: CaptureBuffer(capacity: 4));
      final recorded = recorder.record(
        id: 'r1',
        webViewId: 'w1',
        requestUri: Uri.parse('https://example.test/?token=secret&ok=1'),
        method: 'GET',
        requestHeaders: const {
          'authorization': 'Bearer abc',
          'accept': 'application/json',
        },
        startedAt: DateTime.utc(2026),
        durationMs: 5,
        statusCode: 200,
        responseHeaders: const {'set-cookie': 'sid=1'},
        contentType: 'text/plain',
        sizeBytes: 20,
        body: 'password=hunter2',
      );
      expect(recorded.requestHeaders['authorization'], SecretRedactor.marker);
      expect(recorded.body, 'password=${SecretRedactor.marker}');
      expect(
        recorded.requestUri.queryParameters['token'],
        SecretRedactor.marker,
      );
      expect(recorded.responseHeaders['set-cookie'], SecretRedactor.marker);
      expect(
        recorded.redactedFields,
        containsAll(<String>['authorization', 'token', 'body', 'set-cookie']),
      );
      expect(recorder.read(limit: 1).single.id, 'r1');

      final session = CaptureSession(webViewId: 'w1', capacity: 2);
      expect(session.isActive, isFalse);
      expect(
        session.record(
          id: 's0',
          requestUri: Uri.parse('https://example.test/'),
          method: 'GET',
          requestHeaders: const {},
          startedAt: DateTime.utc(2026),
          durationMs: 1,
        ),
        isNull,
      );
      session.start();
      expect(session.isActive, isTrue);
      final sessionExchange = session.record(
        id: 's1',
        requestUri: Uri.parse('https://example.test/'),
        method: 'GET',
        requestHeaders: const {},
        startedAt: DateTime.utc(2026),
        durationMs: 1,
        body: 'ok',
      );
      expect(sessionExchange, isNotNull);
      expect(session.read().single.id, 's1');
      session.stop();
      expect(session.isActive, isFalse);
      expect(session.read(), isEmpty);

      expect(mapJavaScriptResult(null), isA<JavaScriptNull>());
      expect(mapJavaScriptResult('x'), isA<JavaScriptString>());
      expect(mapJavaScriptResult(1), isA<JavaScriptNumber>());
      expect(mapJavaScriptResult(true), isA<JavaScriptBoolean>());
      expect(mapJavaScriptResult([1, 2]), isA<JavaScriptList>());
      expect(
        (mapJavaScriptResult([1, 2]) as JavaScriptList).valuesJson,
        '[1,2]',
      );
      expect(mapJavaScriptResult({'a': true}), isA<JavaScriptMap>());
      expect(
        (mapJavaScriptResult({'a': true}) as JavaScriptMap).valueJson,
        '{"a":true}',
      );
      final exception = mapJavaScriptResult({
        '__zuraffaException': true,
        'message': 'boom',
        'stack': 'trace',
      });
      expect(exception, isA<JavaScriptException>());
      expect((exception as JavaScriptException).message, 'boom');
      expect(mapJavaScriptResult(Object()), isA<JavaScriptException>());

      const redactor = SecretRedactor();
      expect(
        redactor.redactHeaders({
          'Authorization': 'Bearer abc',
          'X-Api-Key': 'key',
          'Accept': 'application/json',
          'X-Trace': 'ghp_${'a' * 24}',
        }),
        {
          'Authorization': SecretRedactor.marker,
          'X-Api-Key': SecretRedactor.marker,
          'Accept': 'application/json',
          'X-Trace': SecretRedactor.marker,
        },
      );
      final redactedUri = redactor.redactUrl(
        Uri.parse('https://user:pass@example.test/path?token=abc&ok=1#sid=2'),
      );
      expect(redactedUri.userInfo, Uri.encodeComponent(SecretRedactor.marker));
      expect(redactedUri.queryParameters['token'], SecretRedactor.marker);
      expect(redactedUri.queryParameters['ok'], '1');
      expect(
        redactedUri.fragment,
        contains(Uri.encodeComponent(SecretRedactor.marker)),
      );
      expect(
        redactor.redactText('Bearer abcdef'),
        'Bearer ${SecretRedactor.marker}',
      );

      _pass('REQ-03', 'Data runtime: events, bridge, capture and redaction');
    },
  );

  test('REQ-04: cookies, pool, interception, sessions, print jobs', () async {
    final jar = CookieJar();
    jar.store(_cookie('sid', path: '/'));
    jar.store(_cookie('account', path: '/account'));
    jar.store(_cookie('expired', expiresAt: DateTime.utc(2025)));
    jar.store(_cookie('other', domain: 'evil.test'));
    final now = DateTime.utc(2026, 1, 1);
    final matches = jar.cookiesFor(
      Uri.parse('https://sub.example.com/account/settings'),
      now: now,
    );
    expect(matches.map((cookie) => cookie.name).toList(), ['account', 'sid']);
    expect(
      jar
          .cookiesFor(Uri.parse('https://evil-example.com/'), now: now)
          .map((c) => c.name),
      isNot(contains('sid')),
    );
    expect(jar.remove(name: 'sid'), isTrue);
    expect(jar.remove(name: 'sid'), isFalse);
    expect(jar.length, 3);
    jar.clear();
    expect(jar.length, 0);

    final registry = ProfileStoreRegistry(processNonce: 'nonce');
    expect(registry.storeKey('default'), 'default');
    final incognito = registry.storeKey('private', incognito: true);
    expect(incognito, 'incognito:private:nonce');
    expect(registry.storeKey('private', incognito: true), incognito);
    expect(() => registry.storeKey(''), throwsArgumentError);
    expect(HeadlessViewState.values, [
      HeadlessViewState.live,
      HeadlessViewState.queued,
    ]);

    final pool = HeadlessViewPool(maxLiveInstances: 1);
    final resumed = <String>[];
    final resumeSub = pool.resumed.listen(resumed.add);
    pool.acquire('a');
    pool.acquire('b');
    expect(pool.liveCount, 1);
    expect(pool.queuedCount, 1);
    expect(pool.stateOf('a'), HeadlessViewState.live);
    expect(pool.stateOf('b'), HeadlessViewState.queued);
    expect(pool.stateOf('missing'), isNull);
    pool.release('a');
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
    expect(pool.stateOf('b'), HeadlessViewState.live);
    expect(resumed, ['b']);
    pool.release('b');
    await pool.dispose();
    expect(pool.isDisposed, isTrue);
    await resumeSub.cancel();

    final evaluator = InterceptionEvaluator(
      enabled: true,
      rules: [
        InterceptionRule.fromTrusted(
          id: 'redirect',
          position: 1,
          urlPattern: 'https://api.test/redirect*',
          action: Redirect.fromTrusted(uri: 'https://other.test/'),
        ),
        InterceptionRule.fromTrusted(
          id: 'block',
          position: 2,
          urlPattern: 'https://*.blocked.test/*',
          action: const Block(),
        ),
      ],
    );
    expect(
      evaluator.evaluate(Uri.parse('https://api.test/redirect/1')),
      isA<Redirect>(),
    );
    expect(
      evaluator.evaluate(Uri.parse('https://x.blocked.test/page')),
      isA<Block>(),
    );
    expect(
      evaluator.evaluate(Uri.parse('https://allowed.test/')),
      isA<Allow>(),
    );
    final disabledEvaluator = InterceptionEvaluator(
      enabled: false,
      rules: [
        InterceptionRule.fromTrusted(
          id: 'block-disabled',
          position: 1,
          urlPattern: '*',
          action: const Block(),
        ),
      ],
    );
    expect(
      disabledEvaluator.evaluate(Uri.parse('https://x.blocked.test/')),
      isA<Allow>(),
    );

    Future<String> fetchUrl(Uri uri) async => 'fetched:${uri.host}';
    final UrlContentFetcher fetcher = fetchUrl;
    final resolver = InjectionContentResolver(
      assets: _MemoryAssetBundle(),
      fetch: fetcher,
    );
    expect(
      (await resolver.resolve(
        const StringInjection.fromTrusted(content: 'inline'),
      )).valueOrNull,
      'inline',
    );
    expect(
      (await resolver.resolve(
        const AssetInjection.fromTrusted(
          assetPath: 'packages/zuraffa_webview/asset.js',
        ),
      )).valueOrNull,
      'asset-content',
    );
    expect(
      (await resolver.resolve(
        const AssetInjection.fromTrusted(assetPath: 'missing'),
      )).errorOrNull!.code,
      'webview.injectionAssetMissing',
    );
    expect(
      (await resolver.resolve(
        const UrlInjection.fromTrusted(url: 'https://cdn.test/app.js'),
      )).valueOrNull,
      'fetched:cdn.test',
    );
    expect(
      (await resolver.resolve(const UrlInjection.fromTrusted(url: 'not a url')))
          .errorOrNull!
          .code,
      'webview.invalidRequest',
    );
    final failingResolver = InjectionContentResolver(
      fetch: (uri) async => throw StateError('boom'),
    );
    expect(
      (await failingResolver.resolve(
        const UrlInjection.fromTrusted(url: 'https://cdn.test/app.js'),
      )).errorOrNull!.code,
      'webview.injectionFetchFailed',
    );
    final timeoutResolver = InjectionContentResolver(
      fetch: (uri) async => throw TimeoutException('slow'),
    );
    expect(
      (await timeoutResolver.resolve(
        const UrlInjection.fromTrusted(url: 'https://cdn.test/app.js'),
      )).errorOrNull!.code,
      'webview.injectionTimeout',
    );

    const mapper = WebViewFailureMapper();
    final dns = mapper.map(
      platformCode: 'net::err_name_not_resolved',
      message: 'dns failure',
    );
    expect(dns, isA<NetworkFailure>());
    expect(dns.code, 'webview.loadFailed');
    expect((dns as NetworkFailure).reason, NetworkFailureReason.dns);
    final classified = mapper.classify(
      PlatformException(code: 'unsupported', message: 'cannot'),
      StackTrace.empty,
    );
    expect(classified!.code, 'webview.unsupported');
    expect(classified, isA<PolicyDeniedFailure>());
    expect(
      mapper.classify(TimeoutException('slow'), StackTrace.empty)!.code,
      'webview.timeout',
    );
    final typed = AppFailure.notFound(
      message: 'missing',
      code: 'webview.notFound',
    );
    expect(mapper.classify(typed, null), same(typed));
    expect(mapper.classify(StateError('unknown'), StackTrace.empty), isNull);
    expect(
      mapper.map(platformCode: 'http', statusCode: 503).code,
      'webview.loadFailed',
    );
    expect(
      mapper.map(platformCode: 'capacity').code,
      'webview.capacityExceeded',
    );
    expect(
      mapper.map(platformCode: 'staleChallenge').code,
      'webview.staleChallenge',
    );
    expect(mapper.map(platformCode: 'toolarge').code, 'webview.resultTooLarge');

    final owner = WebViewLifecycleOwner();
    var released = 0;
    owner.addResource(() => released++);
    final pending = Completer<Result<String, AppFailure>>();
    final running = owner.run<String>(() => pending.future);
    await Future<void>.delayed(Duration.zero);
    final pending2 = Completer<Result<String, AppFailure>>();
    final pendingResult = owner.run<String>(() => pending2.future);
    await owner.dispose();
    expect(owner.isDisposed, isTrue);
    expect((await running).errorOrNull!.code, 'webview.disposed');
    expect((await pendingResult).errorOrNull!.code, 'webview.disposed');
    expect(released, 1);
    owner.addResource(() async {
      released++;
    });
    await Future<void>.delayed(Duration.zero);
    expect(released, 2);
    expect(owner.disposedFailure.code, 'webview.disposed');
    await owner.dispose();
    expect(released, 2);

    final sessionStore = _MapSessionService();
    final fakePort = FakeWebViewPlatform();
    final bridge = WebViewSessionDataSource(
      port: fakePort,
      session: sessionStore,
      webViewId: 'w1',
      url: Uri.parse('https://example.test/'),
      origin: 'https://example.test',
      areas: const ['local', 'session'],
    );
    final harvested = await bridge.harvest();
    expect(harvested.isOk, isTrue, reason: '${harvested.errorOrNull}');
    expect(bridge.portable.readCookies().single.name, 'session');
    expect(bridge.portable.readStorage('local'), {'k': 'v'});
    expect(PortableSession.cookiesKey, 'zuraffa_webview.session.cookies');
    expect(
      PortableSession.storageKey('local'),
      'zuraffa_webview.session.storage.local',
    );
    fakePort.calls.clear();
    final restored = await bridge.restore();
    expect(restored.isOk, isTrue, reason: '${restored.errorOrNull}');
    expect(fakePort.calls, containsAll(<String>['setCookie', 'writeStorage']));
    final malformed = PortableSession(
      _MapSessionService({
        PortableSession.cookiesKey: 'not-json',
        PortableSession.storageKey('local'): 'not-json',
      }),
    );
    expect(malformed.readCookies(), isEmpty);
    expect(malformed.readStorage('local'), isNull);
    malformed.clear();
    expect(malformed.readCookies(), isEmpty);
    await fakePort.close();

    final manager = PrintJobManager(maxRetainedJobs: 2);
    final jobChanges = <PrintJob>[];
    final jobSub = manager.changes.listen(jobChanges.add);
    final queued = PrintJob.fromTrusted(
      webViewId: 'w1',
      id: 'job-1',
      name: 'Invoice',
      state: const PrintJobQueued(),
    );
    final registered = manager.register(queued);
    expect(registered.isOk, isTrue);
    expect(manager.jobs, hasLength(1));
    expect(manager.job('job-1')!.name, 'Invoice');
    expect(manager.register(queued).isErr, isTrue);
    expect(PrintJobManager.isTerminal(const PrintJobCompleted()), isTrue);
    expect(PrintJobManager.isTerminal(const PrintJobPrinting()), isFalse);
    expect(manager.transition('job-1', const PrintJobPrinting()).isOk, isTrue);
    expect(manager.transition('job-1', const PrintJobCompleted()).isOk, isTrue);
    expect(manager.transition('job-1', const PrintJobPrinting()).isErr, isTrue);
    expect(
      manager
          .transition('missing', const PrintJobCompleted())
          .errorOrNull!
          .code,
      'webview.notFound',
    );
    await Future<void>.delayed(Duration.zero);
    expect(jobChanges, isNotEmpty);
    await jobSub.cancel();
    await manager.dispose();

    _pass(
      'REQ-04',
      'Data runtime: cookies, pool, interception, sessions, print jobs',
    );
  });

  test('REQ-05: auth, trust, bridge and interception unions', () {
    const authLeaves = <AuthChallengeResponse>[
      HttpAuthProvided.fromTrusted(username: 'alice', password: 's3cret'),
      HttpAuthCancelled(),
      ClientCertProvided.fromTrusted(
        certificateChainJson: '[{"pem":"chain"}]',
        keyJson: '{"kty":"RSA"}',
      ),
      ClientCertCancelled(),
      ServerTrustAccepted(),
      ServerTrustRejected(),
      SslErrorProceeded(),
      SslErrorCancelled(),
      SafeBrowsingAllowed(),
      SafeBrowsingBlocked(),
    ];
    _unionRoundTrip<AuthChallengeResponse>(
      family: 'AuthChallengeResponse',
      leaves: authLeaves,
      typeNameOf: AuthChallengeResponseWireCodecs.table.typeNameOf,
      encodeWire: AuthChallengeResponseWireCodecs.table.encodeWire,
      decodeWire: AuthChallengeResponseWireCodecs.table.decodeWire,
      switchAll: (value) => AuthChallengeResponseWhenE(value).when<String>(
        httpAuthProvided: (leaf) => leaf.runtimeType.toString(),
        httpAuthCancelled: (leaf) => leaf.runtimeType.toString(),
        clientCertProvided: (leaf) => leaf.runtimeType.toString(),
        clientCertCancelled: (leaf) => leaf.runtimeType.toString(),
        serverTrustAccepted: (leaf) => leaf.runtimeType.toString(),
        serverTrustRejected: (leaf) => leaf.runtimeType.toString(),
        sslErrorProceeded: (leaf) => leaf.runtimeType.toString(),
        sslErrorCancelled: (leaf) => leaf.runtimeType.toString(),
        safeBrowsingAllowed: (leaf) => leaf.runtimeType.toString(),
        safeBrowsingBlocked: (leaf) => leaf.runtimeType.toString(),
      ),
      morphAll: (value) => switch (value) {
        HttpAuthProvided leaf => leaf.changeToHttpAuthCancelled(),
        HttpAuthCancelled leaf => leaf.changeToHttpAuthProvided(
          username: 'bob',
          password: 'other',
        ),
        ClientCertProvided leaf => leaf.changeToClientCertCancelled(),
        ClientCertCancelled leaf => leaf.changeToClientCertProvided(
          certificateChainJson: '[]',
        ),
        ServerTrustAccepted leaf => leaf.changeToServerTrustRejected(),
        ServerTrustRejected leaf => leaf.changeToServerTrustAccepted(),
        SslErrorProceeded leaf => leaf.changeToSslErrorCancelled(),
        SslErrorCancelled leaf => leaf.changeToSslErrorProceeded(),
        SafeBrowsingAllowed leaf => leaf.changeToSafeBrowsingBlocked(),
        SafeBrowsingBlocked leaf => leaf.changeToSafeBrowsingAllowed(),
      },
    );
    expect(AuthChallengeResponseWireCodecs.table.typeNameOf('nope'), isNull);
    expect(
      AuthChallengeResponseWireCodecs.table.decodeWire(
        'unknown',
        const <String, Object?>{},
      ),
      isNull,
    );

    const provided = HttpAuthProvided.fromTrusted(
      username: 'alice',
      password: 's3cret',
    );
    expect(provided.toString(), contains('<redacted>'));
    expect(provided.toString(), isNot(contains('alice')));
    expect(provided.toString(), isNot(contains('s3cret')));
    final cleared = provided.changeToHttpAuthCancelled();
    expect(cleared, isA<HttpAuthCancelled>());
    expect(cleared, isNot(isA<HttpAuthProvided>()));

    const cert = ClientCertProvided.fromTrusted(
      certificateChainJson: 'chain-secret',
      keyJson: 'key-secret',
    );
    expect(cert.toString(), isNot(contains('chain-secret')));
    expect(cert.toString(), isNot(contains('key-secret')));
    expect(cert.toString(), contains('<redacted>'));

    _unionRoundTrip<BridgeDirection>(
      family: 'BridgeDirection',
      leaves: const <BridgeDirection>[PageToApp(), AppToPage()],
      typeNameOf: BridgeDirectionWireCodecs.table.typeNameOf,
      encodeWire: BridgeDirectionWireCodecs.table.encodeWire,
      decodeWire: BridgeDirectionWireCodecs.table.decodeWire,
      switchAll: (value) => BridgeDirectionWhenE(value).when<String>(
        pageToApp: (leaf) => leaf.runtimeType.toString(),
        appToPage: (leaf) => leaf.runtimeType.toString(),
      ),
      morphAll: (value) => switch (value) {
        PageToApp leaf => leaf.changeToAppToPage(),
        AppToPage leaf => leaf.changeToPageToApp(),
      },
    );

    _unionRoundTrip<InterceptionAction>(
      family: 'InterceptionAction',
      leaves: const <InterceptionAction>[
        Allow(),
        Block(),
        Redirect.fromTrusted(uri: 'https://example.test/redirect'),
      ],
      typeNameOf: InterceptionActionWireCodecs.table.typeNameOf,
      encodeWire: InterceptionActionWireCodecs.table.encodeWire,
      decodeWire: InterceptionActionWireCodecs.table.decodeWire,
      switchAll: (value) => InterceptionActionWhenE(value).when<String>(
        allow: (leaf) => leaf.runtimeType.toString(),
        block: (leaf) => leaf.runtimeType.toString(),
        redirect: (leaf) => leaf.runtimeType.toString(),
      ),
      morphAll: (value) => switch (value) {
        Allow leaf => leaf.changeToBlock(),
        Block leaf => leaf.changeToAllow(),
        Redirect leaf => leaf.changeToAllow(),
      },
    );

    _unionRoundTrip<InjectionContent>(
      family: 'InjectionContent',
      leaves: const <InjectionContent>[
        StringInjection.fromTrusted(content: 'window.z = 1;'),
        AssetInjection.fromTrusted(assetPath: 'packages/x/inject.js'),
        UrlInjection.fromTrusted(url: 'https://cdn.example.test/inject.js'),
      ],
      typeNameOf: InjectionContentWireCodecs.table.typeNameOf,
      encodeWire: InjectionContentWireCodecs.table.encodeWire,
      decodeWire: InjectionContentWireCodecs.table.decodeWire,
      switchAll: (value) => InjectionContentWhenE(value).when<String>(
        stringInjection: (leaf) => leaf.runtimeType.toString(),
        assetInjection: (leaf) => leaf.runtimeType.toString(),
        urlInjection: (leaf) => leaf.runtimeType.toString(),
      ),
      morphAll: (value) => switch (value) {
        StringInjection leaf => leaf.changeToAssetInjection(
          assetPath: 'packages/x/inject.js',
        ),
        AssetInjection leaf => leaf.changeToUrlInjection(
          url: 'https://cdn.example.test/inject.js',
        ),
        UrlInjection leaf => leaf.changeToStringInjection(
          content: 'window.z = 1;',
        ),
      },
    );

    _unionRoundTrip<MixedContentMode>(
      family: 'MixedContentMode',
      leaves: const <MixedContentMode>[
        NeverAllow(),
        CompatibilityMode(),
        AlwaysAllow(),
      ],
      typeNameOf: MixedContentModeWireCodecs.table.typeNameOf,
      encodeWire: MixedContentModeWireCodecs.table.encodeWire,
      decodeWire: MixedContentModeWireCodecs.table.decodeWire,
      switchAll: (value) => MixedContentModeWhenE(value).when<String>(
        neverAllow: (leaf) => leaf.runtimeType.toString(),
        compatibilityMode: (leaf) => leaf.runtimeType.toString(),
        alwaysAllow: (leaf) => leaf.runtimeType.toString(),
      ),
      morphAll: (value) => switch (value) {
        NeverAllow leaf => leaf.changeToCompatibilityMode(),
        CompatibilityMode leaf => leaf.changeToAlwaysAllow(),
        AlwaysAllow leaf => leaf.changeToNeverAllow(),
      },
    );

    final payload = jsonEncode(<String, Object?>{
      'greeting': 'héllo 世界 ✨',
      'nested': <String, Object?>{'ok': true, 'n': 1.5, 'nil': null},
      'items': <Object?>[1, 'two', false, null],
    });
    final message = BridgeMessage.fromTrusted(
      id: 'msg-1',
      handler: 'echo',
      origin: 'https://example.test',
      payloadJson: payload,
      direction: const AppToPage(),
      replyTo: 'msg-0',
      errorCode: 'E_OK',
    );
    final messageWire = jsonDecode(jsonEncode(message.toWire()));
    expect(messageWire, message.toWire());
    final decodedMessage = BridgeMessage.fromWire(
      messageWire as Map<String, Object?>,
    ).valueOrNull;
    expect(decodedMessage, message);
    expect(decodedMessage!.payloadJson, payload);
    expect(decodedMessage.payloadJson, contains('✨'));
    expect(decodedMessage.direction, const AppToPage());

    final actions = <InterceptionAction>[
      const Allow(),
      const Block(),
      const Redirect.fromTrusted(uri: 'https://example.test/redirect'),
    ];
    for (var index = 0; index < actions.length; index++) {
      final rule = InterceptionRule.fromTrusted(
        id: 'rule-$index',
        position: index,
        urlPattern: 'https://*.example.test/*',
        action: actions[index],
      );
      final decodedRule = InterceptionRule.fromWire(
        jsonDecode(jsonEncode(rule.toWire())) as Map<String, Object?>,
      ).valueOrNull;
      expect(decodedRule, rule);
      expect(decodedRule!.action.runtimeType, actions[index].runtimeType);
    }

    _pass(
      'REQ-05',
      'Domain: auth, trust, bridge, interception and mixed-content unions',
    );
  });

  test('REQ-06: JS dialogs, results, scripts and web messaging', () {
    final dialog = JavaScriptDialog.fromTrusted(
      kind: 'prompt',
      message: 'Your name?',
      defaultText: 'Ada',
    );
    _expectEntityRoundTrip(
      'JavaScriptDialog',
      dialog,
      dialog.toWire(),
      (wire) => JavaScriptDialog.fromWire(wire).valueOrNull,
    );
    expect(dialog.toWire().containsKey('kind'), isTrue);

    for (final response in const <JavaScriptDialogResponse>[
      JavaScriptDialogResponse.fromTrusted(accepted: true, text: 'Ada'),
      JavaScriptDialogResponse.fromTrusted(accepted: false),
    ]) {
      _expectEntityRoundTrip(
        'JavaScriptDialogResponse',
        response,
        response.toWire(),
        (wire) => JavaScriptDialogResponse.fromWire(wire).valueOrNull,
      );
    }

    const listJson = '[null,true,1.5,"x",[2,null],{"k":false}]';
    const mapJson = '{"a":null,"b":true,"c":1.5,"d":[null,false,2]}';
    final resultLeaves = <JavaScriptResult>[
      const JavaScriptString.fromTrusted(value: 'héllo 世界'),
      const JavaScriptNumber.fromTrusted(value: 42.5),
      const JavaScriptBoolean.fromTrusted(value: true),
      const JavaScriptList.fromTrusted(valuesJson: listJson),
      const JavaScriptMap.fromTrusted(valueJson: mapJson),
      const JavaScriptNull(),
      const JavaScriptException.fromTrusted(message: 'boom', stack: 'trace'),
      const JavaScriptResultTooLarge.fromTrusted(limitBytes: 1024),
      const JavaScriptDisposed(),
    ];
    _unionRoundTrip<JavaScriptResult>(
      family: 'JavaScriptResult',
      leaves: resultLeaves,
      typeNameOf: JavaScriptResultWireCodecs.table.typeNameOf,
      encodeWire: JavaScriptResultWireCodecs.table.encodeWire,
      decodeWire: JavaScriptResultWireCodecs.table.decodeWire,
      switchAll: (value) => JavaScriptResultWhenE(value).when<String>(
        javaScriptString: (leaf) => leaf.runtimeType.toString(),
        javaScriptNumber: (leaf) => leaf.runtimeType.toString(),
        javaScriptBoolean: (leaf) => leaf.runtimeType.toString(),
        javaScriptList: (leaf) => leaf.runtimeType.toString(),
        javaScriptMap: (leaf) => leaf.runtimeType.toString(),
        javaScriptNull: (leaf) => leaf.runtimeType.toString(),
        javaScriptException: (leaf) => leaf.runtimeType.toString(),
        javaScriptResultTooLarge: (leaf) => leaf.runtimeType.toString(),
        javaScriptDisposed: (leaf) => leaf.runtimeType.toString(),
      ),
      morphAll: (value) => switch (value) {
        JavaScriptString leaf => leaf.changeToJavaScriptNumber(value: 1),
        JavaScriptNumber leaf => leaf.changeToJavaScriptNull(),
        JavaScriptBoolean leaf => leaf.changeToJavaScriptDisposed(),
        JavaScriptList leaf => leaf.changeToJavaScriptMap(valueJson: '{}'),
        JavaScriptMap leaf => leaf.changeToJavaScriptList(valuesJson: '[]'),
        JavaScriptNull leaf => leaf.changeToJavaScriptString(value: 'x'),
        JavaScriptException leaf => leaf.changeToJavaScriptResultTooLarge(
          limitBytes: 1024,
        ),
        JavaScriptResultTooLarge leaf => leaf.changeToJavaScriptException(
          message: 'm',
        ),
        JavaScriptDisposed leaf => leaf.changeToJavaScriptString(value: 'x'),
      },
    );

    final nested = mapJavaScriptResult(<String, Object?>{
      'null': null,
      'bool': true,
      'number': 1.5,
      'list': <Object?>[
        null,
        false,
        2,
        <String, Object?>{'deep': 'ok'},
      ],
    });
    expect(nested, isA<JavaScriptMap>());
    final nestedWire = JavaScriptResultWireCodecs.table.encodeWire(nested)!;
    expect(
      JavaScriptResultWireCodecs.table.decodeWire(
        'java_script_map',
        nestedWire,
      ),
      nested,
    );
    final nestedJson = (nested as JavaScriptMap).valueJson;
    expect(jsonDecode(nestedJson), <String, Object?>{
      'null': null,
      'bool': true,
      'number': 1.5,
      'list': <Object?>[
        null,
        false,
        2,
        <String, Object?>{'deep': 'ok'},
      ],
    });

    _unionRoundTrip<ScriptInjectionTime>(
      family: 'ScriptInjectionTime',
      leaves: const <ScriptInjectionTime>[DocumentStart(), DocumentEnd()],
      typeNameOf: ScriptInjectionTimeWireCodecs.table.typeNameOf,
      encodeWire: ScriptInjectionTimeWireCodecs.table.encodeWire,
      decodeWire: ScriptInjectionTimeWireCodecs.table.decodeWire,
      switchAll: (value) => ScriptInjectionTimeWhenE(value).when<String>(
        documentStart: (leaf) => leaf.runtimeType.toString(),
        documentEnd: (leaf) => leaf.runtimeType.toString(),
      ),
      morphAll: (value) => switch (value) {
        DocumentStart leaf => leaf.changeToDocumentEnd(),
        DocumentEnd leaf => leaf.changeToDocumentStart(),
      },
    );

    final userScript = UserScript.fromTrusted(
      id: 'script-1',
      source: 'window.__injected = true;',
      injectionTime: const DocumentStart(),
      allowList: const <String>['https://example.test'],
      blockList: const <String>['*://tracker.test/*'],
      forMainFrameOnly: true,
    );
    _expectEntityRoundTrip(
      'UserScript',
      userScript,
      userScript.toWire(),
      (wire) => UserScript.fromWire(wire).valueOrNull,
    );

    final group = UserScriptGroup.fromTrusted(
      id: 'group-1',
      injectionTime: const DocumentEnd(),
      forMainFrameOnly: false,
      scripts: const <InjectionContent>[
        StringInjection.fromTrusted(content: 'console.log(1)'),
        UrlInjection.fromTrusted(url: 'https://cdn.example.test/a.js'),
      ],
      styles: const <InjectionContent>[
        StringInjection.fromTrusted(content: 'body{color:red}'),
        AssetInjection.fromTrusted(assetPath: 'packages/x/style.css'),
      ],
    );
    final decodedGroup = UserScriptGroup.fromWire(
      jsonDecode(jsonEncode(group.toWire())) as Map<String, Object?>,
    ).valueOrNull;
    expect(decodedGroup, group);
    expect(decodedGroup!.scripts, hasLength(2));
    expect(decodedGroup.scripts.first, isA<StringInjection>());
    expect(decodedGroup.styles.last, isA<AssetInjection>());
    expect(decodedGroup.injectionTime, const DocumentEnd());

    final message = WebMessage.fromTrusted(
      channelId: 'channel-1',
      dataJson: jsonEncode(<String, Object?>{
        'text': 'héllo 世界 ✨',
        'values': <Object?>[null, true, 1.5],
      }),
      sourceOrigin: 'https://example.test',
      sourceFrameId: 'frame-1',
    );
    _expectEntityRoundTrip(
      'WebMessage',
      message,
      message.toWire(),
      (wire) => WebMessage.fromWire(wire).valueOrNull,
    );

    const channel = WebMessageChannel.fromTrusted(
      id: 'channel-1',
      webViewId: 'w1',
    );
    _expectEntityRoundTrip(
      'WebMessageChannel',
      channel,
      channel.toWire(),
      (wire) => WebMessageChannel.fromWire(wire).valueOrNull,
    );

    _pass(
      'REQ-06',
      'Domain: JS dialogs, results, script injection and web messaging',
    );
  });

  test(
    'REQ-07: navigation, settings, cookies, downloads and history',
    () async {
      const chrome = BrowserChromeOptions.fromTrusted(
        title: 'Example',
        showToolbar: true,
        backgroundColor: 0xFFFFFFFF,
        foregroundColor: 0xFF000000,
        showShareAction: true,
        showCopyAction: true,
      );
      _expectEntityRoundTrip(
        'BrowserChromeOptions',
        chrome,
        chrome.toWire(),
        (wire) => BrowserChromeOptions.fromWire(wire).valueOrNull,
      );

      final exchange = _exchange('ex-1', body: 'hello');
      _expectEntityRoundTrip(
        'CapturedExchange',
        exchange,
        exchange.toWire(),
        (wire) => CapturedExchange.fromWire(wire).valueOrNull,
      );

      const entry = ContextMenuEntry.fromTrusted(id: 'entry-1', label: 'Copy');
      _expectEntityRoundTrip(
        'ContextMenuEntry',
        entry,
        entry.toWire(),
        (wire) => ContextMenuEntry.fromWire(wire).valueOrNull,
      );

      const menuRequest = ContextMenuRequest.fromTrusted(
        linkUrl: 'https://example.test/link',
        imageUrl: 'https://example.test/image.png',
        selectionText: 'selected text',
        isEditable: false,
        pageUrl: 'https://example.test/',
      );
      _expectEntityRoundTrip(
        'ContextMenuRequest',
        menuRequest,
        menuRequest.toWire(),
        (wire) => ContextMenuRequest.fromWire(wire).valueOrNull,
      );

      const blockerRule = ContentBlockerRule.fromTrusted(
        identifier: 'blocker-1',
        triggerJson: '{"url-filter":".*tracker.*"}',
        actionJson: '{"type":"block"}',
      );
      _expectEntityRoundTrip(
        'ContentBlockerRule',
        blockerRule,
        blockerRule.toWire(),
        (wire) => ContentBlockerRule.fromWire(wire).valueOrNull,
      );

      const consoleMessage = ConsoleMessage.fromTrusted(
        level: 'warning',
        text: 'deprecated API',
        source: 'app.js:10',
      );
      _expectEntityRoundTrip(
        'ConsoleMessage',
        consoleMessage,
        consoleMessage.toWire(),
        (wire) => ConsoleMessage.fromWire(wire).valueOrNull,
      );

      const progress = DownloadProgress.fromTrusted(
        downloadId: 'download-1',
        receivedBytes: 512,
        totalBytes: 1024,
        done: false,
      );
      _expectEntityRoundTrip(
        'DownloadProgress',
        progress,
        progress.toWire(),
        (wire) => DownloadProgress.fromWire(wire).valueOrNull,
      );

      final download = DownloadRequest.fromTrusted(
        url: 'https://example.test/invoice.pdf',
        mimeType: 'application/pdf',
        filename: 'invoice.pdf',
        disposition: 'attachment',
      );
      _expectEntityRoundTrip(
        'DownloadRequest',
        download,
        download.toWire(),
        (wire) => DownloadRequest.fromWire(wire).valueOrNull,
      );
      final downloadKey = download.principalKey;
      expect(downloadKey, (url: download.url, filename: 'invoice.pdf'));
      expect(
        DownloadRequestFields.key
            .equals(url: download.url, filename: 'invoice.pdf')
            .matches(download),
        isTrue,
      );
      expect(
        DownloadRequestFields.key
            .isIn(<DownloadRequestKey>[downloadKey])
            .matches(download),
        isTrue,
      );
      expect(DownloadRequestFields.key.asc(), isNotNull);
      expect(DownloadRequestFields.key.desc(), isNotNull);
      expect(DownloadRequestFields.disposition.get(download), 'attachment');

      final legacyDownload = <String, Object?>{
        'url': 'https://example.test/invoice.pdf',
        'mimeType': 'application/pdf',
        'filename': 'invoice.pdf',
      };
      expect(
        migrateDownloadRequestWire(legacyDownload, 1)['disposition'],
        'inline',
      );
      expect(legacyDownload.containsKey('disposition'), isFalse);
      final upgradedDownload = DownloadRequest.fromWire(
        migrateDownloadRequestWire(legacyDownload, 1),
      ).valueOrNull;
      expect(upgradedDownload, isNotNull);
      expect(upgradedDownload!.disposition, 'inline');
      expect(upgradedDownload.filename, 'invoice.pdf');

      const droppedFile = DroppedFile.fromTrusted(
        path: '/tmp/example.txt',
        mimeType: 'text/plain',
      );
      _expectEntityRoundTrip(
        'DroppedFile',
        droppedFile,
        droppedFile.toWire(),
        (wire) => DroppedFile.fromWire(wire).valueOrNull,
      );

      const viewSize = EmbeddedViewSize.fromTrusted(
        width: 320,
        height: 480,
        devicePixelRatio: 2,
      );
      _expectEntityRoundTrip(
        'EmbeddedViewSize',
        viewSize,
        viewSize.toWire(),
        (wire) => EmbeddedViewSize.fromWire(wire).valueOrNull,
      );

      const chooser = FileChooserRequest.fromTrusted(
        acceptTypesJson: '["image/*","application/pdf"]',
        allowsMultiple: true,
      );
      _expectEntityRoundTrip(
        'FileChooserRequest',
        chooser,
        chooser.toWire(),
        (wire) => FileChooserRequest.fromWire(wire).valueOrNull,
      );

      const permission = PermissionRequest.fromTrusted(
        resource: 'camera',
        origin: 'https://example.test',
      );
      _expectEntityRoundTrip(
        'PermissionRequest',
        permission,
        permission.toWire(),
        (wire) => PermissionRequest.fromWire(wire).valueOrNull,
      );

      const windowRequest = WindowRequest.fromTrusted(
        targetUrl: 'https://example.test/popup',
        windowFeaturesJson: '{"width":400,"height":300}',
      );
      _expectEntityRoundTrip(
        'WindowRequest',
        windowRequest,
        windowRequest.toWire(),
        (wire) => WindowRequest.fromWire(wire).valueOrNull,
      );

      const keepAlive = KeepAliveConfig.fromTrusted(limit: 3);
      _expectEntityRoundTrip(
        'KeepAliveConfig',
        keepAlive,
        keepAlive.toWire(),
        (wire) => KeepAliveConfig.fromWire(wire).valueOrNull,
      );

      final cookie = Cookie.fromTrusted(
        name: 'sid',
        value: 'v1',
        domain: 'example.com',
        path: '/',
        expiresAt: DateTime.utc(2027, 1, 2, 3, 4, 5),
        secure: true,
        httpOnly: true,
        sameSite: const StrictPolicy(),
      );
      _expectEntityRoundTrip(
        'Cookie',
        cookie,
        cookie.toWire(),
        (wire) => Cookie.fromWire(wire).valueOrNull,
      );
      expect(cookie.toString(), isNot(contains('v1')));
      final cookieKey = cookie.principalKey;
      expect(cookieKey, (domain: 'example.com', path: '/', name: 'sid'));
      expect(
        CookieFields.key
            .equals(domain: 'example.com', path: '/', name: 'sid')
            .matches(cookie),
        isTrue,
      );
      expect(
        CookieFields.key
            .equals(domain: 'evil.test', path: '/', name: 'sid')
            .matches(cookie),
        isFalse,
      );
      expect(
        CookieFields.key.isIn(<CookieKey>[cookieKey]).matches(cookie),
        isTrue,
      );
      expect(CookieFields.key.asc(), isNotNull);
      expect(CookieFields.key.desc(), isNotNull);
      expect(CookieFields.value.get(cookie), 'v1');

      final legacyCookie = <String, Object?>{
        'name': 'sid',
        'value': 'v1',
        'domain': 'example.com',
        'path': '/',
        'secure': false,
        'httpOnly': false,
      };
      final migratedCookie = migrateCookieWire(legacyCookie, 1);
      expect(migratedCookie['sameSite'], const LaxPolicy().toWire());
      expect(legacyCookie.containsKey('sameSite'), isFalse);
      expect(
        migrateCookieWire(<String, Object?>{
          ...legacyCookie,
          'sameSite': const NonePolicy().toWire(),
        }, 1)['sameSite'],
        const NonePolicy().toWire(),
      );
      final upgradedCookie = Cookie.fromWire(migratedCookie).valueOrNull;
      expect(upgradedCookie, isNotNull);
      expect(upgradedCookie!.sameSite, const LaxPolicy());
      expect(upgradedCookie.name, 'sid');

      final collection = CookieCollection.fromTrusted(
        cookies: <Cookie>[
          cookie,
          _cookie('theme', value: 'dark'),
        ],
      );
      _expectEntityRoundTrip(
        'CookieCollection',
        collection,
        collection.toWire(),
        (wire) => CookieCollection.fromWire(wire).valueOrNull,
      );

      final navigation = NavigationState.fromTrusted(
        url: Uri.parse('https://example.test/page'),
        title: 'Page',
        isLoading: false,
        progress: 1,
        canGoBack: true,
        canGoForward: false,
      );
      _expectEntityRoundTrip(
        'NavigationState',
        navigation,
        navigation.toWire(),
        (wire) => NavigationState.fromWire(wire).valueOrNull,
      );

      final settings = WebViewSettings.fromTrusted(
        javaScriptEnabled: true,
        domStorageEnabled: true,
        userAgent: 'Example/1.0',
        mediaPlaybackRequiresUserGesture: false,
        mixedContentMode: const CompatibilityMode(),
        supportZoom: true,
        backgroundColor: 0xFF00AAFF,
        debuggingEnabled: false,
        bridgeEnabled: true,
        bridgeAllowedOrigins: const <String>['https://example.test'],
        captureEnabled: true,
        resourceCustomSchemes: const <String>['app'],
        contentBlockers: const <String>['blocker-1'],
        cacheEnabled: true,
        transparentBackground: false,
      );
      _expectEntityRoundTrip(
        'WebViewSettings',
        settings,
        settings.toWire(),
        (wire) => WebViewSettings.fromWire(wire).valueOrNull,
      );

      final report = SettingsReport.fromTrusted(
        platform: 'macos',
        applied: const <String>['javaScriptEnabled', 'supportZoom'],
        unsupported: const <String>['forceDark'],
        ignored: const <String>['debuggingEnabled'],
        conflicts: const <String>[],
        effectiveJson: jsonEncode(settings.toWire()),
      );
      _expectEntityRoundTrip(
        'SettingsReport',
        report,
        report.toWire(),
        (wire) => SettingsReport.fromWire(wire).valueOrNull,
      );

      const unsupported = UnsupportedSetting.fromTrusted(
        name: 'forceDark',
        reason: 'not available on macOS',
      );
      _expectEntityRoundTrip(
        'UnsupportedSetting',
        unsupported,
        unsupported.toWire(),
        (wire) => UnsupportedSetting.fromWire(wire).valueOrNull,
      );

      final capabilities = PlatformCapabilities.fromTrusted(
        platform: 'macos',
        supportedOperations: const <String>['load', 'evaluateJavaScript'],
        supportsEmbedded: true,
        supportsHeadless: true,
        supportsBrowser: true,
        supportsBridge: true,
        supportsCapture: true,
        supportsInterception: true,
        supportsFileAccess: true,
        notes: 'offline probe',
      );
      _expectEntityRoundTrip(
        'PlatformCapabilities',
        capabilities,
        capabilities.toWire(),
        (wire) => PlatformCapabilities.fromWire(wire).valueOrNull,
      );

      const historyEntry = WebHistoryEntry.fromTrusted(
        index: 0,
        url: null,
        title: null,
        isCurrent: false,
      );
      _expectEntityRoundTrip(
        'WebHistoryEntry',
        historyEntry,
        historyEntry.toWire(),
        (wire) => WebHistoryEntry.fromWire(wire).valueOrNull,
      );

      final history = WebHistory.fromTrusted(
        currentIndex: 1,
        entries: <WebHistoryEntry>[
          WebHistoryEntry.fromTrusted(
            index: 0,
            url: Uri.parse('https://example.test/'),
            title: 'Home',
            isCurrent: false,
          ),
          WebHistoryEntry.fromTrusted(
            index: 1,
            url: Uri.parse('https://example.test/page'),
            title: 'Page',
            isCurrent: true,
          ),
        ],
      );
      _expectEntityRoundTrip(
        'WebHistory',
        history,
        history.toWire(),
        (wire) => WebHistory.fromWire(wire).valueOrNull,
      );

      final fileRequest = WebViewRequest.fromTrusted(
        loadType: const File(),
        uri: Uri.parse('file:///tmp/local.html'),
        method: const Post(),
        headers: const <String, String>{'X-Test': '1'},
        body: 'payload',
        html: null,
        baseUri: Uri.parse('file:///tmp/'),
      );
      _expectEntityRoundTrip(
        'WebViewRequest',
        fileRequest,
        fileRequest.toWire(),
        (wire) => WebViewRequest.fromWire(wire).valueOrNull,
      );

      final htmlRequest = WebViewRequest.fromTrusted(
        loadType: const HtmlString(),
        uri: null,
        method: const Get(),
        headers: const <String, String>{},
        body: null,
        html: '<p>hello</p>',
        baseUri: Uri.parse('https://example.test/'),
      );
      _expectEntityRoundTrip(
        'WebViewRequest(html)',
        htmlRequest,
        htmlRequest.toWire(),
        (wire) => WebViewRequest.fromWire(wire).valueOrNull,
      );

      final configuration = WebViewConfiguration.fromTrusted(
        settings: settings,
        initialRequest: fileRequest,
        profileId: 'default',
      );
      _expectEntityRoundTrip(
        'WebViewConfiguration',
        configuration,
        configuration.toWire(),
        (wire) => WebViewConfiguration.fromWire(wire).valueOrNull,
      );

      final handle = WebViewHandle.fromTrusted(
        id: 'w1',
        settingsReport: report,
      );
      _expectEntityRoundTrip(
        'WebViewHandle',
        handle,
        handle.toWire(),
        (wire) => WebViewHandle.fromWire(wire).valueOrNull,
      );

      final effective = EffectiveSettings.fromTrusted(
        settings: settings,
        report: report,
      );
      _expectEntityRoundTrip(
        'EffectiveSettings',
        effective,
        effective.toWire(),
        (wire) => EffectiveSettings.fromWire(wire).valueOrNull,
      );

      final pageInfo = PageInfo.fromTrusted(
        url: Uri.parse('https://example.test/page'),
        originalUrl: Uri.parse('https://example.test/page?from=share'),
        title: 'Page',
        progress: 1,
        isLoading: false,
        hasOnlySecureContent: true,
      );
      _expectEntityRoundTrip(
        'PageInfo',
        pageInfo,
        pageInfo.toWire(),
        (wire) => PageInfo.fromWire(wire).valueOrNull,
      );

      _unionRoundTrip<SameSitePolicy>(
        family: 'SameSitePolicy',
        leaves: const <SameSitePolicy>[
          NonePolicy(),
          LaxPolicy(),
          StrictPolicy(),
          UnspecifiedPolicy(),
        ],
        typeNameOf: SameSitePolicyWireCodecs.table.typeNameOf,
        encodeWire: SameSitePolicyWireCodecs.table.encodeWire,
        decodeWire: SameSitePolicyWireCodecs.table.decodeWire,
        switchAll: (value) => SameSitePolicyWhenE(value).when<String>(
          nonePolicy: (leaf) => leaf.runtimeType.toString(),
          laxPolicy: (leaf) => leaf.runtimeType.toString(),
          strictPolicy: (leaf) => leaf.runtimeType.toString(),
          unspecifiedPolicy: (leaf) => leaf.runtimeType.toString(),
        ),
        morphAll: (value) => switch (value) {
          NonePolicy leaf => leaf.changeToLaxPolicy(),
          LaxPolicy leaf => leaf.changeToStrictPolicy(),
          StrictPolicy leaf => leaf.changeToNonePolicy(),
          UnspecifiedPolicy leaf => leaf.changeToStrictPolicy(),
        },
      );

      _unionRoundTrip<WebViewHttpMethod>(
        family: 'WebViewHttpMethod',
        leaves: const <WebViewHttpMethod>[Get(), Post()],
        typeNameOf: WebViewHttpMethodWireCodecs.table.typeNameOf,
        encodeWire: WebViewHttpMethodWireCodecs.table.encodeWire,
        decodeWire: WebViewHttpMethodWireCodecs.table.decodeWire,
        switchAll: (value) => WebViewHttpMethodWhenE(value).when<String>(
          get: (leaf) => leaf.runtimeType.toString(),
          post: (leaf) => leaf.runtimeType.toString(),
        ),
        morphAll: (value) => switch (value) {
          Get leaf => leaf.changeToPost(),
          Post leaf => leaf.changeToGet(),
        },
      );

      _unionRoundTrip<WebViewLoadType>(
        family: 'WebViewLoadType',
        leaves: const <WebViewLoadType>[
          Remote(),
          Asset(),
          File(),
          HtmlString(),
        ],
        typeNameOf: WebViewLoadTypeWireCodecs.table.typeNameOf,
        encodeWire: WebViewLoadTypeWireCodecs.table.encodeWire,
        decodeWire: WebViewLoadTypeWireCodecs.table.decodeWire,
        switchAll: (value) => WebViewLoadTypeWhenE(value).when<String>(
          remote: (leaf) => leaf.runtimeType.toString(),
          asset: (leaf) => leaf.runtimeType.toString(),
          file: (leaf) => leaf.runtimeType.toString(),
          htmlString: (leaf) => leaf.runtimeType.toString(),
        ),
        morphAll: (value) => switch (value) {
          Remote leaf => leaf.changeToAsset(),
          Asset leaf => leaf.changeToFile(),
          File leaf => leaf.changeToHtmlString(),
          HtmlString leaf => leaf.changeToRemote(),
        },
      );

      final ioFile = io.File('example_probe.txt');
      expect(ioFile.path, 'example_probe.txt');
      expect(ioFile, isA<io.File>());
      expect(const File(), isA<WebViewLoadType>());
      expect(io.File, isNot(equals(File)));
      expect(WebViewLoadTypeWireCodecs.table.typeNameOf(const File()), 'file');

      final port = FakeWebViewPlatform();
      expect(port, isA<WebViewPlatformPort>());
      expect(port.capabilities.supportedOperations, isNotEmpty);
      await port.close();

      _pass(
        'REQ-07',
        'Domain: navigation, settings, cookies, downloads, history, unions',
      );
    },
  );

  test('REQ-08: notifications and passkeys', () {
    _unionRoundTrip<NotificationPermission>(
      family: 'NotificationPermission',
      leaves: const <NotificationPermission>[
        NotificationGranted(),
        NotificationDenied(),
        NotificationDefault(),
      ],
      typeNameOf: NotificationPermissionWireCodecs.table.typeNameOf,
      encodeWire: NotificationPermissionWireCodecs.table.encodeWire,
      decodeWire: NotificationPermissionWireCodecs.table.decodeWire,
      switchAll: (value) => NotificationPermissionWhenE(value).when<String>(
        notificationGranted: (leaf) => leaf.runtimeType.toString(),
        notificationDenied: (leaf) => leaf.runtimeType.toString(),
        notificationDefault: (leaf) => leaf.runtimeType.toString(),
      ),
      morphAll: (value) => switch (value) {
        NotificationGranted leaf => leaf.changeToNotificationDenied(),
        NotificationDenied leaf => leaf.changeToNotificationDefault(),
        NotificationDefault leaf => leaf.changeToNotificationGranted(),
      },
    );

    const passkeyFailed = PasskeyFailed.fromTrusted(
      code: 'not_allowed',
      message: 'user denied',
    );
    _unionRoundTrip<PasskeyResult>(
      family: 'PasskeyResult',
      leaves: const <PasskeyResult>[
        PasskeyCredential.fromTrusted(credentialJson: '{"id":"cred-1"}'),
        PasskeyCancelled(),
        passkeyFailed,
      ],
      typeNameOf: PasskeyResultWireCodecs.table.typeNameOf,
      encodeWire: PasskeyResultWireCodecs.table.encodeWire,
      decodeWire: PasskeyResultWireCodecs.table.decodeWire,
      switchAll: (value) => PasskeyResultWhenE(value).when<String>(
        passkeyCredential: (leaf) => leaf.runtimeType.toString(),
        passkeyCancelled: (leaf) => leaf.runtimeType.toString(),
        passkeyFailed: (leaf) => leaf.runtimeType.toString(),
      ),
      morphAll: (value) => switch (value) {
        PasskeyCredential leaf => leaf.changeToPasskeyCancelled(),
        PasskeyCancelled leaf => leaf.changeToPasskeyFailed(
          code: 'cancelled',
          message: 'cancelled by user',
        ),
        PasskeyFailed leaf => leaf.changeToPasskeyCredential(
          credentialJson: '{}',
        ),
      },
    );
    final decodedFailed = PasskeyFailed.fromWire(
      jsonDecode(jsonEncode(passkeyFailed.toWire())) as Map<String, Object?>,
    ).valueOrNull;
    expect(decodedFailed, passkeyFailed);
    expect(decodedFailed!.code, 'not_allowed');
    expect(decodedFailed.message, 'user denied');

    const passkeyRequest = PasskeyRequest.fromTrusted(
      requestId: 'pk-req-1',
      kind: 'get',
      relyingParty: 'example.test',
      challenge: 'base64-challenge',
      userJson: '{"id":"user-1","name":"Ada"}',
      optionsJson: '{"userVerification":"preferred"}',
    );
    _expectEntityRoundTrip(
      'PasskeyRequest',
      passkeyRequest,
      passkeyRequest.toWire(),
      (wire) => PasskeyRequest.fromWire(wire).valueOrNull,
    );
    const minimalPasskeyRequest = PasskeyRequest.fromTrusted(
      requestId: 'pk-req-2',
      kind: 'create',
      relyingParty: 'example.test',
      challenge: 'base64-challenge-2',
      optionsJson: '{}',
    );
    _expectEntityRoundTrip(
      'PasskeyRequest(minimal)',
      minimalPasskeyRequest,
      minimalPasskeyRequest.toWire(),
      (wire) => PasskeyRequest.fromWire(wire).valueOrNull,
    );

    const notification = WebNotification.fromTrusted(
      id: 'notification-1',
      title: 'Hello',
      body: 'Body with émoji ✨',
      dataJson: '{"route":"/inbox","badge":2}',
    );
    _expectEntityRoundTrip(
      'WebNotification',
      notification,
      notification.toWire(),
      (wire) => WebNotification.fromWire(wire).valueOrNull,
    );

    _pass('REQ-08', 'Domain: notifications and passkeys');
  });

  test('REQ-09: WebResourceError taxonomy', () {
    final leaves = <WebResourceError>[
      const NetworkError.fromTrusted(message: 'offline', statusCode: 503),
      const TimeoutError.fromTrusted(message: 'timed out'),
      const HttpError.fromTrusted(message: 'not found', statusCode: 404),
      const CancelledError.fromTrusted(message: 'cancelled'),
      const TlsError.fromTrusted(message: 'bad certificate'),
      const PlatformUnsupportedError.fromTrusted(
        capability: 'pdf',
        message: 'pdf is unsupported',
      ),
      const PermissionError.fromTrusted(
        message: 'camera denied',
        origin: 'https://example.test',
      ),
      const DisposedError.fromTrusted(message: 'webview disposed'),
      const CapacityExceededError.fromTrusted(cap: 4, message: 'pool full'),
      const ResultTooLargeError.fromTrusted(
        limitBytes: 1024,
        message: 'result too large',
      ),
      const BridgeOriginDeniedError.fromTrusted(origin: 'https://evil.test'),
      const UnknownPlatformError.fromTrusted(
        message: 'mystery failure',
        platformCode: 'E_MYSTERY',
      ),
    ];
    _unionRoundTrip<WebResourceError>(
      family: 'WebResourceError',
      leaves: leaves,
      typeNameOf: WebResourceErrorWireCodecs.table.typeNameOf,
      encodeWire: WebResourceErrorWireCodecs.table.encodeWire,
      decodeWire: WebResourceErrorWireCodecs.table.decodeWire,
      switchAll: (value) => WebResourceErrorWhenE(value).when<String>(
        networkError: (leaf) => leaf.runtimeType.toString(),
        timeoutError: (leaf) => leaf.runtimeType.toString(),
        httpError: (leaf) => leaf.runtimeType.toString(),
        cancelledError: (leaf) => leaf.runtimeType.toString(),
        tlsError: (leaf) => leaf.runtimeType.toString(),
        platformUnsupportedError: (leaf) => leaf.runtimeType.toString(),
        permissionError: (leaf) => leaf.runtimeType.toString(),
        disposedError: (leaf) => leaf.runtimeType.toString(),
        capacityExceededError: (leaf) => leaf.runtimeType.toString(),
        resultTooLargeError: (leaf) => leaf.runtimeType.toString(),
        bridgeOriginDeniedError: (leaf) => leaf.runtimeType.toString(),
        unknownPlatformError: (leaf) => leaf.runtimeType.toString(),
      ),
      morphAll: (value) => switch (value) {
        NetworkError leaf => leaf.changeToTimeoutError(),
        TimeoutError leaf => leaf.changeToNetworkError(statusCode: 503),
        HttpError leaf => leaf.changeToCancelledError(),
        CancelledError leaf => leaf.changeToTlsError(),
        TlsError leaf => leaf.changeToPlatformUnsupportedError(
          capability: 'pdf',
        ),
        PlatformUnsupportedError leaf => leaf.changeToPermissionError(
          origin: 'https://example.test',
        ),
        PermissionError leaf => leaf.changeToDisposedError(),
        DisposedError leaf => leaf.changeToCapacityExceededError(cap: 4),
        CapacityExceededError leaf => leaf.changeToResultTooLargeError(
          limitBytes: 1024,
        ),
        ResultTooLargeError leaf => leaf.changeToBridgeOriginDeniedError(
          origin: 'https://example.test',
        ),
        BridgeOriginDeniedError leaf => leaf.changeToUnknownPlatformError(
          message: 'unknown platform',
          platformCode: 'E_MYSTERY',
        ),
        UnknownPlatformError leaf => leaf.changeToNetworkError(statusCode: 502),
      },
    );

    const emptyUnknown = UnknownPlatformError.fromTrusted(
      message: '',
      platformCode: null,
    );
    final decodedEmpty = WebResourceErrorWireCodecs.table.decodeWire(
      'unknown_platform_error',
      WebResourceErrorWireCodecs.table.encodeWire(emptyUnknown)!,
    );
    expect(decodedEmpty, emptyUnknown);
    expect((decodedEmpty as UnknownPlatformError).platformCode, isNull);

    final expectedCodes = <Type, String>{
      NetworkError: 'webview.loadFailed',
      TimeoutError: 'webview.timeout',
      HttpError: 'webview.loadFailed',
      CancelledError: 'webview.cancelled',
      TlsError: 'webview.loadFailed',
      PlatformUnsupportedError: 'webview.unsupported',
      PermissionError: 'webview.crossOrigin',
      DisposedError: 'webview.disposed',
      CapacityExceededError: 'webview.capacityExceeded',
      ResultTooLargeError: 'webview.resultTooLarge',
      BridgeOriginDeniedError: 'webview.crossOrigin',
      UnknownPlatformError: 'webview.unknown',
    };
    const mapper = WebViewFailureMapper();
    for (final leaf in leaves) {
      final platformCode = switch (leaf) {
        NetworkError() => 'network',
        TimeoutError() => 'timeout',
        HttpError() => 'http',
        CancelledError() => 'cancelled',
        TlsError() => 'net::err_ssl_protocol_error',
        PlatformUnsupportedError() => 'unsupported',
        PermissionError() => 'permission',
        DisposedError() => 'disposed',
        CapacityExceededError() => 'capacity',
        ResultTooLargeError() => 'toolarge',
        BridgeOriginDeniedError() => 'securityerror',
        UnknownPlatformError() => 'E_MYSTERY',
      };
      final message = switch (leaf) {
        NetworkError(:final message) => message,
        TimeoutError(:final message) => message,
        HttpError(:final message) => message,
        CancelledError(:final message) => message,
        TlsError(:final message) => message,
        PlatformUnsupportedError(:final message) => message,
        PermissionError(:final message) => message,
        DisposedError(:final message) => message,
        CapacityExceededError(:final message) => message,
        ResultTooLargeError(:final message) => message,
        BridgeOriginDeniedError(:final origin) => 'origin $origin',
        UnknownPlatformError(:final message) => message,
      };
      final statusCode = switch (leaf) {
        NetworkError(:final statusCode) => statusCode,
        HttpError(:final statusCode) => statusCode,
        _ => null,
      };
      final failure = mapper.map(
        platformCode: platformCode,
        message: message,
        statusCode: statusCode,
      );
      expect(
        failure.code,
        expectedCodes[leaf.runtimeType],
        reason: 'mapper classified ${leaf.runtimeType} as ${failure.code}',
      );
    }

    final classifiedTimeout = mapper.classify(
      TimeoutException('slow host'),
      StackTrace.empty,
    );
    expect(classifiedTimeout, isNotNull);
    expect(classifiedTimeout!.code, 'webview.timeout');
    final classifiedPlatform = mapper.classify(
      PlatformException(code: 'timeout', message: 'slow host'),
      StackTrace.empty,
    );
    expect(classifiedPlatform!.code, 'webview.timeout');
    expect(
      mapper.classify(classifiedTimeout, StackTrace.empty),
      same(classifiedTimeout),
    );
    expect(
      mapper.classify(const FormatException('raw'), StackTrace.empty),
      isNull,
    );
    final unknownFailure = mapper.map(platformCode: '', message: null);
    expect(unknownFailure.code, 'webview.unknown');
    expect(unknownFailure.message, 'The platform reported an unknown failure');
    expect(
      mapper.map(platformCode: 'timeout', message: 'slow').code,
      'webview.timeout',
    );

    _pass('REQ-09', 'Domain: WebResourceError taxonomy and failure mapping');
  });

  test('REQ-10: WebViewEvent sealed hierarchy (38 variants)', () async {
    final navigationState = NavigationState.fromTrusted(
      url: Uri.parse('https://example.test/'),
      title: 'Example',
      isLoading: false,
      progress: 1,
      canGoBack: true,
      canGoForward: false,
    );
    final webMessage = WebMessage.fromTrusted(
      channelId: 'channel-1',
      dataJson: '{"text":"héllo"}',
      sourceOrigin: 'https://example.test',
      sourceFrameId: 'frame-1',
    );
    final passkeyRequest = PasskeyRequest.fromTrusted(
      requestId: 'pk-req-1',
      kind: 'get',
      relyingParty: 'example.test',
      challenge: 'challenge-1',
      userJson: '{"id":"user-1"}',
      optionsJson: '{}',
    );
    final notification = WebNotification.fromTrusted(
      id: 'notification-1',
      title: 'Hello',
      body: 'Body',
      dataJson: '{"route":"/inbox"}',
    );
    final printFailure = PrintJobStateChanged.fromTrusted(
      webViewId: 'w1',
      jobId: 'job-1',
      state: PrintJobFailed.fromTrusted(code: 'E_PRINT', message: 'paper jam'),
    );
    final mediaFailure = MediaCaptureStateChanged.fromTrusted(
      webViewId: 'w1',
      state: MediaCaptureFailed.fromTrusted(
        code: 'E_MEDIA',
        message: 'camera denied',
      ),
    );

    final leaves = <WebViewEvent>[
      Created.fromTrusted(webViewId: 'w1'),
      LoadStarted.fromTrusted(
        webViewId: 'w1',
        url: Uri.parse('https://example.test/'),
      ),
      ProgressChanged.fromTrusted(webViewId: 'w1', progress: 0.5),
      LoadStopped.fromTrusted(
        webViewId: 'w1',
        url: Uri.parse('https://example.test/'),
        title: 'Example',
      ),
      LoadFailed.fromTrusted(
        webViewId: 'w1',
        code: 'net::err_failed',
        message: 'load failed',
        statusCode: 500,
        isMainFrame: true,
      ),
      NavigationStateChanged.fromTrusted(
        webViewId: 'w1',
        state: navigationState,
      ),
      BridgeMessageReceived.fromTrusted(
        webViewId: 'w1',
        messageId: 'message-1',
        handler: 'echo',
        payloadJson: '{"text":"héllo 世界"}',
        origin: 'https://example.test',
      ),
      CaptureRecorded.fromTrusted(webViewId: 'w1', exchangeId: 'ex-1'),
      Disposed.fromTrusted(webViewId: 'w1'),
      PageTitleChanged.fromTrusted(webViewId: 'w1', title: 'Example'),
      PageUrlChanged.fromTrusted(
        webViewId: 'w1',
        url: Uri.parse('https://example.test/page'),
      ),
      HistoryChanged.fromTrusted(
        webViewId: 'w1',
        canGoBack: true,
        canGoForward: false,
      ),
      WebMessageReceived.fromTrusted(webViewId: 'w1', message: webMessage),
      printFailure,
      mediaFailure,
      PasskeyRequested.fromTrusted(webViewId: 'w1', request: passkeyRequest),
      NotificationPermissionRequested.fromTrusted(
        webViewId: 'w1',
        requestId: 'req-1',
      ),
      NotificationClicked.fromTrusted(
        webViewId: 'w1',
        notification: notification,
      ),
      JavaScriptDialogRequested.fromTrusted(
        webViewId: 'w1',
        requestId: 'req-2',
        dialogKind: 'confirm',
        message: 'Proceed?',
        defaultText: 'yes',
      ),
      ConsoleMessageLogged.fromTrusted(
        webViewId: 'w1',
        level: 'info',
        text: 'hello console',
        source: 'app.js',
      ),
      HttpErrorReceived.fromTrusted(
        webViewId: 'w1',
        url: Uri.parse('https://example.test/missing'),
        statusCode: 404,
      ),
      NetworkErrorReceived.fromTrusted(
        webViewId: 'w1',
        url: Uri.parse('https://example.test/'),
        code: 'net::err_offline',
        description: 'offline',
      ),
      ProcessTerminated.fromTrusted(webViewId: 'w1', reason: 'oom'),
      ProcessUnresponsive.fromTrusted(webViewId: 'w1'),
      PermissionRequested.fromTrusted(
        webViewId: 'w1',
        requestId: 'req-3',
        resource: 'camera',
        origin: 'https://example.test',
      ),
      WindowRequested.fromTrusted(
        webViewId: 'w1',
        requestId: 'req-4',
        targetUrl: 'https://example.test/popup',
        windowFeaturesJson: '{"width":400}',
      ),
      NavigationRequested.fromTrusted(
        webViewId: 'w1',
        requestId: 'req-5',
        url: 'https://example.test/nav',
        isMainFrame: true,
        navigationType: 'other',
        isResponse: false,
        mimeType: 'text/html',
        canShowMIMEType: true,
        shouldPerformDownload: false,
      ),
      FileChooserRequested.fromTrusted(
        webViewId: 'w1',
        requestId: 'req-6',
        acceptTypesJson: '["image/*"]',
        allowsMultiple: true,
      ),
      FullscreenChanged.fromTrusted(webViewId: 'w1', isFullscreen: true),
      DownloadRequested.fromTrusted(
        webViewId: 'w1',
        requestId: 'req-7',
        url: 'https://example.test/file.bin',
        mimeType: 'application/octet-stream',
        filename: 'file.bin',
        disposition: 'attachment',
      ),
      DownloadProgressChanged.fromTrusted(
        webViewId: 'w1',
        downloadId: 'dl-1',
        receivedBytes: 10,
        totalBytes: 20,
        done: false,
      ),
      ContextMenuRequested.fromTrusted(
        webViewId: 'w1',
        requestId: 'req-8',
        linkUrl: 'https://example.test/link',
        imageUrl: 'https://example.test/image.png',
        selectionText: 'selected',
        isEditable: false,
        pageUrl: 'https://example.test/',
      ),
      ContextMenuEntrySelected.fromTrusted(webViewId: 'w1', entryId: 'entry-1'),
      HttpAuthRequested.fromTrusted(
        webViewId: 'w1',
        challengeId: 'ch-1',
        host: 'example.test',
        realm: 'Restricted',
        scheme: 'basic',
        previousFailure: false,
      ),
      ClientCertRequested.fromTrusted(
        webViewId: 'w1',
        challengeId: 'ch-2',
        protectedSpace: 'example.test',
        certificateAuthoritiesJson: '["ca"]',
      ),
      ServerTrustRequested.fromTrusted(
        webViewId: 'w1',
        challengeId: 'ch-3',
        protectedSpace: 'example.test',
        certificateJson: '{"subject":"CN=example.test"}',
      ),
      SslErrorOccurred.fromTrusted(
        webViewId: 'w1',
        challengeId: 'ch-4',
        url: 'https://example.test/',
        certificateJson: '{"subject":"CN=example.test"}',
      ),
      SafeBrowsingHitOccurred.fromTrusted(
        webViewId: 'w1',
        challengeId: 'ch-5',
        threatenedUrl: 'https://evil.test/',
        threatType: 'malware',
      ),
    ];
    expect(leaves, hasLength(38));
    expect(leaves.map((event) => event.runtimeType).toSet(), hasLength(38));

    _unionRoundTrip<WebViewEvent>(
      family: 'WebViewEvent',
      leaves: leaves,
      typeNameOf: WebViewEventWireCodecs.table.typeNameOf,
      encodeWire: WebViewEventWireCodecs.table.encodeWire,
      decodeWire: WebViewEventWireCodecs.table.decodeWire,
      switchAll: (value) => WebViewEventWhenE(value).when<String>(
        created: (leaf) => leaf.runtimeType.toString(),
        loadStarted: (leaf) => leaf.runtimeType.toString(),
        progressChanged: (leaf) => leaf.runtimeType.toString(),
        loadStopped: (leaf) => leaf.runtimeType.toString(),
        loadFailed: (leaf) => leaf.runtimeType.toString(),
        navigationStateChanged: (leaf) => leaf.runtimeType.toString(),
        bridgeMessageReceived: (leaf) => leaf.runtimeType.toString(),
        captureRecorded: (leaf) => leaf.runtimeType.toString(),
        disposed: (leaf) => leaf.runtimeType.toString(),
        pageTitleChanged: (leaf) => leaf.runtimeType.toString(),
        pageUrlChanged: (leaf) => leaf.runtimeType.toString(),
        historyChanged: (leaf) => leaf.runtimeType.toString(),
        webMessageReceived: (leaf) => leaf.runtimeType.toString(),
        printJobStateChanged: (leaf) => leaf.runtimeType.toString(),
        mediaCaptureStateChanged: (leaf) => leaf.runtimeType.toString(),
        passkeyRequested: (leaf) => leaf.runtimeType.toString(),
        notificationPermissionRequested: (leaf) => leaf.runtimeType.toString(),
        notificationClicked: (leaf) => leaf.runtimeType.toString(),
        javaScriptDialogRequested: (leaf) => leaf.runtimeType.toString(),
        consoleMessageLogged: (leaf) => leaf.runtimeType.toString(),
        httpErrorReceived: (leaf) => leaf.runtimeType.toString(),
        networkErrorReceived: (leaf) => leaf.runtimeType.toString(),
        processTerminated: (leaf) => leaf.runtimeType.toString(),
        processUnresponsive: (leaf) => leaf.runtimeType.toString(),
        permissionRequested: (leaf) => leaf.runtimeType.toString(),
        windowRequested: (leaf) => leaf.runtimeType.toString(),
        navigationRequested: (leaf) => leaf.runtimeType.toString(),
        fileChooserRequested: (leaf) => leaf.runtimeType.toString(),
        fullscreenChanged: (leaf) => leaf.runtimeType.toString(),
        downloadRequested: (leaf) => leaf.runtimeType.toString(),
        downloadProgressChanged: (leaf) => leaf.runtimeType.toString(),
        contextMenuRequested: (leaf) => leaf.runtimeType.toString(),
        contextMenuEntrySelected: (leaf) => leaf.runtimeType.toString(),
        httpAuthRequested: (leaf) => leaf.runtimeType.toString(),
        clientCertRequested: (leaf) => leaf.runtimeType.toString(),
        serverTrustRequested: (leaf) => leaf.runtimeType.toString(),
        sslErrorOccurred: (leaf) => leaf.runtimeType.toString(),
        safeBrowsingHitOccurred: (leaf) => leaf.runtimeType.toString(),
      ),
      morphAll: (value) => switch (value) {
        Created leaf => leaf.changeToDisposed(),
        LoadStarted leaf => leaf.changeToCreated(),
        ProgressChanged leaf => leaf.changeToCreated(),
        LoadStopped leaf => leaf.changeToCreated(),
        LoadFailed leaf => leaf.changeToCreated(),
        NavigationStateChanged leaf => leaf.changeToCreated(),
        BridgeMessageReceived leaf => leaf.changeToCreated(),
        CaptureRecorded leaf => leaf.changeToCreated(),
        Disposed leaf => leaf.changeToCreated(),
        PageTitleChanged leaf => leaf.changeToCreated(),
        PageUrlChanged leaf => leaf.changeToCreated(),
        HistoryChanged leaf => leaf.changeToCreated(),
        WebMessageReceived leaf => leaf.changeToCreated(),
        PrintJobStateChanged leaf => leaf.changeToCreated(),
        MediaCaptureStateChanged leaf => leaf.changeToCreated(),
        PasskeyRequested leaf => leaf.changeToCreated(),
        NotificationPermissionRequested leaf => leaf.changeToCreated(),
        NotificationClicked leaf => leaf.changeToCreated(),
        JavaScriptDialogRequested leaf => leaf.changeToCreated(),
        ConsoleMessageLogged leaf => leaf.changeToCreated(),
        HttpErrorReceived leaf => leaf.changeToCreated(),
        NetworkErrorReceived leaf => leaf.changeToCreated(),
        ProcessTerminated leaf => leaf.changeToCreated(),
        ProcessUnresponsive leaf => leaf.changeToCreated(),
        PermissionRequested leaf => leaf.changeToCreated(),
        WindowRequested leaf => leaf.changeToCreated(),
        NavigationRequested leaf => leaf.changeToCreated(),
        FileChooserRequested leaf => leaf.changeToCreated(),
        FullscreenChanged leaf => leaf.changeToCreated(),
        DownloadRequested leaf => leaf.changeToCreated(),
        DownloadProgressChanged leaf => leaf.changeToCreated(),
        ContextMenuRequested leaf => leaf.changeToCreated(),
        ContextMenuEntrySelected leaf => leaf.changeToCreated(),
        HttpAuthRequested leaf => leaf.changeToCreated(),
        ClientCertRequested leaf => leaf.changeToCreated(),
        ServerTrustRequested leaf => leaf.changeToCreated(),
        SslErrorOccurred leaf => leaf.changeToCreated(),
        SafeBrowsingHitOccurred leaf => leaf.changeToCreated(),
      },
    );

    final decodedPrint =
        WebViewEventWireCodecs.table.decodeWire(
              WebViewEventWireCodecs.table.typeNameOf(printFailure)!,
              WebViewEventWireCodecs.table.encodeWire(printFailure)!,
            )!
            as PrintJobStateChanged;
    expect(decodedPrint.state, isA<PrintJobFailed>());
    expect((decodedPrint.state as PrintJobFailed).code, 'E_PRINT');
    expect((decodedPrint.state as PrintJobFailed).message, 'paper jam');

    final decodedMedia =
        WebViewEventWireCodecs.table.decodeWire(
              WebViewEventWireCodecs.table.typeNameOf(mediaFailure)!,
              WebViewEventWireCodecs.table.encodeWire(mediaFailure)!,
            )!
            as MediaCaptureStateChanged;
    expect(decodedMedia.state, isA<MediaCaptureFailed>());
    expect((decodedMedia.state as MediaCaptureFailed).code, 'E_MEDIA');
    expect((decodedMedia.state as MediaCaptureFailed).message, 'camera denied');

    final byType = <Type, WebViewEvent>{
      for (final leaf in leaves) leaf.runtimeType: leaf,
    };
    final source = StreamController<WebViewEvent>();
    final events = WebViewEventStream(source.stream);
    final observed = <Type>[];
    final subscription = events.stream.listen(
      (event) => observed.add(event.runtimeType),
    );
    final representative = <WebViewEvent>[
      byType[Created]!,
      byType[LoadStarted]!,
      byType[LoadFailed]!,
      byType[NavigationStateChanged]!,
      byType[WebMessageReceived]!,
      byType[PrintJobStateChanged]!,
      byType[MediaCaptureStateChanged]!,
      byType[Disposed]!,
    ];
    for (final event in representative) {
      events.inject(event);
    }
    await Future<void>.delayed(Duration.zero);
    expect(observed, representative.map((event) => event.runtimeType).toList());
    await subscription.cancel();
    await events.dispose();
    await source.close();

    _pass('REQ-10', 'Domain: WebViewEvent sealed hierarchy (38 variants)');
  });

  test('REQ-11: core WebView intents and use cases', () async {
    final createIntent = CreateWebViewIntent(
      profileId: 'default',
      initialUrl: 'https://example.test/',
      settingsJson: '{"javaScriptEnabled":true}',
      instanceId: 'instance-1',
    );
    final disposeIntent = DisposeWebViewIntent(webViewId: 'w1');
    final goBackIntent = GoBackIntent(webViewId: 'w1');
    final goForwardIntent = GoForwardIntent(webViewId: 'w1');
    final loadIntent = LoadRequestIntent(
      webViewId: 'w1',
      loadType: 'remote',
      uri: 'https://example.test/page',
      method: 'post',
      headersJson: jsonEncode(<String, String>{
        'X-Custom': '1',
        'Accept': 'text/html',
      }),
      body: '{"hello":"world"}',
      baseUri: 'https://example.test/',
    );
    final readNavigationIntent = ReadNavigationStateIntent(webViewId: 'w1');
    final reloadIntent = ReloadIntent(webViewId: 'w1');
    final stopLoadingIntent = StopLoadingIntent(webViewId: 'w1');

    _expectCodecRoundTrip<CreateWebViewIntent>(
      label: 'CreateWebViewIntent',
      value: createIntent,
      typeNameOf: CreateWebViewIntentWireCodecs.table.typeNameOf,
      encodeWire: CreateWebViewIntentWireCodecs.table.encodeWire,
      decodeWire: CreateWebViewIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<DisposeWebViewIntent>(
      label: 'DisposeWebViewIntent',
      value: disposeIntent,
      typeNameOf: DisposeWebViewIntentWireCodecs.table.typeNameOf,
      encodeWire: DisposeWebViewIntentWireCodecs.table.encodeWire,
      decodeWire: DisposeWebViewIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<GoBackIntent>(
      label: 'GoBackIntent',
      value: goBackIntent,
      typeNameOf: GoBackIntentWireCodecs.table.typeNameOf,
      encodeWire: GoBackIntentWireCodecs.table.encodeWire,
      decodeWire: GoBackIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<GoForwardIntent>(
      label: 'GoForwardIntent',
      value: goForwardIntent,
      typeNameOf: GoForwardIntentWireCodecs.table.typeNameOf,
      encodeWire: GoForwardIntentWireCodecs.table.encodeWire,
      decodeWire: GoForwardIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<LoadRequestIntent>(
      label: 'LoadRequestIntent',
      value: loadIntent,
      typeNameOf: LoadRequestIntentWireCodecs.table.typeNameOf,
      encodeWire: LoadRequestIntentWireCodecs.table.encodeWire,
      decodeWire: LoadRequestIntentWireCodecs.table.decodeWire,
    );
    expect(loadIntent.method, 'post');
    expect(jsonDecode(loadIntent.headersJson), <String, String>{
      'X-Custom': '1',
      'Accept': 'text/html',
    });
    _expectCodecRoundTrip<ReadNavigationStateIntent>(
      label: 'ReadNavigationStateIntent',
      value: readNavigationIntent,
      typeNameOf: ReadNavigationStateIntentWireCodecs.table.typeNameOf,
      encodeWire: ReadNavigationStateIntentWireCodecs.table.encodeWire,
      decodeWire: ReadNavigationStateIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<ReloadIntent>(
      label: 'ReloadIntent',
      value: reloadIntent,
      typeNameOf: ReloadIntentWireCodecs.table.typeNameOf,
      encodeWire: ReloadIntentWireCodecs.table.encodeWire,
      decodeWire: ReloadIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<StopLoadingIntent>(
      label: 'StopLoadingIntent',
      value: stopLoadingIntent,
      typeNameOf: StopLoadingIntentWireCodecs.table.typeNameOf,
      encodeWire: StopLoadingIntentWireCodecs.table.encodeWire,
      decodeWire: StopLoadingIntentWireCodecs.table.decodeWire,
    );

    final port = FakeWebViewPlatform();
    final ctx = ZfaContext.root();
    final cases =
        <
          (
            String,
            String,
            Matcher,
            Future<Result<dynamic, AppFailure>> Function(),
          )
        >[
          (
            'CreateWebViewUseCase',
            'createView',
            isA<WebViewHandle>(),
            () => CreateWebViewUseCase(port).call(createIntent, ctx),
          ),
          (
            'DisposeWebViewUseCase',
            'disposeView',
            isA<WebViewHandle>(),
            () => DisposeWebViewUseCase(port).call(disposeIntent, ctx),
          ),
          (
            'GoBackUseCase',
            'goBack',
            isA<NavigationState>(),
            () => GoBackUseCase(port).call(goBackIntent, ctx),
          ),
          (
            'GoForwardUseCase',
            'goForward',
            isA<NavigationState>(),
            () => GoForwardUseCase(port).call(goForwardIntent, ctx),
          ),
          (
            'LoadRequestUseCase',
            'loadRequest',
            isA<NavigationState>(),
            () => LoadRequestUseCase(port).call(loadIntent, ctx),
          ),
          (
            'ReadNavigationStateUseCase',
            'readNavigationState',
            isA<NavigationState>(),
            () =>
                ReadNavigationStateUseCase(port)
                    .call(readNavigationIntent, ctx),
          ),
          (
            'ReloadUseCase',
            'reload',
            isA<NavigationState>(),
            () => ReloadUseCase(port).call(reloadIntent, ctx),
          ),
          (
            'StopLoadingUseCase',
            'stopLoading',
            isA<NavigationState>(),
            () => StopLoadingUseCase(port).call(stopLoadingIntent, ctx),
          ),
        ];
    for (final (label, _, matcher, run) in cases) {
      final result = await run();
      expect(result.isOk, isTrue, reason: '$label: ${result.errorOrNull}');
      expect(result.valueOrNull, matcher, reason: label);
    }
    expect(port.calls, [for (final entry in cases) entry.$2]);
    expect(port.intents, <Object>[
      createIntent,
      disposeIntent,
      goBackIntent,
      goForwardIntent,
      loadIntent,
      readNavigationIntent,
      reloadIntent,
      stopLoadingIntent,
    ]);
    port.failure = AppFailure.unexpected(
      message: 'simulated',
      code: 'webview.simulated',
    );
    for (final (label, _, _, run) in cases) {
      final result = await run();
      expect(
        result.isErr,
        isTrue,
        reason: '$label should surface the port failure',
      );
      expect(result.errorOrNull!.code, 'webview.simulated');
    }
    port.failure = null;
    await port.close();

    _pass('REQ-11', 'Domain: core WebView intents and use cases');
  });

  test(
    'REQ-12: history, settings and page-info intents and use cases',
    () async {
      final goToEntryIntent = GoToHistoryEntryIntent(webViewId: 'w1', index: 1);
      final readEffectiveSettingsIntent = ReadEffectiveSettingsIntent(
        webViewId: 'w1',
      );
      final readPageInfoIntent = ReadPageInfoIntent(webViewId: 'w1');
      final readWebHistoryIntent = ReadWebHistoryIntent(webViewId: 'w1');
      final reloadFromOriginIntent = ReloadFromOriginIntent(webViewId: 'w1');

      _expectCodecRoundTrip<GoToHistoryEntryIntent>(
        label: 'GoToHistoryEntryIntent',
        value: goToEntryIntent,
        typeNameOf: GoToHistoryEntryIntentWireCodecs.table.typeNameOf,
        encodeWire: GoToHistoryEntryIntentWireCodecs.table.encodeWire,
        decodeWire: GoToHistoryEntryIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ReadEffectiveSettingsIntent>(
        label: 'ReadEffectiveSettingsIntent',
        value: readEffectiveSettingsIntent,
        typeNameOf: ReadEffectiveSettingsIntentWireCodecs.table.typeNameOf,
        encodeWire: ReadEffectiveSettingsIntentWireCodecs.table.encodeWire,
        decodeWire: ReadEffectiveSettingsIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ReadPageInfoIntent>(
        label: 'ReadPageInfoIntent',
        value: readPageInfoIntent,
        typeNameOf: ReadPageInfoIntentWireCodecs.table.typeNameOf,
        encodeWire: ReadPageInfoIntentWireCodecs.table.encodeWire,
        decodeWire: ReadPageInfoIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ReadWebHistoryIntent>(
        label: 'ReadWebHistoryIntent',
        value: readWebHistoryIntent,
        typeNameOf: ReadWebHistoryIntentWireCodecs.table.typeNameOf,
        encodeWire: ReadWebHistoryIntentWireCodecs.table.encodeWire,
        decodeWire: ReadWebHistoryIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ReloadFromOriginIntent>(
        label: 'ReloadFromOriginIntent',
        value: reloadFromOriginIntent,
        typeNameOf: ReloadFromOriginIntentWireCodecs.table.typeNameOf,
        encodeWire: ReloadFromOriginIntentWireCodecs.table.encodeWire,
        decodeWire: ReloadFromOriginIntentWireCodecs.table.decodeWire,
      );

      final port = FakeWebViewPlatform();
      final ctx = ZfaContext.root();
      final cases =
          <
            (
              String,
              String,
              Matcher,
              Future<Result<dynamic, AppFailure>> Function(),
            )
          >[
            (
              'GoToHistoryEntryUseCase',
              'goToHistoryEntry',
              isA<NavigationState>(),
              () => GoToHistoryEntryUseCase(port).call(goToEntryIntent, ctx),
            ),
            (
              'ReadEffectiveSettingsUseCase',
              'readEffectiveSettings',
              isA<EffectiveSettings>(),
              () =>
                  ReadEffectiveSettingsUseCase(port)
                      .call(readEffectiveSettingsIntent, ctx),
            ),
            (
              'ReadPageInfoUseCase',
              'readPageInfo',
              isA<PageInfo>(),
              () => ReadPageInfoUseCase(port).call(readPageInfoIntent, ctx),
            ),
            (
              'ReadWebHistoryUseCase',
              'readWebHistory',
              isA<WebHistory>(),
              () => ReadWebHistoryUseCase(port).call(readWebHistoryIntent, ctx),
            ),
            (
              'ReloadFromOriginUseCase',
              'reloadFromOrigin',
              isA<NavigationState>(),
              () =>
                  ReloadFromOriginUseCase(port)
                      .call(reloadFromOriginIntent, ctx),
            ),
          ];
      for (final (label, _, matcher, run) in cases) {
        final result = await run();
        expect(result.isOk, isTrue, reason: '$label: ${result.errorOrNull}');
        expect(result.valueOrNull, matcher, reason: label);
      }
      expect(port.calls, [for (final entry in cases) entry.$2]);
      expect(port.intents, <Object>[
        goToEntryIntent,
        readEffectiveSettingsIntent,
        readPageInfoIntent,
        readWebHistoryIntent,
        reloadFromOriginIntent,
      ]);
      port.failure = AppFailure.unexpected(
        message: 'simulated',
        code: 'webview.simulated',
      );
      for (final (label, _, _, run) in cases) {
        final result = await run();
        expect(result.isErr, isTrue, reason: '$label should surface failure');
        expect(result.errorOrNull!.code, 'webview.simulated');
      }
      port.failure = AppFailure.notFound(
        message: 'history entry 99 is out of range',
        code: 'webview.historyOutOfRange',
      );
      final outOfRange = await GoToHistoryEntryUseCase(port)
          .call(GoToHistoryEntryIntent(webViewId: 'w1', index: 99), ctx);
      expect(outOfRange.isErr, isTrue);
      expect(outOfRange.errorOrNull!.code, 'webview.historyOutOfRange');
      port.failure = null;
      await port.close();

      _pass(
        'REQ-12',
        'Domain: history, settings and page-info intents/use cases',
      );
    },
  );

  test(
    'REQ-13: headless, cookies, storage, capture, browser and JS eval',
    () async {
      final captureLog = CaptureLog.fromTrusted(
        exchanges: <CapturedExchange>[
          _exchange('ex-1', body: 'hello'),
          _exchange('ex-2'),
        ],
      );
      _expectEntityRoundTrip(
        'CaptureLog',
        captureLog,
        captureLog.toWire(),
        (wire) => CaptureLog.fromWire(wire).valueOrNull,
      );
      final storageSnapshot = StorageSnapshot.fromTrusted(
        area: 'local',
        entries: const <String, String>{'k': 'v', 'n': '1'},
      );
      _expectEntityRoundTrip(
        'StorageSnapshot',
        storageSnapshot,
        storageSnapshot.toWire(),
        (wire) => StorageSnapshot.fromWire(wire).valueOrNull,
      );

      final createHeadlessIntent = CreateHeadlessWebViewIntent(
        profileId: 'private',
        initialUrl: 'https://example.test/',
        settingsJson: '{"javaScriptEnabled":true}',
        maxLiveInstances: 2,
      );
      final readCookiesIntent = ReadCookiesIntent(
        webViewId: 'w1',
        url: 'https://example.test/',
      );
      final setCookieIntent = SetCookieIntent(
        webViewId: 'w1',
        name: 'session',
        value: 'v1',
        domain: 'example.com',
        path: '/',
        expiresAt: '2027-01-01T00:00:00.000Z',
        secure: true,
        httpOnly: true,
        sameSite: 'lax',
      );
      final deleteCookieIntent = DeleteCookieIntent(
        webViewId: 'w1',
        name: 'session',
        domain: 'example.com',
        path: '/',
      );
      final writeStorageIntent = WriteStorageIntent(
        webViewId: 'w1',
        area: 'local',
        entriesJson: jsonEncode(<String, String>{'k': 'v'}),
        origin: 'https://example.test',
      );
      final readStorageIntent = ReadStorageIntent(
        webViewId: 'w1',
        area: 'local',
        origin: 'https://example.test',
      );
      final clearStorageIntent = ClearStorageIntent(
        webViewId: 'w1',
        area: 'session',
        origin: null,
      );
      final startCaptureIntent = StartCaptureIntent(
        webViewId: 'w1',
        capacity: 10,
        bodyByteLimit: 1024,
      );
      final stopCaptureIntent = StopCaptureIntent(webViewId: 'w1');
      final readCapturedExchangesIntent = ReadCapturedExchangesIntent(
        webViewId: 'w1',
        limit: 5,
      );
      final openBrowserIntent = OpenBrowserIntent(
        url: 'https://example.test/browser',
        chromeJson: jsonEncode(<String, Object?>{
          'showToolbar': true,
          'backgroundColor': 0xFFFFFFFF,
        }),
      );
      final closeBrowserIntent = CloseBrowserIntent(webViewId: 'w1');
      final evaluateIntent = EvaluateJavaScriptIntent(
        webViewId: 'w1',
        script: '1 + 1',
      );

      _expectCodecRoundTrip<CreateHeadlessWebViewIntent>(
        label: 'CreateHeadlessWebViewIntent',
        value: createHeadlessIntent,
        typeNameOf: CreateHeadlessWebViewIntentWireCodecs.table.typeNameOf,
        encodeWire: CreateHeadlessWebViewIntentWireCodecs.table.encodeWire,
        decodeWire: CreateHeadlessWebViewIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ReadCookiesIntent>(
        label: 'ReadCookiesIntent',
        value: readCookiesIntent,
        typeNameOf: ReadCookiesIntentWireCodecs.table.typeNameOf,
        encodeWire: ReadCookiesIntentWireCodecs.table.encodeWire,
        decodeWire: ReadCookiesIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<SetCookieIntent>(
        label: 'SetCookieIntent',
        value: setCookieIntent,
        typeNameOf: SetCookieIntentWireCodecs.table.typeNameOf,
        encodeWire: SetCookieIntentWireCodecs.table.encodeWire,
        decodeWire: SetCookieIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<DeleteCookieIntent>(
        label: 'DeleteCookieIntent',
        value: deleteCookieIntent,
        typeNameOf: DeleteCookieIntentWireCodecs.table.typeNameOf,
        encodeWire: DeleteCookieIntentWireCodecs.table.encodeWire,
        decodeWire: DeleteCookieIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<WriteStorageIntent>(
        label: 'WriteStorageIntent',
        value: writeStorageIntent,
        typeNameOf: WriteStorageIntentWireCodecs.table.typeNameOf,
        encodeWire: WriteStorageIntentWireCodecs.table.encodeWire,
        decodeWire: WriteStorageIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ReadStorageIntent>(
        label: 'ReadStorageIntent',
        value: readStorageIntent,
        typeNameOf: ReadStorageIntentWireCodecs.table.typeNameOf,
        encodeWire: ReadStorageIntentWireCodecs.table.encodeWire,
        decodeWire: ReadStorageIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ClearStorageIntent>(
        label: 'ClearStorageIntent',
        value: clearStorageIntent,
        typeNameOf: ClearStorageIntentWireCodecs.table.typeNameOf,
        encodeWire: ClearStorageIntentWireCodecs.table.encodeWire,
        decodeWire: ClearStorageIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<StartCaptureIntent>(
        label: 'StartCaptureIntent',
        value: startCaptureIntent,
        typeNameOf: StartCaptureIntentWireCodecs.table.typeNameOf,
        encodeWire: StartCaptureIntentWireCodecs.table.encodeWire,
        decodeWire: StartCaptureIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<StopCaptureIntent>(
        label: 'StopCaptureIntent',
        value: stopCaptureIntent,
        typeNameOf: StopCaptureIntentWireCodecs.table.typeNameOf,
        encodeWire: StopCaptureIntentWireCodecs.table.encodeWire,
        decodeWire: StopCaptureIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ReadCapturedExchangesIntent>(
        label: 'ReadCapturedExchangesIntent',
        value: readCapturedExchangesIntent,
        typeNameOf: ReadCapturedExchangesIntentWireCodecs.table.typeNameOf,
        encodeWire: ReadCapturedExchangesIntentWireCodecs.table.encodeWire,
        decodeWire: ReadCapturedExchangesIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<OpenBrowserIntent>(
        label: 'OpenBrowserIntent',
        value: openBrowserIntent,
        typeNameOf: OpenBrowserIntentWireCodecs.table.typeNameOf,
        encodeWire: OpenBrowserIntentWireCodecs.table.encodeWire,
        decodeWire: OpenBrowserIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<CloseBrowserIntent>(
        label: 'CloseBrowserIntent',
        value: closeBrowserIntent,
        typeNameOf: CloseBrowserIntentWireCodecs.table.typeNameOf,
        encodeWire: CloseBrowserIntentWireCodecs.table.encodeWire,
        decodeWire: CloseBrowserIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<EvaluateJavaScriptIntent>(
        label: 'EvaluateJavaScriptIntent',
        value: evaluateIntent,
        typeNameOf: EvaluateJavaScriptIntentWireCodecs.table.typeNameOf,
        encodeWire: EvaluateJavaScriptIntentWireCodecs.table.encodeWire,
        decodeWire: EvaluateJavaScriptIntentWireCodecs.table.decodeWire,
      );

      final port = FakeWebViewPlatform();
      final ctx = ZfaContext.root();
      final cases =
          <
            (
              String,
              String,
              Matcher,
              Future<Result<dynamic, AppFailure>> Function(),
            )
          >[
            (
              'CreateHeadlessWebViewUseCase',
              'createHeadlessView',
              isA<WebViewHandle>(),
              () =>
                  CreateHeadlessWebViewUseCase(port)
                      .call(createHeadlessIntent, ctx),
            ),
            (
              'ReadCookiesUseCase',
              'readCookies',
              isA<CookieCollection>(),
              () => ReadCookiesUseCase(port).call(readCookiesIntent, ctx),
            ),
            (
              'SetCookieUseCase',
              'setCookie',
              isA<Cookie>(),
              () => SetCookieUseCase(port).call(setCookieIntent, ctx),
            ),
            (
              'DeleteCookieUseCase',
              'deleteCookie',
              isA<WebViewHandle>(),
              () => DeleteCookieUseCase(port).call(deleteCookieIntent, ctx),
            ),
            (
              'WriteStorageUseCase',
              'writeStorage',
              isA<StorageSnapshot>(),
              () => WriteStorageUseCase(port).call(writeStorageIntent, ctx),
            ),
            (
              'ReadStorageUseCase',
              'readStorage',
              isA<StorageSnapshot>(),
              () => ReadStorageUseCase(port).call(readStorageIntent, ctx),
            ),
            (
              'ClearStorageUseCase',
              'clearStorage',
              isA<StorageSnapshot>(),
              () => ClearStorageUseCase(port).call(clearStorageIntent, ctx),
            ),
            (
              'StartCaptureUseCase',
              'startCapture',
              isA<CaptureLog>(),
              () => StartCaptureUseCase(port).call(startCaptureIntent, ctx),
            ),
            (
              'StopCaptureUseCase',
              'stopCapture',
              isA<CaptureLog>(),
              () => StopCaptureUseCase(port).call(stopCaptureIntent, ctx),
            ),
            (
              'ReadCapturedExchangesUseCase',
              'readCapturedExchanges',
              isA<CaptureLog>(),
              () =>
                  ReadCapturedExchangesUseCase(port)
                      .call(readCapturedExchangesIntent, ctx),
            ),
            (
              'OpenBrowserUseCase',
              'openBrowser',
              isA<WebViewHandle>(),
              () => OpenBrowserUseCase(port).call(openBrowserIntent, ctx),
            ),
            (
              'CloseBrowserUseCase',
              'closeBrowser',
              isA<WebViewHandle>(),
              () => CloseBrowserUseCase(port).call(closeBrowserIntent, ctx),
            ),
            (
              'EvaluateJavaScriptUseCase',
              'evaluateJavaScript',
              isA<JavaScriptNull>(),
              () => EvaluateJavaScriptUseCase(port).call(evaluateIntent, ctx),
            ),
          ];
      for (final (label, _, matcher, run) in cases) {
        final result = await run();
        expect(result.isOk, isTrue, reason: '$label: ${result.errorOrNull}');
        expect(result.valueOrNull, matcher, reason: label);
      }
      expect(port.calls, [for (final entry in cases) entry.$2]);
      expect(port.intents, <Object>[
        createHeadlessIntent,
        readCookiesIntent,
        setCookieIntent,
        deleteCookieIntent,
        writeStorageIntent,
        readStorageIntent,
        clearStorageIntent,
        startCaptureIntent,
        stopCaptureIntent,
        readCapturedExchangesIntent,
        openBrowserIntent,
        closeBrowserIntent,
        evaluateIntent,
      ]);

      port.evaluateResult = const JavaScriptException.fromTrusted(
        message: 'boom',
        stack: 'trace',
      );
      final exceptionResult = await EvaluateJavaScriptUseCase(port)
          .call(evaluateIntent, ctx);
      expect(exceptionResult.isOk, isTrue);
      expect(exceptionResult.valueOrNull, isA<JavaScriptException>());
      expect(
        (exceptionResult.valueOrNull as JavaScriptException).message,
        'boom',
      );
      port.evaluateResult = const JavaScriptResultTooLarge.fromTrusted(
        limitBytes: 4096,
      );
      final tooLargeResult = await EvaluateJavaScriptUseCase(port)
          .call(evaluateIntent, ctx);
      expect(tooLargeResult.isOk, isTrue);
      expect(tooLargeResult.valueOrNull, isA<JavaScriptResultTooLarge>());
      expect(
        (tooLargeResult.valueOrNull as JavaScriptResultTooLarge).limitBytes,
        4096,
      );
      port.evaluateResult = const JavaScriptNull();

      port.failure = AppFailure.unexpected(
        message: 'simulated',
        code: 'webview.simulated',
      );
      for (final (label, _, _, run) in cases) {
        final result = await run();
        expect(result.isErr, isTrue, reason: '$label should surface failure');
        expect(result.errorOrNull!.code, 'webview.simulated');
      }
      port.failure = null;
      await port.close();

      _pass(
        'REQ-13',
        'Domain: headless, cookies, storage, capture, browser, JS eval',
      );
    },
  );

  test('REQ-14: media, PDF, print, find, screenshot and web archive', () async {
    final findSession = FindSession.fromTrusted(
      query: 'needle',
      matchCount: 3,
      activeIndex: 0,
    );
    _expectEntityRoundTrip(
      'FindSession',
      findSession,
      findSession.toWire(),
      (wire) => FindSession.fromWire(wire).valueOrNull,
    );

    _unionRoundTrip<MediaCaptureState>(
      family: 'MediaCaptureState',
      leaves: <MediaCaptureState>[
        MediaCaptureStarted.fromTrusted(camera: true, microphone: false),
        MediaCaptureStopped.fromTrusted(camera: false, microphone: false),
        MediaCaptureFailed.fromTrusted(
          code: 'E_MEDIA',
          message: 'camera denied',
        ),
      ],
      typeNameOf: MediaCaptureStateWireCodecs.table.typeNameOf,
      encodeWire: MediaCaptureStateWireCodecs.table.encodeWire,
      decodeWire: MediaCaptureStateWireCodecs.table.decodeWire,
      switchAll: (value) => MediaCaptureStateWhenE(value).when<String>(
        mediaCaptureStarted: (leaf) => leaf.runtimeType.toString(),
        mediaCaptureStopped: (leaf) => leaf.runtimeType.toString(),
        mediaCaptureFailed: (leaf) => leaf.runtimeType.toString(),
      ),
      morphAll: (value) => switch (value) {
        MediaCaptureStarted leaf => leaf.changeToMediaCaptureStopped(),
        MediaCaptureStopped leaf => leaf.changeToMediaCaptureFailed(
          code: 'E_MEDIA',
          message: 'stopped',
        ),
        MediaCaptureFailed leaf => leaf.changeToMediaCaptureStarted(
          camera: true,
          microphone: false,
        ),
      },
    );

    final pdfPageSize = PdfPageSize.fromTrusted(width: 612, height: 792);
    _expectEntityRoundTrip(
      'PdfPageSize',
      pdfPageSize,
      pdfPageSize.toWire(),
      (wire) => PdfPageSize.fromWire(wire).valueOrNull,
    );
    final pdfMargins = PdfMargins.fromTrusted(
      top: 36,
      right: 24,
      bottom: 36,
      left: 24,
    );
    _expectEntityRoundTrip(
      'PdfMargins',
      pdfMargins,
      pdfMargins.toWire(),
      (wire) => PdfMargins.fromWire(wire).valueOrNull,
    );
    final pdfOptions = PdfOptions.fromTrusted(
      pageSize: pdfPageSize,
      margins: pdfMargins,
      background: true,
    );
    _expectEntityRoundTrip(
      'PdfOptions',
      pdfOptions,
      pdfOptions.toWire(),
      (wire) => PdfOptions.fromWire(wire).valueOrNull,
    );
    final pdfDocument = PdfDocument.fromTrusted(
      bytes: const <int>[1, 2, 3],
      pageCount: 1,
    );
    _expectEntityRoundTrip(
      'PdfDocument',
      pdfDocument,
      pdfDocument.toWire(),
      (wire) => PdfDocument.fromWire(wire).valueOrNull,
    );
    final emptyPdf = PdfDocument.fromTrusted(
      bytes: const <int>[],
      pageCount: 0,
    );
    _expectEntityRoundTrip(
      'PdfDocument(empty)',
      emptyPdf,
      emptyPdf.toWire(),
      (wire) => PdfDocument.fromWire(wire).valueOrNull,
    );
    expect(emptyPdf.bytes, isEmpty);

    _unionRoundTrip<PrintJobState>(
      family: 'PrintJobState',
      leaves: const <PrintJobState>[
        PrintJobQueued(),
        PrintJobPrinting(),
        PrintJobCompleted(),
        PrintJobFailed.fromTrusted(code: 'E_PRINT', message: 'paper jam'),
      ],
      typeNameOf: PrintJobStateWireCodecs.table.typeNameOf,
      encodeWire: PrintJobStateWireCodecs.table.encodeWire,
      decodeWire: PrintJobStateWireCodecs.table.decodeWire,
      switchAll: (value) => PrintJobStateWhenE(value).when<String>(
        printJobQueued: (leaf) => leaf.runtimeType.toString(),
        printJobPrinting: (leaf) => leaf.runtimeType.toString(),
        printJobCompleted: (leaf) => leaf.runtimeType.toString(),
        printJobFailed: (leaf) => leaf.runtimeType.toString(),
      ),
      morphAll: (value) => switch (value) {
        PrintJobQueued leaf => leaf.changeToPrintJobPrinting(),
        PrintJobPrinting leaf => leaf.changeToPrintJobCompleted(),
        PrintJobCompleted leaf => leaf.changeToPrintJobFailed(
          code: 'E_PRINT',
          message: 'failed',
        ),
        PrintJobFailed leaf => leaf.changeToPrintJobQueued(),
      },
    );

    final printJob = PrintJob.fromTrusted(
      webViewId: 'w1',
      id: 'job-1',
      name: 'Invoice',
      state: const PrintJobFailed.fromTrusted(
        code: 'E_PRINT',
        message: 'paper jam',
      ),
    );
    _expectEntityRoundTrip(
      'PrintJob',
      printJob,
      printJob.toWire(),
      (wire) => PrintJob.fromWire(wire).valueOrNull,
    );
    expect(printJob.principalKey, (webViewId: 'w1', id: 'job-1'));
    expect(
      PrintJobFields.key.equals(webViewId: 'w1', id: 'job-1').matches(printJob),
      isTrue,
    );
    expect(
      PrintJobFields.key
          .isIn(<PrintJobKey>[printJob.principalKey])
          .matches(printJob),
      isTrue,
    );
    expect(PrintJobFields.key.asc(), isNotNull);
    expect(PrintJobFields.key.desc(), isNotNull);
    final legacyPrintJob = <String, Object?>{
      'id': 'job-1',
      'name': 'Invoice',
      'state': const PrintJobQueued().toWire(),
    };
    final migratedPrintJob = migratePrintJobWire(legacyPrintJob, 1);
    expect(migratedPrintJob['webViewId'], '');
    expect(legacyPrintJob.containsKey('webViewId'), isFalse);
    final upgradedPrintJob = PrintJob.fromWire(migratedPrintJob).valueOrNull;
    expect(upgradedPrintJob, isNotNull);
    expect(upgradedPrintJob!.webViewId, '');
    expect(upgradedPrintJob.state, const PrintJobQueued());

    final printSettings = PrintSettings.fromTrusted(
      options: pdfOptions,
      copies: 2,
    );
    _expectEntityRoundTrip(
      'PrintSettings',
      printSettings,
      printSettings.toWire(),
      (wire) => PrintSettings.fromWire(wire).valueOrNull,
    );

    final screenshot = Screenshot.fromTrusted(
      bytes: const <int>[1, 2, 3],
      width: 100,
      height: 200,
    );
    _expectEntityRoundTrip(
      'Screenshot',
      screenshot,
      screenshot.toWire(),
      (wire) => Screenshot.fromWire(wire).valueOrNull,
    );
    final emptyScreenshot = Screenshot.fromTrusted(
      bytes: const <int>[],
      width: 0,
      height: 0,
    );
    _expectEntityRoundTrip(
      'Screenshot(empty)',
      emptyScreenshot,
      emptyScreenshot.toWire(),
      (wire) => Screenshot.fromWire(wire).valueOrNull,
    );
    expect(emptyScreenshot.bytes, isEmpty);

    final webArchive = WebArchive.fromTrusted(
      bytes: const <int>[1, 2, 3],
      mimeType: 'application/x-webarchive',
    );
    _expectEntityRoundTrip(
      'WebArchive',
      webArchive,
      webArchive.toWire(),
      (wire) => WebArchive.fromWire(wire).valueOrNull,
    );

    final captureScreenshotIntent = CaptureScreenshotIntent(
      webViewId: 'w1',
      x: 0,
      y: 0,
      width: 100,
      height: 200,
    );
    final clearFindIntent = ClearFindIntent(webViewId: 'w1');
    final createPdfIntent = CreatePdfIntent(
      webViewId: 'w1',
      pageWidth: 612,
      pageHeight: 792,
      marginTop: 36,
      marginRight: 24,
      marginBottom: 36,
      marginLeft: 24,
      background: true,
    );
    final findInPageIntent = FindInPageIntent(webViewId: 'w1', query: 'needle');
    final findNextIntent = FindNextIntent(webViewId: 'w1');
    final findPreviousIntent = FindPreviousIntent(webViewId: 'w1');
    final openWebArchiveIntent = OpenWebArchiveIntent(
      webViewId: 'w1',
      data: const <int>[1, 2, 3],
      mimeType: 'application/x-webarchive',
    );
    final printPageIntent = PrintPageIntent(
      webViewId: 'w1',
      jobName: 'Invoice',
      frameName: 'main',
      pageWidth: 612,
      pageHeight: 792,
      marginTop: 36,
      marginRight: 24,
      marginBottom: 36,
      marginLeft: 24,
      background: false,
      copies: 2,
    );
    final saveWebArchiveIntent = SaveWebArchiveIntent(webViewId: 'w1');
    final stopMediaCaptureIntent = StopMediaCaptureIntent(webViewId: 'w1');

    _expectCodecRoundTrip<CaptureScreenshotIntent>(
      label: 'CaptureScreenshotIntent',
      value: captureScreenshotIntent,
      typeNameOf: CaptureScreenshotIntentWireCodecs.table.typeNameOf,
      encodeWire: CaptureScreenshotIntentWireCodecs.table.encodeWire,
      decodeWire: CaptureScreenshotIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<ClearFindIntent>(
      label: 'ClearFindIntent',
      value: clearFindIntent,
      typeNameOf: ClearFindIntentWireCodecs.table.typeNameOf,
      encodeWire: ClearFindIntentWireCodecs.table.encodeWire,
      decodeWire: ClearFindIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<CreatePdfIntent>(
      label: 'CreatePdfIntent',
      value: createPdfIntent,
      typeNameOf: CreatePdfIntentWireCodecs.table.typeNameOf,
      encodeWire: CreatePdfIntentWireCodecs.table.encodeWire,
      decodeWire: CreatePdfIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<FindInPageIntent>(
      label: 'FindInPageIntent',
      value: findInPageIntent,
      typeNameOf: FindInPageIntentWireCodecs.table.typeNameOf,
      encodeWire: FindInPageIntentWireCodecs.table.encodeWire,
      decodeWire: FindInPageIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<FindNextIntent>(
      label: 'FindNextIntent',
      value: findNextIntent,
      typeNameOf: FindNextIntentWireCodecs.table.typeNameOf,
      encodeWire: FindNextIntentWireCodecs.table.encodeWire,
      decodeWire: FindNextIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<FindPreviousIntent>(
      label: 'FindPreviousIntent',
      value: findPreviousIntent,
      typeNameOf: FindPreviousIntentWireCodecs.table.typeNameOf,
      encodeWire: FindPreviousIntentWireCodecs.table.encodeWire,
      decodeWire: FindPreviousIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<OpenWebArchiveIntent>(
      label: 'OpenWebArchiveIntent',
      value: openWebArchiveIntent,
      typeNameOf: OpenWebArchiveIntentWireCodecs.table.typeNameOf,
      encodeWire: OpenWebArchiveIntentWireCodecs.table.encodeWire,
      decodeWire: OpenWebArchiveIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<PrintPageIntent>(
      label: 'PrintPageIntent',
      value: printPageIntent,
      typeNameOf: PrintPageIntentWireCodecs.table.typeNameOf,
      encodeWire: PrintPageIntentWireCodecs.table.encodeWire,
      decodeWire: PrintPageIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<SaveWebArchiveIntent>(
      label: 'SaveWebArchiveIntent',
      value: saveWebArchiveIntent,
      typeNameOf: SaveWebArchiveIntentWireCodecs.table.typeNameOf,
      encodeWire: SaveWebArchiveIntentWireCodecs.table.encodeWire,
      decodeWire: SaveWebArchiveIntentWireCodecs.table.decodeWire,
    );
    _expectCodecRoundTrip<StopMediaCaptureIntent>(
      label: 'StopMediaCaptureIntent',
      value: stopMediaCaptureIntent,
      typeNameOf: StopMediaCaptureIntentWireCodecs.table.typeNameOf,
      encodeWire: StopMediaCaptureIntentWireCodecs.table.encodeWire,
      decodeWire: StopMediaCaptureIntentWireCodecs.table.decodeWire,
    );

    final port = FakeWebViewPlatform();
    final ctx = ZfaContext.root();
    final cases =
        <
          (
            String,
            String,
            Matcher,
            Future<Result<dynamic, AppFailure>> Function(),
          )
        >[
          (
            'CaptureScreenshotUseCase',
            'captureScreenshot',
            isA<Screenshot>(),
            () =>
                CaptureScreenshotUseCase(port)
                    .call(captureScreenshotIntent, ctx),
          ),
          (
            'ClearFindUseCase',
            'clearFind',
            isA<FindSession>(),
            () => ClearFindUseCase(port).call(clearFindIntent, ctx),
          ),
          (
            'CreatePdfUseCase',
            'createPdf',
            isA<PdfDocument>(),
            () => CreatePdfUseCase(port).call(createPdfIntent, ctx),
          ),
          (
            'FindInPageUseCase',
            'findInPage',
            isA<FindSession>(),
            () => FindInPageUseCase(port).call(findInPageIntent, ctx),
          ),
          (
            'FindNextUseCase',
            'findNext',
            isA<FindSession>(),
            () => FindNextUseCase(port).call(findNextIntent, ctx),
          ),
          (
            'FindPreviousUseCase',
            'findPrevious',
            isA<FindSession>(),
            () => FindPreviousUseCase(port).call(findPreviousIntent, ctx),
          ),
          (
            'OpenWebArchiveUseCase',
            'openWebArchive',
            isA<WebViewHandle>(),
            () => OpenWebArchiveUseCase(port).call(openWebArchiveIntent, ctx),
          ),
          (
            'PrintPageUseCase',
            'printPage',
            isA<PrintJob>(),
            () => PrintPageUseCase(port).call(printPageIntent, ctx),
          ),
          (
            'SaveWebArchiveUseCase',
            'saveWebArchive',
            isA<WebArchive>(),
            () => SaveWebArchiveUseCase(port).call(saveWebArchiveIntent, ctx),
          ),
          (
            'StopMediaCaptureUseCase',
            'stopMediaCapture',
            isA<MediaCaptureStopped>(),
            () =>
                StopMediaCaptureUseCase(port).call(stopMediaCaptureIntent, ctx),
          ),
        ];
    for (final (label, _, matcher, run) in cases) {
      final result = await run();
      expect(result.isOk, isTrue, reason: '$label: ${result.errorOrNull}');
      expect(result.valueOrNull, matcher, reason: label);
    }
    expect(port.calls, [for (final entry in cases) entry.$2]);
    expect(port.intents, <Object>[
      captureScreenshotIntent,
      clearFindIntent,
      createPdfIntent,
      findInPageIntent,
      findNextIntent,
      findPreviousIntent,
      openWebArchiveIntent,
      printPageIntent,
      saveWebArchiveIntent,
      stopMediaCaptureIntent,
    ]);
    port.failure = AppFailure.unexpected(
      message: 'simulated',
      code: 'webview.simulated',
    );
    for (final (label, _, _, run) in cases) {
      final result = await run();
      expect(result.isErr, isTrue, reason: '$label should surface failure');
      expect(result.errorOrNull!.code, 'webview.simulated');
    }
    port.failure = null;
    await port.close();

    _pass('REQ-14', 'Domain: media, PDF, print, find, screenshot, web archive');
  });

  test(
    'REQ-15: credentials, localhost, proxy, service workers, tracing, web auth',
    () async {
      final credentials = AuthCredentials.fromTrusted(
        host: 'example.test',
        realm: 'Restricted',
        username: 'alice',
        password: 's3cret',
      );
      _expectEntityRoundTrip(
        'AuthCredentials',
        credentials,
        credentials.toWire(),
        (wire) => AuthCredentials.fromWire(wire).valueOrNull,
      );
      expect(credentials.toString(), contains('<redacted>'));
      expect(credentials.toString(), isNot(contains('alice')));
      expect(credentials.toString(), isNot(contains('s3cret')));
      expect(credentials.principalKey, (
        host: 'example.test',
        realm: 'Restricted',
        username: 'alice',
      ));
      expect(
        AuthCredentialsFields.key
            .equals(
              host: 'example.test',
              realm: 'Restricted',
              username: 'alice',
            )
            .matches(credentials),
        isTrue,
      );
      expect(
        AuthCredentialsFields.key
            .isIn(<AuthCredentialsKey>[credentials.principalKey])
            .matches(credentials),
        isTrue,
      );
      expect(AuthCredentialsFields.key.asc(), isNotNull);
      expect(AuthCredentialsFields.key.desc(), isNotNull);
      final legacyCredentials = <String, Object?>{
        'host': 'example.test',
        'username': 'alice',
        'password': 's3cret',
      };
      final migratedCredentials = migrateAuthCredentialsWire(
        legacyCredentials,
        1,
      );
      expect(migratedCredentials['realm'], '');
      expect(legacyCredentials.containsKey('realm'), isFalse);
      final upgradedCredentials = AuthCredentials.fromWire(migratedCredentials)
          .valueOrNull;
      expect(upgradedCredentials, isNotNull);
      expect(upgradedCredentials!.realm, '');
      expect(upgradedCredentials.username, 'alice');

      final localhostServer = LocalhostServer.fromTrusted(
        root: '/tmp/root',
        port: 8080,
        running: true,
      );
      _expectEntityRoundTrip(
        'LocalhostServer',
        localhostServer,
        localhostServer.toWire(),
        (wire) => LocalhostServer.fromWire(wire).valueOrNull,
      );

      final printJobInfo = PrintJobInfo.fromTrusted(
        id: 'job-1',
        name: 'Invoice',
        state: 'queued',
      );
      _expectEntityRoundTrip(
        'PrintJobInfo',
        printJobInfo,
        printJobInfo.toWire(),
        (wire) => PrintJobInfo.fromWire(wire).valueOrNull,
      );
      final printJobList = PrintJobList.fromTrusted(
        jobs: <PrintJobInfo>[printJobInfo],
      );
      _expectEntityRoundTrip(
        'PrintJobList',
        printJobList,
        printJobList.toWire(),
        (wire) => PrintJobList.fromWire(wire).valueOrNull,
      );

      final proxySettings = ProxySettings.fromTrusted(
        host: 'proxy.example.test',
        port: 8080,
        username: 'user',
        password: 'secret',
        bypassList: const <String>['localhost', '*.internal'],
      );
      _expectEntityRoundTrip(
        'ProxySettings',
        proxySettings,
        proxySettings.toWire(),
        (wire) => ProxySettings.fromWire(wire).valueOrNull,
      );
      expect(proxySettings.toString(), isNot(contains('secret')));

      final serviceWorkerInfo = ServiceWorkerInfo.fromTrusted(
        scope: 'https://example.test/',
        state: 'activated',
        origin: 'https://example.test',
      );
      _expectEntityRoundTrip(
        'ServiceWorkerInfo',
        serviceWorkerInfo,
        serviceWorkerInfo.toWire(),
        (wire) => ServiceWorkerInfo.fromWire(wire).valueOrNull,
      );
      final serviceWorkerList = ServiceWorkerList.fromTrusted(
        workers: <ServiceWorkerInfo>[serviceWorkerInfo],
      );
      _expectEntityRoundTrip(
        'ServiceWorkerList',
        serviceWorkerList,
        serviceWorkerList.toWire(),
        (wire) => ServiceWorkerList.fromWire(wire).valueOrNull,
      );

      final traceEvent = TraceEvent.fromTrusted(
        name: 'navigation.start',
        category: 'net',
        timestampMicros: 1700000000000000,
        payloadJson: '{"url":"https://example.test/"}',
      );
      _expectEntityRoundTrip(
        'TraceEvent',
        traceEvent,
        traceEvent.toWire(),
        (wire) => TraceEvent.fromWire(wire).valueOrNull,
      );
      final tracingSettings = TracingSettings.fromTrusted(
        categories: const <String>['net', 'blink'],
        destination: 'file:///tmp/trace.json',
      );
      _expectEntityRoundTrip(
        'TracingSettings',
        tracingSettings,
        tracingSettings.toWire(),
        (wire) => TracingSettings.fromWire(wire).valueOrNull,
      );

      final authSession = WebAuthSessionResult.fromTrusted(
        callbackUrl: 'app://callback?code=123',
        cancelled: false,
      );
      _expectEntityRoundTrip(
        'WebAuthSessionResult',
        authSession,
        authSession.toWire(),
        (wire) => WebAuthSessionResult.fromWire(wire).valueOrNull,
      );
      final cancelledAuth = WebAuthSessionResult.fromTrusted(
        cancelled: true,
        errorMessage: 'user cancelled',
      );
      _expectEntityRoundTrip(
        'WebAuthSessionResult(cancelled)',
        cancelledAuth,
        cancelledAuth.toWire(),
        (wire) => WebAuthSessionResult.fromWire(wire).valueOrNull,
      );

      final cancelPrintJobIntent = CancelPrintJobIntent(jobId: 'job-1');
      final clearProxyIntent = ClearProxyIntent(profileId: 'default');
      final configureTracingIntent = ConfigureTracingIntent(
        categories: const <String>['net', 'blink'],
        destination: 'file:///tmp/trace.json',
      );
      final deleteCredentialsIntent = DeleteCredentialsIntent(
        host: 'example.test',
        realm: 'Restricted',
      );
      final listPrintJobsIntent = ListPrintJobsIntent();
      final listServiceWorkersIntent = ListServiceWorkersIntent();
      final readCredentialsIntent = ReadCredentialsIntent(
        host: 'example.test',
        realm: 'Restricted',
      );
      final readProxyIntent = ReadProxyIntent(profileId: 'default');
      final setProxyIntent = SetProxyIntent(
        profileId: 'default',
        host: 'proxy.example.test',
        port: 8080,
        username: 'user',
        password: 'secret',
        bypassList: const <String>['localhost'],
      );
      final startLocalhostServerIntent = StartLocalhostServerIntent(
        root: '/tmp/root',
        port: 8080,
      );
      final startTracingIntent = StartTracingIntent();
      final startWebAuthSessionIntent = StartWebAuthSessionIntent(
        url: 'https://example.test/auth',
        callbackScheme: 'app',
      );
      final stopLocalhostServerIntent = StopLocalhostServerIntent();
      final stopTracingIntent = StopTracingIntent();
      final storeCredentialsIntent = StoreCredentialsIntent(
        host: 'example.test',
        realm: 'Restricted',
        username: 'alice',
        password: 's3cret',
      );
      final unregisterServiceWorkerIntent = UnregisterServiceWorkerIntent(
        scope: 'https://example.test/sw.js',
      );

      _expectCodecRoundTrip<CancelPrintJobIntent>(
        label: 'CancelPrintJobIntent',
        value: cancelPrintJobIntent,
        typeNameOf: CancelPrintJobIntentWireCodecs.table.typeNameOf,
        encodeWire: CancelPrintJobIntentWireCodecs.table.encodeWire,
        decodeWire: CancelPrintJobIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ClearProxyIntent>(
        label: 'ClearProxyIntent',
        value: clearProxyIntent,
        typeNameOf: ClearProxyIntentWireCodecs.table.typeNameOf,
        encodeWire: ClearProxyIntentWireCodecs.table.encodeWire,
        decodeWire: ClearProxyIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ConfigureTracingIntent>(
        label: 'ConfigureTracingIntent',
        value: configureTracingIntent,
        typeNameOf: ConfigureTracingIntentWireCodecs.table.typeNameOf,
        encodeWire: ConfigureTracingIntentWireCodecs.table.encodeWire,
        decodeWire: ConfigureTracingIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<DeleteCredentialsIntent>(
        label: 'DeleteCredentialsIntent',
        value: deleteCredentialsIntent,
        typeNameOf: DeleteCredentialsIntentWireCodecs.table.typeNameOf,
        encodeWire: DeleteCredentialsIntentWireCodecs.table.encodeWire,
        decodeWire: DeleteCredentialsIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ListPrintJobsIntent>(
        label: 'ListPrintJobsIntent',
        value: listPrintJobsIntent,
        typeNameOf: ListPrintJobsIntentWireCodecs.table.typeNameOf,
        encodeWire: ListPrintJobsIntentWireCodecs.table.encodeWire,
        decodeWire: ListPrintJobsIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ListServiceWorkersIntent>(
        label: 'ListServiceWorkersIntent',
        value: listServiceWorkersIntent,
        typeNameOf: ListServiceWorkersIntentWireCodecs.table.typeNameOf,
        encodeWire: ListServiceWorkersIntentWireCodecs.table.encodeWire,
        decodeWire: ListServiceWorkersIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ReadCredentialsIntent>(
        label: 'ReadCredentialsIntent',
        value: readCredentialsIntent,
        typeNameOf: ReadCredentialsIntentWireCodecs.table.typeNameOf,
        encodeWire: ReadCredentialsIntentWireCodecs.table.encodeWire,
        decodeWire: ReadCredentialsIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<ReadProxyIntent>(
        label: 'ReadProxyIntent',
        value: readProxyIntent,
        typeNameOf: ReadProxyIntentWireCodecs.table.typeNameOf,
        encodeWire: ReadProxyIntentWireCodecs.table.encodeWire,
        decodeWire: ReadProxyIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<SetProxyIntent>(
        label: 'SetProxyIntent',
        value: setProxyIntent,
        typeNameOf: SetProxyIntentWireCodecs.table.typeNameOf,
        encodeWire: SetProxyIntentWireCodecs.table.encodeWire,
        decodeWire: SetProxyIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<StartLocalhostServerIntent>(
        label: 'StartLocalhostServerIntent',
        value: startLocalhostServerIntent,
        typeNameOf: StartLocalhostServerIntentWireCodecs.table.typeNameOf,
        encodeWire: StartLocalhostServerIntentWireCodecs.table.encodeWire,
        decodeWire: StartLocalhostServerIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<StartTracingIntent>(
        label: 'StartTracingIntent',
        value: startTracingIntent,
        typeNameOf: StartTracingIntentWireCodecs.table.typeNameOf,
        encodeWire: StartTracingIntentWireCodecs.table.encodeWire,
        decodeWire: StartTracingIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<StartWebAuthSessionIntent>(
        label: 'StartWebAuthSessionIntent',
        value: startWebAuthSessionIntent,
        typeNameOf: StartWebAuthSessionIntentWireCodecs.table.typeNameOf,
        encodeWire: StartWebAuthSessionIntentWireCodecs.table.encodeWire,
        decodeWire: StartWebAuthSessionIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<StopLocalhostServerIntent>(
        label: 'StopLocalhostServerIntent',
        value: stopLocalhostServerIntent,
        typeNameOf: StopLocalhostServerIntentWireCodecs.table.typeNameOf,
        encodeWire: StopLocalhostServerIntentWireCodecs.table.encodeWire,
        decodeWire: StopLocalhostServerIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<StopTracingIntent>(
        label: 'StopTracingIntent',
        value: stopTracingIntent,
        typeNameOf: StopTracingIntentWireCodecs.table.typeNameOf,
        encodeWire: StopTracingIntentWireCodecs.table.encodeWire,
        decodeWire: StopTracingIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<StoreCredentialsIntent>(
        label: 'StoreCredentialsIntent',
        value: storeCredentialsIntent,
        typeNameOf: StoreCredentialsIntentWireCodecs.table.typeNameOf,
        encodeWire: StoreCredentialsIntentWireCodecs.table.encodeWire,
        decodeWire: StoreCredentialsIntentWireCodecs.table.decodeWire,
      );
      _expectCodecRoundTrip<UnregisterServiceWorkerIntent>(
        label: 'UnregisterServiceWorkerIntent',
        value: unregisterServiceWorkerIntent,
        typeNameOf: UnregisterServiceWorkerIntentWireCodecs.table.typeNameOf,
        encodeWire: UnregisterServiceWorkerIntentWireCodecs.table.encodeWire,
        decodeWire: UnregisterServiceWorkerIntentWireCodecs.table.decodeWire,
      );

      final port = FakeWebViewPlatform();
      final ctx = ZfaContext.root();
      final cases =
          <
            (
              String,
              String,
              Matcher,
              Future<Result<dynamic, AppFailure>> Function(),
            )
          >[
            (
              'CancelPrintJobUseCase',
              'cancelPrintJob',
              isA<PrintJobList>(),
              () => CancelPrintJobUseCase(port).call(cancelPrintJobIntent, ctx),
            ),
            (
              'ClearProxyUseCase',
              'clearProxy',
              isA<ProxySettings>(),
              () => ClearProxyUseCase(port).call(clearProxyIntent, ctx),
            ),
            (
              'ConfigureTracingUseCase',
              'configureTracing',
              isA<TracingSettings>(),
              () =>
                  ConfigureTracingUseCase(port)
                      .call(configureTracingIntent, ctx),
            ),
            (
              'DeleteCredentialsUseCase',
              'deleteCredentials',
              isA<AuthCredentials>(),
              () =>
                  DeleteCredentialsUseCase(port)
                      .call(deleteCredentialsIntent, ctx),
            ),
            (
              'ListPrintJobsUseCase',
              'listPrintJobs',
              isA<PrintJobList>(),
              () => ListPrintJobsUseCase(port).call(listPrintJobsIntent, ctx),
            ),
            (
              'ListServiceWorkersUseCase',
              'listServiceWorkers',
              isA<ServiceWorkerList>(),
              () =>
                  ListServiceWorkersUseCase(port)
                      .call(listServiceWorkersIntent, ctx),
            ),
            (
              'ReadCredentialsUseCase',
              'readCredentials',
              isA<AuthCredentials>(),
              () =>
                  ReadCredentialsUseCase(port).call(readCredentialsIntent, ctx),
            ),
            (
              'ReadProxyUseCase',
              'readProxy',
              isA<ProxySettings>(),
              () => ReadProxyUseCase(port).call(readProxyIntent, ctx),
            ),
            (
              'SetProxyUseCase',
              'setProxy',
              isA<ProxySettings>(),
              () => SetProxyUseCase(port).call(setProxyIntent, ctx),
            ),
            (
              'StartLocalhostServerUseCase',
              'startLocalhostServer',
              isA<LocalhostServer>(),
              () =>
                  StartLocalhostServerUseCase(port)
                      .call(startLocalhostServerIntent, ctx),
            ),
            (
              'StartTracingUseCase',
              'startTracing',
              isA<TracingSettings>(),
              () => StartTracingUseCase(port).call(startTracingIntent, ctx),
            ),
            (
              'StartWebAuthSessionUseCase',
              'startWebAuthSession',
              isA<WebAuthSessionResult>(),
              () =>
                  StartWebAuthSessionUseCase(port)
                      .call(startWebAuthSessionIntent, ctx),
            ),
            (
              'StopLocalhostServerUseCase',
              'stopLocalhostServer',
              isA<LocalhostServer>(),
              () =>
                  StopLocalhostServerUseCase(port)
                      .call(stopLocalhostServerIntent, ctx),
            ),
            (
              'StopTracingUseCase',
              'stopTracing',
              isA<TracingSettings>(),
              () => StopTracingUseCase(port).call(stopTracingIntent, ctx),
            ),
            (
              'StoreCredentialsUseCase',
              'storeCredentials',
              isA<AuthCredentials>(),
              () =>
                  StoreCredentialsUseCase(port)
                      .call(storeCredentialsIntent, ctx),
            ),
            (
              'UnregisterServiceWorkerUseCase',
              'unregisterServiceWorker',
              isA<ServiceWorkerList>(),
              () =>
                  UnregisterServiceWorkerUseCase(port)
                      .call(unregisterServiceWorkerIntent, ctx),
            ),
          ];
      for (final (label, _, matcher, run) in cases) {
        final result = await run();
        expect(result.isOk, isTrue, reason: '$label: ${result.errorOrNull}');
        expect(result.valueOrNull, matcher, reason: label);
      }
      expect(port.calls, [for (final entry in cases) entry.$2]);
      expect(port.intents, <Object>[
        cancelPrintJobIntent,
        clearProxyIntent,
        configureTracingIntent,
        deleteCredentialsIntent,
        listPrintJobsIntent,
        listServiceWorkersIntent,
        readCredentialsIntent,
        readProxyIntent,
        setProxyIntent,
        startLocalhostServerIntent,
        startTracingIntent,
        startWebAuthSessionIntent,
        stopLocalhostServerIntent,
        stopTracingIntent,
        storeCredentialsIntent,
        unregisterServiceWorkerIntent,
      ]);
      port.failure = AppFailure.unexpected(
        message: 'simulated',
        code: 'webview.simulated',
      );
      for (final (label, _, _, run) in cases) {
        final result = await run();
        expect(result.isErr, isTrue, reason: '$label should surface failure');
        expect(result.errorOrNull!.code, 'webview.simulated');
      }
      port.failure = null;
      await port.close();

      _pass(
        'REQ-15',
        'Domain: credentials, localhost, proxy, service workers, tracing, web auth',
      );
    },
  );

  testWidgets('REQ-16: WebViewController, core surface and embedded widgets', (
    tester,
  ) async {
    final surfaceHandle = WebViewHandle.fromTrusted(id: 'surface');
    final previousPlatform = debugDefaultTargetPlatformOverride;
    addTearDown(() => debugDefaultTargetPlatformOverride = previousPlatform);

    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(platformWebViewSurface(surfaceHandle), isA<UiKitView>());
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(platformWebViewSurface(surfaceHandle), isA<AndroidView>());
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    expect(platformWebViewSurface(surfaceHandle), isA<AppKitView>());
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    expect(
      (platformWebViewSurface(surfaceHandle) as Text).data,
      contains('not available on linux'),
    );
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    expect(
      (platformWebViewSurface(surfaceHandle) as Text).data,
      contains('not ready on Windows'),
    );
    debugDefaultTargetPlatformOverride = previousPlatform;
    expect(wkWebViewPlatformViewType, 'dev.zuraffa.webview/wkwebview');

    final reactivePort = FakeWebViewPlatform();
    final created = await WebViewController.create(
      port: reactivePort,
      initialUrl: 'https://start.test/',
    );
    expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
    final controller = created.valueOrNull!;
    expect(controller.handle.id, 'w1');
    expect(reactivePort.calls, contains('createView'));

    Widget webSurfaceBuilder(BuildContext context, WebViewHandle handle) =>
        Text('surface:${handle.id}');
    await tester.pumpWidget(
      _app(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _NavigationProbe(controller),
            SizedBox(
              width: 240,
              height: 120,
              child: WebView(
                port: reactivePort,
                controller: controller,
                surfaceBuilder: webSurfaceBuilder,
              ),
            ),
          ],
        ),
      ),
    );
    await _pumpFrames(tester);
    expect(find.text('probe:-|-|false'), findsOneWidget);
    expect(find.text('surface:w1'), findsOneWidget);
    expect(controller.state, same(controller.navigationState));
    expect(controller.navigationState, isA<ZfaSignal<NavigationState>>());
    expect(controller.pageInfo.value, isNull);
    expect(controller.webHistory.value, isNull);

    reactivePort.emit(
      LoadStarted.fromTrusted(
        webViewId: 'w1',
        url: Uri.parse('https://start.test/page'),
      ),
    );
    await _pumpFrames(tester, frames: 3);
    expect(find.text('probe:-|https://start.test/page|true'), findsOneWidget);

    reactivePort.emit(
      PageTitleChanged.fromTrusted(webViewId: 'w1', title: 'Loaded'),
    );
    reactivePort.emit(
      ProgressChanged.fromTrusted(webViewId: 'w1', progress: 1),
    );
    reactivePort.emit(
      HistoryChanged.fromTrusted(
        webViewId: 'w1',
        canGoBack: true,
        canGoForward: false,
      ),
    );
    await _pumpFrames(tester, frames: 3);
    expect(
      find.text('probe:Loaded|https://start.test/page|false'),
      findsOneWidget,
    );
    expect(controller.canGoBack.value, isTrue);
    expect(controller.canGoForward.value, isFalse);
    expect(controller.isLoading.value, isFalse);
    expect(controller.navigationState.value.title, 'Loaded');
    await tester.pumpWidget(_app(const SizedBox.shrink()));
    await _pumpFrames(tester, frames: 4);
    expect(controller.isDisposed, isFalse);
    expect(reactivePort.calls.where((call) => call == 'disposeView'), isEmpty);
    await tester.runAsync(() => controller.dispose());
    expect(controller.isDisposed, isTrue);
    expect(
      reactivePort.calls.where((call) => call == 'disposeView'),
      hasLength(1),
    );
    await controller.dispose();
    expect(
      reactivePort.calls.where((call) => call == 'disposeView'),
      hasLength(1),
    );
    await reactivePort.close();

    final ownedPort = FakeWebViewPlatform();
    await tester.pumpWidget(
      _app(
        WebView(
          port: ownedPort,
          initialUrl: 'https://owned.test/',
          surfaceBuilder: webSurfaceBuilder,
        ),
      ),
    );
    await _pumpFrames(tester, frames: 6);
    expect(find.text('surface:w1'), findsOneWidget);
    expect(ownedPort.calls, contains('createView'));
    await tester.pumpWidget(_app(const SizedBox.shrink()));
    // The widget disposes its owned controller via unawaited(_owned.dispose());
    // that async completion needs the real event loop, so give it a window.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await _pumpFrames(tester, frames: 6);
    expect(
      ownedPort.calls.where((call) => call == 'disposeView'),
      hasLength(1),
    );
    await ownedPort.close();

    final configPort = FakeWebViewPlatform();
    Widget buildConfig(String settings) => _app(
      WebView(
        port: configPort,
        settingsJson: settings,
        surfaceBuilder: (_, _) => const SizedBox.expand(),
      ),
    );
    await tester.pumpWidget(buildConfig('{"javaScriptEnabled":true}'));
    await _pumpFrames(tester, frames: 6);
    expect(
      configPort.calls.where((call) => call == 'createView'),
      hasLength(1),
    );
    await tester.pumpWidget(buildConfig('{"javaScriptEnabled":false}'));
    // didUpdateWidget disposes the old owned controller via unawaited; give
    // that async completion a real-event-loop window before asserting it.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await _pumpFrames(tester, frames: 6);
    expect(
      configPort.calls.where((call) => call == 'createView'),
      hasLength(2),
    );
    expect(
      configPort.calls.where((call) => call == 'disposeView'),
      hasLength(1),
    );
    await tester.pumpWidget(_app(const SizedBox.shrink()));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await _pumpFrames(tester, frames: 6);
    expect(
      configPort.calls.where((call) => call == 'disposeView'),
      hasLength(2),
    );
    await configPort.close();

    final failedPort = FakeWebViewPlatform()
      ..failure = AppFailure.unexpected(
        message: 'boom',
        code: 'webview.failed',
      );
    await tester.pumpWidget(
      _app(WebView(port: failedPort, surfaceBuilder: webSurfaceBuilder)),
    );
    await _pumpFrames(tester, frames: 4);
    expect(find.textContaining('webview.failed'), findsOneWidget);
    expect(failedPort.calls, contains('createView'));
    await failedPort.close();

    final embeddedPort = FakeWebViewPlatform();
    final embeddedController = (await WebViewController.create(
      port: embeddedPort,
    )).valueOrNull!;
    final drops = StreamController<DroppedFile>();
    final acceptedFiles = <DroppedFile>[];
    final rejectedFiles = <DroppedFile>[];
    final reportedSizes =
        <({int width, int height, double devicePixelRatio})>[];
    var customActionRuns = 0;
    Widget embeddedSurfaceBuilder(BuildContext context, WebViewHandle handle) =>
        Text('embedded:${handle.id}');
    await tester.pumpWidget(
      _app(
        Center(
          child: SizedBox(
            width: 320,
            height: 240,
            child: EmbeddedWebView(
              controller: embeddedController,
              surfaceBuilder: embeddedSurfaceBuilder,
              pullToRefresh: true,
              atScrollTop: () => true,
              contextMenuHandler: ControllerContextMenuHandler(
                embeddedController,
              ),
              contextMenuActions: [
                WebViewContextMenuAction(
                  id: 'share',
                  label: 'Share',
                  onSelected: () => customActionRuns++,
                ),
              ],
              onFileDropped: acceptedFiles.add,
              onFileRejected: rejectedFiles.add,
              supportedMimeTypes: const <String>{'image/*'},
              nativeDrops: drops.stream,
              onSizeChanged: reportedSizes.add,
            ),
          ),
        ),
      ),
    );
    await _pumpFrames(tester, frames: 6);
    expect(find.text('embedded:w1'), findsOneWidget);
    expect(reportedSizes, isNotEmpty);
    expect(reportedSizes.last.width, 320);
    expect(reportedSizes.last.height, 240);
    expect(reportedSizes.last.devicePixelRatio, greaterThan(0));
    expect(embeddedPort.reportedViewSizes, isNotEmpty);
    expect(embeddedPort.reportedViewSizes.last.width, 320);
    expect(embeddedPort.reportedViewSizes.last.height, 240);
    expect(find.byType(EditableText), findsOneWidget);
    await tester.enterText(find.byType(EditableText), 'héllo');
    await tester.pump();
    expect(embeddedPort.insertedTexts, contains('héllo'));

    drops.add(
      const DroppedFile.fromTrusted(path: '/a.png', mimeType: 'image/png'),
    );
    drops.add(
      const DroppedFile.fromTrusted(path: '/b.txt', mimeType: 'text/plain'),
    );
    drops.add(const DroppedFile.fromTrusted(path: '', mimeType: 'image/png'));
    await tester.pump();
    await tester.pump();
    expect(acceptedFiles.map((file) => file.path), ['/a.png']);
    expect(rejectedFiles.map((file) => file.path), ['/b.txt', '']);

    await tester.tap(
      find.byType(WebViewContextMenuRegion),
      buttons: kSecondaryButton,
    );
    await _pumpFrames(tester);
    await tester.tap(find.text('Share'));
    await _pumpFrames(tester);
    expect(customActionRuns, 1);

    await tester.drag(find.byType(EmbeddedWebView), const Offset(0, 90));
    await _pumpFrames(tester);
    expect(embeddedPort.calls, contains('reload'));
    expect(EmbeddedWebView.pixelsFor(10.4), 10);
    expect(EmbeddedWebView.pixelsFor(10.6), 11);
    expect(EmbeddedWebView.pixelsFor(-1), 0);
    expect(EmbeddedWebView.pixelsFor(double.infinity), 0);
    expect(EmbeddedWebView.pixelsFor(double.nan), 0);

    await tester.pumpWidget(_app(const SizedBox.shrink()));
    await _pumpFrames(tester, frames: 4);
    expect(embeddedController.isDisposed, isFalse);
    await tester.runAsync(() => drops.close());
    await tester.runAsync(() => embeddedController.dispose());
    expect(
      embeddedPort.calls.where((call) => call == 'disposeView'),
      hasLength(1),
    );
    await tester.runAsync(() => embeddedPort.close());

    await tester.runAsync(() async {
      final registry = KeepAliveViewRegistry(
        config: const KeepAliveConfig.fromTrusted(limit: 2),
      );
      expect(registry.limit, 2);
      expect(
        KeepAliveViewRegistry(
          config: const KeepAliveConfig.fromTrusted(limit: 3),
        ).limit,
        3,
      );

      final kaPort1 = FakeWebViewPlatform();
      final kaPort2 = FakeWebViewPlatform();
      final kaPort3 = FakeWebViewPlatform();
      WebViewController viewFor(FakeWebViewPlatform port, String id) =>
          WebViewController(
            handle: WebViewHandle.fromTrusted(id: id),
            port: port,
          );
      final ka1 = viewFor(kaPort1, 'ka1');
      final ka2 = viewFor(kaPort2, 'ka2');
      final ka3 = viewFor(kaPort3, 'ka3');

      final emptyKey = await registry.park('', ka1);
      expect(emptyKey.errorOrNull?.code, 'webview.invalidRequest');
      expect(ka1.isDisposed, isFalse);

      final parkedFirst = await registry.park('a', ka1);
      expect(parkedFirst.isOk, isTrue);
      expect(parkedFirst.valueOrNull, isNull);
      expect(registry.contains('a'), isTrue);
      expect(registry.keys, ['a']);

      final duplicate = await registry.park('a', ka2);
      expect(duplicate.errorOrNull?.code, 'webview.conflict');
      expect(ka2.isDisposed, isFalse);

      expect((await registry.park('b', ka2)).isOk, isTrue);
      final evicted = await registry.park('c', ka3);
      expect(evicted.valueOrNull, 'a');
      expect(registry.keys, ['b', 'c']);
      expect(ka1.isDisposed, isTrue);
      expect(
        kaPort1.calls.where((call) => call == 'disposeView'),
        hasLength(1),
      );

      expect(registry.take('b'), same(ka2));
      expect(registry.contains('b'), isFalse);
      await registry.release('c');
      expect(ka3.isDisposed, isTrue);
      expect(registry.length, 0);
      expect(registry.take('missing'), isNull);
      await registry.release('missing');

      expect((await registry.park('d', ka2)).isOk, isTrue);
      await registry.disposeAll();
      expect(registry.length, 0);
      expect(ka2.isDisposed, isTrue);
      expect(
        kaPort2.calls.where((call) => call == 'disposeView'),
        hasLength(1),
      );
      await ka1.dispose();
      expect(
        kaPort1.calls.where((call) => call == 'disposeView'),
        hasLength(1),
      );

      await kaPort1.close();
      await kaPort2.close();
      await kaPort3.close();
    });

    _pass(
      'REQ-16',
      'Presentation: controller, core surface and embedded widgets',
    );
  });

  testWidgets('REQ-17: context menu and file drop', (tester) async {
    expect(
      WebViewContextMenuStandard.values.map(webViewContextMenuLabel).toList(),
      ['Cut', 'Copy', 'Paste', 'Select All'],
    );
    for (final standard in WebViewContextMenuStandard.values) {
      expect(webViewContextMenuLabel(standard).trim(), isNotEmpty);
    }

    final mappedActions = [
      WebViewContextMenuAction(id: 'share', label: 'Share', onSelected: () {}),
      WebViewContextMenuAction(
        id: 'open',
        label: 'Open link',
        onSelected: () {},
      ),
    ];
    expect(contextMenuEntriesOf(mappedActions), [
      (id: 'share', label: 'Share'),
      (id: 'open', label: 'Open link'),
    ]);

    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    String? copied;
    Object? clipboardReply = const <String, Object?>{'text': 'pasted'};
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      switch (call.method) {
        case 'Clipboard.setData':
          copied = (call.arguments as Map)['text'] as String?;
          return null;
        case 'Clipboard.getData':
          return clipboardReply;
        default:
          return null;
      }
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );

    final menuPort = FakeWebViewPlatform()
      ..evaluateResult = const JavaScriptString.fromTrusted(value: 'selected');
    final menuController = (await WebViewController.create(port: menuPort))
        .valueOrNull!;
    final menuHandler = ControllerContextMenuHandler(menuController);
    expect(menuHandler, isA<WebViewContextMenuHandler>());

    await menuHandler.copy();
    expect(copied, 'selected');
    expect(menuPort.evaluatedScripts.last, contains('window.getSelection'));

    await menuHandler.cut();
    expect(copied, 'selected');
    expect(menuPort.evaluatedScripts.last, contains("execCommand('delete')"));

    await menuHandler.paste();
    expect(menuPort.insertedTexts, ['pasted']);

    await menuHandler.selectAll();
    expect(
      menuPort.evaluatedScripts.last,
      contains("execCommand('selectAll')"),
    );

    menuPort.evaluateResult = const JavaScriptString.fromTrusted(value: '');
    copied = null;
    await menuHandler.copy();
    expect(copied, isNull);
    clipboardReply = null;
    await menuHandler.paste();
    expect(menuPort.insertedTexts, ['pasted']);

    await tester.runAsync(() => menuController.dispose());
    await tester.runAsync(() => menuPort.close());

    final chosen = <WebViewContextMenuStandard>[];
    var shared = 0;
    await tester.pumpWidget(
      _app(
        Center(
          child: WebViewContextMenuRegion(
            onStandard: chosen.add,
            actions: [
              WebViewContextMenuAction(
                id: 'share',
                label: 'Share',
                onSelected: () => shared++,
              ),
            ],
            child: const SizedBox(width: 240, height: 180),
          ),
        ),
      ),
    );
    Future<void> openMenu() async {
      await tester.tap(
        find.byType(WebViewContextMenuRegion),
        buttons: kSecondaryButton,
      );
      await tester.pumpAndSettle();
    }

    for (final standard in WebViewContextMenuStandard.values) {
      await openMenu();
      expect(find.text(webViewContextMenuLabel(standard)), findsOneWidget);
      expect(
        find.byKey(const ValueKey<String>('webview-context-menu-divider')),
        findsOneWidget,
      );
      await tester.tap(find.text(webViewContextMenuLabel(standard)));
      await tester.pumpAndSettle();
    }
    expect(chosen, WebViewContextMenuStandard.values);

    await openMenu();
    expect(find.text('Share'), findsOneWidget);
    await tester.tap(find.text('Share'));
    await tester.pumpAndSettle();
    expect(shared, 1);

    await openMenu();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Copy'), findsNothing);

    await tester.pumpWidget(
      _app(
        Center(
          child: WebViewContextMenuRegion(
            onStandard: (_) {},
            standardEntries: const <WebViewContextMenuStandard>[],
            actions: const <WebViewContextMenuAction>[],
            child: const SizedBox(width: 240, height: 180),
          ),
        ),
      ),
    );
    await tester.tap(
      find.byType(WebViewContextMenuRegion),
      buttons: kSecondaryButton,
    );
    await tester.pumpAndSettle();
    expect(find.text('Cut'), findsNothing);

    final accepted = <DroppedFile>[];
    final rejected = <DroppedFile>[];
    final fileDrop = FileDropController(
      onDropped: accepted.add,
      onRejected: rejected.add,
      supportedMimeTypes: const <String>{'image/*', 'application/pdf'},
    );
    expect(
      fileDrop.accepts(
        const DroppedFile.fromTrusted(path: '/a.png', mimeType: 'image/png'),
      ),
      isTrue,
    );
    expect(
      fileDrop.accepts(
        const DroppedFile.fromTrusted(
          path: '/a.pdf',
          mimeType: 'application/pdf',
        ),
      ),
      isTrue,
    );
    expect(
      fileDrop.accepts(
        const DroppedFile.fromTrusted(path: '/a.txt', mimeType: 'text/plain'),
      ),
      isFalse,
    );
    expect(
      fileDrop.accepts(
        const DroppedFile.fromTrusted(path: '', mimeType: 'image/png'),
      ),
      isFalse,
    );
    fileDrop
      ..deliver(
        const DroppedFile.fromTrusted(path: '/a.png', mimeType: 'image/png'),
      )
      ..deliver(
        const DroppedFile.fromTrusted(path: '/a.txt', mimeType: 'text/plain'),
      )
      ..deliver(const DroppedFile.fromTrusted(path: '', mimeType: ''));
    expect(accepted.map((file) => file.path), ['/a.png']);
    expect(rejected.map((file) => file.path), ['/a.txt', '']);

    final unrestrictedAccepted = <DroppedFile>[];
    FileDropController(
      onDropped: unrestrictedAccepted.add,
      onRejected: (_) {},
    ).deliver(
      const DroppedFile.fromTrusted(
        path: '/b.bin',
        mimeType: 'application/octet-stream',
      ),
    );
    expect(unrestrictedAccepted.single.path, '/b.bin');

    final nativeDrops = StreamController<DroppedFile>();
    final regionAccepted = <DroppedFile>[];
    final regionRejected = <DroppedFile>[];
    final regionController = FileDropController(
      onDropped: regionAccepted.add,
      onRejected: regionRejected.add,
      supportedMimeTypes: const <String>{'image/*'},
    );
    await tester.pumpWidget(
      _app(
        Center(
          child: SizedBox(
            width: 240,
            height: 180,
            child: WebViewFileDropRegion(
              controller: regionController,
              nativeDrops: nativeDrops.stream,
              child: const Text('drop-target'),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    final dragTarget = tester.widget<DragTarget<DroppedFile>>(
      find.byType(DragTarget<DroppedFile>),
    );
    dragTarget.onAcceptWithDetails!(
      DragTargetDetails<DroppedFile>(
        data: const DroppedFile.fromTrusted(
          path: '/in.png',
          mimeType: 'image/png',
        ),
        offset: Offset.zero,
      ),
    );
    await tester.pump();
    nativeDrops.add(
      const DroppedFile.fromTrusted(path: '/native.png', mimeType: 'image/png'),
    );
    nativeDrops.add(
      const DroppedFile.fromTrusted(
        path: '/native.txt',
        mimeType: 'text/plain',
      ),
    );
    nativeDrops.add(
      const DroppedFile.fromTrusted(path: '', mimeType: 'image/png'),
    );
    await tester.pump();
    await tester.pump();
    expect(regionAccepted.map((file) => file.path), ['/in.png', '/native.png']);
    expect(regionRejected.map((file) => file.path), ['/native.txt', '']);
    await tester.pumpWidget(_app(const SizedBox.shrink()));
    await _pumpFrames(tester, frames: 2);
    await tester.runAsync(() => nativeDrops.close());

    _pass('REQ-17', 'Presentation: context menu and file drop');
  });

  testWidgets('REQ-18: input relay, pull-to-refresh and scroll policy', (
    tester,
  ) async {
    final relay = WebViewInputRelay();
    expect(relay.isComposing, isFalse);
    expect(relay.consume(const TextEditingValue(text: 'hello')), 'hello');
    expect(relay.consume(const TextEditingValue(text: 'hello')), isNull);

    final composingRelay = WebViewInputRelay();
    expect(
      composingRelay.consume(
        const TextEditingValue(
          text: 'h',
          composing: TextRange(start: 0, end: 1),
        ),
      ),
      isNull,
    );
    expect(composingRelay.isComposing, isTrue);
    expect(composingRelay.consume(const TextEditingValue(text: 'he')), 'he');
    expect(composingRelay.isComposing, isFalse);

    final continuedRelay = WebViewInputRelay();
    expect(continuedRelay.consume(const TextEditingValue(text: 'ab')), 'ab');
    expect(continuedRelay.consume(const TextEditingValue(text: 'abc')), 'c');

    final replacedRelay = WebViewInputRelay();
    expect(replacedRelay.consume(const TextEditingValue(text: 'abc')), 'abc');
    expect(replacedRelay.consume(const TextEditingValue(text: 'x')), 'x');
    expect(replacedRelay.consume(TextEditingValue.empty), isNull);
    replacedRelay.reset();
    expect(replacedRelay.consume(const TextEditingValue(text: 'x')), 'x');

    expect(
      resolveWebViewKeyStroke(
        _downKey(LogicalKeyboardKey.keyA, character: 'a'),
      ),
      isNull,
    );
    final modified = resolveWebViewKeyStroke(
      _downKey(LogicalKeyboardKey.keyA, character: 'a'),
      pressed: <LogicalKeyboardKey>{LogicalKeyboardKey.meta},
    );
    expect(modified, isA<WebViewKeyStroke>());
    expect(modified!.type, 'keydown');
    expect(modified.key, 'a');
    expect(modified.code, 'KeyA');
    expect(modified.keyCode, 65);
    expect(modified.meta, isTrue);
    expect(modified.ctrl, isFalse);
    expect(modified.shift, isFalse);
    expect(modified.alt, isFalse);

    final arrow = resolveWebViewKeyStroke(
      _downKey(LogicalKeyboardKey.arrowDown),
    )!;
    expect(arrow.key, 'ArrowDown');
    expect(arrow.code, 'ArrowDown');
    expect(arrow.keyCode, 40);

    final shift = resolveWebViewKeyStroke(
      _downKey(LogicalKeyboardKey.shift),
      pressed: <LogicalKeyboardKey>{LogicalKeyboardKey.shift},
    )!;
    expect(shift.key, 'Shift');
    expect(shift.code, 'ShiftLeft');
    expect(shift.keyCode, 16);
    expect(shift.shift, isTrue);

    expect(
      resolveWebViewKeyStroke(_upKey(LogicalKeyboardKey.enter))!.type,
      'keyup',
    );
    final repeat = KeyRepeatEvent(
      physicalKey: PhysicalKeyboardKey.arrowDown,
      logicalKey: LogicalKeyboardKey.arrowDown,
      timeStamp: Duration.zero,
    );
    expect(resolveWebViewKeyStroke(repeat)!.type, 'keydown');

    final digit = resolveWebViewKeyStroke(
      _downKey(LogicalKeyboardKey.digit1, character: '1'),
      pressed: <LogicalKeyboardKey>{LogicalKeyboardKey.control},
    )!;
    expect(digit.code, 'Digit1');
    expect(digit.keyCode, 49);
    expect(digit.ctrl, isTrue);

    final at = resolveWebViewKeyStroke(
      _downKey(LogicalKeyboardKey.at, character: '@'),
      pressed: <LogicalKeyboardKey>{LogicalKeyboardKey.alt},
    )!;
    expect(at.key, '@');
    expect(at.code, '@');
    expect(at.alt, isTrue);

    expect(
      resolveWebViewKeyStroke(
        KeyDownEvent(
          physicalKey: PhysicalKeyboardKey.fn,
          logicalKey: const LogicalKeyboardKey(0),
          timeStamp: Duration.zero,
        ),
      ),
      isNull,
    );
    final script = resolveWebViewKeyStroke(
      _downKey(LogicalKeyboardKey.enter),
      pressed: <LogicalKeyboardKey>{LogicalKeyboardKey.control},
    )!.toScript();
    expect(script, contains('new KeyboardEvent("keydown"'));
    expect(script, contains('"key":"Enter"'));
    expect(script, contains('"ctrlKey":true'));
    expect(script, contains('document.activeElement.dispatchEvent'));

    final commits = <String>[];
    await tester.pumpWidget(
      _app(Center(child: WebViewInputField(onText: commits.add))),
    );
    await tester.enterText(find.byType(EditableText), 'hello');
    await tester.pump();
    expect(commits, ['hello']);
    final field = tester.widget<EditableText>(find.byType(EditableText));
    field.controller.value = const TextEditingValue(
      text: 'he',
      composing: TextRange(start: 0, end: 2),
    );
    await tester.pump();
    expect(commits, ['hello']);
    field.controller.value = const TextEditingValue(text: 'he');
    await tester.pump();
    expect(commits, ['hello', 'he']);

    var refreshes = 0;
    PullToRefreshController build({bool enabled = true}) =>
        PullToRefreshController(
          enabled: enabled,
          onRefresh: () async => refreshes++,
        );

    final disabled = build(enabled: false);
    expect(disabled.enabled, isFalse);
    disabled.drag(80);
    expect(disabled.dragOffset, 0);
    expect(disabled.phase, PullToRefreshPhase.idle);
    expect(refreshes, 0);
    disabled.dispose();

    final away = build()..atScrollTop = false;
    away.drag(80);
    expect(away.dragOffset, 0);
    away.dispose();

    final releaseController = build();
    releaseController.drag(80);
    expect(releaseController.phase, PullToRefreshPhase.armed);
    expect((await tester.runAsync(() => releaseController.release()))!, isTrue);
    expect(refreshes, 1);
    expect(releaseController.phase, PullToRefreshPhase.idle);
    expect(releaseController.dragOffset, 0);
    releaseController.dispose();

    final unarmed = build();
    unarmed.drag(10);
    expect(await unarmed.release(), isFalse);
    expect(refreshes, 1);
    expect(unarmed.dragOffset, 0);
    unarmed.dispose();

    final phaseController = build();
    final seenPhases = <PullToRefreshPhase>{phaseController.phase};
    phaseController.addListener(() => seenPhases.add(phaseController.phase));
    phaseController.drag(40);
    expect(phaseController.phase, PullToRefreshPhase.idle);
    phaseController.drag(40);
    expect(phaseController.phase, PullToRefreshPhase.armed);
    phaseController.drag(1000);
    expect(phaseController.dragOffset, phaseController.maxDistance);
    phaseController.drag(-10);
    expect(phaseController.dragOffset, phaseController.maxDistance - 10);
    await phaseController.refresh();
    expect(seenPhases, containsAll(PullToRefreshPhase.values));
    expect(phaseController.phase, PullToRefreshPhase.idle);
    phaseController.dispose();

    final gate = Completer<void>();
    final duplicate = PullToRefreshController(
      enabled: true,
      onRefresh: () => gate.future,
    );
    final first = duplicate.refresh();
    final second = duplicate.refresh();
    expect(identical(first, second), isTrue);
    expect(duplicate.phase, PullToRefreshPhase.refreshing);
    duplicate.drag(80);
    expect(duplicate.dragOffset, duplicate.triggerDistance);
    gate.complete();
    await first;
    expect(duplicate.phase, PullToRefreshPhase.idle);
    duplicate.dispose();

    final cancelGate = Completer<void>();
    var notifications = 0;
    final midRefresh = PullToRefreshController(
      enabled: true,
      onRefresh: () => cancelGate.future,
    );
    midRefresh.addListener(() => notifications++);
    final running = midRefresh.refresh();
    expect(midRefresh.phase, PullToRefreshPhase.refreshing);
    midRefresh.dispose();
    cancelGate.complete();
    await running;
    expect(notifications, 1);

    final reset = build();
    reset.drag(80);
    reset.enabled = false;
    expect(reset.dragOffset, 0);
    expect(reset.phase, PullToRefreshPhase.idle);
    reset.enabled = true;
    reset.drag(80);
    reset.atScrollTop = false;
    expect(reset.dragOffset, 0);
    expect(reset.phase, PullToRefreshPhase.idle);
    reset.dispose();

    final quiet = build(enabled: false);
    var quietNotifications = 0;
    quiet.addListener(() => quietNotifications++);
    quiet.enabled = false;
    quiet.atScrollTop = true;
    expect(quietNotifications, 0);
    quiet.dispose();

    var widgetRefreshes = 0;
    var dragStarts = 0;
    final widgetPull = PullToRefreshController(
      enabled: true,
      onRefresh: () async => widgetRefreshes++,
    );
    await tester.pumpWidget(
      _app(
        Center(
          child: SizedBox(
            width: 240,
            height: 180,
            child: WebViewPullToRefresh(
              controller: widgetPull,
              onDragStart: () => dragStarts++,
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ),
    );
    await tester.drag(find.byType(WebViewPullToRefresh), const Offset(0, 90));
    await tester.pumpAndSettle();
    expect(dragStarts, 1);
    expect(widgetRefreshes, 1);
    widgetPull.drag(70);
    await tester.pump();
    expect(widgetPull.dragOffset, greaterThan(0));
    final detector = tester.widget<GestureDetector>(
      find.descendant(
        of: find.byType(WebViewPullToRefresh),
        matching: find.byType(GestureDetector),
      ),
    );
    detector.onVerticalDragCancel!();
    await tester.pump();
    expect(widgetPull.dragOffset, 0);
    widgetPull.dispose();

    var disabledRefreshes = 0;
    final disabledPull = PullToRefreshController(
      enabled: false,
      onRefresh: () async => disabledRefreshes++,
    );
    await tester.pumpWidget(
      _app(
        Center(
          child: SizedBox(
            width: 240,
            height: 180,
            child: WebViewPullToRefresh(
              controller: disabledPull,
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ),
    );
    await tester.drag(find.byType(WebViewPullToRefresh), const Offset(0, 90));
    await tester.pumpAndSettle();
    expect(disabledRefreshes, 0);
    disabledPull.dispose();

    for (final policy in WebViewScrollPolicy.values) {
      final expected = switch (policy) {
        WebViewScrollPolicy.pageFirst => (true, false),
        WebViewScrollPolicy.parentFirst => (false, true),
        WebViewScrollPolicy.pageOnly => (true, true),
        WebViewScrollPolicy.parentOnly => (false, false),
      };
      final awayFromEdge = policy.pageHandles(atPageEdge: false);
      final atEdge = policy.pageHandles(atPageEdge: true);
      expect(awayFromEdge, expected.$1, reason: policy.name);
      expect(atEdge, expected.$2, reason: policy.name);
      expect(
        WebViewScrollPolicyBehavior(policy).pageHandles(atPageEdge: true),
        expected.$2,
      );
    }

    final policyPort = FakeWebViewPlatform();
    final policyController = (await WebViewController.create(port: policyPort))
        .valueOrNull!;
    for (final policy in WebViewScrollPolicy.values) {
      await tester.pumpWidget(
        _app(
          Center(
            child: SizedBox(
              width: 200,
              height: 120,
              child: EmbeddedWebView(
                controller: policyController,
                scrollPolicy: policy,
                enableInputCapture: false,
                surfaceBuilder: (_, handle) =>
                    Text('policy:${policy.name}:${handle.id}'),
              ),
            ),
          ),
        ),
      );
      await _pumpFrames(tester, frames: 3);
      expect(find.text('policy:${policy.name}:w1'), findsOneWidget);
      expect(
        tester
            .widget<EmbeddedWebView>(find.byType(EmbeddedWebView))
            .scrollPolicy,
        policy,
      );
    }
    await tester.pumpWidget(_app(const SizedBox.shrink()));
    await _pumpFrames(tester, frames: 3);
    await tester.runAsync(() => policyController.dispose());
    await tester.runAsync(() => policyPort.close());

    _pass(
      'REQ-18',
      'Presentation: input relay, pull-to-refresh and scroll policy',
    );
  });

  testWidgets('REQ-19: InAppBrowser and HeadlessWebView', (tester) async {
    final eventLabels = <String>{};
    final seenStyles = <BrowserPresentationStyle>{};
    for (final style in BrowserPresentationStyle.values) {
      seenStyles.add(style);
      final port = FakeWebViewPlatform();
      final controller = (await WebViewController.create(port: port))
          .valueOrNull!;
      final events = <BrowserEvent>[];
      var actionTaps = 0;
      var menuTaps = 0;
      await tester.pumpWidget(
        _app(
          InAppBrowser(
            key: ValueKey('browser-${style.name}'),
            controller: controller,
            presentationStyle: style,
            surface: const Text('browser-surface'),
            actions: [
              BrowserAction(
                id: 'bookmark',
                label: 'Bookmark',
                onPressed: () => actionTaps++,
              ),
            ],
            menuItems: [
              BrowserMenuItem(
                id: 'settings',
                label: 'Settings',
                onPressed: () => menuTaps++,
              ),
            ],
            onEvent: events.add,
          ),
        ),
      );
      await _pumpFrames(tester, frames: 4);
      expect(events.whereType<BrowserOpened>(), hasLength(1));
      expect(find.text('browser-surface'), findsOneWidget);
      final expectedKey = switch (style) {
        BrowserPresentationStyle.fullScreen => null,
        BrowserPresentationStyle.sheet => 'browser-presentation-sheet',
        BrowserPresentationStyle.popover => 'browser-presentation-popover',
      };
      if (expectedKey == null) {
        expect(
          find.byKey(const ValueKey('browser-presentation-sheet')),
          findsNothing,
        );
        expect(
          find.byKey(const ValueKey('browser-presentation-popover')),
          findsNothing,
        );
      } else {
        expect(find.byKey(ValueKey(expectedKey)), findsOneWidget);
      }

      await tester.tap(find.byKey(const ValueKey('browser-action-bookmark')));
      await tester.pump();
      expect(actionTaps, 1);
      await tester.tap(find.byKey(const ValueKey('browser-menu')));
      await tester.pump();
      expect(
        find.byKey(const ValueKey('browser-menu-item-settings')),
        findsOneWidget,
      );
      await tester.tap(
        find.byKey(const ValueKey('browser-menu-item-settings')),
      );
      await tester.pump();
      expect(menuTaps, 1);

      port.emit(
        NavigationStateChanged.fromTrusted(
          webViewId: 'w1',
          state: NavigationState.fromTrusted(
            url: Uri.parse('https://style.test/${style.name}'),
            title: 'Style ${style.name}',
            isLoading: false,
            progress: 1,
            canGoBack: true,
            canGoForward: false,
          ),
        ),
      );
      await _pumpFrames(tester, frames: 3);
      expect(events.whereType<BrowserPageChanged>(), isNotEmpty);
      expect(
        events.whereType<BrowserPageChanged>().last.state.title,
        'Style ${style.name}',
      );
      expect(
        find.textContaining('https://style.test/${style.name}'),
        findsOneWidget,
      );

      await tester.tap(find.byKey(const ValueKey('browser-close')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('browser-close')));
      await _pumpFrames(tester, frames: 4);
      // The browser close disposes its controller asynchronously; give it the
      // real event loop so disposeView lands before asserting.
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await _pumpFrames(tester, frames: 4);
      expect(events.whereType<BrowserClosed>(), hasLength(1));
      expect(controller.isDisposed, isTrue);
      expect(port.calls.where((call) => call == 'disposeView'), hasLength(1));
      final secondDispose = (await tester.runAsync(
        () => controller.dispose(),
      ))!;
      expect(secondDispose.isOk, isTrue);
      expect(port.calls.where((call) => call == 'disposeView'), hasLength(1));
      for (final event in events) {
        final label = switch (event) {
          BrowserOpened() => 'opened',
          BrowserClosed() => 'closed',
          BrowserPageChanged(:final state) => 'page:${state.url}',
        };
        eventLabels.add(label);
      }
      await tester.runAsync(() => port.close());
    }
    expect(seenStyles, BrowserPresentationStyle.values.toSet());
    expect(
      eventLabels,
      containsAll(<String>[
        'opened',
        'closed',
        'page:https://style.test/fullScreen',
      ]),
    );

    final dismissPort = FakeWebViewPlatform();
    final dismissController = (await WebViewController.create(
      port: dismissPort,
    )).valueOrNull!;
    final dismissEvents = <BrowserEvent>[];
    var dismissed = 0;
    await tester.pumpWidget(
      _app(
        InAppBrowser(
          controller: dismissController,
          onDismiss: () => dismissed++,
          onEvent: dismissEvents.add,
        ),
      ),
    );
    await _pumpFrames(tester, frames: 2);
    expect(dismissEvents.whereType<BrowserOpened>(), hasLength(1));
    await tester.tap(find.byKey(const ValueKey('browser-dismiss')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('browser-dismiss')));
    await _pumpFrames(tester, frames: 4);
    // The dismiss path disposes the controller asynchronously; give the real
    // event loop a window so disposeView lands before asserting.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await _pumpFrames(tester, frames: 2);
    expect(dismissed, 1);
    expect(dismissEvents.whereType<BrowserClosed>(), hasLength(1));
    expect(dismissController.isDisposed, isTrue);
    await tester.runAsync(() => dismissController.dispose());
    expect(
      dismissPort.calls.where((call) => call == 'disposeView'),
      hasLength(1),
    );
    await tester.runAsync(() => dismissPort.close());

    final pool = HeadlessViewPool(maxLiveInstances: 2);
    final settings = HeadlessWebViewSettings(pool);
    expect(settings.maxLiveInstances, 2);
    expect(
      settings.setMaxLiveInstances(0).errorOrNull?.code,
      'webview.invalidRequest',
    );
    expect(settings.setMaxLiveInstances(3).isOk, isTrue);
    expect(settings.maxLiveInstances, 3);
    pool.acquire('live-1');
    expect(
      settings.setMaxLiveInstances(1).errorOrNull?.code,
      'webview.conflict',
    );
    expect(settings.maxLiveInstances, 3);
    pool.release('live-1');
    await pool.dispose();

    final headlessPort = FakeWebViewPlatform();
    final createdHeadless = await WebViewController.createHeadless(
      port: headlessPort,
      initialUrl: 'https://headless.test/',
    );
    expect(
      createdHeadless.isOk,
      isTrue,
      reason: '${createdHeadless.errorOrNull}',
    );
    final headlessController = createdHeadless.valueOrNull!;
    expect(headlessPort.calls, contains('createHeadlessView'));
    headlessPort.evaluateResult = const JavaScriptString.fromTrusted(
      value: '42',
    );
    final evaluated = await headlessController.evaluateJavaScript(
      script: '1 + 41',
    );
    expect(evaluated.isOk, isTrue, reason: '${evaluated.errorOrNull}');
    expect(
      evaluated.valueOrNull,
      const JavaScriptString.fromTrusted(value: '42'),
    );
    expect(headlessPort.evaluatedScripts.last, contains('1 + 41'));

    await tester.pumpWidget(
      _app(Center(child: HeadlessWebView(controller: headlessController))),
    );
    await _pumpFrames(tester, frames: 2);
    expect(find.byType(HeadlessWebView), findsOneWidget);
    expect(tester.getSize(find.byType(HeadlessWebView)), Size.zero);
    headlessPort.emit(
      LoadStarted.fromTrusted(
        webViewId: 'w1',
        url: Uri.parse('https://headless.test/page'),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(
      headlessController.navigationState.value.url,
      Uri.parse('https://headless.test/page'),
    );

    await tester.pumpWidget(_app(const SizedBox.shrink()));
    await _pumpFrames(tester, frames: 2);
    expect(headlessController.isDisposed, isFalse);
    expect(headlessPort.calls.where((call) => call == 'disposeView'), isEmpty);
    await tester.runAsync(() => headlessController.dispose());
    expect(headlessController.isDisposed, isTrue);
    expect(
      headlessPort.calls.where((call) => call == 'disposeView'),
      hasLength(1),
    );
    final again = await headlessController.dispose();
    expect(again.isOk, isTrue);
    expect(
      headlessPort.calls.where((call) => call == 'disposeView'),
      hasLength(1),
    );
    final refused = await headlessController.evaluateJavaScript(script: '1');
    expect(refused.isErr, isTrue);
    expect(refused.errorOrNull?.code, 'webview.disposed');
    await tester.runAsync(() => headlessPort.close());

    _pass('REQ-19', 'Presentation: InAppBrowser and HeadlessWebView');
  });

  test('REQ-20: example README, pubspec alignment and hygiene', () {
    io.Directory? exampleDir;
    for (final candidate in <io.Directory>[
      io.Directory.current,
      io.Directory('example'),
      io.Directory('../example'),
    ]) {
      final pubspec = io.File('${candidate.path}/pubspec.yaml');
      if (pubspec.existsSync() &&
          pubspec.readAsStringSync().contains(
            'name: zuraffa_webview_example',
          )) {
        exampleDir = candidate;
        break;
      }
    }
    expect(exampleDir, isNotNull, reason: 'example/ package root not found');
    final examplePath = exampleDir!.path;
    final rootPath = '$examplePath/..';

    final readme = io.File('$examplePath/README.md').readAsStringSync();
    expect(readme.trim(), isNotEmpty);
    for (final boilerplate in <String>[
      'This project is a starting point for a Flutter application',
      'A few resources to get you started if this is your first Flutter project',
      'For help getting started with Flutter development',
      'flutter create --org com.example',
    ]) {
      expect(
        readme.contains(boilerplate),
        isFalse,
        reason: 'default Flutter boilerplate remains: $boilerplate',
      );
    }
    expect(
      readme,
      contains(
        'flutter test --concurrency=2 test/example_verification_test.dart',
      ),
    );
    expect(readme, contains('integration_test/'));
    expect(readme, contains('REQ-01'));
    expect(readme, contains('REQ-20'));

    String? constraint(String pubspecPath, String package) {
      final content = io.File(pubspecPath).readAsStringSync();
      final match = RegExp(
        '^\\s*$package:\\s*([^\\s#]+)',
        multiLine: true,
      ).firstMatch(content);
      return match?.group(1);
    }

    final rootPubspec = '$rootPath/pubspec.yaml';
    final examplePubspec = '$examplePath/pubspec.yaml';
    final rootCore = constraint(rootPubspec, 'zuraffa_core');
    final exampleCore = constraint(examplePubspec, 'zuraffa_core');
    expect(rootCore, isNotNull);
    expect(exampleCore, rootCore);
    expect(
      constraint(examplePubspec, 'zuraffa'),
      constraint(rootPubspec, 'zuraffa'),
    );
    final examplePubspecContent = io.File(examplePubspec).readAsStringSync();
    expect(examplePubspecContent, contains('path: ../'));
    expect(examplePubspecContent.contains('cupertino_icons'), isFalse);

    final lock = io.File('$examplePath/pubspec.lock').readAsStringSync();
    final resolvedCore = RegExp(
      r'^  zuraffa_core:\r?\n(?:.*\r?\n)*?    version: "([^"]+)"',
      multiLine: true,
    ).firstMatch(lock)?.group(1);
    expect(resolvedCore, exampleCore!.replaceFirst('^', ''));
    final resolvedZuraffa = RegExp(
      r'^  zuraffa:\r?\n(?:.*\r?\n)*?    version: "([^"]+)"',
      multiLine: true,
    ).firstMatch(lock)?.group(1);
    expect(
      resolvedZuraffa,
      constraint(examplePubspec, 'zuraffa')!.replaceFirst('^', ''),
    );

    _pass('REQ-20', 'Example hygiene: README, pubspec alignment and docs');
  });
}

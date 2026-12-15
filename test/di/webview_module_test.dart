import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa/zuraffa.dart';
import 'package:zuraffa_webview/src/di/webview_module.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/dispose_web_view.dart';

import '../helpers/recording_webview_port.dart';

/// Every use case in `lib/src/domain/usecases`, by intent name.
const List<String> _allIntentNames = <String>[
  'ApplySettingsIntent',
  'CancelPrintJobIntent',
  'CaptureScreenshotIntent',
  'ClearFindIntent',
  'ClearProxyIntent',
  'ClearStorageIntent',
  'CloseBrowserIntent',
  'ConfigureTracingIntent',
  'CreateHeadlessWebViewIntent',
  'CreatePdfIntent',
  'CreateWebViewIntent',
  'DeleteCookieIntent',
  'DeleteCredentialsIntent',
  'DisposeWebViewIntent',
  'EvaluateJavaScriptIntent',
  'FindInPageIntent',
  'FindNextIntent',
  'FindPreviousIntent',
  'GoBackIntent',
  'GoForwardIntent',
  'GoToHistoryEntryIntent',
  'ListPrintJobsIntent',
  'ListServiceWorkersIntent',
  'LoadRequestIntent',
  'OpenBrowserIntent',
  'OpenWebArchiveIntent',
  'PrintPageIntent',
  'ReadCapturedExchangesIntent',
  'ReadCookiesIntent',
  'ReadCredentialsIntent',
  'ReadNavigationStateIntent',
  'ReadPageInfoIntent',
  'ReadProxyIntent',
  'ReadStorageIntent',
  'ReadWebHistoryIntent',
  'ReloadFromOriginIntent',
  'ReloadIntent',
  'SaveWebArchiveIntent',
  'SetCookieIntent',
  'SetProxyIntent',
  'StartCaptureIntent',
  'StartLocalhostServerIntent',
  'StartTracingIntent',
  'StartWebAuthSessionIntent',
  'StopCaptureIntent',
  'StopLoadingIntent',
  'StopLocalhostServerIntent',
  'StopMediaCaptureIntent',
  'StopTracingIntent',
  'StoreCredentialsIntent',
  'UnregisterServiceWorkerIntent',
  'WriteStorageIntent',
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('boots inside ZuraffaBootstrap.run and wires the runtime seams',
      () async {
    final module = WebViewModule(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
    );

    final result = await ZuraffaBootstrap.run(
      descriptors: const [],
      modules: <ZfaModule>[module],
      persistence: InMemoryPersistenceDescriptor(),
    );

    expect(result.isOk, isTrue);
    final bootstrap = result.valueOrNull!;
    expect(module.isStarted, isTrue);
    expect(bootstrap.failureClassifier, isNotNull);
    expect(
      bootstrap.container.reactionBus.reactions.map(
        (reaction) => reaction.reactionId,
      ),
      contains('webview.dispose.cleanup'),
    );
    expect(bootstrap.container.registry.typeNames, contains('WebViewHandle'));

    await module.stop();
    expect(module.headlessPool.isClosed, isTrue);
  });

  test('registers every use case on a bootstrap', () async {
    final bootstrap = (await ZuraffaBootstrap.run(
      descriptors: const [],
      persistence: InMemoryPersistenceDescriptor(),
    )).valueOrNull!;
    final module = WebViewModule(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
    );

    module.register(bootstrap);

    expect(module.registeredIntentNames, hasLength(_allIntentNames.length));
    expect(module.registeredIntentNames.toSet(), _allIntentNames.toSet());
  });

  test('forPlatform binds the adapter for the running platform', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);

    final module = WebViewModule.forPlatform(runner: testTaskRunner());

    expect(module.port.capabilities.platform, 'macos');
  });

  test('forPlatform refuses a platform without an adapter', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.fuchsia;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);

    expect(
      () => WebViewModule.forPlatform(runner: testTaskRunner()),
      throwsStateError,
    );
  });

  test('is a ZfaModule with a stable identity and no dependencies', () {
    final module = WebViewModule(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
    );

    expect(module, isA<ZfaModule>());
    expect(module.id, 'zuraffa_webview');
    expect(module.dependsOn, isEmpty);
  });

  test('registerDescriptors registers the persisted WebViewHandle', () {
    final registry = ZfaTypeRegistry();
    final module = WebViewModule(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
    );

    module.registerDescriptors(registry);

    expect(registry.contains(WebViewHandle.descriptor.typeName), isTrue);
  });

  test('configure registers the failure classifier', () {
    final builder = ZfaBootstrapBuilder();
    final module = WebViewModule(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
    );

    module.configure(builder);

    final classifier = builder.failureClassifiers.single;
    final failure = classifier(
      PlatformException(
        code: 'net::err_name_not_resolved',
        message: 'the host name did not resolve',
      ),
      StackTrace.empty,
    );
    expect(failure, isA<NetworkFailure>());
    expect(failure!.code, 'webview.loadFailed');
    expect((failure as NetworkFailure).reason, NetworkFailureReason.dns);
    expect(failure.vendorCode, 'net::err_name_not_resolved');
    expect(
      classifier(
        PlatformException(
          code: 'unsupported',
          message: 'the platform cannot do this',
        ),
        StackTrace.empty,
      )!.code,
      'webview.unsupported',
    );
    expect(classifier(const FormatException('not mine'), null), isNull);
  });

  test('configure registers the dispose cleanup cascade', () {
    final builder = ZfaBootstrapBuilder();
    final disposed = <String>[];
    final module = WebViewModule(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
      onDisposed: disposed.add,
    );

    module.configure(builder);

    final bus = ZfaReactionBus();
    builder.reactionRegistrars.single(bus);
    final reaction = bus.reactions.single;

    expect(reaction.reactionId, 'webview.dispose.cleanup');
    final next = reaction.resolve(
      DisposeWebViewIntent(webViewId: 'w1'),
      WebViewHandle.fromTrusted(id: 'w1'),
    );
    expect(next, isA<StopCaptureIntent>());
    expect((next! as StopCaptureIntent).webViewId, 'w1');
    expect(disposed, <String>['w1']);
  });

  test('start and stop are idempotent, and stop closes the headless pool',
      () async {
    final module = WebViewModule(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
      maxHeadlessInstances: 2,
    );
    final context = ZfaContext.root();

    expect(module.headlessPool.stats.maxAllocated, 2);
    expect(module.isStarted, isFalse);
    expect((await module.start(context)).isOk, isTrue);
    expect(module.isStarted, isTrue);
    expect((await module.start(context)).isOk, isTrue);

    await module.stop();
    expect(module.isStarted, isFalse);
    expect(module.headlessPool.isClosed, isTrue);
    await module.stop();
    expect(module.isStarted, isFalse);

    final admitted = await module.headlessPool.withResource(() => 1);
    expect(admitted.isErr, isTrue);
    expect(admitted.errorOrNull!.code, 'pool.closed');
  });

  test('the headless pool admits its bound and queues the excess', () async {
    final module = WebViewModule(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
      maxHeadlessInstances: 1,
    );
    addTearDown(module.stop);

    final first = module.headlessPool.withResource(() async {
      await Future<void>.delayed(Duration.zero);
      return 'first';
    });
    final second = module.headlessPool.withResource(() async => 'second');

    expect(module.headlessPool.stats.allocated, 1);
    expect(module.headlessPool.stats.queued, 1);
    expect((await first).valueOrNull, 'first');
    expect((await second).valueOrNull, 'second');
  });

  test(
    'start refuses an aborted context and stop before start is a no-op',
    () async {
      final module = WebViewModule(
        port: RecordingWebViewPort(),
        runner: testTaskRunner(),
      );
      final aborted = ZfaContext.root(
        deadline: DateTime.now().subtract(const Duration(seconds: 1)),
      );

      await module.stop();
      expect(module.isStarted, isFalse);

      final result = await module.start(aborted);

      expect(result.isErr, isTrue);
      expect(module.isStarted, isFalse);
    },
  );

  test('the codec decodes a valid intent and rejects an invalid one', () {
    final decode = WebViewModule.codec(CreateWebViewIntent.fromWire);

    final intent = decode({
      'profileId': 'default',
      'initialUrl': null,
      'settingsJson': '{}',
    });

    expect(intent.profileId, 'default');
    expect(() => decode({'profileId': 1}), throwsA(anything));
  });

  group('compose', () {
    test('runs the onion: telemetry, in-flight dedupe and a retry', () async {
      final events = <String>[];
      final port = RecordingWebViewPort(
        disposeResult: Result.ok(WebViewHandle.fromTrusted(id: 'w1')),
      );
      final module = WebViewModule(
        port: port,
        runner: testTaskRunner(),
        onTelemetry: (event, _) => events.add(event),
      );
      final useCase = module.compose(
        DisposeWebViewUseCase(module.runner, port),
      );
      final intent = DisposeWebViewIntent(webViewId: 'w1');

      final results = await Future.wait(<Future<Result<WebViewHandle, AppFailure>>>[
        useCase.call(intent, ZfaContext.root()),
        useCase.call(intent, ZfaContext.root()),
      ]);

      expect(results.every((result) => result.isOk), isTrue);
      expect(port.disposeCalls, 1);
      expect(events, <String>['start', 'start', 'ok', 'ok']);
    });

    test('retries a retryable failure up to the policy bound', () async {
      final port = RecordingWebViewPort(
        disposeResult: Result.err(
          AppFailure.network(message: 'the host went away'),
        ),
      );
      final module = WebViewModule(
        port: port,
        runner: testTaskRunner(),
        retryPolicy: ZfaTaskRetryPolicy.linear(
          maxAttempts: 3,
          retryBackoff: Duration.zero,
        ),
      );
      final useCase = module.compose(
        DisposeWebViewUseCase(module.runner, port),
      );

      final result = await useCase.call(
        DisposeWebViewIntent(webViewId: 'w1'),
        ZfaContext.root(),
      );

      expect(result.isErr, isTrue);
      expect(port.disposeCalls, 3);
    });

    test('does not retry a non-retryable failure', () async {
      final events = <String>[];
      final port = RecordingWebViewPort(
        disposeResult: Result.err(
          AppFailure.notFound(message: 'already gone'),
        ),
      );
      final module = WebViewModule(
        port: port,
        runner: testTaskRunner(),
        onTelemetry: (event, _) => events.add(event),
      );
      final useCase = module.compose(
        DisposeWebViewUseCase(module.runner, port),
      );

      final result = await useCase.call(
        DisposeWebViewIntent(webViewId: 'w1'),
        ZfaContext.root(),
      );

      expect(result.isErr, isTrue);
      expect(port.disposeCalls, 1);
      expect(events, <String>['start', 'error']);
    });

    test('a cancelled context never reaches the port', () async {
      final port = RecordingWebViewPort();
      final module = WebViewModule(port: port, runner: testTaskRunner());
      final useCase = module.compose(
        DisposeWebViewUseCase(module.runner, port),
      );

      final result = await useCase.call(
        DisposeWebViewIntent(webViewId: 'w1'),
        ZfaContext.root(cancellation: CancellationToken()..cancel()),
      );

      expect(result.isErr, isTrue);
      expect(port.disposeCalls, 0);
    });
  });
}

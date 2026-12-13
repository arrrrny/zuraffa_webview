import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa/zuraffa.dart';
import 'package:zuraffa_webview/src/di/webview_module.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';

import '../helpers/recording_webview_port.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('registers the core use cases on a bootstrap', () async {
    final bootstrap = (await ZuraffaBootstrap.run(
      descriptors: const [],
      persistence: InMemoryPersistenceDescriptor(),
    )).valueOrNull!;
    final module = WebViewModule(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
    );

    expect(() => module.register(bootstrap), returnsNormally);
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

  test('configure leaves the bootstrap builder unchanged', () {
    final builder = ZfaBootstrapBuilder();
    final module = WebViewModule(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
    );

    module.configure(builder);

    expect(builder.storeAdapters, isEmpty);
    expect(builder.failureClassifiers, isEmpty);
    expect(builder.reactionRegistrars, isEmpty);
  });

  test('start and stop are idempotent', () async {
    final module = WebViewModule(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
    );
    final context = ZfaContext.root();

    expect(module.isStarted, isFalse);
    expect((await module.start(context)).isOk, isTrue);
    expect(module.isStarted, isTrue);
    expect((await module.start(context)).isOk, isTrue);

    await module.stop();
    expect(module.isStarted, isFalse);
    await module.stop();
    expect(module.isStarted, isFalse);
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
}

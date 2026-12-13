import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa/zuraffa.dart';
import 'package:zuraffa_webview/src/di/webview_module.dart';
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

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa/zuraffa.dart';
import 'package:zuraffa_webview/src/di/webview_module.dart';

import '../helpers/recording_webview_port.dart';

void main() {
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
}

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';

/// Exhaustive, default-free switch over the lifecycle union.
String describe(WebViewEvent event) => switch (event) {
  Created() => 'created',
  LoadStarted() => 'loadStarted',
  ProgressChanged() => 'progress',
  LoadStopped() => 'loadStopped',
  LoadFailed() => 'loadFailed',
  NavigationStateChanged() => 'navigationState',
  BridgeMessageReceived() => 'bridgeMessage',
  CaptureRecorded() => 'captureRecorded',
  Disposed() => 'disposed',
};

void main() {
  group('WebViewEvent (FR-006)', () {
    test('is a closed lifecycle union with one leaf per event kind', () {
      expect(describe, isA<String Function(WebViewEvent)>());
    });
  });
}

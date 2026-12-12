import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/platform_adapter_selector.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() => debugDefaultTargetPlatformOverride = null);

  group('createWebViewAdapterForPlatform (FR-045)', () {
    test('selects the iOS adapter on iOS', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;

      final adapter = createWebViewAdapterForPlatform();

      expect(adapter?.capabilities.platform, 'ios');
    });

    test('selects the macOS adapter on macOS', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;

      final adapter = createWebViewAdapterForPlatform();

      expect(adapter?.capabilities.platform, 'macos');
    });

    test('returns null where no adapter is installed yet', () {
      for (final platform in [
        TargetPlatform.android,
        TargetPlatform.windows,
        TargetPlatform.linux,
      ]) {
        debugDefaultTargetPlatformOverride = platform;

        expect(createWebViewAdapterForPlatform(), isNull, reason: '$platform');
      }
    });
  });
}

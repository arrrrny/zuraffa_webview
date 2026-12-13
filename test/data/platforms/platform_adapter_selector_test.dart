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

    test('returns an adapter for every installed platform', () {
      for (final (platform, name) in [
        (TargetPlatform.android, 'android'),
        (TargetPlatform.iOS, 'ios'),
        (TargetPlatform.macOS, 'macos'),
        (TargetPlatform.windows, 'windows'),
        (TargetPlatform.linux, 'linux'),
      ]) {
        debugDefaultTargetPlatformOverride = platform;

        expect(
          createWebViewAdapterForPlatform()?.capabilities.platform,
          name,
          reason: '$platform',
        );
      }

      debugDefaultTargetPlatformOverride = TargetPlatform.fuchsia;
      expect(createWebViewAdapterForPlatform(), isNull);
    });

    test('resolving a port is exactly one adapter or a typed failure', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      expect(
        resolveWebViewAdapterForPlatform().valueOrNull?.capabilities.platform,
        'macos',
      );

      debugDefaultTargetPlatformOverride = TargetPlatform.fuchsia;
      final unsupported = resolveWebViewAdapterForPlatform();
      expect(unsupported.errorOrNull?.code, 'webview.unsupported');
    });
  });
}

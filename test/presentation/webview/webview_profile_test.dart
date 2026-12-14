import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/profile_store_registry.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_widget.dart';

import '../../helpers/recording_webview_port.dart';

Widget wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

Future<void> pumpFrames(WidgetTester tester, {int frames = 10}) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 10));
  }
}

void main() {
  group('Profile isolation (FR-006..FR-008, SC-002, SC-003)', () {
    test('a named profile reaches the port unchanged', () async {
      final port = RecordingWebViewPort();

      await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
        profileId: 'shopping',
        profiles: ProfileStoreRegistry(processNonce: 'run-1'),
      );

      expect(port.createIntent?.profileId, 'shopping');
    });

    test('an incognito profile reaches the port as an ephemeral key', () async {
      final port = RecordingWebViewPort();

      await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
        profileId: 'shopping',
        incognito: true,
        profiles: ProfileStoreRegistry(processNonce: 'run-1'),
      );

      expect(port.createIntent?.profileId, isNot('shopping'));
      expect(port.createIntent?.profileId, startsWith('incognito:shopping:'));
    });

    test(
      'two incognito creates of one profile share the process key',
      () async {
        final registry = ProfileStoreRegistry(processNonce: 'run-1');
        final first = RecordingWebViewPort();
        final second = RecordingWebViewPort();

        await WebViewController.create(
          port: first,
          runner: testTaskRunner(),
          profileId: 'shopping',
          incognito: true,
          profiles: registry,
        );
        await WebViewController.create(
          port: second,
          runner: testTaskRunner(),
          profileId: 'shopping',
          incognito: true,
          profiles: registry,
        );

        expect(first.createIntent?.profileId, second.createIntent?.profileId);
      },
    );

    test('two named profiles never share a store', () async {
      final registry = ProfileStoreRegistry(processNonce: 'run-1');
      final first = RecordingWebViewPort();
      final second = RecordingWebViewPort();

      await WebViewController.create(
        port: first,
        runner: testTaskRunner(),
        profileId: 'a',
        profiles: registry,
      );
      await WebViewController.create(
        port: second,
        runner: testTaskRunner(),
        profileId: 'b',
        profiles: registry,
      );

      expect(
        first.createIntent?.profileId,
        isNot(second.createIntent?.profileId),
      );
    });

    test('a restart keeps named profiles and drops incognito ones', () async {
      final before = ProfileStoreRegistry(processNonce: 'run-1');
      final after = ProfileStoreRegistry(processNonce: 'run-2');
      final namedBefore = RecordingWebViewPort();
      final namedAfter = RecordingWebViewPort();
      final incognitoBefore = RecordingWebViewPort();
      final incognitoAfter = RecordingWebViewPort();

      await WebViewController.create(
        port: namedBefore,
        runner: testTaskRunner(),
        profileId: 'shopping',
        profiles: before,
      );
      await WebViewController.create(
        port: namedAfter,
        runner: testTaskRunner(),
        profileId: 'shopping',
        profiles: after,
      );
      await WebViewController.create(
        port: incognitoBefore,
        runner: testTaskRunner(),
        profileId: 'shopping',
        incognito: true,
        profiles: before,
      );
      await WebViewController.create(
        port: incognitoAfter,
        runner: testTaskRunner(),
        profileId: 'shopping',
        incognito: true,
        profiles: after,
      );

      expect(
        namedBefore.createIntent?.profileId,
        namedAfter.createIntent?.profileId,
      );
      expect(
        incognitoBefore.createIntent?.profileId,
        isNot(incognitoAfter.createIntent?.profileId),
      );
    });

    test('headless create carries the same profile semantics', () async {
      final port = RecordingWebViewPort();

      await WebViewController.createHeadless(
        port: port,
        runner: testTaskRunner(),
        profileId: 'shopping',
        incognito: true,
        profiles: ProfileStoreRegistry(processNonce: 'run-1'),
      );

      expect(
        port.createHeadlessIntent?.profileId,
        startsWith('incognito:shopping:'),
      );
    });

    test('an empty profile name is refused typed, not thrown', () async {
      final port = RecordingWebViewPort();

      final created = await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
        profileId: '',
      );

      expect(created.isErr, isTrue);
      expect(created.errorOrNull?.code, 'webview.invalidRequest');
      expect(port.createCalls, 0);
    });

    test('an empty profile name is refused typed on headless too', () async {
      final port = RecordingWebViewPort();

      final created = await WebViewController.createHeadless(
        port: port,
        runner: testTaskRunner(),
        profileId: '',
      );

      expect(created.isErr, isTrue);
      expect(created.errorOrNull?.code, 'webview.invalidRequest');
      expect(port.createHeadlessCalls, 0);
    });

    testWidgets('the widget forwards incognito to the created view', (
      tester,
    ) async {
      final port = RecordingWebViewPort();

      await tester.pumpWidget(
        wrap(
          WebView(
            port: port,
            runner: testTaskRunner(),
            profileId: 'shopping',
            incognito: true,
            surfaceBuilder: (context, handle) => const SizedBox(),
          ),
        ),
      );
      await pumpFrames(tester);

      expect(port.createIntent?.profileId, startsWith('incognito:shopping:'));
    });
  });
}

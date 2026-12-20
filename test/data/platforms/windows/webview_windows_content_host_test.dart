import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:webview_windows/webview_windows.dart' as ww;
import 'package:zuraffa_webview/src/data/platforms/windows/webview_windows_content_host.dart';

/// A scripted [ww.WebviewController] for the host's unit tests.
///
/// The real controller opens a WebView2 engine, which only exists on Windows;
/// this fake serves the same Dart interface so the host's bookkeeping (map
/// registration, subscription lifetime, history, HTML composition) is
/// testable anywhere. Unused members fall through to [noSuchMethod].
final class _FakeController implements ww.WebviewController {
  _FakeController({
    this.failLoadUrl = false,
    this.throwOnDispose = false,
    bool throwOnCancel = false,
  }) : urlController = StreamController<String>(
         onCancel: throwOnCancel
             ? () => throw StateError('cancel failed')
             : null,
       );

  final bool failLoadUrl;
  final bool throwOnDispose;

  final StreamController<String> urlController;
  final StreamController<String> titleController = StreamController<String>();
  final StreamController<ww.LoadingState> loadingStateController =
      StreamController<ww.LoadingState>();
  final StreamController<ww.HistoryChanged> historyChangedController =
      StreamController<ww.HistoryChanged>();
  final StreamController<ww.WebErrorStatus> onLoadErrorController =
      StreamController<ww.WebErrorStatus>();

  bool disposed = false;
  String? loadedStringContent;
  String? executedScript;

  @override
  Stream<String> get url => urlController.stream;

  @override
  Stream<String> get title => titleController.stream;

  @override
  Stream<ww.LoadingState> get loadingState => loadingStateController.stream;

  @override
  Stream<ww.HistoryChanged> get historyChanged =>
      historyChangedController.stream;

  @override
  Stream<ww.WebErrorStatus> get onLoadError => onLoadErrorController.stream;

  @override
  Future<void> initialize() async {}

  @override
  Future<void> loadUrl(String url) async {
    if (failLoadUrl) throw StateError('loadUrl failed');
  }

  @override
  Future<void> loadStringContent(String content) async {
    loadedStringContent = content;
  }

  @override
  Future<Object?> executeScript(String script) async {
    executedScript = script;
    return null;
  }

  @override
  Future<void> dispose() async {
    disposed = true;
    if (throwOnDispose) throw StateError('dispose failed');
  }

  Future<void> closeStreams() async {
    await urlController.close();
    await titleController.close();
    await loadingStateController.close();
    await historyChangedController.close();
    await onLoadErrorController.close();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

(_FakeController, WebviewWindowsContentHost) _hostWith({
  bool failLoadUrl = false,
  bool throwOnDispose = false,
  bool throwOnCancel = false,
}) {
  final controller = _FakeController(
    failLoadUrl: failLoadUrl,
    throwOnDispose: throwOnDispose,
    throwOnCancel: throwOnCancel,
  );
  addTearDown(controller.closeStreams);
  final host = WebviewWindowsContentHost(
    controllerFactory: () => controller,
    runtimeVersion: () async => '120.0.0.0',
  );
  return (controller, host);
}

Future<String> _create(WebviewWindowsContentHost host) async {
  final created = await host.createView(
    initialUrl: 'https://a.test/',
    settingsJson: '{}',
  );
  final id = created.valueOrNull;
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  expect(id, isNotNull);
  addTearDown(() => host.disposeView(id!));
  return id!;
}

void main() {
  group('createView failure', () {
    test('releases the view, the controller and every subscription', () async {
      final (controller, host) = _hostWith(failLoadUrl: true);

      final created = await host.createView(
        initialUrl: 'https://a.test/',
        settingsJson: '{}',
      );

      expect(created.isErr, isTrue);
      expect(WebviewWindowsContentHost.controllerFor('windows-0'), isNull);
      expect(controller.disposed, isTrue);
      expect(controller.urlController.hasListener, isFalse);
      expect(controller.titleController.hasListener, isFalse);
      expect(controller.loadingStateController.hasListener, isFalse);
      expect(controller.historyChangedController.hasListener, isFalse);
      expect(controller.onLoadErrorController.hasListener, isFalse);
      final state = await host.readNavigationState('windows-0');
      expect(state.errorOrNull?.code, 'webview.disposed');
    });
  });

  group('dispose', () {
    test('closes the event stream even when the controller throws', () async {
      final (controller, host) = _hostWith(throwOnDispose: true);
      final id = await _create(host);
      final events = host
          .eventsOf(id)
          .toList()
          .timeout(const Duration(seconds: 2));

      await expectLater(host.disposeView(id), throwsA(isA<StateError>()));

      expect(controller.disposed, isTrue);
      expect(await events, isEmpty);
    });

    test('still releases everything when a cancel throws', () async {
      final (controller, host) = _hostWith(throwOnCancel: true);
      final id = await _create(host);
      final events = host
          .eventsOf(id)
          .toList()
          .timeout(const Duration(seconds: 2));

      await expectLater(host.disposeView(id), throwsA(isA<StateError>()));

      expect(controller.disposed, isTrue);
      expect(await events, isEmpty);
      expect(controller.titleController.hasListener, isFalse);
      expect(controller.loadingStateController.hasListener, isFalse);
      expect(controller.historyChangedController.hasListener, isFalse);
      expect(controller.onLoadErrorController.hasListener, isFalse);
    });
  });

  group('loadHtml', () {
    test(
      'keeps the doctype leading and injects the base tag into head',
      () async {
        final (controller, host) = _hostWith();
        final id = await _create(host);

        await host.loadHtml(
          id,
          '<!DOCTYPE html><html><head><title>t</title></head><body></body></html>',
          baseUri: Uri.parse('https://a.test/base/'),
        );

        final content = controller.loadedStringContent!;
        expect(content, startsWith('<!DOCTYPE html>'));
        expect(content, contains('<head><base href="https://a.test/base/">'));
      },
    );

    test(
      'places the base tag after the doctype when there is no head',
      () async {
        final (controller, host) = _hostWith();
        final id = await _create(host);

        await host.loadHtml(
          id,
          '<!DOCTYPE html><html><body></body></html>',
          baseUri: Uri.parse('https://a.test/base/'),
        );

        expect(
          controller.loadedStringContent,
          '<!DOCTYPE html><base href="https://a.test/base/">'
          '<html><body></body></html>',
        );
      },
    );
    test('matches the whole head tag when an attribute quotes a >', () async {
      final (controller, host) = _hostWith();
      final id = await _create(host);

      await host.loadHtml(
        id,
        '<!DOCTYPE html><html><head data-x="a>b"><title>t</title></head></html>',
        baseUri: Uri.parse('https://a.test/base/'),
      );

      expect(
        controller.loadedStringContent,
        contains('<head data-x="a>b"><base href="https://a.test/base/">'),
      );
    });

    test('ignores a head tag inside a comment', () async {
      final (controller, host) = _hostWith();
      final id = await _create(host);

      await host.loadHtml(
        id,
        '<!DOCTYPE html><!-- <head> --><html><head><title>t</title></head></html>',
        baseUri: Uri.parse('https://a.test/base/'),
      );

      final content = controller.loadedStringContent!;
      expect(content, contains('<!-- <head> -->'));
      expect(
        content,
        contains('<html><head><base href="https://a.test/base/">'),
      );
    });

    test('a commented-out head does not capture the base tag', () async {
      final (controller, host) = _hostWith();
      final id = await _create(host);

      await host.loadHtml(
        id,
        '<!DOCTYPE html><!-- <head> --><html><body></body></html>',
        baseUri: Uri.parse('https://a.test/base/'),
      );

      expect(
        controller.loadedStringContent,
        '<!DOCTYPE html><base href="https://a.test/base/">'
        '<!-- <head> --><html><body></body></html>',
      );
    });
  });

  group('history', () {
    test('is capped while the index stays on the newest entry', () async {
      final (controller, host) = _hostWith();
      final id = await _create(host);

      for (var index = 0; index < 250; index++) {
        controller.urlController.add('https://a.test/$index');
        await Future<void>.delayed(Duration.zero);
      }

      final raw =
          (await host.readWebHistory(id)).valueOrNull! as Map<String, Object?>;
      final entries = raw['entries']! as List<Object?>;

      expect(entries, hasLength(200));
      expect(raw['currentIndex'], 199);
      expect(
        (entries.first! as Map<String, Object?>)['url'],
        'https://a.test/50',
      );
      expect(
        (entries.last! as Map<String, Object?>)['url'],
        'https://a.test/249',
      );

      final jump = await host.goToHistoryEntry(id, 0);
      expect(jump.isOk, isTrue);
      expect(controller.executedScript, 'history.go(-199)');
    });
  });
}

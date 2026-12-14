import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/context_menu_entry/context_menu_entry.dart';
import 'package:zuraffa_webview/src/domain/entities/dropped_file/dropped_file.dart';
import 'package:zuraffa_webview/src/domain/entities/embedded_view_size/embedded_view_size.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 't');

Future<HostWebViewAdapter> liveAdapter({FakeWebViewContentHost? host}) async {
  final adapter = HostWebViewAdapter(host ?? FakeWebViewContentHost());
  final created = await adapter.createView(
    CreateWebViewIntent(
      profileId: 'default',
      initialUrl: 'about:blank',
      settingsJson: '{}',
    ),
    requestId: 'create',
    context: context,
  );
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return adapter;
}

AppFailure unsupported() => AppFailure.unexpected(
  message: 'The platform does not support it',
  code: 'webview.unsupported',
);

void main() {
  group('HostWebViewAdapter embedding UX (FR-001..FR-009)', () {
    test('setPullToRefresh forwards the flag [U90]', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);

      final result = await adapter.setPullToRefresh('w1', true);

      expect(result.isOk, isTrue);
      expect(host.pullToRefreshCalls, [('w1', true)]);
    });

    test('setPullToRefresh surfaces the host failure [U91]', () async {
      final host = FakeWebViewContentHost()
        ..setPullToRefreshResult = Result.err(
          AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.setPullToRefresh('w1', false);

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test(
      'takeDroppedFiles returns the host list and drops empty paths [U92]',
      () async {
        final host = FakeWebViewContentHost()
          ..takeDroppedFilesResult = Result.ok([
            const DroppedFile.fromTrusted(
              path: '/a.png',
              mimeType: 'image/png',
            ),
            const DroppedFile.fromTrusted(path: '', mimeType: 'text/plain'),
          ]);
        final adapter = await liveAdapter(host: host);

        final result = await adapter.takeDroppedFiles('w1');

        expect(result.valueOrNull, hasLength(1));
        expect(result.valueOrNull!.single.path, '/a.png');
        expect(host.takeDroppedFilesCalls, 1);
      },
    );

    test('takeDroppedFiles surfaces a typed rejection [U93]', () async {
      final host = FakeWebViewContentHost()
        ..takeDroppedFilesResult = Result.err(
          AppFailure.unexpected(
            message: 'unsupported type',
            code: 'webview.unsupportedFileType',
          ),
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.takeDroppedFiles('w1');

      expect(result.errorOrNull?.code, 'webview.unsupportedFileType');
    });

    test('setContextMenuEntries forwards unique entries [U94]', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);
      const entries = [
        ContextMenuEntry.fromTrusted(id: 'a', label: 'A'),
        ContextMenuEntry.fromTrusted(id: 'b', label: 'B'),
      ];

      final result = await adapter.setContextMenuEntries('w1', entries);

      expect(result.isOk, isTrue);
      expect(host.contextMenuCalls.single.$2, entries);
    });

    test('setContextMenuEntries rejects an empty id or label [U95]', () async {
      final adapter = await liveAdapter();

      final emptyId = await adapter.setContextMenuEntries('w1', [
        const ContextMenuEntry.fromTrusted(id: '', label: 'A'),
      ]);
      final emptyLabel = await adapter.setContextMenuEntries('w1', [
        const ContextMenuEntry.fromTrusted(id: 'a', label: ''),
      ]);

      expect(emptyId.errorOrNull?.code, 'webview.invalidRequest');
      expect(emptyLabel.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('setContextMenuEntries rejects a duplicate id [U96]', () async {
      final adapter = await liveAdapter();

      final result = await adapter.setContextMenuEntries('w1', [
        const ContextMenuEntry.fromTrusted(id: 'a', label: 'A'),
        const ContextMenuEntry.fromTrusted(id: 'a', label: 'B'),
      ]);

      expect(result.errorOrNull?.code, 'webview.conflict');
    });

    test('setContextMenuEntries surfaces the host failure [U97]', () async {
      final host = FakeWebViewContentHost()
        ..setContextMenuEntriesResult = Result.err(unsupported());
      final adapter = await liveAdapter(host: host);

      final result = await adapter.setContextMenuEntries('w1', const []);

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('reportViewSize forwards a valid size [U98]', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);
      const size = EmbeddedViewSize.fromTrusted(
        width: 100,
        height: 50,
        devicePixelRatio: 2,
      );

      final result = await adapter.reportViewSize('w1', size);

      expect(result.isOk, isTrue);
      expect(host.reportedViewSizes.single, ('w1', size));
    });

    test(
      'reportViewSize rejects a negative or non-finite size [U99]',
      () async {
        final adapter = await liveAdapter();

        final negative = await adapter.reportViewSize(
          'w1',
          const EmbeddedViewSize.fromTrusted(
            width: -1,
            height: 1,
            devicePixelRatio: 1,
          ),
        );
        final zeroRatio = await adapter.reportViewSize(
          'w1',
          const EmbeddedViewSize.fromTrusted(
            width: 1,
            height: 1,
            devicePixelRatio: 0,
          ),
        );
        final infiniteRatio = await adapter.reportViewSize(
          'w1',
          EmbeddedViewSize.fromTrusted(
            width: 1,
            height: 1,
            devicePixelRatio: double.infinity,
          ),
        );

        expect(negative.errorOrNull?.code, 'webview.invalidRequest');
        expect(zeroRatio.errorOrNull?.code, 'webview.invalidRequest');
        expect(infiniteRatio.errorOrNull?.code, 'webview.invalidRequest');
      },
    );

    test('reportViewSize surfaces the host failure [U100]', () async {
      final host = FakeWebViewContentHost()
        ..reportViewSizeResult = Result.err(unsupported());
      final adapter = await liveAdapter(host: host);

      final result = await adapter.reportViewSize(
        'w1',
        const EmbeddedViewSize.fromTrusted(
          width: 1,
          height: 1,
          devicePixelRatio: 1,
        ),
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('insertText forwards non-empty text [U101]', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);

      final result = await adapter.insertText('w1', 'hello');

      expect(result.isOk, isTrue);
      expect(host.insertedTexts, [('w1', 'hello')]);
    });

    test('insertText of empty text is a no-op success [U102]', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);

      final result = await adapter.insertText('w1', '');

      expect(result.isOk, isTrue);
      expect(host.insertedTexts, isEmpty);
    });

    test('insertText surfaces the host failure [U103]', () async {
      final host = FakeWebViewContentHost()
        ..insertTextResult = Result.err(unsupported());
      final adapter = await liveAdapter(host: host);

      final result = await adapter.insertText('w1', 'x');

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('every embedding operation refuses a disposed view [U104]', () async {
      final adapter = await liveAdapter();

      final pull = await adapter.setPullToRefresh('gone', true);
      final drops = await adapter.takeDroppedFiles('gone');
      final menu = await adapter.setContextMenuEntries('gone', const []);
      final size = await adapter.reportViewSize(
        'gone',
        const EmbeddedViewSize.fromTrusted(
          width: 1,
          height: 1,
          devicePixelRatio: 1,
        ),
      );
      final text = await adapter.insertText('gone', 'x');

      for (final result in [pull, drops, menu, size, text]) {
        expect(result.errorOrNull?.code, 'webview.disposed');
      }
    });

    test(
      'every embedding operation refuses an unsupported platform [U105]',
      () async {
        final host = FakeWebViewContentHost()
          ..capabilities = FakeWebViewContentHost.capabilitiesWithout(const [
            'setPullToRefresh',
            'takeDroppedFiles',
            'setContextMenuEntries',
            'reportViewSize',
            'insertText',
          ]);
        final adapter = await liveAdapter(host: host);

        final pull = await adapter.setPullToRefresh('w1', true);
        final drops = await adapter.takeDroppedFiles('w1');
        final menu = await adapter.setContextMenuEntries('w1', const []);
        final size = await adapter.reportViewSize(
          'w1',
          const EmbeddedViewSize.fromTrusted(
            width: 1,
            height: 1,
            devicePixelRatio: 1,
          ),
        );
        final text = await adapter.insertText('w1', 'x');

        for (final result in [pull, drops, menu, size, text]) {
          expect(result.errorOrNull?.code, 'webview.unsupported');
        }
      },
    );
  });
}

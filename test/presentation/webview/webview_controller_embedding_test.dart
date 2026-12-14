import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/context_menu_entry/context_menu_entry.dart';
import 'package:zuraffa_webview/src/domain/entities/dropped_file/dropped_file.dart';
import 'package:zuraffa_webview/src/domain/entities/embedded_view_size/embedded_view_size.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/fake_webview_content_host.dart';
import '../../helpers/recording_webview_port.dart';

void main() {
  group('WebViewController embedding UX', () {
    late FakeWebViewContentHost host;
    late WebViewController controller;

    setUp(() async {
      host = FakeWebViewContentHost();
      controller = (await WebViewController.create(
        port: HostWebViewAdapter(host),
        runner: testTaskRunner(),
      )).valueOrNull!;
    });

    tearDown(() async {
      await controller.dispose();
      await host.close();
    });

    test('setPullToRefresh forwards the flag', () async {
      final result = await controller.setPullToRefresh(true);

      expect(result.isOk, isTrue);
      expect(host.pullToRefreshCalls, [('w1', true)]);
    });

    test('takeDroppedFiles returns the host files', () async {
      host.takeDroppedFilesResult = Result.ok([
        const DroppedFile.fromTrusted(path: '/a', mimeType: 'text/plain'),
      ]);

      final result = await controller.takeDroppedFiles();

      expect(result.valueOrNull!.single.path, '/a');
    });

    test('setContextMenuEntries forwards the entries', () async {
      final result = await controller.setContextMenuEntries(const [
        ContextMenuEntry.fromTrusted(id: 'a', label: 'A'),
      ]);

      expect(result.isOk, isTrue);
      expect(host.contextMenuCalls.single.$2.single.id, 'a');
    });

    test('reportViewSize forwards the size', () async {
      const size = EmbeddedViewSize.fromTrusted(
        width: 10,
        height: 20,
        devicePixelRatio: 1,
      );

      final result = await controller.reportViewSize(size);

      expect(result.isOk, isTrue);
      expect(host.reportedViewSizes.single.$2, size);
    });

    test('insertText forwards the text', () async {
      final result = await controller.insertText('hi');

      expect(result.isOk, isTrue);
      expect(host.insertedTexts.single, ('w1', 'hi'));
    });

    test('every UX operation is refused after dispose', () async {
      await controller.dispose();

      final pull = await controller.setPullToRefresh(true);
      final drops = await controller.takeDroppedFiles();
      final menu = await controller.setContextMenuEntries(const []);
      final size = await controller.reportViewSize(
        const EmbeddedViewSize.fromTrusted(
          width: 1,
          height: 1,
          devicePixelRatio: 1,
        ),
      );
      final text = await controller.insertText('x');

      for (final result in [pull, drops, menu, size, text]) {
        expect(result.errorOrNull?.code, 'webview.disposed');
      }
    });
  });
}

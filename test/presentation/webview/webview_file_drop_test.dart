import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/dropped_file/dropped_file.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_file_drop.dart';

DroppedFile file(String path, String mimeType) =>
    DroppedFile.fromTrusted(path: path, mimeType: mimeType);

void main() {
  group('FileDropController (FR-007)', () {
    test('with no allow-list every non-empty type is accepted', () {
      final accepted = <DroppedFile>[];
      final rejected = <DroppedFile>[];
      final controller = FileDropController(
        onDropped: accepted.add,
        onRejected: rejected.add,
      );

      controller.deliver(file('/a', 'application/pdf'));
      controller.deliver(file('', 'application/pdf'));
      controller.deliver(file('/b', ''));

      expect(accepted.map((f) => f.path), ['/a']);
      expect(rejected.map((f) => f.path), ['', '/b']);
    });

    test('an allow-list matches exactly or by family wildcard', () {
      final accepted = <DroppedFile>[];
      final controller = FileDropController(
        onDropped: accepted.add,
        onRejected: (_) {},
        supportedMimeTypes: const {'image/*', 'application/pdf'},
      );

      expect(controller.accepts(file('/a', 'image/png')), isTrue);
      expect(controller.accepts(file('/a', 'application/pdf')), isTrue);
      expect(controller.accepts(file('/a', 'text/plain')), isFalse);
      expect(controller.accepts(file('/a', 'image')), isFalse);
    });
  });

  group('WebViewFileDropRegion', () {
    testWidgets('native drops flow through the acceptance policy', (
      tester,
    ) async {
      final native = StreamController<DroppedFile>();
      final accepted = <DroppedFile>[];
      final rejected = <DroppedFile>[];
      final controller = FileDropController(
        onDropped: accepted.add,
        onRejected: rejected.add,
        supportedMimeTypes: const {'image/*'},
      );
      await tester.pumpWidget(
        WebViewFileDropRegion(
          controller: controller,
          nativeDrops: native.stream,
          child: const SizedBox(width: 100, height: 100),
        ),
      );

      native.add(file('/a.png', 'image/png'));
      native.add(file('/a.txt', 'text/plain'));
      await tester.pump();

      expect(accepted.single.path, '/a.png');
      expect(rejected.single.path, '/a.txt');
      await native.close();
    });

    testWidgets('a new native stream replaces the old subscription', (
      tester,
    ) async {
      final first = StreamController<DroppedFile>.broadcast();
      final second = StreamController<DroppedFile>.broadcast();
      final accepted = <DroppedFile>[];
      final controller = FileDropController(
        onDropped: accepted.add,
        onRejected: (_) {},
      );
      Widget build(Stream<DroppedFile> drops) => WebViewFileDropRegion(
        controller: controller,
        nativeDrops: drops,
        child: const SizedBox(width: 100, height: 100),
      );

      await tester.pumpWidget(build(first.stream));
      await tester.pumpWidget(build(second.stream));
      await tester.pump();
      first.add(file('/old', 'text/plain'));
      second.add(file('/new', 'text/plain'));
      await tester.pump();
      await tester.pump();

      expect(accepted.map((f) => f.path), ['/new']);
      await first.close();
      await second.close();
    });

    testWidgets('a new controller takes over the same native stream', (
      tester,
    ) async {
      final native = StreamController<DroppedFile>.broadcast();
      final first = <DroppedFile>[];
      final second = <DroppedFile>[];
      Widget build(FileDropController controller) => WebViewFileDropRegion(
        controller: controller,
        nativeDrops: native.stream,
        child: const SizedBox(width: 100, height: 100),
      );

      await tester.pumpWidget(
        build(FileDropController(onDropped: first.add, onRejected: (_) {})),
      );
      await tester.pumpWidget(
        build(FileDropController(onDropped: second.add, onRejected: (_) {})),
      );
      native.add(file('/a.png', 'image/png'));
      await tester.pump();

      expect(first, isEmpty);
      expect(second.single.path, '/a.png');
      await native.close();
    });

    testWidgets('an in-app drag is delivered', (tester) async {
      final accepted = <DroppedFile>[];
      final controller = FileDropController(
        onDropped: accepted.add,
        onRejected: (_) {},
      );
      final data = file('/in.png', 'image/png');
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: WebViewFileDropRegion(
            controller: controller,
            child: const SizedBox(width: 200, height: 200),
          ),
        ),
      );

      final target = tester.widget<DragTarget<DroppedFile>>(
        find.byType(DragTarget<DroppedFile>),
      );
      target.onAcceptWithDetails!(
        DragTargetDetails<DroppedFile>(data: data, offset: Offset.zero),
      );

      expect(accepted.single.path, '/in.png');
    });
  });
}

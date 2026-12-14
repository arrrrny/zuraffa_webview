import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/context_menu_entry/context_menu_entry.dart';
import 'package:zuraffa_webview/src/domain/entities/dropped_file/dropped_file.dart';
import 'package:zuraffa_webview/src/domain/entities/embedded_view_size/embedded_view_size.dart';
import 'package:zuraffa_webview/src/domain/entities/keep_alive_config/keep_alive_config.dart';

void main() {
  group('DroppedFile (FR-007)', () {
    const file = DroppedFile.fromTrusted(
      path: '/tmp/a.pdf',
      mimeType: 'application/pdf',
    );

    test('carries the path and type', () {
      expect(file.path, '/tmp/a.pdf');
      expect(file.mimeType, 'application/pdf');
    });

    test('equality is structural and copyWith replaces one field', () {
      expect(
        file,
        equals(
          const DroppedFile.fromTrusted(
            path: '/tmp/a.pdf',
            mimeType: 'application/pdf',
          ),
        ),
      );
      expect(
        file.copyWith(mimeType: 'text/plain'),
        const DroppedFile.fromTrusted(
          path: '/tmp/a.pdf',
          mimeType: 'text/plain',
        ),
      );
      expect(file.hashCode, isA<int>());
      expect(file.toString(), contains('a.pdf'));
    });

    test('wire round-trip preserves both fields', () {
      final decoded = DroppedFile.fromWire(file.toWire());
      expect(decoded.valueOrNull, equals(file));
    });
  });

  group('ContextMenuEntry (FR-009)', () {
    const entry = ContextMenuEntry.fromTrusted(id: 'share', label: 'Share');

    test('carries the id and label', () {
      expect(entry.id, 'share');
      expect(entry.label, 'Share');
    });

    test('equality is structural and copyWith replaces one field', () {
      expect(
        entry,
        equals(ContextMenuEntry.fromTrusted(id: 'share', label: 'Share')),
      );
      expect(
        entry.copyWith(label: 'Send'),
        ContextMenuEntry.fromTrusted(id: 'share', label: 'Send'),
      );
      expect(entry.hashCode, isA<int>());
      expect(entry.toString(), contains('share'));
    });

    test('wire round-trip preserves both fields', () {
      final decoded = ContextMenuEntry.fromWire(entry.toWire());
      expect(decoded.valueOrNull, equals(entry));
    });
  });

  group('EmbeddedViewSize (FR-003)', () {
    const size = EmbeddedViewSize.fromTrusted(
      width: 320,
      height: 240,
      devicePixelRatio: 2,
    );

    test('carries width, height and ratio', () {
      expect(size.width, 320);
      expect(size.height, 240);
      expect(size.devicePixelRatio, 2);
    });

    test('equality is structural and copyWith replaces one field', () {
      expect(
        size,
        equals(
          const EmbeddedViewSize.fromTrusted(
            width: 320,
            height: 240,
            devicePixelRatio: 2,
          ),
        ),
      );
      expect(
        size.copyWith(width: 0),
        const EmbeddedViewSize.fromTrusted(
          width: 0,
          height: 240,
          devicePixelRatio: 2,
        ),
      );
      expect(size.hashCode, isA<int>());
      expect(size.toString(), contains('320'));
    });

    test('wire round-trip preserves every field', () {
      final decoded = EmbeddedViewSize.fromWire(size.toWire());
      expect(decoded.valueOrNull, equals(size));
    });
  });

  group('KeepAliveConfig (FR-005)', () {
    const config = KeepAliveConfig.fromTrusted(limit: 2);

    test('carries the limit', () {
      expect(config.limit, 2);
    });

    test('equality is structural and copyWith replaces the limit', () {
      expect(config, equals(const KeepAliveConfig.fromTrusted(limit: 2)));
      expect(
        config.copyWith(limit: 5),
        const KeepAliveConfig.fromTrusted(limit: 5),
      );
      expect(config.hashCode, isA<int>());
      expect(config.toString(), contains('2'));
    });

    test('wire round-trip preserves the limit', () {
      final decoded = KeepAliveConfig.fromWire(config.toWire());
      expect(decoded.valueOrNull, equals(config));
    });
  });
}

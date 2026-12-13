import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/storage_snapshot/storage_snapshot.dart';

StorageSnapshot snapshot({Map<String, String> entries = const {'k': 'v'}}) =>
    StorageSnapshot.fromTrusted(area: 'local', entries: entries);

void main() {
  group('StorageSnapshot (FR-022)', () {
    test('carries the area and its entries', () {
      final s = snapshot();

      expect(s.area, 'local');
      expect(s.entries['k'], 'v');
    });

    test('equality is structural, including the entry map', () {
      expect(snapshot(), equals(snapshot()));
      expect(
        snapshot(),
        isNot(equals(snapshot(entries: const {'k': 'other'}))),
      );
    });

    test('wire round-trip preserves the entries', () {
      final decoded = StorageSnapshot.fromWire(snapshot().toWire());

      expect(decoded.valueOrNull, equals(snapshot()));
    });
  });
}

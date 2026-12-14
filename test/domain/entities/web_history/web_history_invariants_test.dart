import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_history/web_history.dart';
import 'package:zuraffa_webview/src/domain/entities/web_history_entry/web_history_entry.dart';

WebHistoryEntry entry(int index, {bool isCurrent = false}) =>
    WebHistoryEntry.fromTrusted(
      index: index,
      url: Uri.parse('https://example.com/$index'),
      title: 'Page $index',
      isCurrent: isCurrent,
    );

void main() {
  group('WebHistory (FR-003)', () {
    test('an empty history reports current index -1 and no entries', () {
      final empty = WebHistory.fromTrusted(
        currentIndex: -1,
        entries: const [],
      );

      expect(empty.entries, isEmpty);
      expect(empty.currentIndex, -1);
    });

    test('entries preserve engine order and exactly one is current', () {
      final history = WebHistory.fromTrusted(
        currentIndex: 1,
        entries: [entry(0), entry(1, isCurrent: true), entry(2)],
      );

      expect(history.entries.map((e) => e.index), [0, 1, 2]);
      expect(history.entries.where((e) => e.isCurrent).single.index, 1);
      expect(history.currentIndex, 1);
    });

    test('equality requires the same current index and entries', () {
      final history = WebHistory.fromTrusted(
        currentIndex: 1,
        entries: [entry(0), entry(1, isCurrent: true)],
      );

      expect(
        history,
        equals(
          WebHistory.fromTrusted(
            currentIndex: 1,
            entries: [entry(0), entry(1, isCurrent: true)],
          ),
        ),
      );
      expect(
        history,
        isNot(
          equals(
            WebHistory.fromTrusted(
              currentIndex: 0,
              entries: [entry(0, isCurrent: true), entry(1)],
            ),
          ),
        ),
      );
    });
  });
}

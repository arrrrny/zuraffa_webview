import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_history_entry/web_history_entry.dart';

WebHistoryEntry entry({
  int index = 0,
  Uri? url,
  String? title,
  bool isCurrent = false,
}) => WebHistoryEntry.fromTrusted(
  index: index,
  url: url,
  title: title,
  isCurrent: isCurrent,
);

void main() {
  group('WebHistoryEntry (FR-003)', () {
    test('copyWith changes exactly one field', () {
      final base = entry(
        index: 2,
        url: Uri.parse('https://example.com/'),
        title: 'Example',
        isCurrent: true,
      );

      final updated = base.copyWith(isCurrent: false);

      expect(updated.isCurrent, isFalse);
      expect(updated.index, base.index);
      expect(updated.url, base.url);
      expect(updated.title, base.title);
    });

    test('two entries differing only in title are not equal', () {
      expect(entry(title: 'A'), isNot(equals(entry(title: 'B'))));
      expect(entry(title: 'A'), equals(entry(title: 'A')));
    });

    test('accepts a null URL and a null title', () {
      final empty = entry();

      expect(empty.url, isNull);
      expect(empty.title, isNull);
    });
  });
}
